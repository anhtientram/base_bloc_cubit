<div align="center">

# ⚡ BASE BLOC CUBIT

**Production-Grade Flutter Clean Architecture Boilerplate & Mason Scaffolding Engine**

*Clean Architecture · BLoC / Cubit · GetIt + Injectable · Dio + Retrofit · Type-Safe GoRouter · AI-Native Engineering*

<p>
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-%5E3.12-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/State-BLoC%20%2F%20Cubit-6C63FF?style=for-the-badge&logo=bloc&logoColor=white" alt="BLoC Cubit" />
  <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-00C896?style=for-the-badge" alt="Clean Architecture" />
  <img src="https://img.shields.io/badge/Scaffolding-Mason%20CLI-FF6B6B?style=for-the-badge" alt="Mason CLI" />
</p>

<p>
  <a href="#-kiến-trúc-hệ-thống">Kiến trúc</a> •
  <a href="#-bắt-đầu-nhanh">Bắt đầu nhanh</a> •
  <a href="#-mason-scaffolding-engine">Mason CLI</a> •
  <a href="#-cấu-trúc-presentation--componentswidgets">Presentation & Widgets</a> •
  <a href="#-api-first-error-handling">Error Handling</a> •
  <a href="#-flavors--build-pipeline">Flavors & Build</a> •
  <a href="#-ai-native-engineering">AI-Native</a>
</p>

</div>

---

## 🚀 Tổng quan

`base_bloc_cubit` là **Flutter Starter Architecture** được thiết kế theo tư duy **modular, type-safe và zero-boilerplate**, dùng làm nền tảng chuẩn để khởi tạo nhanh nhiều dự án production thực tế.

Điểm khác biệt cốt lõi:
- **Strict Clean Architecture (`domains` / `data` / `presentations`) + Local `core/` package**: Tách bạch hoàn toàn hạ tầng dùng chung khỏi nghiệp vụ app.
- **Presentation 4-Part Isolation + `components/widgets/`**: Chia tách rõ `Screen` → `Components (View + Module Widgets)` → `Cubit/Bloc` → `Models`, ngăn phình to widget tree và cấm tuyệt đối UI/l10n lọt vào Cubit/Bloc.
- **1-Command Feature Scaffolding (`Mason CLI`)**: Sinh trọn bộ **17 file chuẩn** cho 1 feature mới kèm hook `post_gen.dart` tự động đăng ký Retrofit API và `@TypedGoRoute`.
- **API-First Error Pipeline**: Ưu tiên hiển thị message lỗi thật từ backend qua `ApiResponseGuard` + `BaseResponse<T>`, tự động fallback sang l10n ở tầng UI.
- **AI-Native Ready**: Tích hợp sẵn `AGENTS.md`, `.agents/rules/` và `.agents/skills/` giúp AI coding agents tuân thủ 100% kiến trúc ngay từ dòng code đầu tiên.

---

## 🧰 Tech Stack Matrix

| Layer / Capability | Technologies | Role |
| :--- | :--- | :--- |
| **State Management** | `flutter_bloc ^9.1` · `equatable` | `Cubit` cho CRUD/linear flows, `Bloc` cho debounce/concurrent flows |
| **Dependency Injection** | `get_it ^9.2` · `injectable ^3.0` | Compile-time DI container (`lib/di.config.dart`) |
| **Networking & Parsing** | `dio ^5.9` · `dio_smart_retry` · `retrofit ^4.10` · `json_serializable` | Type-safe REST clients, auto retry, token refresh interceptor |
| **Functional Error Flow** | `dartz` (`Either<Failure, T>`) · `ApiResponseGuard` | Xử lý lỗi tường minh, không throw exception tràn lan lên UI |
| **Routing** | `go_router ^17.0` · `go_router_builder` | Type-safe routes (`@TypedGoRoute` / `AppRouteData` / `AppNavigator`) |
| **Design System & Assets** | `flutter_screenutil` · `google_fonts` · `flutter_svg` · `flutter_gen_runner` | Token hóa `AppColors`, `AppSpacing`, `AppRadius`, `AppTextStyle`, `Assets.*` |
| **Localization & Storage** | `intl_utils` · `flutter_dotenv` · `flutter_secure_storage` · `shared_preferences` | Đa ngôn ngữ `vi`/`en` (`AppLocalization`), multi-env `.env.*`, secure token |
| **Testing & Scaffolding** | `flutter_test` · `bloc_test` · `mocktail` · `mason` | Unit/Widget tests chuẩn hóa + sinh dự án/feature tự động |

