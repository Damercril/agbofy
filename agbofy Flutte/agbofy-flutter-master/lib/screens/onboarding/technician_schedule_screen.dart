import 'package:flutter/material.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';

class TechnicianScheduleScreen extends StatefulWidget {
  const TechnicianScheduleScreen({Key? key}) : super(key: key);

  @override
  State<TechnicianScheduleScreen> createState() => _TechnicianScheduleScreenState();
}

class _TechnicianScheduleScreenState extends State<TechnicianScheduleScreen> {
  String? _selectedTimeSlot;
  String? _trainingMode;
  bool _isLoading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Récupérer le mode de formation
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null) {
      _trainingMode = args['trainingMode'];
    }
  }

  final List<Map<String, dynamic>> _timeSlots = [
    {
      'id': 'morning',
      'title': 'Matin',
      'time': '8h - 12h',
      'icon': Icons.wb_sunny,
      'color': Color(0xFFF7B731),
    },
    {
      'id': 'afternoon',
      'title': 'Après-midi',
      'time': '12h - 17h',
      'icon': Icons.wb_twilight,
      'color': Color(0xFF00D2D3),
    },
    {
      'id': 'evening',
      'title': 'Soir',
      'time': '17h - 20h',
      'icon': Icons.nights_stay,
      'color': Color(0xFF5F27CD),
    },
  ];

  Future<void> _saveAndContinue() async {
    if (_selectedTimeSlot != null) {
      setState(() {
        _isLoading = true;
      });

      print('Plage horaire sélectionnée: $_selectedTimeSlot');

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        Navigator.pushNamed(context, '/onboarding/technician-summary');
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez sélectionner une plage horaire'),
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
                      'Choisissez votre\nplage horaire',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text,
                        height: 1.2,
                      ),
                    ),
                    
                    const SizedBox(height: 6),
                    
                    const Text(
                      'Entretien de 30 min à 1h',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textLight,
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Grille des plages horaires
                    Expanded(
                      child: Column(
                        children: _timeSlots.map((slot) {
                          final isSelected = _selectedTimeSlot == slot['id'];
                          
                          return Expanded(
                            child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedTimeSlot = slot['id'];
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                gradient: isSelected
                                    ? LinearGradient(
                                        colors: [
                                          slot['color'].withOpacity(0.2),
                                          slot['color'].withOpacity(0.1),
                                        ],
                                      )
                                    : null,
                                color: isSelected ? null : Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isSelected ? slot['color'] : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  // Icône
                                  Container(
                                    width: 46,
                                    height: 46,
                                    decoration: BoxDecoration(
                                      color: isSelected ? slot['color'] : slot['color'].withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      slot['icon'],
                                      color: isSelected ? Colors.white : slot['color'],
                                      size: 24,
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
                                          slot['title'],
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: isSelected ? slot['color'] : AppColors.text,
                                          ),
                                        ),
                                        const SizedBox(height: 1),
                                        Text(
                                          slot['time'],
                                          style: TextStyle(
                                            fontSize: 13,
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
                                      color: slot['color'],
                                      size: 24,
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
