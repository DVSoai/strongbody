import 'package:flutter/material.dart';

import '../../core/theme/app_text_styles.dart';

class AppEmptyView extends StatelessWidget {
  final String message;
  final IconData icon;

  const AppEmptyView({super.key, this.message = 'Không có dữ liệu', this.icon = Icons.inbox_outlined});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: Colors.grey),
          const SizedBox(height: 12),
          Text(message, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
