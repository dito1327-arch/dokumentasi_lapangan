import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/foto_dokumentasi.dart';
import '../providers/dokumentasi_provider.dart';

class KameraPreviewScreen extends StatefulWidget {
  const KameraPreviewScreen({super.key});

  @override
  State<KameraPreviewScreen> createState() => _KameraPreviewScreenState();
}

class _KameraPreviewScreenState extends State<KameraPreviewScreen> {
  CameraController? _controller;
  bool _siap = false;
  String? _pesanError;

  @override
  void initState() {
    super.initState();
    _siapkanKamera();
  }

  Future<void> _siapkanKamera() async {
    try {
      final daftarKamera = await availableCameras();
      if (daftarKamera.isEmpty) {
        setState(() => _pesanError = 'Tidak ada kamera yang terdeteksi.');
        return;
      }
      final kameraBelakang = daftarKamera.firstWhere(
        (k) => k.lensDirection == CameraLensDirection.back,
        orElse: () => daftarKamera.first,
      );
      _controller = CameraController(
        kameraBelakang,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await _controller!.initialize();
      if (mounted) setState(() => _siap = true);
    } catch (e) {
      if (mounted) {
        setState(() => _pesanError = 'Gagal membuka kamera: $e');
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _ambilFoto() async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    try {
      final XFile hasil = await _controller!.takePicture();
      if (!mounted) return;
      context
          .read<DokumentasiProvider>()
          .tambahFoto(FotoDokumentasi.dariPath(hasil.path));
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengambil foto: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Pratinjau Kamera'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: _pesanError != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _pesanError!,
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : !_siap || _controller == null
              ? const Center(child: CircularProgressIndicator())
              : Stack(
                  fit: StackFit.expand,
                  children: [
                    CameraPreview(_controller!),
                    Positioned(
                      bottom: 32,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: FloatingActionButton(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.deepPurple,
                          onPressed: _ambilFoto,
                          child: const Icon(Icons.camera_alt, size: 32),
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }
}