---

## 🏛️ Kiến trúc hệ thống

### Unidirectional Data & Dependency Flow

```mermaid
flowchart LR
    UI["Screen & View\n(components/ + components/widgets/)"] -->|Event / Action| SM["Cubit / Bloc\n(Pure Dart State)"]
    SM -->|Call| UC["UseCase\n(@lazySingleton)"]
    UC -->|Interface| REPO["Repository Interface\n(domains/)"]
    IMPL["RepositoryImpl\n(data/)"] -.->|implements| REPO
    IMPL -->|Map DTO ↔ Entity| MAP["Mapper"]
    IMPL -->|ApiResponseGuard| DS["Remote / Local\nDataSource"]
    DS -->|Retrofit / Dio| API[("REST API")]
    SM -.->|Entity → UI Model| UI
```

### Cấu trúc thư mục chuẩn

```text
base_bloc_cubit/
├── core/                                      # Local package hạ tầng dùng chung mọi dự án
│   └── lib/
│       ├── configs/                           # AppEnvironment (.env.local / .env.dev / .env.prod)
│       ├── remote/                            # AppBaseRepo (Dio + Interceptors + Smart Retry)
│       ├── src/                               # Either, Failure
│       ├── storage/                           # AppSecureStorage, AppSP, AppCaching
│       ├── themes/                            # AppSpacing (s2..s96), AppRadius
│       └── utils/                             # ResultUtils, Formatters, Validators, StringUtils
├── lib/
│   ├── core/                                  # Hạ tầng cấp app (DI, Theme, Helpers, Gen Assets)
│   │   ├── config/                            # AppInitializer, AuthenticatedAppBaseRepo
│   │   ├── di/                                # AppDiModule, RemoteApiModule
│   │   ├── helpers/                           # SnackBarHelper, UnauthorizedSessionHandler
│   │   └── themes/                            # AppColors, AppTextStyle, AppTheme
│   ├── domains/                               # Pure Dart — Cấm import Flutter / Dio / Data
│   │   ├── entities/<feature>/                # <feature>_entities.dart, <feature>_enums.dart
│   │   ├── repositories/<feature>/            # abstract interface class <Feature>Repository
│   │   └── usecases/<feature>/                # 1 nghiệp vụ = 1 UseCase (@lazySingleton)
│   ├── data/                                  # Data layer — Implement Repository interfaces
│   │   ├── data_source/remote/<feature>/      # *_api.dart (@RestApi) + *_remote_data_source.dart
│   │   ├── mapper/<feature>/                  # DTO ↔ Entity / Request
│   │   ├── models/{local,request,response}/   # @JsonSerializable DTOs + BaseResponse<T>
│   │   └── repositories/<feature>/            # RepositoryImpl (@LazySingleton(as: ...))
│   ├── presentations/
│   │   ├── pages/<feature>/                   # Chuẩn 4 phần bắt buộc
│   │   │   ├── <feature>_screen.dart          # BlocProvider, BlocConsumer, Dialog, Navigation
│   │   │   ├── components/                    # Pure UI Layer
│   │   │   │   ├── <feature>_view.dart        # Layout chính (4 trạng thái UI)
│   │   │   │   └── widgets/                   # Widget con nhỏ chỉ dùng riêng cho module này
│   │   │   ├── cubit/ (hoặc bloc/)            # Pure Dart State Management
│   │   │   └── models/                        # UI Model, Presentation Mapper, Enum l10n
│   │   ├── widgets/                           # Global Shared Customizable Widgets (dùng >= 2 màn)
│   │   └── routes.dart                        # @TypedGoRoute + AppRouteData + AppNavigator
│   └── l10n/                                  # intl_vi.arb, intl_en.arb
├── bricks/                                    # Mason Bricks (core_base & feature_clean_bloc)
├── tool/sync_bricks.dart                      # Đồng bộ base app → bricks/core_base/__brick__/
├── .agents/                                   # AI Rules & Skills (Clean Arch, UI, API, QG)
└── AGENTS.md                                  # 11 quy tắc kiến trúc bất di bất dịch
```

