import 'package:flutter/material.dart';

import 'base_app_bar.dart';

class BaseScaffoldConfigs {
  final BaseAppBar? appBar;
  final Widget? body;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final Widget? endDrawer;
  final Color? backgroundColor;
  final bool resizeToAvoidBottomInset;
  final bool extendBodyBehindAppBar;
  final EdgeInsetsGeometry? padding;

  const BaseScaffoldConfigs({
    this.appBar,
    this.body,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.bottomNavigationBar,
    this.drawer,
    this.endDrawer,
    this.backgroundColor,
    this.resizeToAvoidBottomInset = true,
    this.extendBodyBehindAppBar = false,
    this.padding,
  });
}

class BaseScaffold extends StatelessWidget {
  final BaseScaffoldConfigs configs;

  const BaseScaffold({super.key, required this.configs});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: configs.appBar,
      backgroundColor: configs.backgroundColor,
      resizeToAvoidBottomInset: configs.resizeToAvoidBottomInset,
      extendBodyBehindAppBar: configs.extendBodyBehindAppBar,
      floatingActionButton: configs.floatingActionButton,
      floatingActionButtonLocation: configs.floatingActionButtonLocation,
      bottomNavigationBar: configs.bottomNavigationBar,
      drawer: configs.drawer,
      endDrawer: configs.endDrawer,
      body: configs.padding != null
          ? Padding(padding: configs.padding!, child: configs.body)
          : configs.body,
    );
  }
}
