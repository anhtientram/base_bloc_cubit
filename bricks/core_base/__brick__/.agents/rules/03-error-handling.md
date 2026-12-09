---
summary: Chuẩn xử lý lỗi xuyên suốt Data -> Domain -> Cubit/Bloc -> Screen: ưu tiên message mã lỗi từ API, fallback về thông báo custom đa ngôn ngữ ở UI.
---

# Rule 03: Chiến lược xử lý lỗi (API Priority → Custom Fallback)

## 1. Nguyên tắc vàng

> **Luôn ưu tiên hiển thị message lỗi trả về từ API trước. Chỉ khi API không trả về message/mã lỗi hợp lệ (hoặc lỗi mạng cục bộ không có body), mới dùng message lỗi custom theo ngôn ngữ (`AppLocalization`) tại tầng UI.**

Không bao giờ tự ý ghi đè message có ý nghĩa từ server bằng câu thông báo chung chung, và không bao giờ hiển thị chuỗi `"null"`, `"Exception: ..."`, stack trace hay raw JSON lên màn hình.

## 2. Trách nhiệm xử lý lỗi theo từng tầng

### Tầng Data (`RemoteDataSource`)
- Mọi lời gọi Retrofit API **bắt buộc** bọc qua `ResultUtils.guardRemote(() => _api.xxx())`:
  ```dart
  AsyncEither<SampleItemResponse> createItem(CreateSampleItemRequest request) =>
      ResultUtils.guardRemote(() => _api.createItem(request));
  ```
- `ResultUtils.failureFrom(error)` đã trích xuất theo thứ tự ưu tiên từ `DioException.response?.data`: `message` (String hoặc List) → `errors` → `msg` → `error` → `DioException.message`.
- Nếu `failure.message` rỗng hoặc `"null"`, `ResultUtils` trả về `Failure(null, cause: error)` để tầng UI tự fallback.
- Nếu dự án có bảng mã lỗi (`errorCode` từ server cần map sang i18n), mở rộng bằng helper mapping ở tầng UI (`core/helpers/`), không map bằng `AppLocalization` trong Data hay Cubit.

### Tầng Domain (`Repository` & `UseCase`)
- Truyền nguyên vẹn `AsyncEither<T>` (`Either<Failure, T>`). Không bắt try/catch rồi nuốt lỗi, không format text UI.

### Tầng Cubit / Bloc
- Khi nhận `left(failure)`, emit state lỗi với **`errorMessage: failure.message`** (giữ nguyên `String?` từ `Failure`) kèm `action` đang thực hiện:
  ```dart
  (failure) => emit(
    state.copyWith(
      status: SampleStatus.error,
      action: SampleAction.create,
      errorMessage: failure.message,
    ),
  )
  ```
- **Cấm** truyền `BuildContext`, `AppLocalization` hay viết chuỗi tiếng Việt/Anh cứng trong Cubit/Bloc.

### Tầng Screen / View (`BlocListener` & `AppStateView`)
- Tại `Screen` (`BlocConsumer`/`BlocListener`), resolve thông báo theo công thức chuẩn:
  ```dart
  final l10n = AppLocalization.current;
  final message =
      AppStringUtils.nullIfBlank(state.errorMessage) ??
      switch (state.action) {
        SampleAction.create => l10n.sampleCreateError,
        SampleAction.load || SampleAction.none => l10n.sampleLoadError,
      };
  SnackBarHelper.error(context, message: message);
  ```
- Với lỗi toàn màn hình (khi `items.isEmpty`), truyền `message` vào `AppStateView` kèm nút `retry` (`l10n.retry`).

## 3. Xử lý 401 Unauthorized tập trung

- `AuthenticatedAppBaseRepo` bắt HTTP `401` hoặc `data['code'] == 401` (trừ endpoint public trong `whiteAuthList`) và gọi `UnauthorizedSessionHandler.handle(...)`.
- `SnackBarHelper.error` tự động bỏ qua nếu `UnauthorizedSessionHandler.isHandling == true` để tránh hiện chồng chéo nhiều snackbar khi nhiều API cùng fail 401.
- Khi có màn Login, đăng ký handler điều hướng về Login và xóa session tại `UnauthorizedSessionHandler.registerHandler(...)` lúc khởi tạo app.
