---
summary: Quy tắc kiến trúc Clean Architecture, ranh giới phụ thuộc giữa các tầng và chuẩn tổ chức thư mục trong base_bloc_cubit.
---

# Rule 01: Clean Architecture & Ranh giới các tầng

## 1. Cấu trúc thư mục chuẩn

```text
core/                               # Package nội bộ dùng chung mọi dự án
└── lib/
    ├── configs/                    # AppEnvironment (.env.*)
    ├── entities/                   # TokenData
    ├── locales/                    # l10n của riêng core
    ├── remote/                     # AppBaseRepo (Dio + Interceptors + Retry)
    ├── routing/                    # Page transitions
    ├── src/                        # Either, Failure
    ├── storage/                    # AppSecureStorage, AppSP, AppCaching
    ├── themes/                     # AppSpacing (s2..s96), AppRadius
    ├── utils/                      # ResultUtils, AppDateFormatter, ValidateUtils...
    └── widgets/                    # Core snackbar

lib/
├── core/
│   ├── config/                     # AppInitializer, AuthenticatedAppBaseRepo
│   ├── di/                         # AppDiModule, RemoteApiModule
│   ├── gen/                        # Generated Assets (flutter_gen_runner)
│   ├── helpers/                    # SnackBarHelper, UnauthorizedSessionHandler
│   └── themes/                     # AppColors, AppTextStyle, AppTheme
├── domains/
│   ├── entities/<feature>/         # <feature>_entities.dart, <feature>_enums.dart, <feature>_params.dart (thuần Dart)
│   ├── repositories/<feature>/     # abstract interface class Repository
│   └── usecases/<feature>/         # @lazySingleton UseCase (1 nghiệp vụ = 1 file)
├── data/
│   ├── data_source/
│   │   ├── local/                  # LocalDataSource, AppSession
│   │   └── remote/<feature>/       # *_api.dart (@RestApi) + *_remote_data_source.dart
│   ├── mapper/<feature>/           # DTO <-> Entity / Request
│   ├── models/
│   │   ├── local/<feature>/        # @JsonSerializable local DTO
│   │   ├── request/<feature>/      # @JsonSerializable request DTO
│   │   └── response/<feature>/     # @JsonSerializable response DTO
│   └── repositories/<feature>/     # RepositoryImpl (@LazySingleton(as: ...))
├── l10n/                           # intl_vi.arb, intl_en.arb & gen/
└── presentations/
    ├── pages/<feature>/            # screen, components, cubit|bloc, models
    ├── widgets/                    # Shared customizable UI widgets
    └── routes.dart                 # Typed GoRouter routes (@TypedGoRoute / AppRouteData) + AppNavigator (gen routes.g.dart)
```

## 2. Chiều phụ thuộc bắt buộc

- **`domains`**: Chỉ import `dart:*`, `package:core/core.dart`, `package:injectable/injectable.dart`. **Cấm** import `flutter/*`, `dio`, `retrofit`, `data/*`, `presentations/*`.
- **`data`**: Import `domains` + `core` + `dio`/`retrofit`/`json_annotation`/`injectable`. **Cấm** import `presentations/*`.
- **`presentations`**: Import `domains` + `core` + `lib/core/*` + `lib/l10n/*` + `presentations/widgets/*`. **Cấm** import `data/models/*`, `data/data_source/*`, `data/mapper/*`, `dio`, `retrofit`.
  - *Ngoại lệ duy nhất:* file test (`test/**`) hoặc wiring DI tạm thời khi mock/demo.

## 3. Luồng dữ liệu chuẩn (End-to-End Flow)

1. `View` gọi callback lên `Screen` hoặc trigger method/event trên `Cubit`/`Bloc`.
2. `Cubit`/`Bloc` gọi `UseCase(params)` (không gọi thẳng `RemoteDataSource` hay `Api`).
3. `UseCase` gọi `Repository` interface (`AsyncEither<Entity>`).
4. `RepositoryImpl` gọi `RemoteDataSource` (hoặc `LocalDataSource`), dùng `Mapper` chuyển `DTO -> Entity`.
5. `Cubit`/`Bloc` nhận `Either<Failure, Entity>`, dùng `*_presentations_mapper.dart` chuyển `Entity -> UI Model`, emit `State`.
6. `Screen` lắng nghe `State` để xử lý side effects (`SnackBarHelper`, dialog, `AppNavigator`) và truyền dữ liệu sạch xuống `View`.

## 4. Quy tắc Import nội bộ (Template-Ready)

- Bên trong `lib/`, luôn ưu tiên **relative import** (`import '../../../domains/...'`) thay vì `import 'package:<app_name>/...'` để dễ nhân bản base sang repo khác.
- Tham chiếu chuẩn cho mọi module mới: `sample` (`lib/domains/*/sample/`, `lib/data/*/sample/`, `lib/presentations/pages/sample/`).

## 5. Quy ước đặt tên Entity & tách Enum nghiệp vụ

1. **Tên class Entity luôn ở số ít (`*Entity`):** Ví dụ `SampleItemEntity`, `AuthUserEntity` — đúng ngữ nghĩa OOP/Clean Architecture và Effective Dart (`List<AuthUserEntity>` thay vì lặp số nhiều `List<SampleItemEntities>`).
2. **Tên file giữ số nhiều khi gom nhiều class cùng loại:** `<feature>_entities.dart`, `<feature>_enums.dart`, `<feature>_params.dart`.
3. **Tách riêng `<feature>_enums.dart` trong `lib/domains/entities/<feature>/`:**
   - Chứa toàn bộ enum nghiệp vụ thuần Dart của feature (kèm `fromRaw(String? value)` và helper getters như `isActive`), có thể `export '<feature>_enums.dart';` từ `<feature>_entities.dart`.
   - `Mapper` (tầng `data`) dùng `fromRaw(...)` để chuyển chuỗi raw từ DTO sang enum; `UI Model` và `Components` (tầng `presentations`) dùng trực tiếp enum từ `domains`, tránh lặp enum hoặc parse chuỗi raw rải rác.
   - Tránh tạo 2 enum trùng ngữ nghĩa giữa các màn con trong cùng feature (dùng chung 1 enum trong `<feature>_enums.dart`).
   - Để hiển thị nhãn đa ngôn ngữ cho enum trên UI, viết `extension <Feature>LocalizationX on AppLocalization` tại `presentations/pages/<feature>/models/<feature>_localization.dart` (xem `.agents/rules/02-presentation-bloc-cubit.md`).
   - Đặt tên enum nghiệp vụ gắn với thực thể (ví dụ `SampleItemStatus`, `AuthRole`) để tránh đụng tên với state enum của Cubit/Bloc (ví dụ `SampleStatus`).
