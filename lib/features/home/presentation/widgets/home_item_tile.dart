import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/home_item_entity.dart';

class HomeItemTile extends StatelessWidget {
  final HomeItemEntity item;

  const HomeItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        title: Text(item.title, style: AppTextStyles.heading2),
        subtitle: Text(item.description, style: AppTextStyles.body),
      ),
    );
  }
}
