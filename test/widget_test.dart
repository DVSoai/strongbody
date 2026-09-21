import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:strongbody/app.dart';
import 'package:strongbody/core/error/failures.dart';
import 'package:strongbody/core/localization/app_locales.dart';
import 'package:strongbody/features/home/domain/entities/home_item_entity.dart';
import 'package:strongbody/features/home/domain/repositories/home_repository.dart';
import 'package:strongbody/features/home/domain/usecases/get_home_items_usecase.dart';
import 'package:strongbody/shared/services/connectivity_service.dart';

class _FakeHomeRepository implements HomeRepository {
  @override
  Future<Either<Failure, List<HomeItemEntity>>> getHomeItems() async => const Right([]);
}

class _FakeConnectivityService implements ConnectivityService {
  @override
  Future<bool> get isConnected async => true;

  @override
  Stream<bool> get onStatusChange => const Stream.empty();
}

void main() {
  setUp(() => GetIt.instance.reset());

  testWidgets('App boots through splash into home without errors', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();

    final sl = GetIt.instance;
    sl.registerLazySingleton<ConnectivityService>(() => _FakeConnectivityService());
    sl.registerLazySingleton<HomeRepository>(() => _FakeHomeRepository());
    sl.registerLazySingleton<GetHomeItemsUseCase>(() => GetHomeItemsUseCase(sl()));

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppLocales.supported,
        path: AppLocales.translationsPath,
        fallbackLocale: AppLocales.fallback,
        child: const App(),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();

    expect(find.text('home.title'.tr()), findsOneWidget);
  });
}
