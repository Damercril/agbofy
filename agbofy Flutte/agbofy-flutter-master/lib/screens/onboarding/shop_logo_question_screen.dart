import 'package:flutter/material.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';

import '../../constants/onboarding/app_constants.dart';
class ShopLogoQuestionScreen extends StatefulWidget {
  const ShopLogoQuestionScreen({Key? key}) : super(key: key);

  @override
  State<ShopLogoQuestionScreen> createState() => _ShopLogoQuestionScreenState();
}

class _ShopLogoQuestionScreenState extends State<ShopLogoQuestionScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  String? _hasLogo;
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

  Future<void> _saveAndContinue() async {
    if (_hasLogo != null) {
      setState(() {
        _isLoading = true;
      });

      // Simulation de sauvegarde
      print('A un logo: $_hasLogo');

      await Future.delayed(const Duration(seconds: 1));

      setState(() {
        _isLoading = false;
      });

      // Naviguer selon le choix
      if (mounted) {
        if (_hasLogo == 'Oui') {
          // Aller vers l'écran d'upload du logo
          Navigator.pushNamed(context, AppConstants.shopLogoUploadRoute);
        } else {
          // Continuer sans logo vers nom et description
          Navigator.pushNamed(context, AppConstants.shopNameDescriptionRoute);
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
                const SizedBox(height: 16),
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.text),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(height: 16),
                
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
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.store,
                      size: 30,
                      color: Colors.white,
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                const Text(
                  'Avez-vous un logo ?',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Avez-vous déjà un logo pour votre boutique ?',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textLight,
                    height: 1.4,
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Option Oui
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _hasLogo = 'Oui';
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: _hasLogo == 'Oui' 
                          ? AppColors.primary.withOpacity(0.1)
                          : AppColors.beige.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _hasLogo == 'Oui' ? AppColors.primary : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: _hasLogo == 'Oui' 
                                ? AppColors.primary 
                                : AppColors.textLight.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.check_circle,
                            color: _hasLogo == 'Oui' ? Colors.white : AppColors.text,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Oui, j\'ai un logo',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: _hasLogo == 'Oui' ? AppColors.primary : AppColors.text,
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
                        if (_hasLogo == 'Oui')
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
                      _hasLogo = 'Non';
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: _hasLogo == 'Non' 
                          ? AppColors.primary.withOpacity(0.1)
                          : AppColors.beige.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _hasLogo == 'Non' ? AppColors.primary : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: _hasLogo == 'Non' 
                                ? AppColors.primary 
                                : AppColors.textLight.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.cancel,
                            color: _hasLogo == 'Non' ? Colors.white : AppColors.text,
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
                                  color: _hasLogo == 'Non' ? AppColors.primary : AppColors.text,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Je continuerai sans logo',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_hasLogo == 'Non')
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
