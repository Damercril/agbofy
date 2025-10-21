import 'package:flutter/material.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';

class ProductCreationChoiceScreen extends StatefulWidget {
  const ProductCreationChoiceScreen({Key? key}) : super(key: key);

  @override
  State<ProductCreationChoiceScreen> createState() => _ProductCreationChoiceScreenState();
}

class _ProductCreationChoiceScreenState extends State<ProductCreationChoiceScreen> {
  String? _selectedOption;
  bool _isLoading = false;

  final List<Map<String, dynamic>> _options = [
    {
      'id': 'self',
      'title': 'Créer mon produit',
      'description': 'Je le fais moi-même',
      'price': 'GRATUIT',
      'icon': Icons.edit,
      'color': Color(0xFF00D2D3),
    },
    {
      'id': 'assisted',
      'title': 'Création assistée',
      'description': 'Un technicien le fait',
      'price': '30 000 FCFA',
      'icon': Icons.support_agent,
      'color': Color(0xFF5F27CD),
    },
  ];

  Future<void> _saveAndContinue() async {
    if (_selectedOption != null) {
      setState(() {
        _isLoading = true;
      });

      print('Option choisie: $_selectedOption');

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        if (_selectedOption == 'self') {
          // Créer produit soi-même → Avez-vous une photo ?
          Navigator.pushNamed(
            context, 
            '/onboarding/product-image-question',
            arguments: {'businessType': 'Produits'},
          );
        } else {
          // Création assistée → Numéro technicien
          Navigator.pushNamed(context, '/onboarding/technician-phone');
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
                      'Comment souhaitez-vous\ncréer votre produit ?',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text,
                        height: 1.2,
                      ),
                    ),
                    
                    const SizedBox(height: 4),
                    
                    const Text(
                      'Choisissez l\'option qui vous convient',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textLight,
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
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
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Icône
                                    Container(
                                      width: 54,
                                      height: 54,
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
                                    const SizedBox(height: 12),
                                    // Titre
                                    Text(
                                      option['title'],
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: isSelected ? option['color'] : AppColors.text,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 3),
                                    // Description
                                    Text(
                                      option['description'],
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.textLight,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 10),
                                    // Prix
                                    Text(
                                      option['price'],
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900,
                                        color: isSelected ? option['color'] : AppColors.text,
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
