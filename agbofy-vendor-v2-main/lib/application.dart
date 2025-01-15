import 'package:agbofy_merchant_app/core/state_manager/bloc/authentification_bloc.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/profile_user_bloc.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/shop_bloc.dart';
import 'package:agbofy_merchant_app/core/state_manager/order_bloc.dart';
import 'package:agbofy_merchant_app/layout/layout.dart';
import 'package:agbofy_merchant_app/security_screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Brightness, SystemUiOverlayStyle;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/GlobalTranslations.dart';
import 'core/router_generator.dart';
import 'core/state_manager/bloc/article_bloc.dart';
import 'core/state_manager/bloc/category_bloc.dart';
import 'core/state_manager/bloc/logout_shop_bloc.dart';
import 'core/state_manager/bloc/manage_shop_bloc.dart';
import 'core/state_manager/bloc/delivery_man_bloc.dart';
import 'core/state_manager/bloc/forgot_password_bloc.dart';
import 'core/state_manager/theme.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

class Application extends StatefulWidget {
  const Application({super.key});

  @override
  State<Application> createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => AuthentificationBloc()),
        BlocProvider(create: (context) => ProfileBloc()),
        BlocProvider(create: (context) => ManageShopBloc()),
        BlocProvider(create: (context) => ShopBloc()),
        BlocProvider(create: (context) => CategoryBloc()),
        BlocProvider(create: (context) => ArticleBloc()),
        BlocProvider(create: (context) => DeliveryManBloc()),
        BlocProvider(create: (context) => ForgotPasswordBloc()),
        BlocProvider(create: (context) => LogoutShopBloc()),
        BlocProvider(create: (context) => OrderBloc()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeData>(
        builder: (_, theme) {
          return ScreenUtilInit(
            designSize: const Size(360, 690),
            //Adapter la taille des ecritures en fonction de la taille des ecrans
            minTextAdapt: true,
            splitScreenMode: true,
            child: AnnotatedRegion(
              value: const SystemUiOverlayStyle(
                statusBarColor: Colors.white,
                statusBarIconBrightness: Brightness.dark,
              ),
              child: MaterialApp(
                localizationsDelegates: [
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                theme: theme,
                supportedLocales: translate.supportedLocales(),
                themeAnimationCurve: Curves.slowMiddle,
                debugShowCheckedModeBanner: false,
                initialRoute: RouterGenerator.loginRoute,
                onUnknownRoute: (settings) {
                  return MaterialPageRoute(
                      builder: (context) =>
                          const Layout(pageScreen: LoginScreen()));
                },
                navigatorObservers: [routeObserver],
                onGenerateRoute: (RouteSettings setting) {
                  return RouterGenerator.navigate(setting);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
