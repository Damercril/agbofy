import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../components/shared/AppButton.dart';
import '../core/constants.dart';
import '../core/router_generator.dart';
import '../core/state_manager/bloc/authentification_bloc.dart';
import '../core/utils.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  bool isLoading = false;
  bool isObscureText = true;

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return BlocListener<AuthentificationBloc, AuthentificationState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is AuthLoading;
        });
        if (state is RegisterSuccess) {
          Navigator.pushReplacementNamed(
              context, RouterGenerator.listeShopCustomer);
        }
        if (state is RegisterFailed) {
          scaffoldMessenger(context, state.message);
        }
      },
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
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      "Creation de compte",
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                    ),
                  ),
                  Text(
                    "Enregistrez vous pour continuer",
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    "Nom du compte",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 5, bottom: 20),
                    child: TextFormField(
                      controller: _nameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Veuillez entrer le nom du compte";
                        }
                        return null;
                      },
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.all(8.0),
                        suffixIcon: Icon(
                          Icons.person_outlined,
                          color: Colors.grey,
                        ),
                        hintText: "Entrer le nom du compte",
                      ),
                    ),
                  ),
                  Text(
                    "Téléphone",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 5, bottom: 20),
                    child: TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        hintText: "EX : (+ 225 07 01 020 304)",
                        suffixIcon: Icon(
                          Icons.phone,
                          color: Colors.grey,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Veuillez entrer votre contact";
                        }
                        return null;
                      },
                    ),
                  ),
                  Text(
                    "E-mail",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 5, bottom: 20),
                    child: TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Veuillez entrer votre email";
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        hintText: "monemail@gmail.com",
                        suffixIcon: Icon(
                          CupertinoIcons.at,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    "Mot de passe",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    child: TextFormField(
                      controller: _passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: isObscureText,
                      decoration: InputDecoration(
                        hintText: "xxxxxxxxxxx",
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
                      ),
                    ),
                  ),
                  Container(
                    width: size.width,
                    margin: const EdgeInsets.symmetric(vertical: 20),
                    child: AppButton(
                        label: "S'inscrire",
                        isLoading: isLoading,
                        onPressed: () {
                          if (isLoading) return;

                          if (!_formKey.currentState!.validate()) {
                            scaffoldMessenger(context, "Formulaire invalide");
                            return;
                          }
                          BlocProvider.of<AuthentificationBloc>(context).add(
                            SubmitRegisterShopEvent(
                              name: _nameController.text,
                              email: _emailController.text,
                              password: StringUtil.hashValue(
                                  _passwordController.text.toString()),
                              phone: _phoneController.text,
                            ),
                          );
                        }),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RouterGenerator.loginRoute);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      child: RichText(
                        text: TextSpan(
                          text: "Vous êtes déjà un compte ? ",
                          style: TextStyle(color: Colors.black),
                          children: [
                            TextSpan(
                              text: "Connectez-vous ici",
                              style: TextStyle(color: primaryColor),
                            ),
                          ],
                        ),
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
}
