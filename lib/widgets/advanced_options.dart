import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AdvancedOptions extends StatelessWidget {
  final String selectedModel;
  final String selectedAudience;
  final bool aiImages;
  final bool imageForEachSlide;
  final bool googleImage;
  final bool googleText;
  final ValueChanged<String> onModelChanged;
  final ValueChanged<String> onAudienceChanged;
  final ValueChanged<bool> onAiImagesChanged;
  final ValueChanged<bool> onImageForEachSlideChanged;
  final ValueChanged<bool> onGoogleImageChanged;
  final ValueChanged<bool> onGoogleTextChanged;

  const AdvancedOptions({
    super.key,
    required this.selectedModel,
    required this.selectedAudience,
    required this.aiImages,
    required this.imageForEachSlide,
    required this.googleImage,
    required this.googleText,
    required this.onModelChanged,
    required this.onAudienceChanged,
    required this.onAiImagesChanged,
    required this.onImageForEachSlideChanged,
    required this.onGoogleImageChanged,
    required this.onGoogleTextChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // AI Model Selection
        DropdownButtonFormField<String>(
          value: selectedModel,
          decoration: const InputDecoration(
            labelText: 'AI Model',
            prefixIcon: Icon(Icons.psychology_outlined),
          ),
          items: AppConstants.aiModels
              .map((model) => DropdownMenuItem(
                    value: model,
                    child: Text(model.toUpperCase()),
                  ))
              .toList(),
          onChanged: (value) => onModelChanged(value!),
        ),
        const SizedBox(height: AppConstants.paddingMedium),

        // Audience Selection
        DropdownButtonFormField<String>(
          value: selectedAudience,
          decoration: const InputDecoration(
            labelText: 'Presentation For',
            prefixIcon: Icon(Icons.people_outlined),
          ),
          items: AppConstants.presentationAudiences
              .map((audience) => DropdownMenuItem(
                    value: audience,
                    child: Text(_capitalizeWords(audience)),
                  ))
              .toList(),
          onChanged: (value) => onAudienceChanged(value!),
        ),
        const SizedBox(height: AppConstants.paddingLarge),

        // Image Options
        Text(
          'Image Options',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppConstants.paddingSmall),
        
        SwitchListTile(
          title: const Text('AI Generated Images'),
          subtitle: const Text('Use AI to generate custom images'),
          value: aiImages,
          onChanged: onAiImagesChanged,
          contentPadding: EdgeInsets.zero,
        ),
        
        SwitchListTile(
          title: const Text('Image on Each Slide'),
          subtitle: const Text('Include images on every slide'),
          value: imageForEachSlide,
          onChanged: onImageForEachSlideChanged,
          contentPadding: EdgeInsets.zero,
        ),
        
        SwitchListTile(
          title: const Text('Google Images'),
          subtitle: const Text('Use Google Images instead of AI images'),
          value: googleImage,
          onChanged: onGoogleImageChanged,
          contentPadding: EdgeInsets.zero,
        ),
        
        SwitchListTile(
          title: const Text('Google Text Enhancement'),
          subtitle: const Text('Enhance content with Google search'),
          value: googleText,
          onChanged: onGoogleTextChanged,
          contentPadding: EdgeInsets.zero,
        ),
        
        const SizedBox(height: AppConstants.paddingMedium),
        
        // Info Card
        Container(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
          ),
          child: Row(
            children: [
              Icon(
                Icons.info_outlined,
                size: 20,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppConstants.paddingSmall),
              Expanded(
                child: Text(
                  'Advanced options allow you to customize the AI model, target audience, and image preferences for your presentation.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _capitalizeWords(String text) {
    return text.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1);
    }).join(' ');
  }
}
