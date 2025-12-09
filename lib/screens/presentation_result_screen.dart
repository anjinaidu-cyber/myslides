import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../providers/presentation_provider.dart';
import '../services/download_service.dart';
import '../utils/constants.dart';

class PresentationResultScreen extends StatefulWidget {
  const PresentationResultScreen({super.key});

  @override
  State<PresentationResultScreen> createState() => _PresentationResultScreenState();
}

class _PresentationResultScreenState extends State<PresentationResultScreen> {
  bool _isDownloading = false;
  String? _downloadError;

  Future<void> _downloadPresentation() async {
    final presentationProvider = Provider.of<PresentationProvider>(context, listen: false);
    final response = presentationProvider.lastResponse;
    
    if (response?.data?.url == null) {
      _showError('No presentation URL available');
      return;
    }

    setState(() {
      _isDownloading = true;
      _downloadError = null;
    });

    try {
      final fileName = 'presentation_${DateTime.now().millisecondsSinceEpoch}.pptx';
      final filePath = await DownloadService.downloadFile(
        url: response!.data!.url,
        fileName: fileName,
      );

      if (filePath != null) {
        presentationProvider.setDownloadedFilePath(filePath);
        _showSuccess('Presentation downloaded successfully!\nSaved to: $filePath');
      } else {
        _showError('Failed to download presentation');
      }
    } catch (e) {
      _showError('Download failed: ${e.toString()}');
    } finally {
      setState(() {
        _isDownloading = false;
      });
    }
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppConstants.successColor,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  void _showError(String message) {
    setState(() {
      _downloadError = message;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppConstants.errorColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Presentation'),
        actions: [
          Consumer<PresentationProvider>(
            builder: (context, provider, child) {
              return IconButton(
                onPressed: _isDownloading ? null : _downloadPresentation,
                icon: _isDownloading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.download_outlined),
                tooltip: 'Download Presentation',
              );
            },
          ),
        ],
      ),
      body: Consumer<PresentationProvider>(
        builder: (context, presentationProvider, child) {
          final response = presentationProvider.lastResponse;
          
          if (response == null) {
            return const Center(
              child: Text('No presentation data available'),
            );
          }

          if (!response.success) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),
                  Text(
                    'Generation Failed',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: AppConstants.paddingSmall),
                  Text(
                    response.message,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppConstants.paddingLarge),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Go Back'),
                  ),
                ],
              ),
            );
          }

          final presentationUrl = response.data?.url;
          if (presentationUrl == null) {
            return const Center(
              child: Text('No presentation URL available'),
            );
          }

          return Column(
            children: [
              // Success Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                color: AppConstants.successColor.withOpacity(0.1),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outlined,
                      color: AppConstants.successColor,
                    ),
                    const SizedBox(width: AppConstants.paddingSmall),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Presentation Generated Successfully!',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppConstants.successColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'You can preview and download your presentation below',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Download Status
              if (_downloadError != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  color: AppConstants.errorColor.withOpacity(0.1),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: AppConstants.errorColor,
                      ),
                      const SizedBox(width: AppConstants.paddingSmall),
                      Expanded(
                        child: Text(
                          _downloadError!,
                          style: TextStyle(color: AppConstants.errorColor),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _downloadError = null;
                          });
                        },
                        icon: const Icon(Icons.close),
                        color: AppConstants.errorColor,
                      ),
                    ],
                  ),
                ),

              if (presentationProvider.downloadedFilePath != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  color: AppConstants.successColor.withOpacity(0.1),
                  child: Row(
                    children: [
                      Icon(
                        Icons.download_done_outlined,
                        color: AppConstants.successColor,
                      ),
                      const SizedBox(width: AppConstants.paddingSmall),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Downloaded Successfully!',
                              style: TextStyle(
                                color: AppConstants.successColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Saved to: ${presentationProvider.downloadedFilePath}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              // PDF Viewer
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(AppConstants.paddingMedium),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                    ),
                    borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                    child: SfPdfViewer.network(
                      presentationUrl,
                      enableDoubleTapZooming: true,
                      enableTextSelection: true,
                      onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
                        _showError('Failed to load PDF: ${details.error}');
                      },
                    ),
                  ),
                ),
              ),

              // Action Buttons
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back_outlined),
                        label: const Text('Create Another'),
                      ),
                    ),
                    const SizedBox(width: AppConstants.paddingMedium),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _isDownloading ? null : _downloadPresentation,
                        icon: _isDownloading
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.download_outlined),
                        label: Text(_isDownloading ? 'Downloading...' : 'Download'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
