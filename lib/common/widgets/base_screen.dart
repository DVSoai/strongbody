import 'package:flutter/material.dart';

class BaseScreen extends StatelessWidget {
  final Widget Function() scaffoldBuilder;
  final bool canPop;
  final void Function(bool didPop)? onPopInvoked;

  const BaseScreen({
    super.key,
    required this.scaffoldBuilder,
    this.canPop = true,
    this.onPopInvoked,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: canPop,
      onPopInvokedWithResult: (didPop, _) => onPopInvoked?.call(didPop),
      child: scaffoldBuilder(),
    );
  }
}
