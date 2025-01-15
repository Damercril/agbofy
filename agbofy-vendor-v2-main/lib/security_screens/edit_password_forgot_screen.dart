import 'package:agbofy_merchant_app/components/shared/AppButton.dart';
import 'package:agbofy_merchant_app/core/params/UpdatePasswordParams.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/router_generator.dart';
import '../core/state_manager/bloc/forgot_password_bloc.dart';
import '../core/utils.dart';

class EditPasswordForgotScreen extends StatefulWidget {
  final UpdatePasswordParams param;

  const EditPasswordForgotScreen({super.key, required this.param});

  @override
  State<EditPasswordForgotScreen> createState() =>
      _EditPasswordForgotScreenState();
}

class _EditPasswordForgotScreenState extends State<EditPasswordForgotScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool isObscureText = true;

  bool isLoading = false;

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return BlocListener<ForgotPasswordBloc, ForgotPasswordState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is ForgotPasswordLoading;
        });
        if (state is UpdatePasswordSuccess) {
          Navigator.pushNamedAndRemoveUntil(
              context, RouterGenerator.loginRoute, (route) => false);
        }
        if (state is UpdatePasswordError) {
          scaffoldMessenger(context, state.message, color: Colors.red);
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            alignment: Alignment.center,
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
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
                    const SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        "Créer un nouveau mot passe",
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                      ),
                    ),
                    Text(
                      "Votre nouveau mot de passe doit être unique par rapport à celui utilisé précédemment",
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      "Mot de Passe",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 10, bottom: 20),
                      child: TextFormField(
                        controller: _passwordController,
                        keyboardType: TextInputType.visiblePassword,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Veuillez entrer votre mot de passe";
                          }
                          return null;
                        },
                        obscureText: isObscureText,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(8.0),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isObscureText
                                  ? Icons.lock_outline
                                  : Icons.lock_open_outlined,
                              color: Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                isObscureText = !isObscureText;
                              });
                            },
                          ),
                          hintText: "xxxxxxxxxx",
                        ),
                      ),
                    ),
                    Text(
                      "Confirmer le mot de passe",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 5),
                      child: TextFormField(
                        controller: _confirmPasswordController,
                        keyboardType: TextInputType.visiblePassword,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Veuillez confirmer votre mot de passe";
                          }
                          return null;
                        },
                        obscureText: isObscureText,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(8.0),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isObscureText
                                  ? Icons.lock_outline
                                  : Icons.lock_open_outlined,
                              color: Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                isObscureText = !isObscureText;
                              });
                            },
                          ),
                          hintText: "xxxxxxxxxx",
                        ),
                      ),
                    ),
                    Container(
                      width: size.width,
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      child: AppButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            BlocProvider.of<ForgotPasswordBloc>(context).add(
                              UpdatePasswordEvent(
                                data: UpdatePasswordParams(
                                  password: _passwordController.text,
                                  code: widget.param.code,
                                  login: widget.param.login,
                                ),
                              ),
                            );
                          }
                        },
                        label: "Reinitialiser",
                        isLoading: isLoading,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
