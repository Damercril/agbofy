import 'package:flutter/material.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';

class PricingTransparencyScreen extends StatefulWidget {
  const PricingTransparencyScreen({Key? key}) : super(key: key);

  @override
  State<PricingTransparencyScreen> createState() => _PricingTransparencyScreenState();
}

class _PricingTransparencyScreenState extends State<PricingTransparencyScreen> with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;
  late AnimationController _totalController;
  late Animation<double> _totalAnimation;

  @override
  void initState() {
    super.initState();
    
    // Créer un controller pour chaque item avec animation de 2s
    _controllers = List.generate(4, (index) {
      return AnimationController(
        duration: const Duration(milliseconds: 2000),
        vsync: this,
      );
    });
    
    // Créer les animations avec effet de fondu progressif
    _animations = _controllers.map((controller) {
      return CurvedAnimation(parent: controller, curve: Curves.easeInOut);
    }).toList();
    
    // Animation pour le total
    _totalController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _totalAnimation = CurvedAnimation(parent: _totalController, curve: Curves.easeInOut);
    
    // Démarrer les animations en cascade
    _startAnimations();
  }

  void _startAnimations() async {
    // Délai de 0.8 seconde entre chaque élément pour un total de ~4 secondes
    for (int i = 0; i < _controllers.length; i++) {
      await Future.delayed(Duration(milliseconds: i * 800));
      if (mounted) _controllers[i].forward();
    }
    await Future.delayed(const Duration(milliseconds: 600));
    if (mounted) _totalController.forward();
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    _totalController.dispose();
    super.dispose();
  }

  void _showPaymentMethodDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Choisissez votre mode\nde paiement',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: AppColors.text,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                '50 000 FCFA',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 32),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/onboarding/payment');
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AppGradients.primaryGradient,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.phone_android, color: Colors.white, size: 28),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Paiement Wave', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                            SizedBox(height: 4),
                            Text('Payer par mobile money', style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                        child: const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.white),
                          SizedBox(width: 12),
                          Expanded(child: Text('Paiement en cash confirmé. Un technicien vous contactera.', style: TextStyle(fontWeight: FontWeight.w600))),
                        ],
                      ),
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 3),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                  Future.delayed(const Duration(seconds: 2), () {
                    Navigator.pushNamed(context, '/onboarding/business-status');
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300, width: 2),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(14)),
                        child: Icon(Icons.payments_outlined, color: Colors.green.shade700, size: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Paiement en cash', style: TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 4),
                            Text('Payer en espèces au technicien', style: TextStyle(color: Colors.grey.shade600, fontSize: 14, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
                        child: Icon(Icons.arrow_forward, color: Colors.grey.shade700, size: 18),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> fees = [
      {'title': 'Nom de domaine de l\'application', 'price': '5 000 FCFA', 'icon': Icons.language, 'color': Colors.blue},
      {'title': 'Frais d\'inscription Apple', 'price': '30 000 FCFA', 'icon': Icons.apple, 'color': Colors.grey.shade800},
      {'title': 'Frais d\'inscription Android', 'price': '10 000 FCFA', 'icon': Icons.android, 'color': Colors.green},
      {'title': 'Main d\'œuvre technicien', 'price': '5 000 FCFA', 'icon': Icons.engineering, 'color': Colors.orange},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.text),
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Transparence des prix', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.text)),
                    const SizedBox(height: 6),
                    const Text('Détail des frais', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textLight)),
                    const SizedBox(height: 12),
                    ...fees.asMap().entries.map((entry) {
                      final index = entry.key;
                      final fee = entry.value;
                      
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.3, 0),
                          end: Offset.zero,
                        ).animate(_animations[index]),
                        child: FadeTransition(
                          opacity: _animations[index],
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200, width: 1),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(color: fee['color'].withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                                  child: Icon(fee['icon'], color: fee['color'], size: 24),
                                ),
                                const SizedBox(width: 14),
                                Expanded(child: Text(fee['title'], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text))),
                                Text(fee['price'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                    const SizedBox(height: 12),
                    ScaleTransition(
                      scale: _totalAnimation,
                      child: FadeTransition(
                        opacity: _totalAnimation,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            gradient: AppGradients.primaryGradient,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white)),
                              Text('50 000 FCFA', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FadeTransition(
                      opacity: _totalAnimation,
                      child: GradientButton(
                        text: 'Payer les frais',
                        onPressed: () => _showPaymentMethodDialog(context),
                        gradient: AppGradients.primaryGradient,
                        borderRadius: 12,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
