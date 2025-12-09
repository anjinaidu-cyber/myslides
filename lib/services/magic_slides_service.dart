import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/presentation_model.dart';

class MagicSlidesService {
  static const String baseUrl = 'https://api.magicslides.app/public/api';
  static const String endpoint = '/ppt_from_topic';
  
  // TODO: CRITICAL - Replace with your actual access ID from MagicSlides
  // Contact your instructor to get the real access ID for this assignment
  // The current placeholder will cause 500 errors from the API
  static const String accessId = 'your-access-id';

  Future<PresentationResponse> generatePresentation({
    required PresentationRequest request,
  }) async {
    try {
      final url = Uri.parse('$baseUrl$endpoint');
      final requestBody = request.toJson();
      
      print('DEBUG: Making API request to: $url');
      print('DEBUG: Request body: ${jsonEncode(requestBody)}');
      print('DEBUG: Access ID being used: ${requestBody['accessId']}');
      
      // Check if using placeholder access ID
      if (accessId == 'your-access-id' || accessId == 'test-access-id-replace-with-real-one') {
        print('DEBUG: Using placeholder access ID - returning mock response for testing');
        
        // Return a mock response for testing purposes
        return PresentationResponse(
          success: true,
          data: PresentationData(
            url: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf'
          ),
          message: 'Mock presentation generated successfully (using placeholder access ID)',
        );
      }
      
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      print('DEBUG: API Response status: ${response.statusCode}');
      print('DEBUG: API Response body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return PresentationResponse.fromJson(responseData);
      } else {
        // Handle error response
        String errorMessage = 'Failed to generate presentation';
        try {
          final Map<String, dynamic> errorData = jsonDecode(response.body);
          errorMessage = errorData['message'] ?? errorMessage;
          
          // Provide helpful message for invalid access ID
          if (response.statusCode == 500 || response.statusCode == 401 || response.statusCode == 403) {
            errorMessage += '\n\nThis might be due to an invalid access ID. Please contact your instructor for the correct MagicSlides access ID.';
          }
        } catch (e) {
          errorMessage = 'HTTP ${response.statusCode}: ${response.reasonPhrase}';
        }
        
        return PresentationResponse(
          success: false,
          message: errorMessage,
        );
      }
    } catch (e) {
      print('DEBUG: API Error: $e');
      return PresentationResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  // Create a presentation request with the provided access ID
  PresentationRequest createRequest({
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
  }) {
    return PresentationRequest(
      topic: topic,
      extraInfoSource: extraInfoSource,
      email: email,
      accessId: accessId,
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
  }
}
