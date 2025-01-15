
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../constants.dart';
import '../core/RouterGenerator.dart';
import '../core/states_manages/ThemeBloc.dart';
import '../core/states_manages/blocs/shop_config_bloc.dart';
import '../core/states_manages/blocs/shop_infos_bloc.dart';
import '../main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  bool hasToken = false;
  bool startAnimated = true;
  bool loading = false;
  bool error = false;
  String? errorMessage;
  String loadingText = "Configuration";

  @override
  void initState() {
    super.initState();
    BlocProvider.of<ShopConfigBloc>(context)
        .add(LoadShopConfigEvent(domainName));
  }

  @override
  void dispose() {
    super.dispose();
  }

  onDoneLoading() async {
    Navigator.of(context).pushReplacementNamed(RouterGenerator.homeRoute);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return MultiBlocListener(
      listeners: [
        BlocListener<ShopConfigBloc, ShopConfigState>(
          listener: (context, state) {
            setState(() {
              loading = state is ShopConfigInitial;
            });
            setState(() {
              error = state is ShopConfigErrorState;
            });

            if (state is ShopConfigLoadedState) {
              BlocProvider.of<ShopInfosBloc>(context).add(LoadShopInfosEvent());
            }

            if (state is ShopConfigErrorState) {
              errorMessage = state.message;
            }
          },
        ),
        BlocListener<ShopInfosBloc, ShopInfosState>(
          listener: (context, state) {
            setState(() {
              loading = state is ShopInfosInitial;
              loadingText = "Charge les informations de la boutique";
            });
            setState(() {
              error = state is ShopInfosErrorState;
            });

            if(state is ShopInfosLoadedState){
              context.read<ThemeCubit>().updateColors(state.shop);
               onDoneLoading();
            }
          },
        ),
      ],
      child: Material(
        child: AnnotatedRegion<SystemUiOverlayStyle>( 
          value: const SystemUiOverlayStyle(
              statusBarIconBrightness: Brightness.dark,
              statusBarColor: Colors.transparent),
          child: Stack(
            children: [
              Positioned(
                left: 120,
                right: 120,
                top: 0,
                bottom: 20,
                child: AnimatedContainer(
                  alignment: Alignment.center,
                  duration: const Duration(seconds: 3),
                  width: MediaQuery.of(context).size.width *
                      (startAnimated ? .5 : .0),
                  height: MediaQuery.of(context).size.width *
                      (startAnimated ? .5 : .0),
                  child: Image.asset(
                    "assets/logos/logo.png",
                    height: size.height / 4,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                left: 0,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("$loadingText"),
                    SizedBox(
                      height: 20,
                    ),
                    LinearProgressIndicator(
                      color: primaryColor,
                    ),
                  ],
                ),
              ),
              const Positioned(
                bottom: 20,
                right: 0,
                left: 0,
                child: Column(
                  children: [
                    Text(
                      "",
                    ),
                  ],
                ),
              ),
              Positioned.fill(
                child: Visibility(
                  visible: error,
                  child: Container(
                    padding: const EdgeInsets.all(defaultPadding),
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Lottie.asset(
                          "assets/animations/error.zip",
                          height: size.height / 4,
                        ),
                        Center(
                          child: Text(
                              "${errorMessage ?? "Nous revenons bientôt"}",
                              textAlign: TextAlign.justify),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
