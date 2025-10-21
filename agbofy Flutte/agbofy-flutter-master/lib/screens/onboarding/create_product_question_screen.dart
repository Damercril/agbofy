import 'package:flutter/material.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';

class CreateProductQuestionScreen extends StatefulWidget {
  const CreateProductQuestionScreen({Key? key}) : super(key: key);

  @override
  State<CreateProductQuestionScreen> createState() => _CreateProductQuestionScreenState();
}

class _CreateProductQuestionScreenState extends State<CreateProductQuestionScreen> {
  String? _selectedOption;
  bool _isLoading = false;

  final List<Map<String, dynamic>> _options = [
    {
      'id': 'yes',
      'title': 'Oui, créer un produit',
      'description': 'Ajouter mon premier produit',
      'icon': Icons.add_shopping_cart,
      'color': Color(0xFF00D2D3),
    },
    {
      'id': 'no',
      'title': 'Non, plus tard',
      'description': 'Je le ferai après',
      'icon': Icons.schedule,
      'color': Color(0xFF5F27CD),
    },
  ];

  Future<void> _saveAndContinue() async {
    if (_selectedOption != null) {
      setState(() {
        _isLoading = true;
      });

      print('Créer produit maintenant: $_selectedOption');

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        if (_selectedOption == 'yes') {
          // Aller vers la question "Avez-vous une photo ?"
          Navigator.pushNamed(
            context, 
            '/onboarding/product-image-question',
            arguments: {'businessType': 'Produits'},
          );
        } else {
          // Créer un code PIN pour se connecter plus tard
          Navigator.pushNamed(context, '/onboarding/create-pin');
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
                    const SizedBox(height: 16),
                    
                    // Titre
                    const Text(
                      'Souhaitez-vous créer\nun produit maintenant ?',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text,
                        height: 1.2,
                      ),
                    ),
                    
                    const SizedBox(height: 6),
                    
                    const Text(
                      'Vous pourrez toujours le faire plus tard',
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
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              color: isSelected ? option['color'] : AppColors.text,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            option['description'],
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.textLight,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Checkmark
                                    if (isSelected)
                                      Icon(
                                        Icons.check_circle,
                                        color: option['color'],
                                        size: 28,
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
                text: _isLoading ? 'Sauvegarde...' : 'Continuer',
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
