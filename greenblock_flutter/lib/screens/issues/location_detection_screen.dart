import 'package:flutter/foundation.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../services/issue_reporting_service.dart';
import '../../services/location_service.dart';
import '../../theme/greenblock_theme.dart';
import '../../utils/issue_style.dart';
import '../../widgets/issues/issue_location_map.dart';
import 'issue_details_form_screen.dart';

enum _CorrectionFieldFocus {
  village,
  mandal,
  district,
  state,
  pinCode,
  nearbyAddress,
}

/// Step 2 of the EcoEra Issue Reporting workflow: multi-fix GPS acquisition,
/// Serverpod-proxied reverse geocoding, interactive map pin selection, and
/// manual administrative correction preserving original GPS coordinates.
class LocationDetectionScreen extends StatefulWidget {
  const LocationDetectionScreen({
    super.key,
    required this.photo,
    this.initialLocation,
    this.returnLocationOnly = false,
    this.locationService,
  });

  final CapturedIssuePhoto photo;
  final CapturedLocation? initialLocation;
  final bool returnLocationOnly;
  final LocationDetectionService? locationService;

  @override
  State<LocationDetectionScreen> createState() =>
      _LocationDetectionScreenState();
}

class _LocationDetectionScreenState extends State<LocationDetectionScreen> {
  late final LocationDetectionService _locationService =
      widget.locationService ?? LocationDetectionService();

  CapturedLocation? _location;
  bool _isDetecting = false;
  bool _isResolvingPin = false;
  String _progressMessage = 'Acquiring high-accuracy location fix...';
  LocationDetectionException? _failure;

