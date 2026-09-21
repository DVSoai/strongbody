import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/base_app_bar.dart';
import '../../../../common/widgets/base_scaffold.dart';
import '../../../../common/widgets/base_screen.dart';
import '../../../../common/widgets/strongbody_web_view.dart';

@RoutePage()
class WebViewPage extends StatelessWidget {
  final String url;
  final String? title;

  const WebViewPage({super.key, required this.url, this.title});

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      scaffoldBuilder: () => BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: BaseAppBar(title: title),
          body: StrongBodyWebView(url: url),
        ),
      ),
    );
  }
}
