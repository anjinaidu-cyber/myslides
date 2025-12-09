import 'package:flutter/material.dart';
import '../models/presentation_model.dart';
import '../utils/constants.dart';

class TemplateSelector extends StatelessWidget {
  final bool isDefaultTemplate;
  final String selectedTemplate;
  final ValueChanged<String> onTemplateChanged;

  const TemplateSelector({
    super.key,
    required this.isDefaultTemplate,
    required this.selectedTemplate,
    required this.onTemplateChanged,
  });

  @override
  Widget build(BuildContext context) {
    final templates = isDefaultTemplate
        ? PresentationTemplates.categories
            .firstWhere((cat) => cat.name == 'Default Templates')
            .templates
        : PresentationTemplates.categories
            .firstWhere((cat) => cat.name == 'Editable Templates')
            .templates;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Template',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppConstants.paddingSmall),
        Container(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: templates.length,
            itemBuilder: (context, index) {
              final template = templates[index];
              final isSelected = template == selectedTemplate;
              
              return Container(
                width: 100,
                margin: const EdgeInsets.only(right: AppConstants.paddingSmall),
                child: GestureDetector(
                  onTap: () => onTemplateChanged(template),
                  child: Card(
                    elevation: isSelected ? 4 : 1,
                    color: isSelected
                        ? Theme.of(context).colorScheme.primaryContainer
                        : null,
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.paddingSmall),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.article_outlined,
                            size: 32,
                            color: isSelected
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: AppConstants.paddingSmall),
                          Text(
                            _formatTemplateName(template),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: isSelected ? FontWeight.w600 : null,
                              color: isSelected
                                  ? Theme.of(context).colorScheme.primary
                                  : null,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: AppConstants.paddingSmall),
        Text(
          'Selected: ${_formatTemplateName(selectedTemplate)}',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  String _formatTemplateName(String template) {
    // Convert template names to more readable format
    return template
        .replaceAll('-', ' ')
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word.isNotEmpty 
            ? word[0].toUpperCase() + word.substring(1).toLowerCase()
            : word)
        .join(' ');
  }
}
