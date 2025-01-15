import 'package:agbofy_merchant_app/core/repositories/app_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/shared/AppButton.dart';
import '../core/constants.dart';
import '../core/router_generator.dart';
import '../core/state_manager/bloc/authentification_bloc.dart';
import '../core/utils.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  bool isLoading = false;

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool isObscureText = true;

  @override
  void initState() {
    _emailController.text = "nina@gmail.com";
    _passwordController.text = "azerty";
    checkIfAlreadyLoggedIn();
    super.initState();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return BlocListener<AuthentificationBloc, AuthentificationState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is AuthLoading;
        });
        if (state is LoginSuccess) {
          Navigator.pushReplacementNamed(
              context, RouterGenerator.listeShopCustomer);
        }
        if (state is LoginFailed) {
          scaffoldMessenger(context, state.message);
        }
      },
      child: Scaffold(
        body: Container(
          margin: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          alignment: Alignment.center,
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    child: Center(
                      child: Image.asset(
                        "assets/images/PlayOn.jpg",
                        height: size.width / 1.5,
                        width: size.width / 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      "Authentification",
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                    ),
                  ),
                  Text(
                    "Veuillez saisir correctement vos coordornée afin de vous  connecter a la platforme !",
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
                        contentPadding: EdgeInsets.all(8.0),
                        hintText: "monemail@gmail.com",
                      ),
                    ),
                  ),
                  Text(
                    "Mot de Passe",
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
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                          context, RouterGenerator.forgotPasswordRoute);
                    },
                    child: Container(
                      alignment: Alignment.centerRight,
                      margin: EdgeInsets.only(top: 10),
                      child: Text("Mot de passe oublier ?",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium!
                              .copyWith(color: primaryColor)),
                    ),
                  ),
                  Container(
                    width: size.width,
                    margin: const EdgeInsets.symmetric(vertical: 30),
                    child: AppButton(
                      label: "Se connecter",
                      isLoading: isLoading,
                      onPressed: () {
                        if (isLoading) return;

                        if (!_formKey.currentState!.validate()) {
                          scaffoldMessenger(context, "Formulaire invalide");
                          return;
                        }
                        BlocProvider.of<AuthentificationBloc>(context).add(
                          SubmitLoginShopEvent(
                            login: _emailController.text,
                            password: StringUtil.hashValue(
                                _passwordController.text.toString()),
                            rememberMe: true,
                          ),
                        );
                      },
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                          context, RouterGenerator.registerRoute);
                    },
                    child: Align(
                      alignment: Alignment.center,
                      child: RichText(
                        text: TextSpan(
                          text: "Vous n'avez pas de compte ? ",
                          style: const TextStyle(color: Colors.black),
                          children: [
                            TextSpan(
                              text: "S'enregistrer ici",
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

  SpGrid _buildSpGrid(Size size, BuildContext context) {
    return SpGrid(
      children: [
        SpGridItem(
          md: 5,
          xs: 0,
          child: Container(
            height: size.height,
            color: const Color.fromARGB(255, 19, 48, 61),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    child: Image.asset(
                      'assets/images/image1.png',
                      fit: BoxFit.contain,
                      height: size.height * 0.15,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Text(
                      "Veuillez saisir correctement vos coordornée afin de vous  connecter a la platforme !",
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          fontSize: 20),
                    ),
                  )
                ]),
          ),
        ),
        SpGridItem(
          md: 7,
          xs: 12,
          child: Container(
            height: size.height,
            margin: EdgeInsets.symmetric(horizontal: size.width * 0.015),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                          context, RouterGenerator.registerRoute);
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      padding: const EdgeInsets.all(10),
                      child: const Text(
                        "Inscription",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Authentification",
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge!
                        .copyWith(color: Colors.black),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Email",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium!
                              .copyWith(fontWeight: FontWeight.w400),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 2),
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
                              fillColor: Colors.white,
                              border: InputBorder.none,
                              hintText: "monemail@gmail.com",
                              suffixIcon: Icon(
                                CupertinoIcons.at,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: size.height * 0.02),
                        Text(
                          "Mot de passe",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium!
                              .copyWith(fontWeight: FontWeight.w400),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 2),
                          child: TextFormField(
                            controller: _passwordController,
                            keyboardType: TextInputType.visiblePassword,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Veuillez entrer votre mot de passse";
                              }
                              return null;
                            },
                            obscureText: isObscureText,
                            maxLength: 50,
                            decoration: InputDecoration(
                              fillColor: Colors.white,
                              border: InputBorder.none,
                              hintText: "xxxxxxxxxxx",
                              suffixIcon: IconButton(
                                icon: const Icon(
                                  Icons.lock,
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
                        SizedBox(height: size.height * 0.02),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                  activeColor: Colors.blueGrey,
                                  value: rememberMe,
                                  onChanged: (value) {
                                    setState(() {
                                      rememberMe = value!;
                                    });
                                  },
                                ),
                                const Text("Se souvenir"),
                              ],
                            ),
                            Container(
                              margin: const EdgeInsets.only(bottom: 8.0),
                              // Ajoutez un espace de 8 pixels en bas
                              child: const DecoratedBox(
                                decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                          color: Colors.black, width: 1.0)),
                                ),
                                child: Text(
                                  "Mot de Passe oublié",
                                  style: TextStyle(
                                      // Le style du texte (couleur, taille de police, etc.) peut être défini ici
                                      ),
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: size.height * 0.02),
                        Align(
                          alignment: Alignment.center,
                          child: AppButton(
                            label: "Se connecter",
                            isLoading: isLoading,
                            onPressed: () {
                              if (isLoading) return;

                              if (!_formKey.currentState!.validate()) {
                                scaffoldMessenger(
                                    context, "Formulaire invalide");
                                return;
                              }
                              BlocProvider.of<AuthentificationBloc>(context)
                                  .add(
                                SubmitLoginShopEvent(
                                  login: _emailController.text,
                                  password: StringUtil.hashValue(
                                      _passwordController.text.toString()),
                                  rememberMe: true,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  Future<void> checkIfAlreadyLoggedIn() async {
    bool hasToken = await AppRepository().hasToken();
    bool hasShop = false; //await AppRepository().hasShop();

    if (hasShop) {
      print('has hasShop');
      Navigator.pushReplacementNamed(context, RouterGenerator.home);
    } else {
      if (hasToken) {
        print('has token');
        Navigator.pushReplacementNamed(
            context, RouterGenerator.listeShopCustomer);
      }
    }
  }
}
