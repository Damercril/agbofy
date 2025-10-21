import 'package:flutter/material.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';

import '../../constants/onboarding/app_constants.dart';
class ProductImageQuestionScreen extends StatefulWidget {
  final String businessType;
  
  const ProductImageQuestionScreen({
    Key? key, 
    required this.businessType,
  }) : super(key: key);

  @override
  State<ProductImageQuestionScreen> createState() => _ProductImageQuestionScreenState();
}

class _ProductImageQuestionScreenState extends State<ProductImageQuestionScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  String? _hasImage;
  bool _isLoading = false;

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
    super.dispose();
  }

  String get _itemType {
    if (widget.businessType == 'Services') return 'service';
    if (widget.businessType == 'Produits et Services') return 'produit ou service';
    return 'produit';
  }

  Future<void> _saveAndContinue() async {
    if (_hasImage != null) {
      setState(() {
        _isLoading = true;
      });

      // Simulation de sauvegarde
      print('A une image: $_hasImage');

      await Future.delayed(const Duration(seconds: 1));

      setState(() {
        _isLoading = false;
      });

      // Naviguer selon le choix
      if (mounted) {
        if (_hasImage == 'Oui') {
          // Aller vers l'écran d'upload de la photo
          Navigator.pushNamed(
            context, 
            AppConstants.productImageUploadRoute,
            arguments: {
              'businessType': widget.businessType,
              'hasImage': _hasImage,
            },
          );
        } else {
          // Continuer sans photo vers le nom du produit
          Navigator.pushNamed(context, AppConstants.productNameRoute);
        }
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez sélectionner une option'),
          backgroundColor: Colors.red,
        ),
      );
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
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.text),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(height: 12),
                
                // Icône principale
                Center(
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: AppGradients.primaryGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.image,
                      size: 30,
                      color: Colors.white,
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                Text(
                  'Avez-vous une photo ?',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Avez-vous une photo de votre $_itemType ?',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textLight,
                    height: 1.5,
                  ),
                ),
                
                const SizedBox(height: 28),
                
                // Option Oui
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _hasImage = 'Oui';
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: _hasImage == 'Oui' 
                          ? AppColors.primary.withOpacity(0.1)
                          : AppColors.beige.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _hasImage == 'Oui' ? AppColors.primary : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: _hasImage == 'Oui' 
                                ? AppColors.primary 
                                : AppColors.textLight.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.check_circle,
                            color: _hasImage == 'Oui' ? Colors.white : AppColors.text,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Oui, j\'ai une photo',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: _hasImage == 'Oui' ? AppColors.primary : AppColors.text,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Je pourrai l\'ajouter plus tard',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_hasImage == 'Oui')
                          const Icon(
                            Icons.radio_button_checked,
                            color: AppColors.primary,
                            size: 24,
                          )
                        else
                          Icon(
                            Icons.radio_button_unchecked,
                            color: AppColors.textLight,
                            size: 24,
                          ),
                      ],
                    ),
                  ),
                ),
                
                // Option Non
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _hasImage = 'Non';
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: _hasImage == 'Non' 
                          ? AppColors.primary.withOpacity(0.1)
                          : AppColors.beige.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _hasImage == 'Non' ? AppColors.primary : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: _hasImage == 'Non' 
                                ? AppColors.primary 
                                : AppColors.textLight.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.cancel,
                            color: _hasImage == 'Non' ? Colors.white : AppColors.text,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Non, pas encore',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: _hasImage == 'Non' ? AppColors.primary : AppColors.text,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Je continuerai sans photo',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_hasImage == 'Non')
                          const Icon(
                            Icons.radio_button_checked,
                            color: AppColors.primary,
                            size: 24,
                          )
                        else
                          Icon(
                            Icons.radio_button_unchecked,
                            color: AppColors.textLight,
                            size: 24,
                          ),
                      ],
                    ),
                  ),
                ),
                
                const Spacer(), // Pousse le contenu vers le haut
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
                text: _isLoading ? 'Sauvegarde...' : 'Continuer',
                onPressed: _isLoading ? () {} : _saveAndContinue,
                gradient: AppGradients.primaryGradient,
                borderRadius: 16,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                textStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                  height: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
