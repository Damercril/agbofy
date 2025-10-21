import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../constants/onboarding/app_constants.dart';
import '../../theme/onboarding/app_theme.dart';
import '../../widgets/onboarding/custom_button.dart';
import '../widgets/onboarding_step_indicator.dart';
import '../widgets/screen_header.dart';

class ShopFinalizationScreen extends StatefulWidget {
  const ShopFinalizationScreen({Key? key}) : super(key: key);

  @override
  State<ShopFinalizationScreen> createState() => _ShopFinalizationScreenState();
}

class _ShopFinalizationScreenState extends State<ShopFinalizationScreen> {
  bool _isLoading = false;
  bool _isAgreedToTerms = false;
  final List<Map<String, dynamic>> _subscriptionPlans = [
    {
      'name': 'Plan Basique',
      'price': AppConstants.basicPlanPrice,
      'features': [
        'Accès à l\'application mobile',
        'Gestion de 50 produits maximum',
        'Support par email',
        'Statistiques basiques',
      ],
      'isSelected': true,
    },
    {
      'name': 'Plan Premium',
      'price': AppConstants.premiumPlanPrice,
      'features': [
        'Accès à l\'application mobile',
        'Produits illimités',
        'Support prioritaire 24/7',
        'Statistiques avancées',
        'Outils marketing intégrés',
        'Personnalisation avancée',
      ],
      'isSelected': false,
    },
  ];

  Future<void> _finalizeAndProceedToPayment() async {
    if (!_isAgreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez accepter les conditions générales pour continuer'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Déterminer le plan sélectionné
    final selectedPlan = _subscriptionPlans.firstWhere((plan) => plan['isSelected'] as bool);
    final planName = selectedPlan['name'] as String;
    final planPrice = selectedPlan['price'] as double;

    // Simulation de finalisation de la boutique
    print('Boutique finalisée avec le plan: $planName');

    setState(() {
      _isLoading = false;
    });

    // Naviguer vers l'écran de paiement
    if (mounted) {
      Navigator.pushNamed(context, AppConstants.paymentRoute);
    }
  }

  void _selectPlan(int index) {
    setState(() {
      for (int i = 0; i < _subscriptionPlans.length; i++) {
        _subscriptionPlans[i]['isSelected'] = i == index;
      }
    });
  }

  Widget _buildPlanCard(Map<String, dynamic> plan, int index) {
    final isSelected = plan['isSelected'] as bool;
    final features = plan['features'] as List<String>;

    return GestureDetector(
      onTap: () => _selectPlan(index),
      child: Card(
        elevation: isSelected ? 4 : 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: isSelected ? AppTheme.primaryColor : Colors.transparent,
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    plan['name'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimaryColor,
                    ),
                  ),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? AppTheme.primaryColor : AppTheme.textLightColor,
                        width: 2,
                      ),
                      color: isSelected ? AppTheme.primaryColor : Colors.transparent,
                    ),
                    child: isSelected
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: Colors.white,
                          )
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '${(plan['price'] as double).toStringAsFixed(0)} FCFA / mois',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              ...features.map((feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: AppTheme.primaryColor,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            feature,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppTheme.textSecondaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const OnboardingStepIndicator(currentStep: 7, totalSteps: 7),
              const SizedBox(height: 24),
              const ScreenHeader(
                title: 'Finalisation de la boutique',
                description: 'Choisissez votre plan d\'abonnement pour lancer votre boutique',
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      Center(
                        child: Lottie.asset(
                          'assets/animations/success_animation.json',
                          width: 150,
                          height: 150,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Félicitations !',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Votre boutique est presque prête. Choisissez un plan d\'abonnement pour commencer à vendre.',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppTheme.textSecondaryColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      ..._subscriptionPlans.asMap().entries.map(
                            (entry) => Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: _buildPlanCard(entry.value, entry.key),
                            ),
                          ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Checkbox(
                            value: _isAgreedToTerms,
                            onChanged: (value) {
                              setState(() {
                                _isAgreedToTerms = value ?? false;
                              });
                            },
                            activeColor: AppTheme.primaryColor,
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _isAgreedToTerms = !_isAgreedToTerms;
                                });
                              },
                              child: const Text(
                                'J\'accepte les conditions générales d\'utilisation et la politique de confidentialité',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppTheme.textSecondaryColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
              CustomButton(
                text: 'Procéder au paiement',
                onPressed: _finalizeAndProceedToPayment,
                isLoading: _isLoading,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
