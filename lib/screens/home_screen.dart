import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/presentation_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/constants.dart';
import '../utils/validators.dart';
import '../widgets/template_selector.dart';
import '../widgets/advanced_options.dart';
import '../widgets/debug_auth_info.dart';
import 'presentation_result_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _topicController = TextEditingController();
  final _extraInfoController = TextEditingController();
  final _slideCountController = TextEditingController(text: '10');
  
  String _selectedTemplate = 'bullet-point1';
  String _selectedLanguage = 'en';
  String _selectedModel = 'gpt-4';
  String _selectedAudience = 'general audience';
  bool _isDefaultTemplate = true;
  bool _aiImages = false;
  bool _imageForEachSlide = true;
  bool _googleImage = false;
  bool _googleText = false;

  @override
  void dispose() {
    _topicController.dispose();
    _extraInfoController.dispose();
    _slideCountController.dispose();
    super.dispose();
  }

  Future<void> _generatePresentation() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final presentationProvider = Provider.of<PresentationProvider>(context, listen: false);
    
    // Debug authentication state
    print('DEBUG: Auth Provider User: ${authProvider.user}');
    print('DEBUG: Auth Provider isLoggedIn: ${authProvider.isLoggedIn}');
    print('DEBUG: User email: ${authProvider.user?.email}');
    
    if (authProvider.user == null || authProvider.user!.email.isEmpty) {
      print('DEBUG: Authentication check failed - user is null or email is empty');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please login to generate presentations'),
          backgroundColor: AppConstants.errorColor,
        ),
      );
      return;
    }
    
    print('DEBUG: Authentication check passed, proceeding with generation');

    final success = await presentationProvider.generatePresentation(
      topic: _topicController.text.trim(),
      email: authProvider.user!.email,
      extraInfoSource: _extraInfoController.text.trim().isEmpty 
          ? null 
          : _extraInfoController.text.trim(),
      template: _selectedTemplate,
      language: _selectedLanguage,
      slideCount: int.parse(_slideCountController.text),
      aiImages: _aiImages,
      imageForEachSlide: _imageForEachSlide,
      googleImage: _googleImage,
      googleText: _googleText,
      model: _selectedModel,
      presentationFor: _selectedAudience,
    );

    if (success && mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => const PresentationResultScreen(),
        ),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(presentationProvider.errorMessage ?? 'Failed to generate presentation'),
          backgroundColor: AppConstants.errorColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          // Theme Toggle
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return IconButton(
                icon: Icon(
                  themeProvider.isDarkMode
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                ),
                onPressed: () => themeProvider.toggleTheme(),
              );
            },
          ),
          // Logout Button
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return PopupMenuButton(
                icon: const Icon(Icons.account_circle_outlined),
                itemBuilder: (context) => <PopupMenuEntry>[
                  PopupMenuItem(
                    child: ListTile(
                      leading: const Icon(Icons.email_outlined),
                      title: Text(authProvider.user?.email ?? 'User'),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  const PopupMenuDivider(),
                  PopupMenuItem(
                    onTap: () async {
                      await authProvider.signOut();
                      if (mounted) {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      }
                    },
                    child: const ListTile(
                      leading: Icon(Icons.logout_outlined),
                      title: Text('Logout'),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Welcome Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
                  child: Column(
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        size: 48,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      Text(
                        'Create Amazing Presentations',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppConstants.paddingSmall),
                      Text(
                        'Enter a topic and let AI generate a professional presentation for you',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingLarge),

              // Topic Input
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Topic',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      TextFormField(
                        controller: _topicController,
                        validator: Validators.validateTopic,
                        decoration: const InputDecoration(
                          hintText: 'Enter your presentation topic...',
                          prefixIcon: Icon(Icons.topic_outlined),
                        ),
                        maxLines: 2,
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      TextFormField(
                        controller: _extraInfoController,
                        decoration: const InputDecoration(
                          hintText: 'Additional context or focus areas (optional)',
                          prefixIcon: Icon(Icons.info_outlined),
                        ),
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingMedium),

              // Template Selection
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Template Type',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      Row(
                        children: [
                          Expanded(
                            child: RadioListTile<bool>(
                              title: const Text('Default Template'),
                              subtitle: const Text('Ready-to-use templates'),
                              value: true,
                              groupValue: _isDefaultTemplate,
                              onChanged: (value) {
                                setState(() {
                                  _isDefaultTemplate = value!;
                                  _selectedTemplate = 'bullet-point1';
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: RadioListTile<bool>(
                              title: const Text('Editable Template'),
                              subtitle: const Text('Customizable templates'),
                              value: false,
                              groupValue: _isDefaultTemplate,
                              onChanged: (value) {
                                setState(() {
                                  _isDefaultTemplate = value!;
                                  _selectedTemplate = 'ed-bullet-point1';
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      TemplateSelector(
                        isDefaultTemplate: _isDefaultTemplate,
                        selectedTemplate: _selectedTemplate,
                        onTemplateChanged: (template) {
                          setState(() {
                            _selectedTemplate = template;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingMedium),

              // Basic Options
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Basic Options',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      
                      // Slide Count
                      TextFormField(
                        controller: _slideCountController,
                        keyboardType: TextInputType.number,
                        validator: Validators.validateSlideCount,
                        decoration: const InputDecoration(
                          labelText: 'Number of Slides (1-50)',
                          prefixIcon: Icon(Icons.slideshow_outlined),
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      
                      // Language Selection
                      DropdownButtonFormField<String>(
                        value: _selectedLanguage,
                        decoration: const InputDecoration(
                          labelText: 'Language',
                          prefixIcon: Icon(Icons.language_outlined),
                        ),
                        items: AppConstants.supportedLanguages
                            .map((lang) => DropdownMenuItem(
                                  value: lang['code'],
                                  child: Text(lang['name']!),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedLanguage = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingMedium),

              // Advanced Options Toggle
              Card(
                child: ExpansionTile(
                  title: const Text('Advanced Options'),
                  leading: const Icon(Icons.tune_outlined),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(AppConstants.paddingMedium),
                      child: AdvancedOptions(
                        selectedModel: _selectedModel,
                        selectedAudience: _selectedAudience,
                        aiImages: _aiImages,
                        imageForEachSlide: _imageForEachSlide,
                        googleImage: _googleImage,
                        googleText: _googleText,
                        onModelChanged: (model) {
                          setState(() {
                            _selectedModel = model;
                          });
                        },
                        onAudienceChanged: (audience) {
                          setState(() {
                            _selectedAudience = audience;
                          });
                        },
                        onAiImagesChanged: (value) {
                          setState(() {
                            _aiImages = value;
                          });
                        },
                        onImageForEachSlideChanged: (value) {
                          setState(() {
                            _imageForEachSlide = value;
                          });
                        },
                        onGoogleImageChanged: (value) {
                          setState(() {
                            _googleImage = value;
                          });
                        },
                        onGoogleTextChanged: (value) {
                          setState(() {
                            _googleText = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.paddingLarge),

              // Generate Button
              Consumer2<AuthProvider, PresentationProvider>(
                builder: (context, authProvider, presentationProvider, child) {
                  final isLoggedIn = authProvider.isLoggedIn && authProvider.user != null;
                  final canGenerate = isLoggedIn && !presentationProvider.isGenerating;
                  
                  return Column(
                    children: [
                      if (!isLoggedIn)
                        Container(
                          padding: const EdgeInsets.all(AppConstants.paddingMedium),
                          margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
                          decoration: BoxDecoration(
                            color: AppConstants.warningColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
                            border: Border.all(color: AppConstants.warningColor.withOpacity(0.3)),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.warning_outlined, color: AppConstants.warningColor),
                              const SizedBox(width: AppConstants.paddingSmall),
                              Expanded(
                                child: Text(
                                  'Authentication issue detected. Please try logging out and back in.',
                                  style: TextStyle(color: AppConstants.warningColor),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ElevatedButton.icon(
                        onPressed: canGenerate ? _generatePresentation : null,
                        icon: presentationProvider.isGenerating
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.auto_awesome),
                        label: Text(
                          presentationProvider.isGenerating
                              ? 'Generating...'
                              : isLoggedIn 
                                  ? 'Generate Presentation'
                                  : 'Please Login First',
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppConstants.paddingLarge,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: AppConstants.paddingLarge),

              // Debug Authentication Info (remove in production)
              const DebugAuthInfo(),
            ],
          ),
        ),
      ),
    );
  }
}
