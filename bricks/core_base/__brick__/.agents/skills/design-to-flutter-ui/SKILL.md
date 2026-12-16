---
name: design-to-flutter-ui
description: >-
  Guides converting UI designs, Figma specs, or screenshots into Flutter UI
  while maximizing reuse of existing shared widgets, keeping new widgets
  customizable without hardcoded styles, and strictly separating Screen,
  View/Components, Cubit/Bloc, and Models. Use when implementing UI from a
  design or screenshot.
---

# Design to Flutter UI

Quy trình chuyển thiết kế (Figma / ảnh màn hình) thành giao diện Flutter đúng chuẩn Base và tái sử dụng tối đa.

## Prerequisites

Đọc trước `.agents/rules/02-presentation-bloc-cubit.md` và `.agents/rules/04-ui-reuse-and-customizable-widgets.md`.

## Steps

### 1. Audit thành phần dùng chung hiện có (Bắt buộc làm trước khi code)
Kiểm tra danh sách file trong:
- `lib/presentations/widgets/` (các widget dùng chung đã có: `AppButton`, `AppCard`, `AppTextField`, `AppStateView`, `AppLoading`, ...).
- `lib/core/themes/` (`AppColors`, `AppTextStyle`, `AppTheme`, `AppSpacing`, `AppRadius`).
- `core/lib/utils/` (`AppDateFormatter`, `AppCurrencyFormatter`, `AppPercentageFormatter`, `ValidateUtils`, `AppImageUrl`).

### 2. Lập bảng ánh xạ tái sử dụng (Reuse Plan)
Phân loại từng khối UI trên màn hình design theo 4 mức ưu tiên:
1. **Dùng lại nguyên bản:** Widget trong `lib/presentations/widgets/` đáp ứng đủ.
2. **Mở rộng widget có sẵn:** Thêm optional parameter (ví dụ `prefixIcon`, `borderColor`, `padding`, `trailing`) vào widget sẵn có mà không phá chỗ gọi cũ.
3. **Tạo shared widget mới trong `lib/presentations/widgets/`:** Component dùng chung từ 2 màn hình trở lên (ví dụ: badge trạng thái, filter bar, bottom sheet picker, empty/error card).
4. **Tạo widget nội bộ trong `pages/<feature>/components/widgets/`:** Dành cho các widget con nhỏ gắn chặt với nghiệp vụ riêng của module hiện tại (còn `components/<feature>_view.dart` giữ bố cục màn hình).

### 3. Kiểm tra Hợp đồng Tùy biến cho Shared Widget mới/mở rộng
Trước khi tạo hoặc sửa widget trong `lib/presentations/widgets/`, đảm bảo:
- Không gán cứng `Color(...)`, `height` cố định, `EdgeInsets` cố định hoặc `TextStyle` đóng kín.
- Cho phép truyền optional override (`padding`, `backgroundColor`, `borderColor`, `borderRadius`, `textStyle`, `width`, `height`, `icon`...) và fallback về `AppTheme` / `AppColors` / `AppSpacing` / `AppRadius`.
- Không hardcode chữ tiếng Việt/Anh hay nhãn nghiệp vụ bên trong shared widget.

### 4. Chuẩn hóa Token, Assets & Đa ngôn ngữ
1. Nếu design có màu mới: bổ sung token ngữ nghĩa vào `lib/core/themes/app_colors.dart` thay vì viết mã hex trực tiếp ở View.
2. Dùng `AppSpacing.s2`..`s96` kèm `.w`/`.h`, `AppRadius.radius*`, `Theme.of(context).textTheme.*` / `AppTextStyle()`.
3. Nếu thêm ảnh/SVG mới: đưa vào `assets/png/` hoặc `assets/svg/`, mở comment trong `pubspec.yaml`, chạy `build_runner` và gọi qua `Assets.*`.
4. Thêm toàn bộ text mới vào `lib/l10n/intl_vi.arb` & `lib/l10n/intl_en.arb`, chạy `dart run intl_utils:generate`.

### 5. Triển khai tách tầng đúng chuẩn
- `models/`: UI model + presentation mapper.
- `cubit/` (hoặc `bloc/`): chỉ quản lý state & dữ liệu; **không** chứa `BuildContext`, `Widget`, `AppLocalization`.
- `components/<feature>_view.dart`: xử lý đủ 4 trạng thái (`loading`, `empty`, `error` + retry, `content`), ghép các widget con nhỏ đặt trong `components/widgets/`.
- `<feature>_screen.dart`: `BlocProvider`, `BlocConsumer` (`SnackBarHelper`, dialogs, navigation, fallback message).

### 6. Kiểm tra
Chạy `flutter analyze` và viết/cập nhật widget test (nhớ `GoogleFonts.config.allowRuntimeFetching = false;`) để kiểm chứng render và tương tác chính.
