import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../constants/onboarding/app_constants.dart';
import '../../theme/onboarding/app_theme.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';
import '../../widgets/onboarding/custom_text_field.dart';
import '../widgets/onboarding_step_indicator.dart';
import '../widgets/screen_header.dart';

class ShopInfoScreen extends StatefulWidget {
  const ShopInfoScreen({Key? key}) : super(key: key);

  @override
  State<ShopInfoScreen> createState() => _ShopInfoScreenState();
}

class _ShopInfoScreenState extends State<ShopInfoScreen> with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  File? _logoFile;
  String? _logoPath;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _logoFile = File(image.path);
        _logoPath = image.path;
      });
    }
  }

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer le nom de votre boutique';
    }
    return null;
  }

  String? _validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer une description pour votre boutique';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value != null && value.isNotEmpty) {
      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      if (!emailRegex.hasMatch(value)) {
        return 'Veuillez entrer une adresse email valide';
      }
    }
    return null;
  }

  Future<void> _saveShopInfoAndContinue() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulation de sauvegarde des informations de la boutique
      print('Boutique sauvegardée: ${_nameController.text}');

      setState(() {
        _isLoading = false;
      });

      // Naviguer vers l'écran de création de produit
      if (mounted) {
        Navigator.pushNamed(context, AppConstants.productCreationRoute);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const OnboardingStepIndicator(currentStep: 4, totalSteps: 7),
              const SizedBox(height: 24),
              const ScreenHeader(
                title: 'Informations de la boutique',
                description: 'Entrez les informations de votre boutique pour la présenter à vos clients',
              ),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 16),
                        GestureDetector(
                          onTap: _pickImage,
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor.withOpacity(0.1),
                              shape: BoxShape.circle,
                              image: _logoFile != null
                                  ? DecorationImage(
                                      image: FileImage(_logoFile!),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                            child: _logoFile == null
                                ? const Icon(
                                    Icons.add_a_photo,
                                    size: 40,
                                    color: AppTheme.primaryColor,
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Logo de la boutique',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.textSecondaryColor,
                          ),
                        ),
                        const SizedBox(height: 24),
                        CustomTextField(
                          label: 'Nom de la boutique',
                          hintText: 'Ex: Ma Boutique Agbofy',
                          controller: _nameController,
                          validator: _validateName,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          label: 'Description',
                          hintText: 'Décrivez votre boutique en quelques mots',
                          controller: _descriptionController,
                          maxLines: 3,
                          validator: _validateDescription,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          label: 'Adresse (optionnel)',
                          hintText: 'Ex: 123 Rue du Commerce, Ville',
                          controller: _addressController,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          label: 'Email de contact (optionnel)',
                          hintText: 'Ex: contact@maboutique.com',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: _validateEmail,
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
          ),
        ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(24.0, 16.0, 24.0, 24.0),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: GradientButton(
                text: 'Continuer',
                onPressed: _saveShopInfoAndContinue,
                isLoading: _isLoading,
                gradient: AppGradients.primaryGradient,
                borderRadius: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
