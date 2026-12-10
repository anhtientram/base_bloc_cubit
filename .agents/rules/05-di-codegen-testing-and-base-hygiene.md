---
summary: Quy tắc DI (get_it/injectable), tối ưu build_runner, yêu cầu test tối thiểu và kỷ luật giữ project base luôn sạch sẽ.
---

# Rule 05: DI, Codegen, Testing & Kỷ luật Base

## 1. Dependency Injection (`get_it` + `injectable`)

- Retrofit API (`@RestApi()`): khai báo getter `@lazySingleton` trong `lib/core/di/remote_api_module.dart`.
- `RemoteDataSource`, `RepositoryImpl`, `UseCase`: đánh dấu `@lazySingleton` hoặc `@LazySingleton(as: <Interface>)` trực tiếp trên class.
- `Cubit` / `Bloc`: đăng ký `@injectable` (factory — tạo mới theo vòng đời màn hình) hoặc khởi tạo trong `BlocProvider(create: (_) => ...)` với UseCase lấy từ `getIt<...>()`.
- Khi chuyển một feature từ Demo/Mock Repository sang Real API Repository: chuyển `@LazySingleton(as: ...)` sang `*RepositoryImpl` và gỡ khỏi `*DemoRepository` (hoặc dùng `Environment('dev'/'prod')` của `injectable`).

## 2. Codegen & `build.yaml`

- **Tuyệt đối không sửa tay** các file sinh tự động: `*.g.dart`, `lib/di.config.dart`, `lib/core/gen/assets.gen.dart`, `lib/l10n/gen/**`.
- Đặt file đúng vị trí để khớp `build.yaml` (giúp `build_runner` chạy nhanh):
  - `@JsonSerializable()` → đặt trong `lib/data/models/**.dart`.
  - `@RestApi()` → đặt trong `lib/data/data_source/remote/**_api.dart`.
  - `@TypedGoRoute(...)` → đặt trong `lib/presentations/routes.dart` (hoặc `lib/presentations/routes/**.dart`), kế thừa `AppRouteData with $<RouteName>`, điều hướng qua `AppNavigator`.
- Lưu ý dependency trên Dart SDK `3.12.x`: `go_router_builder: ^4.5.0` cần pin `source_helper: '>=1.3.4 <1.4.0'` trong `dev_dependencies` để tránh xung đột `ExecutableElementExtension.qualifiedName` với `source_helper >=1.4.0` (có thể bỏ pin khi nâng lên Dart SDK `>=3.13.0` và `go_router_builder >=4.5.2`).
- Sau khi thêm/sửa `@JsonSerializable`, `@RestApi`, `@TypedGoRoute`, `@injectable`/`@lazySingleton`, hoặc `.arb`:
  ```bash
  dart run intl_utils:generate
  dart run build_runner build --delete-conflicting-outputs
  ```

### Chặn push file generated lên Git
- Toàn bộ file sinh tự động ở tầng app (`*.g.dart`, `*.freezed.dart`, `*.config.dart`, `lib/core/gen/`, `lib/l10n/gen/`) đều nằm trong `.gitignore` để tránh conflict merge và rác commit.
- *(Riêng `core/lib/locales/generated/` giữ lại trên Git vì package `core/` không có cấu hình `l10n.yaml`/`intl_utils` riêng để tự sinh lại.)*
- **Cấm** dùng `git add -f` để đẩy các file generated tầng app lên Git. Khi vừa `git clone`, `git pull`, hoặc đổi nhánh, chạy 2 lệnh codegen ở trên để tái tạo local.

## 3. Tiêu chuẩn Testing tối thiểu

- **Unit test (`bloc_test` + `mocktail`)** cho mọi `Cubit`/`Bloc` mới:
  - Case load/action thành công.
  - Case API trả lỗi có `Failure('Server message')` → verify state giữ nguyên `errorMessage: 'Server message'`.
  - Case lỗi không có message `Failure(null)` → verify state phát `errorMessage: null` để Screen dùng fallback l10n.
- **Widget test** cho các luồng UI chính:
  - Set `GoogleFonts.config.allowRuntimeFetching = false;` trong `setUpAll`.
  - Bọc widget bằng `ScreenUtilInit` + `MaterialApp` có `AppLocalization.delegate` và `AppLocalizations.delegate`.
  - Dùng `pumpAndSettle()` sau khi khởi tạo để hoàn tất load localization delegate.

## 4. Kỷ luật giữ Base sạch (`core/` & `pubspec.yaml`)

- Chỉ đưa vào `core/` những thành phần **thực sự dùng chung cho mọi app** (network base, storage, env, formatter, validator, failure/either, spacing/radius tokens).
- Không cài thêm pub nặng mang tính đặc thù nghiệp vụ (camera, MLKit, PDF, Excel, RichText...) vào `base_bloc_cubit` nếu không phục vụ mẫu chung; chỉ cài ở dự án thực tế phát sinh nhu cầu.
- Trước khi kết thúc bất kỳ thay đổi nào trên base, đảm bảo không còn import chết, unused dependency, hoặc tên thương hiệu/domain dự án cụ thể.
