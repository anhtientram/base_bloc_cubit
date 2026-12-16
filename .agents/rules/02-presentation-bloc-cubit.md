---
summary: Quy tắc tổ chức 4 phần trong tầng presentations và tách bạch trách nhiệm giữa Screen, View/Components, Cubit/Bloc và Presentation Models.
---

# Rule 02: Tầng `presentations` & BLoC / Cubit

## 1. Cấu trúc bắt buộc cho mỗi màn hình (`pages/<feature>/`)

Mỗi tính năng/màn hình **bắt buộc** tách đủ 4 phần:

```text
lib/presentations/pages/<feature>/
├── <feature>_screen.dart                 # Điều phối BlocProvider, BlocConsumer/Listener, Dialog, Navigation
├── components/                           # Widget hiển thị thuần UI (stateless ưu tiên)
│   ├── <feature>_view.dart               # Layout chính nhận state fields + callbacks
│   └── widgets/                          # Các widget con nhỏ, chỉ phục vụ riêng cho module này
│       └── <feature>_item_card.dart      # Ví dụ: card item, badge, header, filter chip, dialog riêng của module
├── cubit/                                # (hoặc bloc/) State management thuần logic
│   ├── <feature>_cubit.dart
│   └── <feature>_state.dart              # part of '<feature>_cubit.dart'
└── models/                               # UI models + Mapper từ Domain Entity
    ├── <feature>_model.dart
    ├── <feature>_presentations_mapper.dart
    └── <feature>_localization.dart       # (tùy chọn) extension on AppLocalization map domain enum -> l10n
```

## 2. Phân tách trách nhiệm tuyệt đối

| Thành phần | Được phép làm | Bị CẤM tuyệt đối |
|---|---|---|
| **Cubit / Bloc** | Gọi UseCase; map `Entity -> UI Model`; quản lý `status`, `action`, dữ liệu, `errorMessage` (raw từ API/Failure). | Import `flutter/material.dart`, `flutter/widgets.dart`, `BuildContext`, `Widget`, `AppLocalization`, `SnackBarHelper`, `AppNavigator`, `WidgetUtils`. |
| **Screen** (`*_screen.dart`) | Tạo `BlocProvider` (`getIt<...>()` hoặc nhận override để test); `BlocConsumer`/`BlocListener` xử lý SnackBar, Loading overlay, Dialog, Navigate; resolve text đa ngôn ngữ (`AppLocalization`). | Vẽ cả layout lớn trực tiếp trong `Screen`; chứa logic gọi API hay parse JSON. |
| **View / Components** (`components/` & `components/widgets/`) | `<feature>_view.dart` dựng bố cục chính của màn hình; `components/widgets/` tách các widget con nhỏ đặc thù riêng của module (item card, section header, status pill, filter bar...). Nhận dữ liệu thuần (`status`, `items`, `model`) và `VoidCallback`/`ValueChanged` từ `Screen`; dùng `AppLocalization`, `AppSpacing`, `AppColors`, `AppTextStyle`, shared widgets. | Gọi `getIt`, gọi `UseCase`/`Repository`, hoặc giữ logic nghiệp vụ phức tạp. |
| **Presentation Models** (`models/`) | Chứa class `Equatable` phục vụ hiển thị/form + `<feature>_presentations_mapper.dart` + `<feature>_localization.dart` (map domain enum sang nhãn l10n/badge UI). | Dùng trực tiếp `Response DTO` (`@JsonSerializable`) làm UI model. |

## 3. Chọn `Cubit` hay `Bloc`

- Dùng **`Cubit`** cho: màn hình CRUD thông thường, load chi tiết, form tạo/sửa, wizard nhiều bước.
- Dùng **`Bloc`** (kết hợp `bloc_concurrency`) khi có: ô tìm kiếm cần debounce (`restartable()`), bộ lọc nhiều điều kiện + load more phân trang (`droppable()`), hoặc nhiều event bắn liên tiếp cần kiểm soát thứ tự xử lý.

## 4. Chuẩn thiết kế State

- State **bắt buộc** kế thừa `Equatable` và sử dụng `part` / `part of`.
- Màn hình có từ 2 hành động trở lên (ví dụ: `load`, `create`, `update`, `delete`) phải tách rõ:
  - `status` (`initial`, `loading`, `submitting`, `success`, `error`)
  - `action` (`none`, `load`, `create`, ...)
- Trong `copyWith`: lỗi (`errorMessage`) chỉ giữ khi đang ở trạng thái lỗi và **phải reset về `null`** khi bắt đầu action mới hoặc thành công.
- **Không giả lập thành công (Optimistic UI) cho thao tác quan trọng** nếu backend chưa trả kết quả thật.

## 5. Map Domain Enum sang nhãn đa ngôn ngữ (`<feature>_localization.dart`)

- Khi feature có domain enum trong `lib/domains/entities/<feature>/<feature>_enums.dart` cần hiển thị nhãn lên UI, tạo `models/<feature>_localization.dart` với `extension <Feature>LocalizationX on AppLocalization` dùng Dart 3 exhaustive `switch` expression (tham chiếu mẫu: `lib/presentations/pages/sample/models/sample_localization.dart`):
  ```dart
  extension SampleLocalizationX on AppLocalization {
    String sampleItemStatusLabel(SampleItemStatus? value) => switch (value) {
      SampleItemStatus.active => sampleStatusActive,
      SampleItemStatus.inactive => sampleStatusInactive,
      SampleItemStatus.unknown || null => sampleStatusUnknown,
    };
  }
  ```
- Nhờ exhaustive `switch`, nếu thêm enum case mới mà quên thêm khóa `l10n`, analyzer/compiler sẽ báo lỗi ngay lúc biên dịch.
- `domains` và `Cubit`/`Bloc` tuyệt đối **không** import `AppLocalization` hay token UI; `View`/`Screen` gọi `l10n.<feature>XxxLabel(item.status)`.
- Nếu cần màu badge hoặc icon theo enum, đặt thêm `extension` riêng ở tầng `presentations` (cùng `models/` hoặc `components/`), dùng token từ `AppColors`.
