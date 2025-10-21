import 'package:flutter/material.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';
import '../../core/services/onboarding_data_service.dart';

import '../../constants/onboarding/app_constants.dart';
class PaymentConfirmationScreen extends StatefulWidget {
  const PaymentConfirmationScreen({Key? key}) : super(key: key);

  @override
  State<PaymentConfirmationScreen> createState() => _PaymentConfirmationScreenState();
}

class _PaymentConfirmationScreenState extends State<PaymentConfirmationScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  
  bool _showReasons = false;
  String? _selectedReason;

  final List<String> _refusalReasons = [
    'Pas les fonds actuellement',
    'Je veux réfléchir encore',
    'Besoin de conseils avant',
    'Le prix est trop élevé',
    'Autre raison',
  ];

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
    
    // Imprimer toutes les données d'onboarding dans la console
    print('\n🎯 Arrivée sur l\'écran de confirmation de paiement');
    OnboardingDataService().printAllData();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _handlePaymentChoice(bool wantsToPay) {
    if (wantsToPay) {
      // Rediriger vers l'interface de paiement
      Navigator.pushNamed(context, AppConstants.paymentRoute);
    } else {
      setState(() {
        _showReasons = true;
        _fadeController.reset();
        _fadeController.forward();
      });
    }
  }

  void _handleReasonSelection(String reason) {
    setState(() {
      _selectedReason = reason;
    });
    
    // Ici vous pouvez traiter la raison du refus
    // Par exemple, envoyer à votre backend ou afficher un message personnalisé
    _showCustomMessage(reason);
  }

  void _showCustomMessage(String reason) {
    String message = '';
    String action = '';
    
    switch (reason) {
      case 'Pas les fonds actuellement':
        message = 'Pas de problème ! Vous pouvez revenir quand vous êtes prêt.';
        action = 'Nous vous enverrons un rappel dans quelques jours.';
        break;
      case 'Besoin de conseils avant':
        message = 'Excellente idée !';
        action = 'Un conseiller vous contactera dans les 2 heures.';
        break;
      case 'Le prix est trop élevé':
        message = 'Nous proposons parfois des promotions.';
        action = 'Nous vous tiendrons informé des offres spéciales.';
        break;
      case 'Je veux réfléchir encore':
        message = 'Prenez votre temps !';
        action = 'Nous sommes là quand vous serez prêt.';
        break;
      default:
        message = 'Merci pour votre retour.';
        action = 'Nous prendrons en compte vos préoccupations.';
    }
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Merci pour votre retour',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message),
            const SizedBox(height: 8),
            Text(
              action,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Retourner à l'écran principal ou sauvegarder les données
            },
            child: const Text('Compris'),
          ),
        ],
      ),
    );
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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                if (_showReasons)
                  IconButton(
                    alignment: Alignment.centerLeft,
                    icon: const Icon(Icons.arrow_back, color: AppColors.text),
                    onPressed: () {
                      setState(() {
                        _showReasons = false;
                        _fadeController.reset();
                        _fadeController.forward();
                      });
                    },
                  )
                else
                  IconButton(
                    alignment: Alignment.centerLeft,
                    icon: const Icon(Icons.arrow_back, color: AppColors.text),
                    onPressed: () => Navigator.pop(context),
                  ),
                const SizedBox(height: 24),
                
                if (!_showReasons) ...[
                  // Écran principal de confirmation
                  const Text(
                    'Prêt à créer votre application ?',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: AppColors.text,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Souhaitez-vous payer les frais de 50 000 FCFA maintenant ?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textLight,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  
                  // Rappel du prix
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: AppGradients.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [
                        Text(
                          '50 000 FCFA',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Frais unique pour la publication',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Boutons de choix
                  SizedBox(
                    width: double.infinity,
                    child: GradientButton(
                      text: 'Payer maintenant',
                      onPressed: () => _handlePaymentChoice(true),
                      gradient: AppGradients.primaryGradient,
                      borderRadius: 16,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => _handlePaymentChoice(false),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        side: const BorderSide(
                          color: AppColors.textLight,
                          width: 1,
                        ),
                      ),
                      child: const Text(
                        'Non, pas maintenant',
                        style: TextStyle(
                          color: AppColors.textLight,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  
                ] else ...[
                  // Écran des raisons de refus
                  const Text(
                    'Pourquoi préférez-vous attendre ?',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: AppColors.text,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Votre retour nous aide',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textLight,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: _refusalReasons.map((reason) {
                        final isSelected = _selectedReason == reason;
                        
                        return GestureDetector(
                          onTap: () => _handleReasonSelection(reason),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary.withOpacity(0.1)
                                  : AppColors.beige.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected ? AppColors.primary : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _getReasonIcon(reason),
                                  color: isSelected ? AppColors.primary : AppColors.textLight,
                                  size: 18,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    reason,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                      color: isSelected ? AppColors.primary : AppColors.text,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
                
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getReasonIcon(String reason) {
    switch (reason) {
      case 'Je n\'ai pas les fonds actuellement':
        return Icons.account_balance_wallet;
      case 'Je n\'ai pas confiance':
        return Icons.security;
      case 'Je souhaite parler à quelqu\'un avant':
        return Icons.phone;
      case 'Le prix est trop élevé':
        return Icons.trending_down;
      case 'Je veux réfléchir encore':
        return Icons.schedule;
      case 'J\'ai besoin de plus d\'informations':
        return Icons.info;
      default:
        return Icons.help;
    }
  }
}
