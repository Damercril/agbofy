import 'package:flutter/material.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';

class AddAnotherProductScreen extends StatefulWidget {
  const AddAnotherProductScreen({Key? key}) : super(key: key);

  @override
  State<AddAnotherProductScreen> createState() => _AddAnotherProductScreenState();
}

class _AddAnotherProductScreenState extends State<AddAnotherProductScreen> {
  String? _selectedOption;
  bool _isLoading = false;

  final List<Map<String, dynamic>> _options = [
    {
      'id': 'yes',
      'title': 'Oui, ajouter un produit',
      'description': 'Continuer à ajouter des produits',
      'icon': Icons.add_circle_outline,
      'color': Color(0xFF00D2D3),
    },
    {
      'id': 'no',
      'title': 'Non, terminer',
      'description': 'Passer à l\'étape suivante',
      'icon': Icons.check_circle_outline,
      'color': Color(0xFF5F27CD),
    },
  ];

  Future<void> _saveAndContinue() async {
    if (_selectedOption != null) {
      setState(() {
        _isLoading = true;
      });

      await Future.delayed(const Duration(milliseconds: 500));

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        if (_selectedOption == 'yes') {
          // Retour à "Avez-vous une photo ?" pour ajouter un autre produit
          Navigator.pushNamed(
            context, 
            '/onboarding/product-image-question',
            arguments: {'businessType': 'Produits'},
          );
        } else {
          // Terminer et aller vers l'écran de chargement
          Navigator.pushNamed(context, '/onboarding/shop-setup-loading');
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
        child: Column(
          children: [
            // Header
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
            
            // Contenu
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    
                    // Titre
                    const Text(
                      'Souhaitez-vous créer\nd\'autres produits ?',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text,
                        height: 1.2,
                      ),
                    ),
                    
                    const SizedBox(height: 6),
                    
                    const Text(
                      'Vous pouvez en ajouter autant que vous voulez',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textLight,
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Options
                    Expanded(
                      child: Column(
                        children: _options.map((option) {
                          final isSelected = _selectedOption == option['id'];
                          
                          return Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedOption = option['id'];
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  gradient: isSelected
                                      ? LinearGradient(
                                          colors: [
                                            option['color'].withOpacity(0.2),
                                            option['color'].withOpacity(0.1),
                                          ],
                                        )
                                      : null,
                                  color: isSelected ? null : Colors.grey.shade50,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isSelected ? option['color'] : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    // Icône
                                    Container(
                                      width: 56,
                                      height: 56,
                                      decoration: BoxDecoration(
                                        color: isSelected ? option['color'] : option['color'].withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Icon(
                                        option['icon'],
                                        color: isSelected ? Colors.white : option['color'],
                                        size: 28,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    // Texte
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            option['title'],
                                            style: TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.w700,
                                              color: isSelected ? option['color'] : AppColors.text,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            option['description'],
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.textLight,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Bouton
            Container(
              padding: const EdgeInsets.all(20),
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
              child: GradientButton(
                text: _isLoading ? 'Chargement...' : 'Continuer',
                onPressed: _isLoading ? () {} : _saveAndContinue,
                gradient: AppGradients.primaryGradient,
                borderRadius: 12,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
