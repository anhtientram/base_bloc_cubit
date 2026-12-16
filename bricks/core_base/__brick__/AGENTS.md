---
summary: Quy ước kiến trúc Clean Architecture + BLoC/Cubit, xử lý lỗi, tái sử dụng UI và quy trình làm việc bắt buộc cho toàn bộ repository base và các dự án kế thừa từ base này.
---

# AGENTS.md — Quy chuẩn Base Flutter (`Clean Architecture + BLoC/Cubit`)

Repository này là **project base chuẩn** để tái sử dụng cho nhiều dự án Flutter. Mọi thay đổi, tính năng mới hoặc chuyển giao từ thiết kế UI đều **bắt buộc** tuân thủ quy chuẩn bên dưới.

## 1. Công nghệ & Hạ tầng chuẩn

- **Kiến trúc:** Clean Architecture (`domains` / `data` / `presentations`) + local package `core/`.
- **State Management:** `flutter_bloc` (`Cubit` mặc định cho luồng tuyến tính/CRUD; `Bloc` cho search debounce, multi-filter, phân trang đồng thời).
- **DI & Codegen:** `get_it` + `injectable`, `Dio` + `Retrofit`, `json_serializable`, `go_router_builder`, `flutter_gen_runner`, `intl_utils`.
- **Routing & UI:** `go_router` + `go_router_builder` (`@TypedGoRoute` / `AppRouteData` + `AppNavigator`), `flutter_screenutil`, `AppColors` / `AppTextStyle` / `AppSpacing` (`s2`..`s96`) / `AppRadius`.
- **Testing:** `flutter_test`, `bloc_test`, `mocktail`.

## 2. 11 Quy tắc bất di bất dịch

1. **Đúng tầng Clean Architecture:** `domains` thuần Dart; `data` phụ thuộc `domains`; `presentations` phụ thuộc `domains`, **cấm** import `data/models`, `data/data_source` hay `Dio`/`Retrofit` trực tiếp vào UI hoặc Cubit/Bloc. Trong `lib/domains/entities/<feature>/`, luôn tách riêng file enum (`<feature>_enums.dart`, có thể `export` kèm từ `<feature>_entities.dart`) để `Mapper` (tầng `data`) và `UI Model` / `Components` (tầng `presentations`) dùng chung trực tiếp; đặt tên class Entity ở **số ít** (`*Entity`, ví dụ `SampleItemEntity`, `AuthUserEntity`), còn tên file giữ số nhiều (`<feature>_entities.dart`, `<feature>_enums.dart`, `<feature>_params.dart`) khi gom nhiều class cùng loại. (Xem `.agents/rules/01-clean-architecture.md`)
2. **Tách 4 phần trong `presentations/pages/<feature>/`:** Bắt buộc tách `<feature>_screen.dart`, `components/` (gồm `<feature>_view.dart` và `components/widgets/` cho các widget con nhỏ của riêng module), `cubit/` (hoặc `bloc/`), và `models/`. (Xem `.agents/rules/02-presentation-bloc-cubit.md`)
3. **Cubit/Bloc tuyệt đối không chứa UI/ngôn ngữ:** Không import `flutter/material.dart`, `BuildContext`, `Widget`, `AppLocalization`, `SnackBarHelper`, `AppNavigator`, hay `WidgetUtils` trong `cubit/` hoặc `bloc/`.
4. **Ưu tiên lỗi API → Fallback custom ở UI:** `RemoteDataSource` dùng `ApiResponseGuard.run` / `ApiResponseGuard.runRequired` cho endpoint bọc `BaseResponse<T>` (và `ResultUtils.guardRemote` cho endpoint không bọc) để giữ `message` từ API; Cubit giữ nguyên `failure.message`; Screen/View hiển thị `AppStringUtils.nullIfBlank(state.errorMessage) ?? fallbackL10n`. (Xem `.agents/rules/03-error-handling.md`)
5. **Audit dùng chung trước khi code UI:** Khi nhận thiết kế (Figma/ảnh), luôn kiểm tra `lib/presentations/widgets/`, `lib/core/themes/` và `core/lib/utils/` trước để tái sử dụng hoặc mở rộng widget có sẵn. (Xem `.agents/rules/04-ui-reuse-and-customizable-widgets.md`)
6. **Widget dùng chung phải tùy biến được:** Không gán cứng màu sắc, chiều cao, padding, radius hoặc text style trong shared widgets; luôn nhận optional override params và fallback về theme/token.
7. **Không hardcode text hay token:** Toàn bộ chuỗi hiển thị phải đi qua `AppLocalization` (`intl_vi.arb` + `intl_en.arb`); màu/cỡ/bo góc đi qua `AppColors`, `AppSpacing.s*`, `AppRadius`, `AppTextStyle`.
8. **Import tương đối trong `lib/`:** Dùng relative import giữa các file trong `lib/` (tránh `package:<tên_app>/...`) để dễ clone/chuyển sang project mới hoặc đóng gói Mason.
9. **Không sửa tay & không push file generated lên Git; luôn giữ `core/` sạch:** Không chỉnh sửa tay và **cấm** commit/push `*.g.dart` (bao gồm `routes.g.dart` do `go_router_builder` sinh — luôn chạy `build_runner` sau khi thêm/sửa `@TypedGoRoute`), `*.freezed.dart`, `*.config.dart`, `lib/core/gen/`, `lib/l10n/gen/` (đã chặn trong `.gitignore`; sau khi `clone`/`pull` tự chạy `intl_utils` + `build_runner`); không đưa nghiệp vụ đặc thù hoặc pub nặng không dùng chung vào `core/`. (Xem `.agents/rules/05-di-codegen-testing-and-base-hygiene.md`)
10. **Quality Gate bắt buộc:** Mỗi task chỉ được coi là xong khi `dart run build_runner build`, `flutter analyze` (`core/` và root = 0 issues) và `flutter test` đều pass.
11. **Luôn sinh khung bằng Mason trước khi tạo feature/module mới:** Bất kể tạo full feature hay mới triển khai trước tầng `domains`/`data`, nếu khung thư mục `<feature>` chưa tồn tại thì **bắt buộc** kiểm tra `mason` (hoặc `$HOME/.pub-cache/bin/mason`) và chạy `mason make feature_clean_bloc --name <feature_snake_case> --on-conflict skip` trước để sinh khung chuẩn, rồi chỉnh sửa trên file đã sinh (chỉ viết tay từ đầu khi máy chưa cài `mason` hoặc chưa có brick `feature_clean_bloc`). Nếu user chỉ yêu cầu triển khai trước `domains`/`data`, giữ hoặc dọn phần `presentations/pages/<feature>/` trống theo phạm vi task.

