import 'package:kabena/core/NavigationService.dart';
import 'package:get_it/get_it.dart';

import 'package:kabena/core/repositories/AppRepository.dart';

GetIt locator = GetIt.instance;

void setupLocator(AppRepository appRepository) {
  locator.registerLazySingleton(() => NavigationService(appRepository));
}