---

## ⚡ Bắt đầu nhanh

### Cách 1: Khởi tạo dự án Flutter mới bằng Mason (`core_base`) — Khuyên dùng

> Áp toàn bộ `core/`, `lib/`, `test/`, `assets/env/`, Android flavors, `AGENTS.md` và `.agents/` vào project Flutter mới mà **không ghi đè cấu trúc native iOS/Android namespace**.

**Bước 1 — Cài Mason CLI & tạo project Flutter mới:**
```bash
dart pub global activate mason_cli
flutter create my_awesome_app
cd my_awesome_app
```

**Bước 2 — Khai báo `mason.yaml` trỏ tới repository base:**
```yaml
bricks:
  core_base:
    git:
      url: https://github.com/anhtientram/base_bloc_cubit.git
      path: bricks/core_base
      ref: main
  feature_clean_bloc:
    git:
      url: https://github.com/anhtientram/base_bloc_cubit.git
      path: bricks/feature_clean_bloc
      ref: main
```

**Bước 3 — Tải brick & bootstrap toàn bộ nền tảng:**
```bash
mason get
mason make core_base --project_name my_awesome_app --app_name "My Awesome App"
```
> Hook `post_gen.dart` sẽ tự động cập nhật `AndroidManifest.xml`, bổ sung quy tắc `.gitignore`, chạy `flutter pub get` (`core/` & root), sinh `intl_utils` và chạy `build_runner`.

---

### Cách 2: Clone & chạy trực tiếp repository này

```bash
# 1. Clone repository
git clone https://github.com/anhtientram/base_bloc_cubit.git
cd base_bloc_cubit

# 2. Cài đặt dependencies cho core/ và app chính
cd core && flutter pub get && cd .. && flutter pub get

# 3. Sinh mã nguồn (l10n, DI, Retrofit, JSON, Typed GoRouter, Assets)
# Lưu ý: Toàn bộ file *.g.dart / *.config.dart / gen/ không commit lên Git
dart run intl_utils:generate
dart run build_runner build --delete-conflicting-outputs

# 4. Chạy ứng dụng (mặc định môi trường local)
flutter run -t lib/main_local.dart --flavor local
```

---

## 🧱 Mason Scaffolding Engine

### Sinh mới 1 Feature chuẩn trong 3 giây (`feature_clean_bloc`)

Thay vì viết tay boilerplate, luôn dùng Mason để tạo khung **17 file chuẩn Clean Architecture**:

```bash
mason make feature_clean_bloc --name order_history --on-conflict skip
```

<details>
<summary><b>📦 Xem danh sách 17 file được sinh tự động + Hook Auto-Registration</b></summary>

```text
lib/
├── domains/
│   ├── entities/order_history/
│   │   ├── order_history_enums.dart
│   │   └── order_history_entities.dart
│   ├── repositories/order_history/
│   │   └── order_history_repository.dart
│   └── usecases/order_history/
│       └── get_order_history_items_usecase.dart
├── data/
│   ├── data_source/remote/order_history/
│   │   ├── order_history_api.dart
│   │   └── order_history_remote_data_source.dart
│   ├── mapper/order_history/
│   │   └── order_history_mapper.dart
│   ├── models/response/order_history/
│   │   └── order_history_response.dart
│   └── repositories/order_history/
│       └── order_history_repository_impl.dart
└── presentations/pages/order_history/
    ├── order_history_screen.dart
    ├── components/
    │   ├── order_history_view.dart
    │   └── widgets/
    │       └── order_history_item_card.dart
    ├── cubit/
    │   ├── order_history_cubit.dart
    │   └── order_history_state.dart
    └── models/
        ├── order_history_model.dart
        └── order_history_presentations_mapper.dart
test/order_history/
└── order_history_cubit_test.dart
```

