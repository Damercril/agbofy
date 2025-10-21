import 'package:flutter/material.dart';
import '../../constants/onboarding/app_constants.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';
import '../../core/services/onboarding_data_service.dart';

class BusinessSectorScreen extends StatefulWidget {
  const BusinessSectorScreen({Key? key}) : super(key: key);

  @override
  State<BusinessSectorScreen> createState() => _BusinessSectorScreenState();
}

class _BusinessSectorScreenState extends State<BusinessSectorScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  String? _selectedSector;
  bool _isLoading = false;

  final List<String> _businessSectors = [
    'Alimentation',
    'Mode et Vêtements',
    'Électronique',
    'Santé et Beauté',
    'Maison et Jardin',
    'Sport et Loisirs',
    'Livres et Médias',
    'Automobile',
    'Services',
    'Autre'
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
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _saveSectorAndContinue() async {
    if (_selectedSector != null) {
      setState(() {
        _isLoading = true;
      });

      // Sauvegarder le secteur d'activité
      OnboardingDataService().businessSector = _selectedSector;
      print('Secteur sauvegardé: $_selectedSector');

      setState(() {
        _isLoading = false;
      });

      // Naviguer vers l'écran "première activité"
      if (mounted) {
        Navigator.pushNamed(context, '/onboarding/first-business');
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez sélectionner un secteur d\'activité'),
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
                const SizedBox(height: 24),
                const Text(
                  'Secteur d\'activité',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Sélectionnez le secteur d\'activité qui correspond le mieux à votre commerce',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textLight,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 32),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: _businessSectors.length,
                    itemBuilder: (context, index) {
                      final sector = _businessSectors[index];
                      final isSelected = _selectedSector == sector;
                      
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedSector = sector;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isSelected 
                                ? AppColors.primary.withOpacity(0.1)
                                : AppColors.beige.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected ? AppColors.primary : Colors.transparent,
                              width: 2,
                            ),
                            boxShadow: isSelected ? [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ] : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: isSelected 
                                      ? _getSectorColor(sector).withOpacity(0.2)
                                      : _getSectorColor(sector).withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  _getSectorIcon(sector),
                                  color: isSelected ? _getSectorColor(sector) : _getSectorColor(sector).withOpacity(0.7),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                sector,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                                  color: isSelected ? AppColors.primary : AppColors.text,
                                  height: 1.2,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (isSelected) ...[
                                const SizedBox(height: 4),
                                const Icon(
                                  Icons.check_circle,
                                  color: AppColors.primary,
                                  size: 16,
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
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
                text: _isLoading ? 'Sauvegarde...' : 'Continuer',
                onPressed: _isLoading ? () {} : _saveSectorAndContinue,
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

  IconData _getSectorIcon(String sector) {
    switch (sector) {
      case 'Alimentation':
        return Icons.restaurant;
      case 'Mode et Vêtements':
        return Icons.checkroom;
      case 'Électronique':
        return Icons.devices;
      case 'Santé et Beauté':
        return Icons.spa;
      case 'Maison et Jardin':
        return Icons.home;
      case 'Sport et Loisirs':
        return Icons.sports;
      case 'Livres et Médias':
        return Icons.book;
      case 'Automobile':
        return Icons.directions_car;
      case 'Services':
        return Icons.business;
      default:
        return Icons.category;
    }
  }

  Color _getSectorColor(String sector) {
    switch (sector) {
      case 'Alimentation':
        return const Color(0xFFFF6B6B); // Rouge/Orange pour la nourriture
      case 'Mode et Vêtements':
        return const Color(0xFFE91E63); // Rose pour la mode
      case 'Électronique':
        return const Color(0xFF2196F3); // Bleu pour la tech
      case 'Santé et Beauté':
        return const Color(0xFF9C27B0); // Violet pour beauté
      case 'Maison et Jardin':
        return const Color(0xFF4CAF50); // Vert pour jardin
      case 'Sport et Loisirs':
        return const Color(0xFFFF9800); // Orange pour sport
      case 'Livres et Médias':
        return const Color(0xFF795548); // Marron pour livres
      case 'Automobile':
        return const Color(0xFF607D8B); // Gris bleu pour auto
      case 'Services':
        return const Color(0xFF00BCD4); // Cyan pour services
      default:
        return const Color(0xFF9E9E9E); // Gris pour autre
    }
  }
}
