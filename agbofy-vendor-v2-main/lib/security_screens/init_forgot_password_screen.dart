import 'package:agbofy_merchant_app/components/shared/AppButton.dart';
import 'package:agbofy_merchant_app/core/params/UpdatePasswordParams.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/forgot_password_bloc.dart';
import 'package:agbofy_merchant_app/core/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/router_generator.dart';

class InitForGotPasswordScreen extends StatefulWidget {
  const InitForGotPasswordScreen({super.key});

  @override
  State<InitForGotPasswordScreen> createState() =>
      _InitForGotPasswordScreenState();
}

class _InitForGotPasswordScreenState extends State<InitForGotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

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

          Navigator.pushNamed(context, RouterGenerator.verifyCodeRoute,
              arguments: UpdatePasswordParams(
                login: _emailController.text,
                code: "",
                password: "",
              ));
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
                  const SizedBox(height: 20),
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
                      "Mot de pass oublié ?",
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                    ),
                  ),
                  Text(
                    "Ne vous inquiétez pas ! Cela se produit. Veuillez saisir l'adresse électronique liée à votre compte",
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    "E-mail",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    child: TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: "Entrer votre mail",
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    width: size.width,
                    child: AppButton(
                      isLoading: isLoading,
                      label: "Envoyer le code",
                      onPressed: () {
                        if (_emailController.text.isEmpty) {
                          scaffoldMessenger(
                            context,
                            "Veuillez entrer votre adresse e-mail",
                          );
                          return;
                        }
                        BlocProvider.of<ForgotPasswordBloc>(context).add(
                          RequestPasswordEvent(login: _emailController.text),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
