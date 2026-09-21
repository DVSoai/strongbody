import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../config/base_config.dart';
import '../di/injector.dart';
import '../localization/app_locales.dart';
import '../utils/app_logger.dart';

Future<void> bootstrap(Widget Function() appBuilder) async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    AppLogger.e('FlutterError', details.exception, details.stack);
  };

  BaseConfig.printConfig();

  await EasyLocalization.ensureInitialized();
  await configureDependencies();

  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supported,
      path: AppLocales.translationsPath,
      fallbackLocale: AppLocales.fallback,
      child: appBuilder(),
    ),
  );
}