**Auto-Registration (`hooks/post_gen.dart`):**
1. Tự động đăng ký `OrderHistoryApi` vào `lib/core/di/remote_api_module.dart`.
2. Tự động thêm `@TypedGoRoute<OrderHistoryRoute>(path: '/order-history')` vào `lib/presentations/routes.dart`.

</details>

**Sau khi sinh xong:**
1. Chỉnh sửa Entity, DTO, endpoint (`api_endpoints.dart`), UI & `l10n` (`intl_vi.arb` + `intl_en.arb`).
2. Chạy lại codegen:
```bash
dart run intl_utils:generate
dart run build_runner build --delete-conflicting-outputs
```

### Cập nhật Mason Bricks & Mason CLI

Khi repo `base_bloc_cubit` có bản cập nhật brick mới (ví dụ thêm template hoặc cập nhật `post_gen.dart`), chạy lệnh tương ứng ở dự án con:

```bash
# Cập nhật các brick khai báo trong mason.yaml lên bản mới nhất (cập nhật mason-lock.json)
mason upgrade

# Cập nhật brick đã cài ở phạm vi global (nếu dùng mason add -g)
mason upgrade -g

# Xóa cache nếu Git ref/branch không tự kéo bản mới rồi upgrade lại
mason cache clear && mason upgrade

# Cập nhật phiên bản Mason CLI (mason_cli) lên bản mới nhất
mason update
```

> **Dành cho người bảo trì Base:** Sau khi cập nhật code trong `lib/`, `core/`, `AGENTS.md` hoặc `.agents/`, đồng bộ lại `bricks/core_base/__brick__/` bằng 1 lệnh:
> ```bash
> dart run tool/sync_bricks.dart
> ```

---

## 🎨 Cấu trúc Presentation & `components/widgets/`

Mỗi màn hình trong `lib/presentations/pages/<feature>/` tuân thủ nghiêm ngặt mô hình **4 phần**:

```text
lib/presentations/pages/sample/
├── sample_screen.dart                      # 1. Orchestrator: BlocProvider, BlocConsumer, Dialog, SnackBar, Navigate
├── components/                             # 2. Pure UI Layer (Stateless ưu tiên, nhận state fields + callbacks)
│   ├── sample_view.dart                    #    Layout tổng thể (Loading / Empty / Error + Retry / Content)
│   └── widgets/                            #    Widget con nhỏ, đặc thù CHỈ dùng trong module này
│       └── sample_item_card.dart           #    VD: Item card, status badge, section header, filter chip...
├── cubit/                                  # 3. State Management (Pure Dart — Cấm import Flutter UI / l10n)
│   ├── sample_cubit.dart
│   └── sample_state.dart
└── models/                                 # 4. Presentation Models & Enum Localization
    ├── sample_model.dart
    ├── sample_presentations_mapper.dart
    └── sample_localization.dart
```

### Quy tắc phân bổ Widget (Tránh rác hóa shared widgets)

| Phạm vi sử dụng | Đặt ở đâu? | Nguyên tắc thiết kế |
| :--- | :--- | :--- |
| Dùng chung ở **`>= 2` module** hoặc thuộc Design System | `lib/presentations/widgets/` | **Customizable by default**: nhận optional overrides (`padding`, `backgroundColor`, `borderRadius`, `textStyle`...), fallback về `AppTheme`/`AppColors`/`AppSpacing`, không hardcode text. |
| Bố cục chính của màn hình | `pages/<feature>/components/<feature>_view.dart` | Xử lý đủ 4 trạng thái (`loading`, `empty`, `error`, `content`), ghép các module widget từ `widgets/`. |
| Widget con nhỏ chỉ phục vụ **riêng 1 module** | `pages/<feature>/components/widgets/` | Tách gọn khỏi `*_view.dart` (VD: `*_item_card.dart`, `*_summary_banner.dart`, `*_filter_row.dart`) để View luôn ngắn, dễ đọc và dễ test. |

---

## 🛡️ API-First Error Handling

Luồng xử lý lỗi thống nhất toàn hệ thống để **không làm mất thông báo lỗi từ Backend** đồng thời **không bao giờ hiển thị chuỗi rỗng**:

