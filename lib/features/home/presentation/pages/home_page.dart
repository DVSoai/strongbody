import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/enums/view_status.dart';
import '../../../../common/widgets/app_empty_view.dart';
import '../../../../common/widgets/app_error_view.dart';
import '../../../../common/widgets/base_app_bar.dart';
import '../../../../common/widgets/base_scaffold.dart';
import '../../../../common/widgets/base_screen.dart';
import '../../../../common/widgets/strongbody_list_view.dart';
import '../../../../core/di/injector.dart';
import '../../domain/usecases/get_home_items_usecase.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/home_item_tile.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(sl<GetHomeItemsUseCase>())..loadHomeItems(),
      child: BaseScreen(
        scaffoldBuilder: () => BaseScaffold(
          configs: BaseScaffoldConfigs(
            appBar: BaseAppBar(title: 'home.title'.tr(), showBackButton: false),
            body: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                switch (state.status) {
                  case ViewStatus.initial:
                  case ViewStatus.loading:
                    return const Center(child: CircularProgressIndicator());
                  case ViewStatus.failure:
                    return AppErrorView(
                      message: state.errorMessage ?? 'common.error_generic'.tr(),
                      onRetry: () => context.read<HomeCubit>().loadHomeItems(),
                    );
                  case ViewStatus.empty:
                    return AppEmptyView(message: 'common.no_data'.tr());
                  case ViewStatus.success:
                    return StrongBodyListView(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      itemCount: state.items.length,
                      itemBuilder: (context, index) => HomeItemTile(item: state.items[index]),
                      onRefresh: () => context.read<HomeCubit>().loadHomeItems(),
                    );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
