import 'package:agbofy_merchant_app/agbofy/agbofy.dart';
import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:flutter/material.dart' show WidgetsFlutterBinding, runApp;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'application.dart';
import 'core/GlobalTranslations.dart';
import 'core/app_init.dart';
import 'core/locator.dart';
import 'core/repositories/app_repository.dart';
import 'core/state_manager/simple_bloc_observer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await start();
  await translate.init();
  final userRepository = AppRepository();


  setupLocator(userRepository);

  Bloc.observer = SimpleBlocObserver();

  runApp(const Application());
}

Future start() async {
  Agbofy.primaryColor = primaryColor;
  await Agbofy.initialiseConnection(/** default domaine ID */"E1q9CytORA");
  await AppInit.init();
}
