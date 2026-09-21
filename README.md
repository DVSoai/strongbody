# StrongBody

Base project Flutter cho StrongBody - **1 repo duy nhất** (không micro-frontend
đa repo), theo Clean Architecture, quy ước bám sát codebase tendoo.

## 🏗️ Stack

### 📦 Core

- **State management**: `flutter_bloc` (Cubit)
- **DI**: `get_it` + `injectable` (`@lazySingleton`, `@injectable`, `@module`)
- **Error handling**: `dartz` (`Either<Failure, T>`)
- **Routing**: `auto_route`
- **API layer**: `retrofit` (`@RestApi`, `@GET`/`@POST` service interface)

### 🧩 Data & UI

- **Entities**: `extends Equatable` (không dùng freezed). State/union: `freezed`.
- **Network**: `dio`
- **Pull to refresh / load more**: `easy_refresh`
- **WebView**: `webview_flutter`
- **Animation (Lottie/json)**: `lottie`
- **Loading skeleton**: `shimmer_animation`
- **Share sheet**: `share_plus`

### 🌐 Khác

- **i18n**: `easy_localization` (vi/en, `assets/translations/`)
- **Local storage**: `shared_preferences`
- **Cross-feature pub/sub**: `event_bus`

## 📁 Cấu trúc dự án

Cây thư mục thật của `lib/` (đã ẩn các file generated `.g.dart`/`.freezed.dart`/`.gr.dart`/`.config.dart`):

```
lib/
├── common/                             # Thành phần dùng chung toàn app
│   ├── enums/
│   │   └── view_status.dart            # ViewStatus: initial/loading/success/failure/empty
│   ├── mixin/
│   │   └── strongbody_list_mixin.dart  # IStrongBodyListState<T> + StrongBodyListMixin (pagination)
│   └── widgets/
│       ├── app_button.dart
│       ├── app_empty_view.dart
│       ├── app_error_view.dart
│       ├── app_lottie.dart
│       ├── app_text_field.dart
│       ├── base_app_bar.dart
│       ├── base_scaffold.dart
│       ├── base_screen.dart            # mọi screen: BaseScreen(scaffoldBuilder: () => BaseScaffold(...))
│       ├── network_banner.dart
│       ├── strongbody_list_view.dart   # wrap easy_refresh - không dùng RefreshIndicator trực tiếp
│       ├── strongbody_shimmer_box.dart
│       └── strongbody_web_view.dart
│
├── core/                               # Hạ tầng toàn app, không chứa business logic
│   ├── base/
│   │   ├── base_cubit.dart             # override emit() an toàn + callApi() helper
│   │   └── usecase.dart                # UseCase<Type, Params>
│   ├── config/
│   │   └── base_config.dart            # BaseConfig: environment, baseUrl, app name
│   ├── constants/
│   │   ├── app_constants.dart
│   │   └── asset_paths.dart
│   ├── di/
│   │   ├── injector.dart               # @InjectableInit -> sl.init()
│   │   └── register_module.dart        # @module: SharedPreferences, DioClient
│   ├── error/
│   │   ├── error_mapper.dart           # DioException -> Failure
│   │   └── failures.dart               # Failure extends Equatable (+ errorMessage getter)
│   ├── event_bus/
│   │   ├── app_event_bus.dart
│   │   └── app_events.dart
│   ├── extensions/
│   │   ├── context_extensions.dart
│   │   └── string_extensions.dart
│   ├── init/
│   │   └── app_bootstrap.dart          # chạy trước runApp
│   ├── localization/
│   │   └── app_locales.dart
│   ├── network/
│   │   ├── interceptors/
│   │   │   ├── auth_interceptor.dart
│   │   │   ├── logging_interceptor.dart
│   │   │   └── unauthorized_interceptor.dart
│   │   ├── dio_client.dart
│   │   └── network_cubit.dart          # trạng thái mạng toàn app (banner), KHÔNG dùng cho lỗi từng request
│   ├── router/
│   │   └── app_router.dart             # AutoRouter
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── app_theme.dart
│   └── utils/
│       └── app_logger.dart
│
├── features/                           # Mỗi feature 1 thư mục, theo Clean Architecture
│   ├── home/                           # feature mẫu đầy đủ (data/domain/presentation)
│   │   ├── data/
│   │   │   ├── datasources/remote/
│   │   │   │   └── home_api_service.dart      # @RestApi - repository gọi thẳng, không qua data source layer
│   │   │   ├── mapper/
│   │   │   │   └── home_item_mapper.dart      # static HomeItemMapper.toEntity(dto), null-safe
│   │   │   ├── models/response/
│   │   │   │   └── home_item_dto.dart         # field nullable hết, @JsonSerializable
│   │   │   ├── repositories/
│   │   │   │   └── home_repository_impl.dart  # @LazySingleton(as: HomeRepository)
│   │   │   └── home_module.dart               # @module - cung cấp HomeApiService
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── home_item_entity.dart      # extends Equatable, copyWith viết tay
│   │   │   ├── repositories/
│   │   │   │   └── home_repository.dart
│   │   │   └── usecases/
│   │   │       └── get_home_items_usecase.dart # @injectable
│   │   └── presentation/
│   │       ├── cubit/
│   │       │   ├── home_cubit.dart            # extends BaseCubit<S> - KHÔNG đăng ký trong GetIt
│   │       │   └── home_state.dart
│   │       ├── pages/
│   │       │   └── home_page.dart
│   │       └── widgets/
│   │           └── home_item_tile.dart
│   ├── splash/
│   │   └── presentation/...
│   └── web_view/                       # mở link HTML từ BE (vd: báo cáo chỉ số sức khỏe)
│       └── presentation/...
│
├── shared/                             # Dùng chung giữa nhiều feature, không thuộc riêng feature nào
│   ├── models/
│   │   └── paginated_response.dart
│   └── services/
│       ├── connectivity_service.dart
│       └── local_storage_service.dart
│
├── app.dart                            # MaterialApp.router
└── main.dart                           # entry point, gọi bootstrap()
```

