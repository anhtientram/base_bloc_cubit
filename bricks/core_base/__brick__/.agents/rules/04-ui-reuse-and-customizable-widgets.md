---
summary: Quy tắc chuyển giao thiết kế UI (Figma/Ảnh) sang Flutter: ưu tiên tái sử dụng widget có sẵn, thiết kế shared widget dễ tùy biến và cấm hardcode style.
---

# Rule 04: Tái sử dụng UI & Thiết kế Shared Widget tùy biến

## 1. Quy trình Audit bắt buộc trước khi code giao diện

Khi nhận thiết kế mới (ảnh màn hình, Figma, mô tả UI), **bắt buộc** rà soát trước theo thứ tự:
1. Shared widgets: `lib/presentations/widgets/` (`AppButton`, `AppCard`, `AppTextField`, `AppStateView`, `AppLoading`, ...).
2. Design tokens & Theme: `lib/core/themes/` (`AppColors`, `AppTextStyle`, `AppTheme`, `AppSpacing`, `AppRadius`).
3. Core utilities: `core/lib/utils/` (`AppDateFormatter`, `AppCurrencyFormatter`, `AppPercentageFormatter`, `ValidateUtils`, `AppImageUrl`, `AppStringUtils`).

**Thứ tự ưu tiên quyết định:**
1. **Dùng lại ngay** widget có sẵn nếu đã đáp ứng.
2. **Mở rộng widget có sẵn** bằng optional parameters (giữ backward-compatible) nếu thiếu vài thuộc tính hiển thị.
3. **Tạo mới trong `lib/presentations/widgets/`** nếu component có khả năng dùng lại ở >= 2 màn hình hoặc mang tính hệ thống (badge, bottom sheet, filter bar, empty state...).
4. **Đặt trong `pages/<feature>/components/widgets/`** khi là các widget con nhỏ gắn chặt với nghiệp vụ riêng của module đó (trong khi `components/<feature>_view.dart` giữ bố cục tổng thể màn hình).

## 2. Hợp đồng thiết kế Shared Widget (Customizable by Default)

Mọi widget trong `lib/presentations/widgets/` phải dễ tùy biến, **không gán cứng style**:
- **Nhận optional overrides** cho các thuộc tính hay thay đổi theo design:
  - Layout: `padding`, `margin`, `width`, `height`, `constraints`.
  - Surface: `backgroundColor`, `borderColor`, `borderWidth`, `borderRadius`, `elevation`.
  - Text/Icon: `textStyle`, `labelColor`, `icon`, `prefixIcon`, `suffixIcon`, `maxLines`.
- **Giá trị mặc định** phải lấy từ `Theme.of(context)` hoặc `AppColors` / `AppSpacing` / `AppRadius` / `AppTextStyle`, **không** hardcode `Color(0xFF...)` hay `EdgeInsets.all(16)` rời rạc.
- **Không gán cứng chuỗi nghiệp vụ** bên trong shared widget (label nút retry, hint, title phải truyền qua constructor).
- Tách variant qua `enum` khi có nhiều kiểu rõ ràng (như `AppButtonVariant.primary / secondary`, `AppButtonSize.small / medium / large`), kết hợp cho phép override khi cần.

## 3. Quy tắc Design Tokens, Assets & Đa ngôn ngữ

- **Khoảng cách:** Dùng `AppSpacing.s2`..`s96` kèm `.w` / `.h` (ví dụ `AppSpacing.s16.w`, `AppSpacing.s12.h`).
- **Bo góc:** Dùng `AppRadius.radius4`, `radius8`, `radiuslg`, `radiusxl`, `radiusPill`...
- **Màu sắc:** Dùng `AppColors.*` hoặc `Theme.of(context).colorScheme.*`. Nếu thiết kế có màu mới, thêm vào `AppColors` thay vì viết hex trực tiếp ở màn hình.
- **Typography:** Dùng `Theme.of(context).textTheme.*` hoặc `AppTextStyle().*`.
- **Ngôn ngữ (i18n):** 100% text hiển thị dùng `AppLocalization.current` và thêm đủ khóa vào **cả `lib/l10n/intl_vi.arb` lẫn `lib/l10n/intl_en.arb`**, sau đó chạy `dart run intl_utils:generate`.
- **Assets:** Dùng `Assets.*` sinh bởi `flutter_gen_runner` (`lib/core/gen/assets.gen.dart`), nhớ bật đường dẫn thư mục trong `pubspec.yaml` khi thêm ảnh/svg.

## 4. Bao phủ đủ 4 trạng thái giao diện

Mọi màn hình hoặc section có tải dữ liệu phải xử lý đủ 4 trạng thái rõ ràng:
1. **Loading** (lần đầu hoặc đang submit).
2. **Empty** (`AppStateView` giải thích rõ lý do + nút hành động nếu có).
3. **Error** (`AppStateView` ưu tiên `errorMessage` từ API + nút `Thử lại`).
4. **Content** (hỗ trợ kéo tải lại `RefreshIndicator` khi là danh sách).
