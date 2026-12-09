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
│   └── ...                               # Các widget con đặc thù chỉ dùng cho feature này
├── cubit/                                # (hoặc bloc/) State management thuần logic
│   ├── <feature>_cubit.dart
│   └── <feature>_state.dart              # part of '<feature>_cubit.dart'
└── models/                               # UI models + Mapper từ Domain Entity
    ├── <feature>_model.dart
    └── <feature>_presentations_mapper.dart
```

## 2. Phân tách trách nhiệm tuyệt đối

| Thành phần | Được phép làm | Bị CẤM tuyệt đối |
|---|---|---|
| **Cubit / Bloc** | Gọi UseCase; map `Entity -> UI Model`; quản lý `status`, `action`, dữ liệu, `errorMessage` (raw từ API/Failure). | Import `flutter/material.dart`, `flutter/widgets.dart`, `BuildContext`, `Widget`, `AppLocalization`, `SnackBarHelper`, `AppNavigator`, `WidgetUtils`. |
| **Screen** (`*_screen.dart`) | Tạo `BlocProvider` (`getIt<...>()` hoặc nhận override để test); `BlocConsumer`/`BlocListener` xử lý SnackBar, Loading overlay, Dialog, Navigate; resolve text đa ngôn ngữ (`AppLocalization`). | Vẽ cả layout lớn trực tiếp trong `Screen`; chứa logic gọi API hay parse JSON. |
| **View / Components** (`components/`) | Nhận dữ liệu thuần (`status`, `items`, `model`) và `VoidCallback`/`ValueChanged` từ `Screen`; dùng `AppLocalization`, `AppSpacing`, `AppColors`, `AppTextStyle`, shared widgets. | Gọi `getIt`, gọi `UseCase`/`Repository`, hoặc giữ logic nghiệp vụ phức tạp. |
| **Presentation Models** (`models/`) | Chứa class `Equatable` phục vụ hiển thị/form + `<feature>_presentations_mapper.dart`. | Dùng trực tiếp `Response DTO` (`@JsonSerializable`) làm UI model. |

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
