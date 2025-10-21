import 'package:flutter/material.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';

class SetupAssistanceScreen extends StatefulWidget {
  const SetupAssistanceScreen({Key? key}) : super(key: key);

  @override
  State<SetupAssistanceScreen> createState() => _SetupAssistanceScreenState();
}

class _SetupAssistanceScreenState extends State<SetupAssistanceScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  Animation<double>? _pulseAnimation;
  String? _selectedOption = 'assisted'; // Création assistée sélectionnée par défaut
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
      curve: Curves.easeOut,
    );
    _fadeController.forward();
    
    // Animation de pulse pour "Technicien crée tout"
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _saveAndContinue() async {
    if (_selectedOption != null) {
      setState(() {
        _isLoading = true;
      });

      print('Type d\'assistance choisi: $_selectedOption');

      setState(() {
        _isLoading = false;
      });

      // Navigation selon le choix
      if (mounted) {
        if (_selectedOption == 'assisted') {
          // Création assistée → Info assistance
          Navigator.pushNamed(context, '/onboarding/assisted-setup-info');
        } else {
          // Création autonome → Business Type
          Navigator.pushNamed(context, '/onboarding/business-type');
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppColors.text),
                      onPressed: () => Navigator.pushReplacementNamed(context, '/onboarding/app-benefits'),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Comment souhaitez-vous\ncréer votre boutique ?',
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
                      'Choisissez l\'option qui vous convient le mieux',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textLight,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Options
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Expanded(
                        child: _buildOptionCard(
                            id: 'assisted',
                            icon: Icons.support_agent,
                            iconColor: const Color(0xFF5F27CD),
                            title: 'Création assistée',
                            subtitle: 'Prêt en 72h',
                            price: '30 000 FCFA',
                            features: [
                              'Technicien crée tout',
                              'Tous vos produits ajoutés',
                              'Formation incluse',
                            ],
                            badge: '⭐ RECOMMANDÉ',
                            badgeColor: const Color(0xFF5F27CD),
                            isHighlighted: true,
                          ),
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: _buildOptionCard(
                          id: 'self',
                          icon: Icons.self_improvement,
                          iconColor: const Color(0xFF00D2D3),
                          title: 'Création autonome',
                          subtitle: 'Facile et rapide',
                          price: 'GRATUIT',
                          features: [
                            'Interface simple',
                            'Guidé étape par étape',
                            'Commencez immédiatement',
                          ],
                          badge: 'GRATUIT',
                          badgeColor: const Color(0xFF00D2D3),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(24.0, 10.0, 24.0, 12.0),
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
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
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

  Widget _buildOptionCard({
    required String id,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String price,
    required List<String> features,
    required String badge,
    required Color badgeColor,
    bool isHighlighted = false,
  }) {
    final isSelected = _selectedOption == id;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedOption = id;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? iconColor.withOpacity(0.1) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? iconColor : Colors.transparent,
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: iconColor.withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isSelected ? iconColor : iconColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: isSelected ? Colors.white : iconColor,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: isSelected ? iconColor : AppColors.text,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(
                              color: badgeColor,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              badge,
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 1),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            // Prix
            Text(
              price,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: isSelected ? iconColor : AppColors.text,
              ),
            ),
            const SizedBox(height: 6),
            // Features
            ...features.asMap().entries.map((entry) {
              final index = entry.key;
              final feature = entry.value;
              final isFirstFeature = index == 0; // "Technicien crée tout"
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: isSelected ? iconColor : (isFirstFeature ? iconColor : AppColors.textLight),
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: isFirstFeature && _pulseAnimation != null && isHighlighted
                          ? AnimatedBuilder(
                              animation: _pulseAnimation!,
                              builder: (context, child) {
                                return Transform.scale(
                                  scale: _pulseAnimation!.value,
                                  alignment: Alignment.centerLeft,
                                  child: child,
                                );
                              },
                              child: Text(
                                feature,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: iconColor,
                                ),
                              ),
                            )
                          : Text(
                              feature,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: isFirstFeature && isHighlighted ? FontWeight.w700 : FontWeight.w500,
                                color: isFirstFeature && isHighlighted ? iconColor : AppColors.text,
                              ),
                            ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
