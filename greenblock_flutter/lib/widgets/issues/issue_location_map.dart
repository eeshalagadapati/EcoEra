// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

/// Interactive OpenStreetMap preview distinguishing the detected GPS position
/// (with optional accuracy circle) from a user-selected issue pin.
class IssueLocationMap extends StatefulWidget {
  const IssueLocationMap({
    super.key,
    required this.latitude,
    required this.longitude,
    this.gpsLatitude,
    this.gpsLongitude,
    this.accuracyMeters,
    this.userSelectedPin = false,
    this.height = 220,
    this.interactive = true,
    this.onTapCoordinates,
  });

  /// Active issue coordinates (either detected GPS or user-selected pin).
  final double latitude;
  final double longitude;

  /// Original detected GPS coordinates, shown separately when [userSelectedPin]
  /// is true.
  final double? gpsLatitude;
  final double? gpsLongitude;

  final double? accuracyMeters;
  final bool userSelectedPin;
  final double height;
  final bool interactive;
  final ValueChanged<LatLng>? onTapCoordinates;

  @override
  State<IssueLocationMap> createState() => _IssueLocationMapState();
}

class _IssueLocationMapState extends State<IssueLocationMap> {
  final MapController _mapController = MapController();
  bool _hasTileError = false;
  bool _mapReady = false;

  double _recommendedZoom() {
    if (widget.userSelectedPin) return 16;
    final acc = widget.accuracyMeters ?? 20;
    if (acc >= 10000) return 10;
    if (acc >= 1000) return 12;
    if (acc > 100) return 14;
    return 16;
  }

  @override
  void didUpdateWidget(covariant IssueLocationMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_mapReady &&
        (oldWidget.latitude != widget.latitude ||
            oldWidget.longitude != widget.longitude ||
            oldWidget.userSelectedPin != widget.userSelectedPin)) {
      _mapController.move(
        LatLng(widget.latitude, widget.longitude),
        _recommendedZoom(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final issuePoint = LatLng(widget.latitude, widget.longitude);
    final gpsPoint = (widget.gpsLatitude != null && widget.gpsLongitude != null)
        ? LatLng(widget.gpsLatitude!, widget.gpsLongitude!)
        : issuePoint;

    final acc = widget.accuracyMeters;
    final showAccuracyCircle = acc != null && acc > 0 && acc < 1000;
    final showSeparateGpsMarker =
        widget.userSelectedPin &&
        (gpsPoint.latitude != issuePoint.latitude ||
            gpsPoint.longitude != issuePoint.longitude) &&
        (acc == null || acc < 5000);
    const circleColor = Color(0xFF0288D1);

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: issuePoint,
                initialZoom: _recommendedZoom(),
                interactionOptions: InteractionOptions(
                  flags: widget.interactive
                      ? InteractiveFlag.all & ~InteractiveFlag.rotate
                      : InteractiveFlag.none,
                ),
                onMapReady: () {
                  if (mounted) {
                    setState(() => _mapReady = true);
                  }
                },
                onTap: widget.onTapCoordinates == null
                    ? null
                    : (_, latLng) => widget.onTapCoordinates!(latLng),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'space.serverpod.greenblock',
                  maxNativeZoom: 19,
                  errorTileCallback: (_, _, _) {
                    if (mounted && !_hasTileError) {
                      setState(() => _hasTileError = true);
                    }
                  },
                ),
                if (showAccuracyCircle)
                  CircleLayer(
                    circles: [
                      CircleMarker(
                        point: gpsPoint,
                        radius: acc,
                        useRadiusInMeter: true,
                        color: circleColor.withValues(alpha: 0.14),
                        borderColor: circleColor.withValues(alpha: 0.55),
                        borderStrokeWidth: 1.5,
                      ),
                    ],
                  ),
                MarkerLayer(
                  markers: [
                    if (showSeparateGpsMarker)
                      Marker(
                        point: gpsPoint,
                        width: 24,
                        height: 24,
                        child: Tooltip(
                          message: 'Original GPS reading',
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF0288D1),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 2.5,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 5,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    Marker(
                      point: issuePoint,
                      width: 46,
                      height: 46,
                      alignment: Alignment.topCenter,
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 8,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.location_on_rounded,
                          size: 42,
                          color: widget.userSelectedPin
                              ? theme.colorScheme.primary
                              : const Color(0xFF1E6F4A),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (!_mapReady)
              Positioned.fill(
                child: Container(
                  color: theme.colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.45,
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2.4),
                  ),
                ),
              ),
            if (widget.onTapCoordinates != null)
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.68),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    widget.userSelectedPin
                        ? 'Confirmed pin · Tap map to move'
                        : 'Tap map to adjust issue pin',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            if (widget.interactive)
              Positioned(
                right: 10,
                top: 10,
                child: Column(
                  children: [
                    _MapControlBtn(
                      icon: Icons.add_rounded,
                      tooltip: 'Zoom in',
                      onTap: () {
                        if (!_mapReady) return;
                        _mapController.move(
                          _mapController.camera.center,
                          (_mapController.camera.zoom + 1).clamp(3, 19),
                        );
                      },
                    ),
                    const SizedBox(height: 5),
                    _MapControlBtn(
                      icon: Icons.remove_rounded,
                      tooltip: 'Zoom out',
                      onTap: () {
                        if (!_mapReady) return;
                        _mapController.move(
                          _mapController.camera.center,
                          (_mapController.camera.zoom - 1).clamp(3, 19),
                        );
                      },
                    ),
                    const SizedBox(height: 5),
                    _MapControlBtn(
                      icon: Icons.center_focus_strong_rounded,
                      tooltip: 'Center on location',
                      onTap: () {
                        if (!_mapReady) return;
                        _mapController.move(issuePoint, _recommendedZoom());
                      },
                    ),
                  ],
                ),
              ),
            if (_hasTileError)
              Positioned(
                left: 10,
                bottom: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.76),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Map tiles offline or unavailable',
                    style: TextStyle(color: Colors.white, fontSize: 10.5),
                  ),
                ),
              ),
            Positioned(
              right: 10,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.62),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  '© OpenStreetMap contributors',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapControlBtn extends StatelessWidget {
  const _MapControlBtn({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.65),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 32,
            height: 32,
            child: Icon(icon, color: Colors.white, size: 18),
          ),
        ),
      ),
    );
  }
}