1. **DataSource**: Bọc mọi API trả về `BaseResponse<T>` bằng `ApiResponseGuard.run` hoặc `ApiResponseGuard.runRequired` (dùng `ResultUtils.guardRemote` cho endpoint không bọc `BaseResponse`).
2. **Cubit / Bloc**: Giữ nguyên raw `failure.message` vào `state.errorMessage` (tuyệt đối không dịch lỗi trong Cubit). Reset `errorMessage` về `null` khi bắt đầu action mới hoặc khi thành công.
3. **Screen / View**: Resolve message theo ưu tiên:
   ```dart
   final message = AppStringUtils.nullIfBlank(state.errorMessage) ?? l10n.errorGeneric;
   ```

---

## 🌍 Flavors & Build Pipeline

Hỗ trợ sẵn **3 môi trường độc lập** (`local`, `dev`, `prod`) cấu hình qua `assets/env/.env.<env>`:

| Environment | Entrypoint | Env File | Run Command |
| :--- | :--- | :--- | :--- |
| **Local** | `lib/main_local.dart` | `assets/env/.env.local` | `flutter run -t lib/main_local.dart --flavor local` |
| **Development** | `lib/main_dev.dart` | `assets/env/.env.dev` | `flutter run -t lib/main_dev.dart --flavor dev` |
| **Production** | `lib/main_prod.dart` | `assets/env/.env.prod` | `flutter run -t lib/main_prod.dart --flavor prod` |

Hoặc truyền qua `--dart-define`:
```bash
flutter run --dart-define=APP_ENV=dev --flavor dev
```

**Build APK có sẵn version suffix tự động (`app-<flavor>-release-v<ver>(<code>).apk`):**
```bash
flutter build apk --release -t lib/main_dev.dart --flavor dev
flutter build apk --release -t lib/main_prod.dart --flavor prod
```

---

## ✅ Quality Gate & Command Cheat Sheet

Mọi PR / task chỉ được xem là hoàn tất khi toàn bộ Quality Gate đều **0 issues / 100% pass**:

```bash
# Sinh l10n (sau khi sửa intl_vi.arb / intl_en.arb)
dart run intl_utils:generate

# Sinh code DI, JSON, Retrofit, GoRouter, Assets
dart run build_runner build --delete-conflicting-outputs

# Phân tích tĩnh toàn bộ workspace (core + app = 0 issues)
cd core && flutter analyze && cd .. && flutter analyze

# Chạy toàn bộ Unit Test & Widget Test
flutter test

# Đồng bộ code thay đổi ở base sang brick core_base
dart run tool/sync_bricks.dart

# Cập nhật Mason bricks lên bản mới nhất / cập nhật Mason CLI
mason upgrade
mason update
```

> **Lưu ý Git Hygiene:** Các file sinh tự động (`*.g.dart`, `*.freezed.dart`, `*.config.dart`, `lib/core/gen/`, `lib/l10n/gen/`) đã được chặn trong `.gitignore`. **Không** sửa tay và **không** `git add -f` các file này.

---

## 🤖 AI-Native Engineering

Repository này được tích hợp sẵn bộ **Rules & Skills chuẩn hóa** cho các AI coding agents (Antigravity, Cursor, Codex, Claude Code...):

- **`AGENTS.md`**: 11 quy tắc kiến trúc bắt buộc (layer boundaries, relative imports, Mason-first scaffolding, API-first errors, Quality Gate).
- **`.agents/rules/`**: Bộ 5 tài liệu quy chuẩn chi tiết (`01-clean-architecture` → `05-di-codegen-testing-and-base-hygiene`).
- **`.agents/skills/`**: Các quy trình tự động hóa theo tác vụ:
  - `create-feature-module` — Sinh & hoàn thiện feature mới qua Mason
  - `design-to-flutter-ui` — Chuyển Figma/ảnh thiết kế sang Flutter tái sử dụng tối đa widget chuẩn
  - `integrate-rest-api` — Đấu nối endpoint Retrofit + DTO + Mapper + Repository end-to-end
  - `verify-quality-gate` — Rà soát kiến trúc, codegen, static analysis và tests

---

<div align="center">
  <sub>Engineered with Clean Architecture · Built for speed, consistency & scalability.</sub>
</div>