## 3. Tiến trình làm việc chuẩn (Workflow)

1. **Đọc ngữ cảnh & Rules:** Kiểm tra `AGENTS.md`, `.agents/rules/*.md` và module mẫu `sample` (`lib/**/sample/`).
2. **Chọn đúng Skill theo loại việc** trong `.agents/skills/`:
   - Tạo feature mới hoàn chỉnh → `create-feature-module` (**ưu tiên chạy `mason make feature_clean_bloc --name <feature>` trước** để sinh sẵn khung 17 file gồm cả `components/widgets/`, tránh viết tay boilerplate)
   - Dựng màn hình từ design / Figma → `design-to-flutter-ui`
   - Đấu nối REST API mới → `integrate-rest-api`
   - Rà soát trước khi hoàn thành / commit → `verify-quality-gate`
3. **Thực thi theo chiều Clean:** `Domain` (Enum, Entity, Params, Repo interface, UseCase) → `Data` (API, DTO, DataSource, Mapper, RepoImpl) → `Codegen` (`build_runner`) → `Presentation` (`models`, `cubit/bloc`, `components`, `screen`) → `Routes` & `l10n` → `Tests`.
4. **Chạy Quality Gate** trước khi báo cáo kết quả.

## 4. Lệnh thường dùng

```bash
# Sinh nhanh khung feature Clean Architecture + Cubit + Test (ưu tiên dùng khi tạo feature mới)
mason make feature_clean_bloc --name <feature_snake_case>

# Cài dependencies (chạy cho core trước nếu có sửa core/pubspec.yaml)
cd core && flutter pub get && cd .. && flutter pub get

# Sinh l10n từ intl_vi.arb / intl_en.arb
dart run intl_utils:generate

# Sinh code DI (injectable), JSON, Retrofit, Assets
dart run build_runner build --delete-conflicting-outputs

# Kiểm tra tĩnh toàn dự án
cd core && flutter analyze && cd .. && flutter analyze

# Chạy toàn bộ unit & widget tests
flutter test
```
