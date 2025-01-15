import 'package:agbofy_merchant_app/components/shared/AppButton.dart';
import 'package:agbofy_merchant_app/core/params/UpdatePasswordParams.dart';
import 'package:agbofy_merchant_app/core/router_generator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/constants.dart';
import '../core/state_manager/bloc/forgot_password_bloc.dart';
import '../core/utils.dart';

class VerifyCodeScreen extends StatefulWidget {
  final UpdatePasswordParams param;

  const VerifyCodeScreen({super.key, required this.param});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final List<TextEditingController> _controllers =
      List.generate(4, (index) => TextEditingController());

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return BlocListener<ForgotPasswordBloc, ForgotPasswordState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is ForgotPasswordLoading;
        });
        if (state is RequestPasswordSuccess) {
          scaffoldMessenger(context, state.message, color: Colors.green);
        }
        if (state is RequestPasswordError) {
          scaffoldMessenger(context, state.message, color: Colors.red);
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            alignment: Alignment.center,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    child: Center(
                      child: Image.asset(
                        "assets/images/PlayOn.jpg",
                        height: size.width / 1.5,
                        width: size.width / 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      "Code de verrification",
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                    ),
                  ),
                  Text(
                    "Saisissez le code de vérification que nous venons de vous envoyer à votre adresse e-mail.",
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(
                      _controllers.length,
                      (index) => SizedBox(
                        width: 50.0,
                        child: TextField(
                          controller: _controllers[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          onChanged: (value) {
                            if (value.isNotEmpty &&
                                index < _controllers.length - 1) {
                              FocusScope.of(context).nextFocus();
                            }
                          },
                          decoration: InputDecoration(
                            counterText: "",
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: const BorderSide(color: Colors.black),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: BorderSide(color: primaryColor),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    width: size.width,
                    child: AppButton(
                      onPressed: () {
                        if (isValid) {
                          Navigator.pushNamed(
                            context,
                            RouterGenerator.editPasswordForgotRoute,
                            arguments: UpdatePasswordParams(
                              login: widget.param.login,
                              code: otp,
                              password: "",
                            ),
                          );
                        } else {
                          scaffoldMessenger(
                              context, "Veuillez saisir le code reçu");
                        }
                      },
                      label: "Verifier",
                      isLoading: isLoading,
                    ),
                  ),
                  GestureDetector(
                    onTap: isLoading
                        ? null
                        : () {
                            BlocProvider.of<ForgotPasswordBloc>(context).add(
                              RequestPasswordEvent(login: widget.param.login),
                            );
                          },
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "Vous n'avez pas recu de code ? ",
                        style: const TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: "Demander à nouveau",
                            style: TextStyle(color: primaryColor),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool get isValid =>
      _controllers.every((controller) => controller.text.isNotEmpty);

  String get otp => _controllers.map((controller) => controller.text).join();
}