Feature mẫu chạy được: `features/splash`, `features/home`, `features/web_view`.

## ⚙️ Cài đặt

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🚀 Thêm một feature mới

Theo đúng thứ tự data → domain → presentation của `features/home`:

```dart
// 1. domain/entities/xxx_entity.dart - extends Equatable, không freezed
class XxxEntity extends Equatable {
  final String id;
  const XxxEntity({required this.id});

  @override
  List<Object?> get props => [id];
}

// 2. domain/repositories/xxx_repository.dart - interface trả Either
abstract class XxxRepository {
  Future<Either<Failure, List<XxxEntity>>> getXxxList();
}

// 3. domain/usecases/get_xxx_list_usecase.dart
@injectable
class GetXxxListUseCase implements UseCase<List<XxxEntity>, NoParams> {
  final XxxRepository _repository;
  GetXxxListUseCase(this._repository);

  @override
  Future<Either<Failure, List<XxxEntity>>> call(NoParams params) =>
      _repository.getXxxList();
}

// 4. data/datasources/remote/xxx_api_service.dart - retrofit
@RestApi()
abstract class XxxApiService {
  factory XxxApiService(Dio dio, {String? baseUrl}) = _XxxApiService;

  @GET('/xxx')
  Future<List<XxxDTO>> getXxxList();
}

// 5. data/repositories/xxx_repository_impl.dart - gọi thẳng ApiService
@LazySingleton(as: XxxRepository)
class XxxRepositoryImpl implements XxxRepository {
  final XxxApiService _apiService;
  XxxRepositoryImpl(this._apiService);

  @override
  Future<Either<Failure, List<XxxEntity>>> getXxxList() async {
    try {
      final dtos = await _apiService.getXxxList();
      return Right(dtos.map(XxxMapper.toEntity).toList());
    } catch (e) {
      return Left(ErrorMapper.map(e));
    }
  }
}

// 6. presentation/cubit/xxx_cubit.dart - KHÔNG đăng ký GetIt
class XxxCubit extends BaseCubit<XxxState> {
  final GetXxxListUseCase _useCase;
  XxxCubit(this._useCase) : super(const XxxState());

  Future<void> load() => callApi(
        useCase: _useCase,
        param: const NoParams(),
        onSuccess: (items) async => emit(state.copyWith(items: items)),
        onFailure: (f) => emit(state.copyWith(errorMessage: f.errorMessage)),
      );
}

// 7. presentation/pages/xxx_page.dart
@RoutePage()
class XxxPage extends StatelessWidget {
  const XxxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => XxxCubit(sl<GetXxxListUseCase>())..load(),
      child: BaseScreen(
        scaffoldBuilder: () => BaseScaffold(
          configs: BaseScaffoldConfigs(appBar: BaseAppBar(title: 'Xxx')),
        ),
      ),
    );
  }
}
```

Rồi thêm route vào `core/router/app_router.dart` và chạy lại `build_runner`.

## 📝 Quy ước

- Mọi screen dựng qua `BaseScreen(scaffoldBuilder: () => BaseScaffold(configs: BaseScaffoldConfigs(...)))`.
- Mọi cubit extends `BaseCubit<S>`. Dùng `callApi(useCase:, onSuccess:, onFailure:)` thay vì tự await usecase - đã tự chặn `emit` sau khi dispose.
- **Cubit không bao giờ đăng ký trong GetIt.** Chỉ service/repository/usecase đi qua DI; cubit khởi tạo trực tiếp tại `BlocProvider`, ví dụ `BlocProvider(create: (_) => HomeCubit(sl<GetHomeItemsUseCase>())..loadHomeItems())`.
- Repository gọi thẳng `ApiService` (retrofit) - không có lớp remote-data-source trung gian.
- Repository trả `Either<Failure, T>` (`Left`/`Right`), không throw. Dùng `failure.errorMessage` ở tầng UI để lấy chuỗi hiển thị.
- DTO (`data/models/response|request`) mọi field đều nullable, không `required`; mapper tự null-coalesce về giá trị mặc định của entity.
- Lỗi mạng được chuẩn hóa về `Failure` qua `ErrorMapper`; repository không cần tự check connectivity (Dio đã trả `NetworkFailure` khi lỗi kết nối).
- Trạng thái mạng toàn app (banner mất mạng) là `NetworkCubit`, tạo 1 lần ở app root - khác với xử lý lỗi từng request.
- List dùng `StrongBodyListView` (wrap `easy_refresh`), không dùng `RefreshIndicator` trực tiếp.
- Cubit có phân trang thì mixin `StrongBodyListMixin<T, S>` (state implement `IStrongBodyListState<T>`) để dùng `handleRefresh`/`handleLoadMore`, không tự viết lại logic phân trang.
- Loading dạng skeleton dùng `StrongBodyShimmerBox` (`shimmer_animation`).
- Dependency mới cho injectable: gắn annotation lên class (`@lazySingleton`/`@injectable`) hoặc thêm provider vào `@module` (xem `core/di/register_module.dart`, `features/home/data/home_module.dart`) - không tự tay đăng ký trong `injector.dart`.
- Route mới khai báo trong `core/router/app_router.dart`.

## 🔧 Development

```bash
# Chạy codegen sau khi đụng vào @freezed, @JsonSerializable, @RoutePage,
# @RestApi, @lazySingleton/@injectable/@module
flutter pub run build_runner build --delete-conflicting-outputs

# Test
flutter test

# Analyze
flutter analyze

# Run
flutter run
```
