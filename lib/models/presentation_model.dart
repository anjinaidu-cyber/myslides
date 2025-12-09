class PresentationRequest {
  final String topic;
  final String? extraInfoSource;
  final String email;
  final String accessId;
  final String template;
  final String language;
  final int slideCount;
  final bool aiImages;
  final bool imageForEachSlide;
  final bool googleImage;
  final bool googleText;
  final String model;
  final String? presentationFor;
  final WatermarkConfig? watermark;

  PresentationRequest({
    required this.topic,
    this.extraInfoSource,
    required this.email,
    required this.accessId,
    this.template = 'bullet-point1',
    this.language = 'en',
    this.slideCount = 10,
    this.aiImages = false,
    this.imageForEachSlide = true,
    this.googleImage = false,
    this.googleText = false,
    this.model = 'gpt-4',
    this.presentationFor,
    this.watermark,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'topic': topic,
      'email': email,
      'accessId': accessId,
      'template': template,
      'language': language,
      'slideCount': slideCount,
      'aiImages': aiImages,
      'imageForEachSlide': imageForEachSlide,
      'googleImage': googleImage,
      'googleText': googleText,
      'model': model,
    };

    if (extraInfoSource != null) {
      json['extraInfoSource'] = extraInfoSource;
    }

    if (presentationFor != null) {
      json['presentationFor'] = presentationFor;
    }

    if (watermark != null) {
      json['watermark'] = watermark!.toJson();
    }

    return json;
  }
}

class WatermarkConfig {
  final String width;
  final String height;
  final String brandURL;
  final String position;

  WatermarkConfig({
    required this.width,
    required this.height,
    required this.brandURL,
    required this.position,
  });

  Map<String, dynamic> toJson() {
    return {
      'width': width,
      'height': height,
      'brandURL': brandURL,
      'position': position,
    };
  }
}

class PresentationResponse {
  final bool success;
  final PresentationData? data;
  final String message;

  PresentationResponse({
    required this.success,
    this.data,
    required this.message,
  });

  factory PresentationResponse.fromJson(Map<String, dynamic> json) {
    return PresentationResponse(
      success: json['success'] as bool,
      data: json['data'] != null 
          ? PresentationData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      message: json['message'] as String,
    );
  }
}

class PresentationData {
  final String url;

  PresentationData({required this.url});

  factory PresentationData.fromJson(Map<String, dynamic> json) {
    return PresentationData(
      url: json['url'] as String,
    );
  }
}

// Template categories for UI
class TemplateCategory {
  final String name;
  final List<String> templates;

  TemplateCategory({
    required this.name,
    required this.templates,
  });
}

// Predefined templates
class PresentationTemplates {
  static final List<TemplateCategory> categories = [
    TemplateCategory(
      name: 'Default Templates',
      templates: [
        'bullet-point1',
        'bullet-point2',
        'bullet-point4',
        'bullet-point5',
        'bullet-point6',
        'bullet-point7',
        'bullet-point8',
        'bullet-point9',
        'bullet-point10',
        'custom2',
        'custom3',
        'custom4',
        'custom5',
        'custom6',
        'custom7',
        'custom8',
        'custom9',
        'verticalBulletPoint1',
        'verticalCustom1',
      ],
    ),
    TemplateCategory(
      name: 'Editable Templates',
      templates: [
        'ed-bullet-point1',
        'ed-bullet-point2',
        'ed-bullet-point4',
        'ed-bullet-point5',
        'ed-bullet-point6',
        'ed-bullet-point7',
        'ed-bullet-point9',
        'custom gold 1',
        'custom Dark 1',
        'custom sync 1',
        'custom sync 2',
        'custom sync 3',
        'custom sync 4',
        'custom sync 5',
        'custom sync 6',
        'custom-ed-7',
        'custom-ed-8',
        'custom-ed-9',
        'custom-ed-10',
        'custom-ed-11',
        'custom-ed-12',
        'pitchdeckorignal',
        'pitch-deck-2',
        'pitch-deck-3',
      ],
    ),
  ];

  static List<String> getAllTemplates() {
    return categories
        .expand((category) => category.templates)
        .toList();
  }
}
