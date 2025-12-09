import 'package:flutter/foundation.dart';
import '../models/presentation_model.dart';
import '../services/magic_slides_service.dart';

class PresentationProvider with ChangeNotifier {
  final MagicSlidesService _magicSlidesService = MagicSlidesService();

  bool _isGenerating = false;
  String? _errorMessage;
  PresentationResponse? _lastResponse;
  String? _downloadedFilePath;

  bool get isGenerating => _isGenerating;
  String? get errorMessage => _errorMessage;
  PresentationResponse? get lastResponse => _lastResponse;
  String? get downloadedFilePath => _downloadedFilePath;

  Future<bool> generatePresentation({
    required String topic,
    required String email,
    String? extraInfoSource,
    String template = 'bullet-point1',
    String language = 'en',
    int slideCount = 10,
    bool aiImages = false,
    bool imageForEachSlide = true,
    bool googleImage = false,
    bool googleText = false,
    String model = 'gpt-4',
    String? presentationFor,
    WatermarkConfig? watermark,
  }) async {
    _setGenerating(true);
    _clearError();

    try {
      final request = _magicSlidesService.createRequest(
        topic: topic,
        email: email,
        extraInfoSource: extraInfoSource,
        template: template,
        language: language,
        slideCount: slideCount,
        aiImages: aiImages,
        imageForEachSlide: imageForEachSlide,
        googleImage: googleImage,
        googleText: googleText,
        model: model,
        presentationFor: presentationFor,
        watermark: watermark,
      );

      final response = await _magicSlidesService.generatePresentation(
        request: request,
      );

      _lastResponse = response;
      _setGenerating(false);

      if (response.success) {
        return true;
      } else {
        _setError(response.message);
        return false;
      }
    } catch (e) {
      _setError(e.toString());
      _setGenerating(false);
      return false;
    }
  }

  void setDownloadedFilePath(String? path) {
    _downloadedFilePath = path;
    notifyListeners();
  }

  void _setGenerating(bool generating) {
    _isGenerating = generating;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }

  void reset() {
    _lastResponse = null;
    _downloadedFilePath = null;
    _errorMessage = null;
    notifyListeners();
  }
}
