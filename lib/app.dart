import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'common/widgets/network_banner.dart';
import 'core/config/base_config.dart';
import 'core/di/injector.dart';
import 'core/network/network_cubit.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter();

    return BlocProvider<NetworkCubit>(
      create: (_) => NetworkCubit(sl()),
      child: MaterialApp.router(
        title: BaseConfig.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: appRouter.config(),
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        builder: (context, child) => NetworkBanner(child: child ?? const SizedBox.shrink()),
      ),
    );
  }
}
