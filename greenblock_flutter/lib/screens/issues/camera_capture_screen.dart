import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../services/issue_reporting_service.dart';
import 'location_detection_screen.dart';

enum _CameraPhase {
  initializing,
  livePreview,
  capturedPreview,
  permissionDenied,
  error,
}

/// Step 1 of the EcoEra Issue Reporting workflow: dedicated in-app camera
/// viewfinder and photo confirmation screen.
class CameraCaptureScreen extends StatefulWidget {
  const CameraCaptureScreen({
    super.key,
    this.returnPhotoOnly = false,
  });

  /// When true, pops with [CapturedIssuePhoto] instead of navigating to
  /// [LocationDetectionScreen]. Used when retaking a photo from the form.
  final bool returnPhotoOnly;

  @override
  State<CameraCaptureScreen> createState() => _CameraCaptureScreenState();
}

class _CameraCaptureScreenState extends State<CameraCaptureScreen>
    with WidgetsBindingObserver {
  _CameraPhase _phase = _CameraPhase.initializing;
  List<CameraDescription> _cameras = const [];
  int _selectedCameraIndex = 0;
  CameraController? _controller;
  FlashMode _flashMode = FlashMode.off;

  CapturedIssuePhoto? _capturedPhoto;
  bool _isCapturing = false;
  bool _permanentlyDenied = false;
  String? _errorTitle;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeCameraFlow();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _disposeController();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      return;
    }
    if (state == AppLifecycleState.inactive) {
      _disposeController();
    } else if (state == AppLifecycleState.resumed &&
        _phase == _CameraPhase.livePreview) {
      _startCameraAtIndex(_selectedCameraIndex);
    }
  }

  Future<void> _disposeController() async {
    final current = _controller;
    _controller = null;
    if (current != null) {
      await current.dispose();
    }
  }

  Future<void> _initializeCameraFlow() async {
    if (!mounted) return;
    setState(() {
      _phase = _CameraPhase.initializing;
      _errorTitle = null;
      _errorMessage = null;
      _permanentlyDenied = false;
    });

    // Request camera permission explicitly on mobile platforms.
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS)) {
      var status = await Permission.camera.status;
      if (status.isDenied) {
        status = await Permission.camera.request();
      }
      if (status.isPermanentlyDenied || status.isRestricted) {
        if (!mounted) return;
        setState(() {
          _phase = _CameraPhase.permissionDenied;
          _permanentlyDenied = true;
          _errorTitle = 'Camera permission disabled';
          _errorMessage =
              'EcoEra needs camera access to capture live photographic '
              'evidence of environmental problems. Open app settings to allow '
              'camera permission.';
        });
        return;
      }
      if (!status.isGranted && !status.isLimited) {
        if (!mounted) return;
        setState(() {
          _phase = _CameraPhase.permissionDenied;
          _permanentlyDenied = false;
          _errorTitle = 'Camera permission required';
          _errorMessage =
              'Allow camera permission so EcoEra can photograph the '
              'environmental issue in your area.';
        });
        return;
      }
    }

    try {
      final cameras = await availableCameras();
      if (!mounted) return;
      if (cameras.isEmpty) {
        setState(() {
          _phase = _CameraPhase.error;
          _errorTitle = 'No camera detected';
          _errorMessage =
              'No usable camera hardware was found on this device. Connect or '
              'enable a camera and tap Retry.';
        });
        return;
      }

      // Prefer rear/back camera for documenting outdoor environmental issues.
      final backIndex = cameras.indexWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
      );
      _cameras = cameras;
      _selectedCameraIndex = backIndex >= 0 ? backIndex : 0;
      await _startCameraAtIndex(_selectedCameraIndex);
    } on CameraException catch (e) {
      _handleCameraException(e);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _phase = _CameraPhase.error;
        _errorTitle = 'Unable to open camera';
        _errorMessage = 'Camera initialization failed: $e';
      });
    }
  }

  Future<void> _startCameraAtIndex(int index) async {
    await _disposeController();
    final description = _cameras[index];
    final controller = CameraController(
      description,
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    try {
      await controller.initialize();
      try {
        await controller.setFlashMode(_flashMode);
      } catch (_) {
        // Some cameras (e.g., webcams or front cameras) do not support flash.
      }
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _controller = controller;
        _phase = _CameraPhase.livePreview;
      });
    } on CameraException catch (e) {
      await controller.dispose();
      _handleCameraException(e);
    } catch (e) {
      await controller.dispose();
      if (!mounted) return;
      setState(() {
        _phase = _CameraPhase.error;
        _errorTitle = 'Camera unavailable';
        _errorMessage = 'Could not start camera preview: $e';
      });
    }
  }

  void _handleCameraException(CameraException e) {
    if (!mounted) return;
    final code = e.code.toLowerCase();
    final isPermission =
        code.contains('accessdenied') || code.contains('permission');
    if (isPermission) {
      setState(() {
        _phase = _CameraPhase.permissionDenied;
        _permanentlyDenied = code.contains('withoutprompt');
        _errorTitle = 'Camera access denied';
        _errorMessage =
            e.description ??
            'Camera permission was denied. Please grant access to capture '
                'issue photographs.';
      });
      return;
    }

    setState(() {
      _phase = _CameraPhase.error;
      _errorTitle = 'Camera initialization failed';
      _errorMessage =
          e.description ??
          'The camera encountered an unexpected error (${e.code}).';
    });
  }

  Future<void> _capturePhoto() async {
    final controller = _controller;
    if (controller == null ||
        !controller.value.isInitialized ||
        _isCapturing ||
        controller.value.isTakingPicture) {
      return;
    }

    setState(() => _isCapturing = true);
    try {
      final file = await controller.takePicture();
      final bytes = await file.readAsBytes();
      final mime = _inferMimeType(bytes, file.mimeType, file.path);
      if (!mounted) return;

      setState(() {
        _capturedPhoto = CapturedIssuePhoto(
          bytes: bytes,
          mimeType: mime,
          capturedAt: DateTime.now().toUtc(),
        );
        _phase = _CameraPhase.capturedPreview;
        _isCapturing = false;
      });
    } on CameraException catch (e) {
      if (!mounted) return;
      setState(() => _isCapturing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            e.description ?? 'Could not capture photograph (${e.code}).',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isCapturing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Failed to capture photograph: $e'),
        ),
      );
    }
  }

  String _inferMimeType(
    Uint8List bytes,
    String? reportedMime,
    String path,
  ) {
    if (bytes.length >= 4 &&
        bytes[0] == 0x89 &&
        bytes[1] == 0x50 &&
        bytes[2] == 0x4E &&
        bytes[3] == 0x47) {
      return 'image/png';
    }
    if (bytes.length >= 3 &&
        bytes[0] == 0xFF &&
        bytes[1] == 0xD8 &&
        bytes[2] == 0xFF) {
      return 'image/jpeg';
    }
    if (bytes.length >= 12 &&
        bytes[0] == 0x52 &&
        bytes[1] == 0x49 &&
        bytes[2] == 0x46 &&
        bytes[3] == 0x46 &&
        bytes[8] == 0x57 &&
        bytes[9] == 0x45 &&
        bytes[10] == 0x42 &&
        bytes[11] == 0x50) {
      return 'image/webp';
    }
    final normalizedReported = reportedMime?.trim().toLowerCase();
    if (normalizedReported == 'image/png' ||
        normalizedReported == 'image/jpeg' ||
        normalizedReported == 'image/webp') {
      return normalizedReported!;
    }
    final lower = path.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }

  Future<void> _toggleFlash() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;
    final nextMode = switch (_flashMode) {
      FlashMode.off => FlashMode.auto,
      FlashMode.auto => FlashMode.torch,
      _ => FlashMode.off,
    };
    try {
      await controller.setFlashMode(nextMode);
      if (mounted) {
        setState(() => _flashMode = nextMode);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text('Flash control is not supported on this camera.'),
          ),
        );
      }
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2) return;
    _selectedCameraIndex = (_selectedCameraIndex + 1) % _cameras.length;
    setState(() => _phase = _CameraPhase.initializing);
    await _startCameraAtIndex(_selectedCameraIndex);
  }

  void _retakePhoto() {
    setState(() {
      _capturedPhoto = null;
      _phase = _CameraPhase.initializing;
    });
    _startCameraAtIndex(_selectedCameraIndex);
  }

  Future<void> _continueWithPhoto() async {
    final photo = _capturedPhoto;
    if (photo == null) return;

    if (widget.returnPhotoOnly) {
      Navigator.of(context).pop(photo);
      return;
    }

    await _disposeController();
    if (!mounted) return;
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => LocationDetectionScreen(photo: photo),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A120E),
      body: SafeArea(
        child: switch (_phase) {
          _CameraPhase.initializing => _buildLoadingState(),
          _CameraPhase.livePreview => _buildLiveCamera(),
          _CameraPhase.capturedPreview => _buildCapturedPreview(),
          _CameraPhase.permissionDenied => _buildErrorState(
            icon: Icons.no_photography_outlined,
            showSettingsButton: _permanentlyDenied,
          ),
          _CameraPhase.error => _buildErrorState(
            icon: Icons.videocam_off_outlined,
            showSettingsButton: false,
          ),
        },
      ),
    );
  }

  Widget _buildLoadingState() {
    return Stack(
      children: [
        _buildTopBar(title: 'Capture Evidence', showControls: false),
        const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: Color(0xFF4CAF7D)),
              SizedBox(height: 16),
              Text(
                'Initializing EcoEra camera...',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLiveCamera() {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      return _buildLoadingState();
    }

    return Column(
      children: [
        _buildTopBar(title: 'Capture Issue Photo', showControls: true),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Center(
                    child: CameraPreview(controller),
                  ),
                  // Subtle framing guide overlay.
                  IgnorePointer(
                    child: Container(
                      margin: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.28),
                          width: 1.2,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    right: 16,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.58),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          'Frame the environmental problem clearly',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 22),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 48),
              Semantics(
                button: true,
                label: 'Capture photograph',
                child: GestureDetector(
                  onTap: _isCapturing ? null : _capturePhoto,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 140),
                    width: 78,
                    height: 78,
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3.5),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isCapturing
                            ? const Color(0xFF4CAF7D)
                            : Colors.white,
                      ),
                      child: _isCapturing
                          ? const Padding(
                              padding: EdgeInsets.all(18),
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(
                              Icons.camera_alt_rounded,
                              color: Color(0xFF144D33),
                              size: 30,
                            ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 48,
                child: _cameras.length > 1
                    ? IconButton(
                        tooltip: 'Switch camera',
                        onPressed: _switchCamera,
                        icon: const Icon(
                          Icons.cameraswitch_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCapturedPreview() {
    final photo = _capturedPhoto!;
    return Column(
      children: [
        _buildTopBar(title: 'Review Photograph', showControls: false),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: double.infinity,
                color: Colors.black,
                child: Image.memory(
                  photo.bytes,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
          decoration: const BoxDecoration(
            color: Color(0xFF13201A),
            borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.verified_outlined,
                    color: Color(0xFF4CAF7D),
                    size: 18,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Confirm this photo clearly shows the issue before continuing.',
                      style: TextStyle(
                        color: Color(0xFFE1EDE5),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _retakePhoto,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Color(0xFF4A6657)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Retake'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton.icon(
                      onPressed: _continueWithPhoto,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF4CAF7D),
                        foregroundColor: const Color(0xFF0A1A12),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: Text(
                        widget.returnPhotoOnly
                            ? 'Use New Photo'
                            : 'Continue to Location',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState({
    required IconData icon,
    required bool showSettingsButton,
  }) {
    return Column(
      children: [
        _buildTopBar(title: 'Camera Setup', showControls: false),
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF16231C),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFF283E32)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFFD9822B,
                          ).withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          icon,
                          size: 30,
                          color: const Color(0xFFF0A454),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _errorTitle ?? 'Camera unavailable',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _errorMessage ?? '',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFFB5C7BC),
                          fontSize: 13.5,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 20),
                      if (showSettingsButton) ...[
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () async {
                              await openAppSettings();
                            },
                            icon: const Icon(Icons.settings_outlined),
                            label: const Text('Open App Settings'),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: _initializeCameraFlow,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Color(0xFF3E5A4B)),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                          ),
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text('Retry Camera'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopBar({
    required String title,
    required bool showControls,
  }) {
    final flashIcon = switch (_flashMode) {
      FlashMode.auto => Icons.flash_auto_rounded,
      FlashMode.torch => Icons.flash_on_rounded,
      _ => Icons.flash_off_rounded,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Close camera',
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded, color: Colors.white),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Text(
                  'Step 1 of 3 · EcoEra Issue Reporting',
                  style: TextStyle(
                    color: Color(0xFFA2B9AC),
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          if (showControls)
            IconButton(
              tooltip: 'Toggle flash',
              onPressed: _toggleFlash,
              icon: Icon(flashIcon, color: Colors.white),
            ),
        ],
      ),
    );
  }
}
