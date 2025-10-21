import 'package:flutter/material.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';

class AppBenefitsScreen extends StatefulWidget {
  const AppBenefitsScreen({Key? key}) : super(key: key);

  @override
  State<AppBenefitsScreen> createState() => _AppBenefitsScreenState();
}

class _AppBenefitsScreenState extends State<AppBenefitsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late PageController _pageController;
  int _currentPage = 0;
  
  final List<Map<String, dynamic>> _benefits = [
    {
      'icon': Icons.trending_up,
      'color': const Color(0xFF5F27CD),
      'title': 'Augmentez votre image de marque',
      'description': 'Une application professionnelle renforce votre crédibilité.',
    },
    {
      'icon': Icons.money_off,
      'color': const Color(0xFF00D2D3),
      'title': 'Arrêtez de payer pour des publicités',
      'description': 'Contactez directement vos clients sans frais publicitaires.',
    },
    {
      'icon': Icons.notifications_active,
      'color': const Color(0xFFF7B731),
      'title': 'Notifications push illimitées',
      'description': 'Informez vos clients instantanément et gratuitement.',
    },
    {
      'icon': Icons.people,
      'color': const Color(0xFFEE5A6F),
      'title': 'Fidélisez votre clientèle',
      'description': 'Votre boutique directement sur leur téléphone.',
    },
    {
      'icon': Icons.analytics,
      'color': const Color(0xFF4ECDC4),
      'title': 'Contrôlez vos données',
      'description': 'Statistiques détaillées sur vos ventes et clients.',
    },
    {
      'icon': Icons.verified,
      'color': const Color(0xFF5F27CD),
      'title': 'Application professionnelle',
      'description': 'Design moderne, rapide et sécurisée.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _controller.forward();
    
    _pageController = PageController();
    
    // Auto-scroll toutes les 4 secondes
    Future.delayed(const Duration(seconds: 4), _autoScroll);
  }
  
  void _autoScroll() {
    if (!mounted) return;
    
    setState(() {
      _currentPage = (_currentPage + 1) % _benefits.length;
    });
    
    _pageController.animateToPage(
      _currentPage,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    
    Future.delayed(const Duration(seconds: 4), _autoScroll);
  }

  @override
  void dispose() {
    _controller.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.text),
                    onPressed: () => Navigator.pushReplacementNamed(context, '/onboarding/business-status'),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            
            // Contenu
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      
                      // Titre principal
                      const Text(
                        'Votre propre\napplication mobile ! 🚀',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.text,
                          height: 1.2,
                          letterSpacing: -0.5,
                        ),
                      ),
                      
                      const SizedBox(height: 3),
                      
                      // Sous-titre
                      const Text(
                        'Application professionnelle disponible sur :',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textLight,
                          height: 1.5,
                        ),
                      ),
                      
                      const SizedBox(height: 6),
                      
                      // Stores
                      Row(
                        children: [
                          Expanded(
                            child: _buildStoreCard(
                              'Play Store',
                              Icons.android,
                              const Color(0xFF3DDC84),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildStoreCard(
                              'App Store',
                              Icons.apple,
                              const Color(0xFF000000),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 10),
                      
                      // Titre des avantages
                      const Text(
                        'Les avantages pour votre business',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),
                      
                      const SizedBox(height: 6),
                      
                      // Carrousel des avantages (prend toute la place)
                      Expanded(
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: _benefits.length,
                          onPageChanged: (index) {
                            setState(() {
                              _currentPage = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            final benefit = _benefits[index];
                            return _buildBenefitCard(
                              icon: benefit['icon'],
                              color: benefit['color'],
                              title: benefit['title'],
                              description: benefit['description'],
                            );
                          },
                        ),
                      ),
                      
                      const SizedBox(height: 12),
                      
                      // Indicateurs de page
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _benefits.length,
                          (index) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _currentPage == index ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _currentPage == index
                                  ? AppColors.primary
                                  : AppColors.textLight.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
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
                  text: 'Créer mon application',
                  onPressed: () {
                    // Naviguer vers le choix d'assistance
                    Navigator.pushNamed(context, '/onboarding/setup-assistance');
                  },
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
      ),
    );
  }

  Widget _buildStoreCard(String name, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 28,
            color: color,
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitCard({
    required IconData icon,
    required Color color,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withOpacity(0.1),
            color.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icône
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          // Titre
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: color,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          // Description
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.textLight,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
