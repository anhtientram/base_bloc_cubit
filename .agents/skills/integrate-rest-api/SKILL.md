---
name: integrate-rest-api
description: >-
  Guides integrating a REST API endpoint end-to-end across Retrofit,
  json_serializable DTOs, ResultUtils.guardRemote, Mapper, Repository, UseCase,
  Cubit/Bloc, and API-first error handling. Use when adding or connecting a
  backend API endpoint.
---

# Integrate REST API

Quy trình đấu nối một endpoint REST API mới theo chuẩn Retrofit + Clean Architecture + ưu tiên thông báo lỗi từ API.

## Prerequisites

Đọc trước `.agents/rules/01-clean-architecture.md`, `.agents/rules/03-error-handling.md`, và `.agents/rules/05-di-codegen-testing-and-base-hygiene.md`.

## Steps

### 0. Sinh khung feature bằng Mason (nếu feature/module chưa tồn tại)
- Trước khi tạo file tay cho một feature mới (kể cả chỉ triển khai trước tầng `domains` + `data`), kiểm tra `mason` (hoặc `$HOME/.pub-cache/bin/mason`) và brick `feature_clean_bloc` (`mason ls` / `mason ls -g`).
- Nếu khả dụng, chạy:
  ```bash
  mason make feature_clean_bloc --name <feature_snake_case> --on-conflict skip
  ```
- Sau đó chỉnh sửa trực tiếp trên khung file vừa sinh ở các bước bên dưới thay vì tự tạo boilerplate bằng tay.

### 1. Khai báo Endpoint & Params
- Thêm path vào `lib/data/data_source/remote/api_endpoints.dart`.
- Thêm tên param dùng chung vào `lib/data/data_source/remote/hardcode_params.dart` (nếu có path/query param lặp lại).

### 2. Tạo Request / Response DTO (`lib/data/models/`)
- Đặt trong `lib/data/models/request/<feature>/` và `lib/data/models/response/<feature>/` để khớp `build.yaml`.
- Gắn `@JsonSerializable()`, khai báo `part '<file>.g.dart';`, `fromJson` & `toJson`.
- Import `../base_response.dart` và khai báo typedef bọc bởi `BaseResponse` (ví dụ `typedef <Feature>ApiResponse = BaseResponse<Object?>;`, `typedef <Feature>ListApiResponse = BaseResponse<List<<Feature>ItemResponse>>;`, `typedef <Feature>PageApiResponse = BaseResponse<PageData<<Feature>ItemResponse>>;`).
- Chỉ dùng `DTO` ở tầng `data`, không đưa vào `domains` hoặc `presentations`.

### 3. Tạo Retrofit API & Đăng ký DI
- Tạo `lib/data/data_source/remote/<feature>/<feature>_api.dart` (tên file kết thúc bằng `_api.dart` để khớp `build.yaml`) với `@RestApi()`.
- **Lưu ý bắt buộc:** `*_api.dart` phải import `../../../models/response/base_response.dart` vì file `.g.dart` là `part of` sẽ sinh `BaseResponse<T>.fromJson(...)`.
- Đăng ký getter `@lazySingleton` trong `lib/core/di/remote_api_module.dart`.

### 4. Tạo RemoteDataSource & Bảo vệ lỗi API
- Tạo `<feature>_remote_data_source.dart` với `@lazySingleton`.
- Bọc mọi method qua `ApiResponseGuard.run` (nếu `data` có thể `null`) hoặc `ApiResponseGuard.runRequired` (nếu bắt buộc có `data`):
  - Tự validate `success == true`, unwrap `data`, và chuyển lỗi BE (`error.code`, `error.message`, `error.details`, `requestId`, `httpStatus`) hoặc lỗi transport (`LocalErrorKind`) thành `Failure`.

### 5. Mapper, Repository & UseCase
- Tạo/cập nhật `lib/data/mapper/<feature>/<feature>_mapper.dart` (DTO → Entity, Params → Request DTO).
- Triển khai `RepositoryImpl` gắn `@LazySingleton(as: <Feature>Repository)` (nếu đang thay cho DemoRepository, nhớ gỡ `@LazySingleton(as: ...)` khỏi DemoRepository).
- Tạo/cập nhật UseCase trong `lib/domains/usecases/<feature>/`.

### 6. Sinh code & Kiểm tra luồng lỗi tại UI
1. Chạy codegen:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
2. Trong `Cubit`/`Bloc`: emit `errorMessage: failure.message` kèm `action` khi nhận `left(failure)`.
3. Trong `Screen`: đảm bảo hiển thị `AppStringUtils.nullIfBlank(state.errorMessage) ?? fallbackL10n`.
4. Kiểm tra lại `AuthenticatedAppBaseRepo`: nếu endpoint là public (không cần token), bổ sung vào `whiteAuthList`.

### 7. Verify
Chạy `flutter analyze` và bổ sung test cho Cubit/Mapper (cover cả case API trả lỗi có message và lỗi `null`).
