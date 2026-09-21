import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class StrongBodyListView extends StatelessWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Widget? separator;
  final EdgeInsetsGeometry? padding;
  final Future<void> Function()? onRefresh;
  final Future<void> Function()? onLoad;
  final ScrollController? controller;
  final EasyRefreshController? refreshController;
  final bool shrinkWrap;

  const StrongBodyListView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.separator,
    this.padding,
    this.onRefresh,
    this.onLoad,
    this.controller,
    this.refreshController,
    this.shrinkWrap = false,
  });

  @override
  Widget build(BuildContext context) {
    final listView = separator != null
        ? ListView.separated(
            controller: controller,
            shrinkWrap: shrinkWrap,
            padding: padding,
            itemCount: itemCount,
            itemBuilder: itemBuilder,
            separatorBuilder: (_, _) => separator!,
          )
        : ListView.builder(
            controller: controller,
            shrinkWrap: shrinkWrap,
            padding: padding,
            itemCount: itemCount,
            itemBuilder: itemBuilder,
          );

    if (onRefresh == null && onLoad == null) return listView;

    return EasyRefresh(
      controller: refreshController,
      header: const ClassicHeader(
        processedDuration: Duration.zero,
        dragText: 'Kéo để làm mới',
        armedText: 'Thả để làm mới',
        readyText: 'Đang làm mới...',
        processingText: 'Đang làm mới...',
        processedText: 'Đã làm mới',
        showMessage: false,
        iconTheme: IconThemeData(color: AppColors.primary),
      ),
      footer: onLoad != null
          ? const ClassicFooter(
              dragText: 'Kéo để tải thêm',
              armedText: 'Thả để tải thêm',
              readyText: 'Đang tải...',
              processingText: 'Đang tải...',
              processedText: 'Đã tải xong',
              noMoreText: 'Không còn dữ liệu',
              showMessage: false,
            )
          : null,
      onRefresh: onRefresh,
      onLoad: onLoad,
      child: listView,
    );
  }
}