  @override
  void initState() {
    super.initState();
    if (widget.initialLocation != null) {
      _location = widget.initialLocation;
    } else {
      _isDetecting = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _detectLocation();
        }
      });
    }
  }

  Future<void> _detectLocation({bool improveAccuracy = false}) async {
    setState(() {
      _isDetecting = true;
      _failure = null;
      _progressMessage = improveAccuracy
          ? 'Refining GPS fix for higher accuracy...'
          : 'Acquiring high-accuracy location fix...';
    });

    try {
      final detected = await _locationService.detectCurrentLocation(
        refineWindow: Duration(seconds: improveAccuracy ? 16 : 10),
        targetAccuracyMeters: improveAccuracy ? 10 : 20,
        onProgress: (progress) {
          if (!mounted) return;
          setState(() => _progressMessage = progress.message);
        },
      );
      if (!mounted) return;
      setState(() {
        _location = detected;
        _isDetecting = false;
      });
    } on LocationDetectionException catch (err) {
      if (!mounted) return;
      setState(() {
        _failure = err;
        _isDetecting = false;
      });
    } catch (err) {
      if (!mounted) return;
      setState(() {
        _failure = LocationDetectionException(
          LocationFailureKind.unavailable,
          'Unable to detect location: $err',
        );
        _isDetecting = false;
      });
    }
  }

  Future<void> _onMapTap(LatLng tappedPoint) async {
    final current = _location;
    if (current == null || _isResolvingPin) return;

    setState(() => _isResolvingPin = true);
    try {
      final updated = await _locationService.updateFromMapSelection(
        current,
        latitude: tappedPoint.latitude,
        longitude: tappedPoint.longitude,
      );
      if (!mounted) return;
      setState(() {
        _location = updated;
        _isResolvingPin = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _isResolvingPin = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Could not update pin: $error'),
        ),
      );
    }
  }

  Future<void> _openManualCorrectionSheet([
    _CorrectionFieldFocus? focusField,
  ]) async {
    final current = _location;
    if (current == null) return;

    final updated = await showModalBottomSheet<CapturedLocation>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheetContext) => _ManualLocationSheet(
        initial: current,
        focusField: focusField,
      ),
    );

    if (updated != null && mounted) {
      setState(() => _location = updated);
    }
  }

  void _copyCoordinates(CapturedLocation loc) {
    final formatted =
        '${loc.latitude.toStringAsFixed(6)}, ${loc.longitude.toStringAsFixed(6)}';
    Clipboard.setData(ClipboardData(text: formatted));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Copied coordinates ($formatted)'),
      ),
    );
  }

  Future<void> _confirmAndContinue() async {
    final location = _location;
    if (location == null) return;

    if (location.requiresManualVerification && !location.manuallyCorrected) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            'GPS accuracy (±${location.accuracyMeters.round()} m) is too low '
            'without confirmation. Refresh outdoors, tap the map to pin the '
            'exact location, or edit location details.',
          ),
        ),
      );
      return;
    }

    if (!location.hasRequiredAdminFields) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            'Please fill in any missing administrative details before continuing.',
          ),
        ),
      );
      await _openManualCorrectionSheet(
        location.village.trim().isEmpty ? _CorrectionFieldFocus.village : null,
      );
      return;
    }

    if (widget.returnLocationOnly) {
      Navigator.of(context).pop(location);
      return;
    }

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => IssueDetailsFormScreen(
          photo: widget.photo,
          initialLocation: location,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Confirm Issue Location',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            Text(
              'Step 2 of 3 · GPS & Area Verification',
              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        bottom: true,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 740),
            child: _buildBody(theme),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(ThemeData theme) {
    if (_isDetecting && _location == null) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(14),
                      child: CircularProgressIndicator(strokeWidth: 2.8),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Detecting high-accuracy location...',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _progressMessage,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Identifying your village, mandal, district, state, and '
                    'PIN code for accurate environmental issue reporting.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (_failure != null && _location == null) {
      final err = _failure!;
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.error.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      err.kind == LocationFailureKind.serviceDisabled
                          ? Icons.location_off_rounded
                          : Icons.gps_off_rounded,
                      size: 30,
                      color: theme.colorScheme.error,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Location Access Needed',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    err.message,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 18),
                  if (!kIsWeb &&
                      err.kind == LocationFailureKind.serviceDisabled)
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: Geolocator.openLocationSettings,
                        icon: const Icon(Icons.settings_outlined),
                        label: const Text('Open Location Settings'),
                      ),
                    ),
                  if (!kIsWeb &&
                      err.kind == LocationFailureKind.permissionDeniedForever)
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: Geolocator.openAppSettings,
                        icon: const Icon(Icons.settings_outlined),
                        label: const Text('Open App Settings'),
                      ),
                    ),
                  if (kIsWeb &&
                      (err.kind ==
                              LocationFailureKind.permissionDeniedForever ||
                          err.kind == LocationFailureKind.permissionDenied))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                        'Enable Location permission in your browser site '
                        'settings (HTTPS or localhost required), then tap Retry.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _detectLocation,
                      icon: const Icon(Icons.my_location_rounded),
                      label: const Text('Refresh Location'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final loc = _location!;
    final needsManualPinNotice =
        loc.requiresManualVerification && !loc.manuallyCorrected;
    final bottomViewPadding = MediaQuery.viewPaddingOf(context).bottom;
    final mapHeight = MediaQuery.sizeOf(context).width >= 600 ? 260.0 : 235.0;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16, 12, 16, 36 + bottomViewPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _LocationHeaderCard(theme: theme, loc: loc),
          const SizedBox(height: 14),
          if (_isDetecting) ...[
            _RefiningProgressCard(message: _progressMessage),
            const SizedBox(height: 14),
          ],
          _PremiumMapCard(
            location: loc,
            height: mapHeight,
            isResolvingPin: _isResolvingPin,
            isRefreshing: _isDetecting,
            onTapCoordinates: _onMapTap,
            onRefresh: () => _detectLocation(improveAccuracy: false),
            onImproveAccuracy: () => _detectLocation(improveAccuracy: true),
          ),
          const SizedBox(height: 14),
          _AdministrativeDetailsCard(
            location: loc,
            onEditAll: () => _openManualCorrectionSheet(),
            onEditField: _openManualCorrectionSheet,
          ),
          const SizedBox(height: 14),
          _LocationMetadataCard(
            location: loc,
            onCopyCoordinates: () => _copyCoordinates(loc),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: needsManualPinNotice ? null : _confirmAndContinue,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
              ),
              icon: const Icon(Icons.check_circle_outline_rounded),
              label: Text(
                needsManualPinNotice
                    ? 'Pin Exact Location or Refresh GPS to Continue'
                    : (widget.returnLocationOnly
                          ? 'Save Updated Location'
                          : 'Confirm Location & Continue'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationHeaderCard extends StatelessWidget {
  const _LocationHeaderCard({required this.theme, required this.loc});

  final ThemeData theme;
  final CapturedLocation loc;

  @override
  Widget build(BuildContext context) {
    final accent = theme.brightness == Brightness.dark
        ? GreenblockTheme.leaf
        : GreenblockTheme.forest;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                loc.userSelectedPin
                    ? Icons.where_to_vote_rounded
                    : Icons.location_on_rounded,
                color: accent,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Confirm Issue Location',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Precise GPS coordinates and local area details help field '
                    'teams locate the environmental problem quickly.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RefiningProgressCard extends StatelessWidget {
  const _RefiningProgressCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.primary.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2.2,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PremiumMapCard extends StatelessWidget {
  const _PremiumMapCard({
    required this.location,
    required this.height,
    required this.isResolvingPin,
    required this.isRefreshing,
    required this.onTapCoordinates,
    required this.onRefresh,
    required this.onImproveAccuracy,
  });

  final CapturedLocation location;
  final double height;
  final bool isResolvingPin;
  final bool isRefreshing;
  final ValueChanged<LatLng> onTapCoordinates;
  final VoidCallback onRefresh;
  final VoidCallback onImproveAccuracy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'INTERACTIVE MAP',
                  style: theme.textTheme.labelMedium?.copyWith(
                    letterSpacing: 0.9,
                    fontWeight: FontWeight.w800,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: isRefreshing ? null : onRefresh,
                  icon: const Icon(Icons.refresh_rounded, size: 16),
                  label: const Text('Refresh Location'),
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Stack(
              children: [
                IssueLocationMap(
                  latitude: location.latitude,
                  longitude: location.longitude,
                  gpsLatitude: location.originalLatitude,
                  gpsLongitude: location.originalLongitude,
                  accuracyMeters: location.accuracyMeters,
                  userSelectedPin: location.userSelectedPin,
                  height: height,
                  onTapCoordinates: onTapCoordinates,
                ),
                if (isResolvingPin)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.36),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(color: Colors.white),
                            SizedBox(height: 8),
                            Text(
                              'Resolving pinned area...',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 14,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (location.userSelectedPin)
                  const _LegendDot(
                    color: Color(0xFF0288D1),
                    label: 'GPS reading',
                  ),
                _LegendDot(
                  color: theme.colorScheme.primary,
                  label: location.userSelectedPin
                      ? 'Confirmed issue pin'
                      : 'Detected position (±${location.accuracyMeters.round()} m)',
                ),
              ],
            ),
            if (location.accuracyMeters > 25) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: isRefreshing ? null : onImproveAccuracy,
                icon: const Icon(Icons.my_location_rounded, size: 17),
                label: const Text('Improve GPS Accuracy'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _AdministrativeDetailsCard extends StatelessWidget {
  const _AdministrativeDetailsCard({
    required this.location,
    required this.onEditAll,
    required this.onEditField,
  });

  final CapturedLocation location;
  final VoidCallback onEditAll;
  final ValueChanged<_CorrectionFieldFocus> onEditField;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'LOCATION DETAILS',
                  style: theme.textTheme.labelMedium?.copyWith(
                    letterSpacing: 0.9,
                    fontWeight: FontWeight.w800,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(
                          alpha: 0.10,
                        ),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        location.addressSourceLabel,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    TextButton.icon(
                      onPressed: onEditAll,
                      icon: const Icon(
                        Icons.edit_location_alt_outlined,
                        size: 16,
                      ),
                      label: const Text('Edit Location Details'),
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(height: 20),
            _AdminDetailFieldRow(
              label: 'Village / Locality',
              value: location.village,
              missingMessage: 'Village / Locality not identified',
              actionLabel: 'Enter village details',
              onEnterDetails: () => onEditField(_CorrectionFieldFocus.village),
            ),
            const Divider(height: 16),
            _AdminDetailFieldRow(
              label: 'Mandal',
              value: location.mandal,
              missingMessage: 'Not identified',
              actionLabel: 'Enter Details',
              onEnterDetails: () => onEditField(_CorrectionFieldFocus.mandal),
            ),
            const Divider(height: 16),
            _AdminDetailFieldRow(
              label: 'District',
              value: location.district,
              missingMessage: 'Not identified',
              actionLabel: 'Enter Details',
              onEnterDetails: () => onEditField(_CorrectionFieldFocus.district),
            ),
            const Divider(height: 16),
            _AdminDetailFieldRow(
              label: 'State',
              value: location.state,
              missingMessage: 'Not identified',
              actionLabel: 'Enter Details',
              onEnterDetails: () => onEditField(_CorrectionFieldFocus.state),
            ),
            const Divider(height: 16),
            _AdminDetailFieldRow(
              label: 'PIN Code',
              value: location.pinCode,
              missingMessage: 'Not identified',
              actionLabel: 'Enter Details',
              onEnterDetails: () => onEditField(_CorrectionFieldFocus.pinCode),
            ),
            const Divider(height: 16),
            _AdminDetailFieldRow(
              label: 'Nearby Address',
              value: location.nearbyAddress,
              missingMessage: 'Not identified',
              actionLabel: 'Enter Details',
              onEnterDetails: () =>
                  onEditField(_CorrectionFieldFocus.nearbyAddress),
            ),
            if (location.landmark.trim().isNotEmpty) ...[
              const Divider(height: 16),
              _AdminDetailFieldRow(
                label: 'Landmark',
                value: location.landmark,
                missingMessage: 'Optional',
                actionLabel: 'Edit',
                onEnterDetails: onEditAll,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AdminDetailFieldRow extends StatelessWidget {
  const _AdminDetailFieldRow({
    required this.label,
    required this.value,
    required this.missingMessage,
    required this.actionLabel,
    required this.onEnterDetails,
  });

  final String label;
  final String value;
  final String missingMessage;
  final String actionLabel;
  final VoidCallback onEnterDetails;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMissing = value.trim().isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        if (!isMissing)
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              height: 1.32,
            ),
          )
        else
          Row(
            children: [
              Expanded(
                child: Text(
                  missingMessage,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: onEnterDetails,
                style: OutlinedButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                ),
                child: Text(
                  actionLabel,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _LocationMetadataCard extends StatelessWidget {
  const _LocationMetadataCard({
    required this.location,
    required this.onCopyCoordinates,
  });

  final CapturedLocation location;
  final VoidCallback onCopyCoordinates;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'LOCATION METADATA',
                  style: theme.textTheme.labelMedium?.copyWith(
                    letterSpacing: 0.9,
                    fontWeight: FontWeight.w800,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: onCopyCoordinates,
                  icon: const Icon(Icons.copy_rounded, size: 15),
                  label: const Text('Copy Coordinates'),
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, constraints) {
                final twoColumns = constraints.maxWidth >= 340;
                final itemWidth = twoColumns
                    ? (constraints.maxWidth - 12) / 2
                    : constraints.maxWidth;
                return Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    SizedBox(
                      width: itemWidth,
                      child: _MetadataCell(
                        label: 'Latitude',
                        value: location.latitude.toStringAsFixed(5),
                      ),
                    ),
                    SizedBox(
                      width: itemWidth,
                      child: _MetadataCell(
                        label: 'Longitude',
                        value: location.longitude.toStringAsFixed(5),
                      ),
                    ),
                    SizedBox(
                      width: itemWidth,
                      child: _MetadataCell(
                        label: 'Measured Accuracy',
                        value: '±${location.accuracyMeters.round()} m',
                      ),
                    ),
                    SizedBox(
                      width: itemWidth,
                      child: _MetadataCell(
                        label: 'Detection Timestamp',
                        value: IssueStyle.formatTimestamp(location.capturedAt),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _MetaBadge(
                  icon: Icons.gps_fixed_rounded,
                  label:
                      'Original GPS: ${location.originalLatitude.toStringAsFixed(5)}, '
                      '${location.originalLongitude.toStringAsFixed(5)}',
                ),
                _MetaBadge(
                  icon: Icons.verified_outlined,
                  label: location.coordinateSourceLabel,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetadataCell extends StatelessWidget {
  const _MetadataCell({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaBadge extends StatelessWidget {
  const _MetaBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.5, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ManualLocationSheet extends StatefulWidget {
  const _ManualLocationSheet({
    required this.initial,
    this.focusField,
  });

  final CapturedLocation initial;
  final _CorrectionFieldFocus? focusField;

  @override
  State<_ManualLocationSheet> createState() => _ManualLocationSheetState();
}

class _ManualLocationSheetState extends State<_ManualLocationSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _villageController;
  late final TextEditingController _mandalController;
  late final TextEditingController _districtController;
  late final TextEditingController _stateController;
  late final TextEditingController _pinController;
  late final TextEditingController _addressController;
  late final TextEditingController _landmarkController;

  @override
  void initState() {
    super.initState();
    _villageController = TextEditingController(text: widget.initial.village);
    _mandalController = TextEditingController(text: widget.initial.mandal);
    _districtController = TextEditingController(text: widget.initial.district);
    _stateController = TextEditingController(text: widget.initial.state);
    _pinController = TextEditingController(text: widget.initial.pinCode);
    _addressController = TextEditingController(
      text: widget.initial.nearbyAddress,
    );
    _landmarkController = TextEditingController(text: widget.initial.landmark);
  }

  @override
  void dispose() {
    _villageController.dispose();
    _mandalController.dispose();
    _districtController.dispose();
    _stateController.dispose();
    _pinController.dispose();
    _addressController.dispose();
    _landmarkController.dispose();
    super.dispose();
  }

  String? _requiredValidator(String? val, String label) {
    if (val == null || val.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  String? _pinValidator(String? val) {
    final trimmed = val?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'PIN Code is required';
    }
    if (!RegExp(r'^\d{6}$').hasMatch(trimmed)) {
      return 'Enter a valid 6-digit PIN Code';
    }
    return null;
  }

  InputDecoration _fieldDecoration({
    required String label,
    required String initialValue,
    String? hint,
  }) {
    final wasMissing = initialValue.trim().isEmpty;
    return InputDecoration(
      labelText: label,
      hintText: hint,
      helperText: wasMissing
          ? 'Please enter if not detected automatically'
          : null,
      border: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenHeight = MediaQuery.sizeOf(context).height;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: screenHeight * 0.88),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Edit Location Details',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _MetaBadge(
                        icon: Icons.gps_fixed_rounded,
                        label:
                            'GPS preserved: '
                            '${widget.initial.originalLatitude.toStringAsFixed(5)}, '
                            '${widget.initial.originalLongitude.toStringAsFixed(5)}',
                      ),
                      _MetaBadge(
                        icon: Icons.travel_explore_rounded,
                        label: widget.initial.addressSourceLabel,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _villageController,
                    autofocus:
                        widget.focusField == _CorrectionFieldFocus.village,
                    textInputAction: TextInputAction.next,
                    decoration: _fieldDecoration(
                      label: 'Village / Locality *',
                      initialValue: widget.initial.village,
                      hint: 'e.g. Medchal, Kokapet, Madhapur',
                    ),
                    validator: (v) =>
                        _requiredValidator(v, 'Village / Locality'),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _mandalController,
                    autofocus:
                        widget.focusField == _CorrectionFieldFocus.mandal,
                    textInputAction: TextInputAction.next,
                    decoration: _fieldDecoration(
                      label: 'Mandal / Sub-district *',
                      initialValue: widget.initial.mandal,
                    ),
                    validator: (v) => _requiredValidator(v, 'Mandal'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _districtController,
                          autofocus:
                              widget.focusField ==
                              _CorrectionFieldFocus.district,
                          textInputAction: TextInputAction.next,
                          decoration: _fieldDecoration(
                            label: 'District *',
                            initialValue: widget.initial.district,
                          ),
                          validator: (v) => _requiredValidator(v, 'District'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _stateController,
                          autofocus:
                              widget.focusField == _CorrectionFieldFocus.state,
                          textInputAction: TextInputAction.next,
                          decoration: _fieldDecoration(
                            label: 'State *',
                            initialValue: widget.initial.state,
                          ),
                          validator: (v) => _requiredValidator(v, 'State'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _pinController,
                    autofocus:
                        widget.focusField == _CorrectionFieldFocus.pinCode,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    textInputAction: TextInputAction.next,
                    decoration: _fieldDecoration(
                      label: 'PIN Code *',
                      initialValue: widget.initial.pinCode,
                      hint: '6-digit postal PIN code',
                    ),
                    validator: _pinValidator,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _addressController,
                    autofocus:
                        widget.focusField ==
                        _CorrectionFieldFocus.nearbyAddress,
                    maxLines: 2,
                    textInputAction: TextInputAction.next,
                    decoration: _fieldDecoration(
                      label: 'Nearby Address *',
                      initialValue: widget.initial.nearbyAddress,
                    ),
                    validator: (v) => _requiredValidator(v, 'Nearby address'),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _landmarkController,
                    decoration: const InputDecoration(
                      labelText: 'Nearby Landmark (optional)',
                      hintText: 'e.g. Near Panchayat Water Tank',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: FilledButton(
                          onPressed: () {
                            if (!(_formKey.currentState?.validate() ?? false)) {
                              return;
                            }
                            Navigator.of(context).pop(
                              widget.initial.copyWith(
                                village: _villageController.text.trim(),
                                mandal: _mandalController.text.trim(),
                                district: _districtController.text.trim(),
                                state: _stateController.text.trim(),
                                pinCode: _pinController.text.trim(),
                                nearbyAddress: _addressController.text.trim(),
                                landmark: _landmarkController.text.trim(),
                                manuallyCorrected: true,
                                adminFieldsManuallyEdited: true,
                              ),
                            );
                          },
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text(
                            'Save',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
