import 'package:flutter/material.dart';
import '../../constants/onboarding/app_constants.dart';
import '../../theme/onboarding/app_colors.dart';
import '../../theme/onboarding/app_gradients.dart';
import '../../widgets/onboarding/gradient_button.dart';
import '../../core/services/onboarding_data_service.dart';

class PinVerificationScreen extends StatefulWidget {
  const PinVerificationScreen({Key? key}) : super(key: key);

  @override
  State<PinVerificationScreen> createState() => _PinVerificationScreenState();
}

class _PinVerificationScreenState extends State<PinVerificationScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  final _pinController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _hasError = false;
  String _currentPin = '';
  String? _phoneNumber;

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
    
    // Simulation du numéro de téléphone
    _phoneNumber = "0123456789";
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _verifyPin() async {
    if (_formKey.currentState!.validate() && _currentPin.length == 4) {
      setState(() {
        _isLoading = true;
        _hasError = false;
      });

      // Simuler une vérification du code PIN
      await Future.delayed(const Duration(seconds: 2));

      // Sauvegarder le code PIN
      OnboardingDataService().pinCode = _currentPin;
      print('Code PIN sauvegardé: $_currentPin');

      setState(() {
        _isLoading = false;
      });

      // Naviguer vers l'écran de secteur d'activité
      if (mounted) {
        Navigator.pushNamed(context, '/onboarding/business-sector');
      }
    } else {
      setState(() {
        _hasError = true;
      });
    }
  }

  Future<void> _resendCode() async {
    setState(() {
      _isLoading = true;
    });

    // Simuler l'envoi d'un nouveau code
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Un nouveau code a été envoyé'),
          backgroundColor: AppColors.primary,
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
            child: SingleChildScrollView(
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
                  'Code de vérification',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Entrez le code envoyé au ${_phoneNumber ?? ""}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textLight,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 48),
                Form(
                  key: _formKey,
                  child: TextFormField(
                    controller: _pinController,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 16,
                    ),
                    onChanged: (value) {
                      setState(() {
                        _currentPin = value;
                        _hasError = false;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: '----',
                      filled: true,
                      fillColor: _hasError 
                          ? Colors.red.withOpacity(0.1)
                          : AppColors.beige.withOpacity(0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: _hasError ? Colors.red : AppColors.primary,
                          width: 2,
                        ),
                      ),
                      counterText: '',
                    ),
                  ),
                ),
                
                if (_hasError) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Code incorrect. Veuillez réessayer.',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
                
                const SizedBox(height: 24),
                Center(
                  child: TextButton(
                    onPressed: _isLoading ? null : _resendCode,
                    child: Text(
                      _isLoading ? 'Envoi en cours...' : 'Renvoyer le code',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                
                // Espace pour le bouton en bas
                const SizedBox(height: 100),
                ],
              ),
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
                text: _isLoading ? 'Vérification...' : 'Vérifier',
                onPressed: _isLoading ? () {} : _verifyPin,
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
}
