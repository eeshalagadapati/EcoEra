import 'dart:math';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../../services/issue_reporting_service.dart';
import '../../services/location_service.dart';
import '../../services/resident_auth_service.dart';
import '../../utils/issue_style.dart';
import 'camera_capture_screen.dart';
import 'location_detection_screen.dart';
import 'submission_confirmation_screen.dart';

/// Step 3 of the EcoEra Issue Reporting workflow: structured issue details
/// form and idempotent submission to Serverpod.
class IssueDetailsFormScreen extends StatefulWidget {
  const IssueDetailsFormScreen({
    super.key,
    required this.photo,
    required this.initialLocation,
  });

  final CapturedIssuePhoto photo;
  final CapturedLocation initialLocation;

  @override
  State<IssueDetailsFormScreen> createState() => _IssueDetailsFormScreenState();
}

class _IssueDetailsFormScreenState extends State<IssueDetailsFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  late final TextEditingController _landmarkController;

  late CapturedIssuePhoto _photo = widget.photo;
  late CapturedLocation _location = widget.initialLocation;

  /// Stable per-draft idempotency key so retries/double taps never duplicate.
  late final String _clientRequestId = _generateClientRequestId();
  String? _uploadedPhotoStoragePath;

  List<IssueCategoryInfo> _categories = const [];
  IssueCategory? _selectedCategory;
  IssuePriority _selectedPriority = IssuePriority.medium;
  bool _priorityEditedManually = false;

  bool _loadingCategories = true;
  bool _isSubmitting = false;
  String? _submitError;

  @override
  void initState() {
    super.initState();
    _landmarkController = TextEditingController(
      text: widget.initialLocation.landmark,
    );
    _loadCategories();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _landmarkController.dispose();
    super.dispose();
  }

  static String _generateClientRequestId() {
    final random = Random.secure();
    final suffix = List<int>.generate(
      8,
      (_) => random.nextInt(16),
    ).map((n) => n.toRadixString(16)).join();
    return 'req-${DateTime.now().toUtc().microsecondsSinceEpoch}-$suffix';
  }

  Future<void> _loadCategories() async {
    setState(() => _loadingCategories = true);
    try {
      final fetched = await IssueReportingService.instance.fetchCategories();
      if (!mounted) return;
      setState(() {
        _categories = fetched;
        _loadingCategories = false;
      });
    } catch (_) {
      if (!mounted) return;
      // Offline fallback metadata for selection while still requiring server
      // connection on submission.
      setState(() {
        _categories = IssueCategory.values
            .map(
              (c) => IssueCategoryInfo(
                category: c,
                label: IssueStyle.categoryLabel(c),
                description: '',
                suggestedPriority: _defaultPriorityForCategory(c),
                defaultSlaHours: 24,
                iconKey: c.name,
              ),
            )
            .toList();
        _loadingCategories = false;
      });
    }
  }

  IssuePriority _defaultPriorityForCategory(IssueCategory category) {
    return switch (category) {
      IssueCategory.illegalGarbageDumping ||
      IssueCategory.drainageAndWastewater ||
      IssueCategory.publicSanitation => IssuePriority.high,
      IssueCategory.roadsideLittering => IssuePriority.low,
      _ => IssuePriority.medium,
    };
  }

  void _selectCategory(IssueCategoryInfo info) {
    setState(() {
      _selectedCategory = info.category;
      if (!_priorityEditedManually) {
        _selectedPriority = info.suggestedPriority;
      }
      _submitError = null;
    });
  }

  Future<void> _retakePhoto() async {
    final updated = await Navigator.of(context).push<CapturedIssuePhoto>(
      MaterialPageRoute<CapturedIssuePhoto>(
        builder: (_) => const CameraCaptureScreen(returnPhotoOnly: true),
      ),
    );
    if (updated != null && mounted) {
      setState(() {
        _photo = updated;
        _uploadedPhotoStoragePath = null;
      });
    }
  }

  Future<void> _editLocation() async {
    final updated = await Navigator.of(context).push<CapturedLocation>(
      MaterialPageRoute<CapturedLocation>(
        builder: (_) => LocationDetectionScreen(
          photo: _photo,
          initialLocation: _location.copyWith(
            landmark: _landmarkController.text.trim(),
          ),
          returnLocationOnly: true,
        ),
      ),
    );
    if (updated != null && mounted) {
      setState(() {
        _location = updated;
        _landmarkController.text = updated.landmark;
      });
    }
  }

  void _openFullPhotoPreview() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            InteractiveViewer(
              child: Image.memory(_photo.bytes, fit: BoxFit.contain),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton.filled(
                onPressed: () => Navigator.of(dialogContext).pop(),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitIssue() async {
    if (_isSubmitting) return;

    final formValid = _formKey.currentState?.validate() ?? false;
    if (!formValid) {
      setState(() {
        _submitError = 'Please complete all highlighted required fields.';
      });
      return;
    }

    if (_selectedCategory == null) {
      setState(() {
        _submitError = 'Please select an environmental issue category.';
      });
      return;
    }

    if (!_location.hasRequiredAdminFields) {
      setState(() {
        _submitError =
            'Complete administrative location details (village, mandal, '
            'district, state, PIN code) are required before submission.';
      });
      return;
    }

    if (!_location.isReadyForSubmission) {
      setState(() {
        _submitError =
            'GPS accuracy (±${_location.accuracyMeters.round()} m) is too low '
            'to submit without manual verification. Tap Edit on Location '
            'Details to improve GPS or pin the exact spot on the map.';
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
      _submitError = null;
    });

    try {
      final locationWithLandmark = _location.copyWith(
        landmark: _landmarkController.text.trim(),
      );

      final result = await IssueReportingService.instance.submitIssue(
        clientRequestId: _clientRequestId,
        issueName: _nameController.text.trim(),
        category: _selectedCategory!,
        description: _descriptionController.text.trim(),
        requestedPriority: _selectedPriority,
        location: locationWithLandmark,
        photo: _photo,
        existingUploadedStoragePath: _uploadedPhotoStoragePath,
        onPhotoUploaded: (path) => _uploadedPhotoStoragePath = path,
      );

      if (!mounted) return;
      setState(() => _isSubmitting = false);
      await Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (_) => SubmissionConfirmationScreen(detail: result),
        ),
        (route) => route.isFirst,
      );
    } on IssueException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError = e.message;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError =
            'Could not submit your complaint. Check your internet connection '
            'and Serverpod server, then tap Submit again.\n($error)';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resident = ResidentSessionController.instance.activeResident;

    final bottomViewPadding = MediaQuery.viewPaddingOf(context).bottom;
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Issue Details & Review',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            Text(
              'Step 3 of 3 · Report Information',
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
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  16,
                  8,
                  16,
                  36 + bottomViewPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildPhotoSection(theme),
                    const SizedBox(height: 16),
                    _buildTitleAndDescriptionSection(theme),
                    const SizedBox(height: 16),
                    _buildCategorySection(theme),
                    const SizedBox(height: 16),
                    _buildPrioritySection(theme),
                    const SizedBox(height: 16),
                    _buildLocationSection(theme),
                    const SizedBox(height: 16),
                    _buildReportingSessionSection(theme, resident),
                    if (_submitError != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.error.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: theme.colorScheme.error.withValues(
                              alpha: 0.4,
                            ),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.error_outline_rounded,
                              color: theme.colorScheme.error,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                _submitError!,
                                style: TextStyle(
                                  color: theme.colorScheme.error,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _isSubmitting ? null : _submitIssue,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: _isSubmitting
                            ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.2,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Text(
                                    'SUBMITTING REPORT...',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              )
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.send_rounded, size: 19),
                                  SizedBox(width: 10),
                                  Text(
                                    'SUBMIT REPORT',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.6,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhotoSection(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            GestureDetector(
              onTap: _openFullPhotoPreview,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 96,
                  height: 96,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.memory(_photo.bytes, fit: BoxFit.cover),
                      Positioned(
                        right: 4,
                        bottom: 4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Icon(
                            Icons.zoom_in_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Evidence Photograph',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Captured ${IssueStyle.formatTimestamp(_photo.capturedAt)} · '
                    '${(_photo.bytes.length / 1024).toStringAsFixed(0)} KB',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _isSubmitting ? null : _retakePhoto,
                        icon: const Icon(Icons.camera_alt_outlined, size: 16),
                        label: const Text('Retake'),
                      ),
                      TextButton(
                        onPressed: _openFullPhotoPreview,
                        child: const Text('Preview'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleAndDescriptionSection(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'A. Issue Information',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nameController,
              maxLength: 120,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Issue Name *',
                hintText: 'e.g. Overflowing community bin near Main Bazaar',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final trimmed = value?.trim() ?? '';
                if (trimmed.isEmpty) {
                  return 'Please enter a concise issue name.';
                }
                if (trimmed.length < 5) {
                  return 'Issue name must be at least 5 characters.';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descriptionController,
              minLines: 3,
              maxLines: 5,
              maxLength: 2000,
              decoration: const InputDecoration(
                labelText: 'Issue Description *',
                hintText:
                    'Describe what is happening, how long it has persisted, '
                    'and any health or safety impact.',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final trimmed = value?.trim() ?? '';
                if (trimmed.isEmpty) {
                  return 'Please describe the environmental problem.';
                }
                if (trimmed.length < 15) {
                  return 'Please provide at least 15 characters of detail.';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySection(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'B. Issue Category *',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                if (_selectedCategory != null)
                  Text(
                    'Selected',
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Choose the category that best describes this environmental issue.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            if (_loadingCategories)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                ),
              )
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 540 ? 3 : 2;
                  const spacing = 10.0;
                  final itemWidth =
                      (constraints.maxWidth - spacing * (columns - 1)) /
                      columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final info in _categories)
                        SizedBox(
                          width: itemWidth,
                          child: _CategorySelectionCard(
                            info: info,
                            selected: _selectedCategory == info.category,
                            onTap: () => _selectCategory(info),
                          ),
                        ),
                    ],
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrioritySection(ThemeData theme) {
    final suggested = _selectedCategory == null
        ? null
        : _defaultPriorityForCategory(_selectedCategory!);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'C. Priority Level',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              suggested == null
                  ? 'Select a category to see the recommended priority level.'
                  : 'Suggested for this category: '
                        '${IssueStyle.priorityLabel(suggested)}. You may adjust '
                        'the priority if urgency differs.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final priority in IssuePriority.values)
                  ChoiceChip(
                    label: Text(IssueStyle.priorityLabel(priority)),
                    selected: _selectedPriority == priority,
                    selectedColor: IssueStyle.priorityColor(
                      priority,
                    ).withValues(alpha: 0.16),
                    labelStyle: TextStyle(
                      fontWeight: _selectedPriority == priority
                          ? FontWeight.w800
                          : FontWeight.w600,
                      color: _selectedPriority == priority
                          ? IssueStyle.priorityColor(priority)
                          : null,
                    ),
                    onSelected: (_) {
                      setState(() {
                        _selectedPriority = priority;
                        _priorityEditedManually = true;
                      });
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationSection(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'D. Location Details',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: _isSubmitting ? null : _editLocation,
                  icon: const Icon(Icons.edit_location_alt_outlined, size: 17),
                  label: const Text('Edit'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            _SummaryLine('Village / Locality', _location.village),
            _SummaryLine('Mandal', _location.mandal),
            _SummaryLine(
              'District & State',
              '${_location.district}, ${_location.state}',
            ),
            _SummaryLine('PIN Code', _location.pinCode),
            _SummaryLine('Address', _location.nearbyAddress),
            _SummaryLine(
              'GPS Coordinates',
              '${_location.latitude.toStringAsFixed(5)}, '
                  '${_location.longitude.toStringAsFixed(5)} '
                  '(±${_location.accuracyMeters.toStringAsFixed(0)} m)',
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _landmarkController,
              maxLength: 160,
              decoration: const InputDecoration(
                labelText: 'Nearby Landmark (optional)',
                hintText: 'e.g. Opposite Government High School gate',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportingSessionSection(
    ThemeData theme,
    Neighbor? resident,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'E. Reporting Information',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            _SummaryLine(
              'Reporting Resident',
              resident == null
                  ? 'Authenticating session...'
                  : '${resident.displayName} (${resident.street})',
            ),
            _SummaryLine(
              'Category',
              _selectedCategory == null
                  ? 'Not selected'
                  : IssueStyle.categoryLabel(_selectedCategory!),
            ),
            _SummaryLine(
              'Captured At',
              IssueStyle.formatTimestamp(_photo.capturedAt),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategorySelectionCard extends StatelessWidget {
  const _CategorySelectionCard({
    required this.info,
    required this.selected,
    required this.onTap,
  });

  final IssueCategoryInfo info;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = IssueStyle.categoryColor(info.category);
    return Material(
      color: selected
          ? accent.withValues(alpha: 0.12)
          : theme.colorScheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected
                  ? accent
                  : theme.colorScheme.outlineVariant.withValues(alpha: 0.65),
              width: selected ? 1.8 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      IssueStyle.categoryIcon(info.category),
                      color: accent,
                      size: 19,
                    ),
                  ),
                  const Spacer(),
                  if (selected)
                    Icon(
                      Icons.check_circle_rounded,
                      color: accent,
                      size: 18,
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                info.label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 126,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
