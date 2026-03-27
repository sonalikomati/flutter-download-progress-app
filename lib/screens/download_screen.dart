import 'dart:async';
import 'package:flutter/material.dart';

// Enum to track the current state of the app cleanly
enum DownloadState { idle, downloading, completed }

class DownloadScreen extends StatefulWidget {
  const DownloadScreen({super.key});

  @override
  State<DownloadScreen> createState() => _DownloadScreenState();
}

class _DownloadScreenState extends State<DownloadScreen> {
  double _progress = 0.0;
  DownloadState _downloadState = DownloadState.idle;
  Timer? _timer;

  void _startDownload() {
    setState(() {
      _downloadState = DownloadState.downloading;
      _progress = 0.0;
    });

    // Simulate download with Timer
    _timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      setState(() {
        _progress += 0.01;

        if (_progress >= 1.0) {
          _progress = 1.0;
          _downloadState = DownloadState.completed;
          _timer?.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Beautiful Gradient Background
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 20, 2, 34),
              const Color.fromARGB(255, 66, 209, 245),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            // 2. Modern Elevated Card Container
            child: Card(
              elevation: 12,
              shadowColor: Colors.black45,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              color: Colors.white.withOpacity(0.95), // Slight glass effect
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header Icon
                    Icon(
                      _downloadState == DownloadState.completed
                          ? Icons.cloud_done_rounded
                          : Icons.cloud_download_rounded,
                      size: 80,
                      color: _downloadState == DownloadState.completed
                          ? Colors.green
                          : Colors.indigoAccent,
                    ),
                    const SizedBox(height: 16),

                    // Title
                    const Text(
                      'File Downloader',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // 3. Smooth Animated Switcher for different states
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      child: _buildStateContent(),
                    ),

                    const SizedBox(height: 32),

                    // 4. Stylish Download Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _downloadState == DownloadState.downloading
                            ? null // Disable button while downloading
                            : _startDownload,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigoAccent,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey.shade300,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          _downloadState == DownloadState.completed
                              ? 'Download Again'
                              : 'Start Download',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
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

  // Helper method to build UI based on current download state
  Widget _buildStateContent() {
    switch (_downloadState) {
      case DownloadState.idle:
        return const Text(
          'Ready to download the latest updates. Click the button below to start.',
          key: ValueKey('idle'),
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black54, fontSize: 14),
        );

      case DownloadState.downloading:
        return Column(
          key: const ValueKey('downloading'),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Downloading...',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  '${(_progress * 100).toInt()}%',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigoAccent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Custom attractive progress bar
            Container(
              height: 12,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: _progress,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Colors.indigoAccent,
                  ),
                ),
              ),
            ),
          ],
        );

      case DownloadState.completed:
        return Container(
          key: const ValueKey('completed'),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.green.shade200),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.check_circle_rounded, color: Colors.green),
              SizedBox(width: 8),
              Text(
                'Download Complete!',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        );
    }
  }
}
