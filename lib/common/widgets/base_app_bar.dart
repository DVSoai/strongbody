import 'package:flutter/material.dart';

import '../../core/config/base_config.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class BaseAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? customTitle;
  final TextStyle? titleTextStyle;
  final bool centerTitle;
  final bool automaticallyImplyLeading;
  final bool showBackButton;
  final VoidCallback? onBack;
  final Widget? leading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double elevation;

  const BaseAppBar({
    super.key,
    this.title,
    this.customTitle,
    this.titleTextStyle,
    this.centerTitle = true,
    this.automaticallyImplyLeading = true,
    this.showBackButton = true,
    this.onBack,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.elevation = 0,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: customTitle ??
          Text(
            title ?? BaseConfig.appName,
            style: titleTextStyle ?? AppTextStyles.heading2,
          ),
      centerTitle: centerTitle,
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading: showBackButton
          ? leading ?? BackButton(onPressed: onBack ?? () => Navigator.of(context).maybePop())
          : leading,
      actions: actions,
      backgroundColor: backgroundColor ?? AppColors.surface,
      foregroundColor: AppColors.textPrimary,
      elevation: elevation,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
