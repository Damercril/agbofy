import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../constants/onboarding/app_constants.dart';
import '../models/onboarding_data.dart';
import '../../theme/onboarding/app_theme.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';
import '../../widgets/onboarding/custom_text_field.dart';
import '../widgets/onboarding_step_indicator.dart';
import '../widgets/screen_header.dart';

class ProductCreationScreen extends StatefulWidget {
  const ProductCreationScreen({Key? key}) : super(key: key);

  @override
  State<ProductCreationScreen> createState() => _ProductCreationScreenState();
}

class _ProductCreationScreenState extends State<ProductCreationScreen> with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _stockController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  List<String> _categories = [];
  List<File> _productImages = [];
  List<String> _productImagePaths = [];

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
    
    _stockController.text = '1'; // Valeur par défaut
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _productImages.add(File(image.path));
        _productImagePaths.add(image.path);
      });
    }
  }

  void _removeImage(int index) {
    setState(() {
      _productImages.removeAt(index);
      _productImagePaths.removeAt(index);
    });
  }

  void _addCategory() {
    if (_categoryController.text.isNotEmpty) {
      setState(() {
        _categories.add(_categoryController.text);
        _categoryController.clear();
      });
    }
  }

  void _removeCategory(int index) {
    setState(() {
      _categories.removeAt(index);
    });
  }

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer le nom du produit';
    }
    return null;
  }

  String? _validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer une description pour le produit';
    }
    return null;
  }

  String? _validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer le prix du produit';
    }
    try {
      final price = double.parse(value);
      if (price <= 0) {
        return 'Le prix doit être supérieur à 0';
      }
    } catch (e) {
      return 'Veuillez entrer un prix valide';
    }
    return null;
  }

  String? _validateStock(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer la quantité en stock';
    }
    try {
      final stock = int.parse(value);
      if (stock < 0) {
        return 'La quantité ne peut pas être négative';
      }
    } catch (e) {
      return 'Veuillez entrer une quantité valide';
    }
    return null;
  }

  Future<void> _saveProductAndContinue() async {
    if (_formKey.currentState!.validate()) {
      if (_productImages.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Veuillez ajouter au moins une image du produit'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
        return;
      }

      if (_categories.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Veuillez ajouter au moins une catégorie'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
        return;
      }

      setState(() {
        _isLoading = true;
      });

      // Créer l'objet Product
      final product = Product(
        name: _nameController.text,
        description: _descriptionController.text,
        price: double.parse(_priceController.text),
        imageUrls: _productImagePaths,
        stock: int.parse(_stockController.text),
        categories: _categories,
      );

      // Simulation de sauvegarde du produit
      print('Produit sauvegardé: ${_nameController.text}');

      setState(() {
        _isLoading = false;
      });

      // Naviguer vers l'écran d'aperçu de l'application
      if (mounted) {
        Navigator.pushNamed(context, AppConstants.appOverviewRoute);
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
              const OnboardingStepIndicator(currentStep: 5, totalSteps: 7),
              const SizedBox(height: 24),
              const ScreenHeader(
                title: 'Créer un produit',
                description: 'Ajoutez votre premier produit à votre catalogue',
              ),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        const Text(
                          'Images du produit',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.textPrimaryColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 120,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _productImages.length + 1,
                            itemBuilder: (context, index) {
                              if (index == _productImages.length) {
                                return GestureDetector(
                                  onTap: _pickImage,
                                  child: Container(
                                    width: 100,
                                    height: 100,
                                    margin: const EdgeInsets.only(right: 8),
                                    decoration: BoxDecoration(
                                      color: AppTheme.primaryColor.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: AppTheme.primaryColor.withOpacity(0.3),
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.add_a_photo,
                                      color: AppTheme.primaryColor,
                                    ),
                                  ),
                                );
                              }
                              return Stack(
                                children: [
                                  Container(
                                    width: 100,
                                    height: 100,
                                    margin: const EdgeInsets.only(right: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        image: FileImage(_productImages[index]),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 0,
                                    right: 8,
                                    child: GestureDetector(
                                      onTap: () => _removeImage(index),
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.close,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          label: 'Nom du produit',
                          hintText: 'Ex: T-shirt en coton',
                          controller: _nameController,
                          validator: _validateName,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          label: 'Description',
                          hintText: 'Décrivez votre produit en détail',
                          controller: _descriptionController,
                          maxLines: 3,
                          validator: _validateDescription,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: CustomTextField(
                                label: 'Prix (FCFA)',
                                hintText: 'Ex: 5000',
                                controller: _priceController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                validator: _validatePrice,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: CustomTextField(
                                label: 'Quantité en stock',
                                hintText: 'Ex: 10',
                                controller: _stockController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                validator: _validateStock,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: CustomTextField(
                                label: 'Catégorie',
                                hintText: 'Ex: Vêtements',
                                controller: _categoryController,
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: _addCategory,
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.all(16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Icon(Icons.add),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: List.generate(
                            _categories.length,
                            (index) => Chip(
                              label: Text(_categories[index]),
                              deleteIcon: const Icon(Icons.close, size: 16),
                              onDeleted: () => _removeCategory(index),
                              backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                              labelStyle: const TextStyle(color: AppTheme.primaryColor),
                              deleteIconColor: AppTheme.primaryColor,
                            ),
                          ),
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
                text: 'Enregistrer et continuer',
                onPressed: _saveProductAndContinue,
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
