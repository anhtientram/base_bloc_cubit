---
name: create-feature-module
description: >-
  Guides the creation of a new feature module following Clean Architecture
  (domains, data, presentations with screen/components/cubit/models), DI
  registration, l10n, routing, and tests. Use when the user asks to add a new
  screen, feature, or module to the app.
---

# Create Feature Module

Quy trình chuẩn để dựng một feature `<feature>` hoàn chỉnh (tham chiếu mẫu: `lib/**/sample/`).

## Prerequisites

Đọc trước `.agents/rules/01-clean-architecture.md`, `.agents/rules/02-presentation-bloc-cubit.md`, và `.agents/rules/03-error-handling.md`.

## Steps

### 0. Sinh khung tự động bằng Mason (Ưu tiên hàng đầu để tiết kiệm token & đồng nhất 100%)
1. Kiểm tra `mason` (hoặc `$HOME/.pub-cache/bin/mason`) và brick `feature_clean_bloc` có sẵn chưa (`mason ls` hoặc `mason ls -g`).
2. Nếu khả dụng, chạy 1 lệnh sau để sinh toàn bộ 17 file chuẩn (`domains` gồm `enums` + `entities` + `repository` + `usecase`, `data`, `presentations` 4 phần kèm `components/widgets/`, `test`):
   ```bash
   mason make feature_clean_bloc --name <feature_snake_case> --on-conflict skip
   ```
3. Sau khi Mason sinh xong khung: **bỏ qua việc tạo file tay** ở Bước 1, 2, 4; chỉ mở file vừa sinh để cập nhật trường dữ liệu, endpoint (`api_endpoints.dart`), đăng ký `*Api` vào `lib/core/di/remote_api_module.dart`, hoàn thiện UI/l10n/routes và chạy `build_runner`.
4. Chỉ làm thủ công theo Bước 1–4 bên dưới nếu máy chưa cài `mason` hoặc chưa có brick `feature_clean_bloc`.

### 1. Tầng Domain (`lib/domains/`)
1. Tạo `lib/domains/entities/<feature>/<feature>_enums.dart`: tách riêng toàn bộ enum nghiệp vụ của feature (kèm `fromRaw(...)` / helper getters thuần Dart) để `Mapper` ở tầng `data` và `UI Model` / `Components` ở tầng `presentations` dùng chung dễ dàng.
2. Tạo `lib/domains/entities/<feature>/<feature>_entities.dart` (và `<feature>_params.dart` nếu nhiều params): các class entity đặt tên **số ít** (`*Entity`, dùng `Equatable`, có thể `export '<feature>_enums.dart';`).
3. Tạo `lib/domains/repositories/<feature>/<feature>_repository.dart`: `abstract interface class <Feature>Repository` trả về `AsyncEither<T>`.
4. Tạo từng UseCase trong `lib/domains/usecases/<feature>/<action>_usecase.dart`, gắn `@lazySingleton`.

### 2. Tầng Data (`lib/data/`)
1. Thêm endpoint vào `lib/data/data_source/remote/api_endpoints.dart` (và query/path params vào `hardcode_params.dart` nếu cần).
2. Tạo DTO Request/Response gắn `@JsonSerializable()` trong `lib/data/models/request/<feature>/` và `lib/data/models/response/<feature>/`.
3. Tạo `lib/data/data_source/remote/<feature>/<feature>_api.dart` (`@RestApi()`), đăng ký trong `lib/core/di/remote_api_module.dart`.
4. Tạo `<feature>_remote_data_source.dart` (`@lazySingleton`), bọc call chuẩn `BaseResponse<T>` bằng `ApiResponseGuard.run` / `ApiResponseGuard.runRequired` (chỉ dùng `ResultUtils.guardRemote` cho endpoint không bọc `BaseResponse`).
5. Tạo `lib/data/mapper/<feature>/<feature>_mapper.dart` (DTO ↔ Entity/Request).
6. Tạo `lib/data/repositories/<feature>/<feature>_repository_impl.dart` gắn `@LazySingleton(as: <Feature>Repository)`.

### 3. Sinh code DI, JSON, Retrofit
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Tầng Presentations (`lib/presentations/pages/<feature>/`)
Tạo đủ 4 thư mục/file:
1. `models/<feature>_model.dart` (`Equatable`) + `models/<feature>_presentations_mapper.dart`, và tạo thêm `models/<feature>_localization.dart` (`extension <Feature>LocalizationX on AppLocalization`) nếu feature có domain enum cần hiển thị nhãn đa ngôn ngữ trên UI.
2. `cubit/<feature>_cubit.dart` + `cubit/<feature>_state.dart` (`part of`) — hoặc `bloc/` nếu có search debounce / load-more / concurrent events.
   - **Kiểm tra:** tuyệt đối không import `flutter/material.dart`, `AppLocalization`, `SnackBarHelper`, `AppNavigator`.
   - Lưu `errorMessage: failure.message` + `action` khi `left(failure)`.
3. `components/<feature>_view.dart` (bố cục chính) + `components/widgets/` (các widget con nhỏ của riêng module, ví dụ `<feature>_item_card.dart`; tái sử dụng `lib/presentations/widgets/` và `AppSpacing.s*` / `AppColors` / `AppRadius`).
4. `<feature>_screen.dart`: `BlocProvider` + `BlocConsumer`, xử lý `SnackBarHelper.error` với ưu tiên `AppStringUtils.nullIfBlank(state.errorMessage) ?? fallbackL10n`.

### 5. L10n & Routing
1. Thêm khóa vào cả `lib/l10n/intl_vi.arb` và `lib/l10n/intl_en.arb`, chạy:
   ```bash
   dart run intl_utils:generate
   ```
2. Khai báo route mới bằng `@TypedGoRoute<...>(path: ...)` kế thừa `AppRouteData with $<RouteName>` trong `lib/presentations/routes.dart` (nếu tạo từ `mason make feature_clean_bloc`, hook `post_gen.dart` đã tự chèn sẵn route mặc định — chỉ cần sửa `path`/params nếu cần), sau đó chạy `dart run build_runner build --delete-conflicting-outputs`.

### 6. Viết Test & Verify
1. Tạo `test/<feature>/<feature>_cubit_test.dart` dùng `bloc_test` + `mocktail` (test success, API error message, và fallback `Failure(null)`).
2. Chạy workflow `verify-quality-gate` để xác nhận `flutter analyze` và `flutter test` pass 100%.
