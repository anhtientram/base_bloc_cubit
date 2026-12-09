---
summary: Chuẩn xử lý lỗi xuyên suốt Data -> Domain -> Cubit/Bloc -> Screen: ưu tiên message mã lỗi từ API, fallback về thông báo custom đa ngôn ngữ ở UI.
---

# Rule 03: Chiến lược xử lý lỗi (API Priority → Custom Fallback)

## 1. Nguyên tắc vàng

> **Luôn ưu tiên hiển thị message lỗi trả về từ API trước. Chỉ khi API không trả về message/mã lỗi hợp lệ (hoặc lỗi mạng cục bộ không có body), mới dùng message lỗi custom theo ngôn ngữ (`AppLocalization`) tại tầng UI.**

Không bao giờ tự ý ghi đè message có ý nghĩa từ server bằng câu thông báo chung chung, và không bao giờ hiển thị chuỗi `"null"`, `"Exception: ..."`, stack trace hay raw JSON lên màn hình.

## 2. Trách nhiệm xử lý lỗi theo từng tầng

### Tầng Data (`RemoteDataSource`) & Base Response Contract
- Toàn bộ endpoint JSON nghiệp vụ dùng envelope chuẩn `@JsonSerializable(genericArgumentFactories: true)` trong `lib/data/models/response/base_response.dart` và `pagination_meta_response.dart`:
  - Thành công: `{ "success": true, "data": T | null, "timestamp": "..." }`. Giá trị `null`, `false`, `0`, `""`, `[]` trong `data` **không** tự mang nghĩa lỗi.
  - Phân trang (khi dùng `data.items` + `data.meta`): dùng `PageData<T>` và `PageMeta`.
  - Action chỉ trả message: dùng `MessageData` hoặc `BaseResponse<Object?>`.
  - Lỗi: `{ "success": false, "statusCode": 4xx/5xx, "error": { "code": "...", "message": "...", "details": ... }, "timestamp": "...", "requestId": "..."? }`.
- Trong `RemoteDataSource`:
  - Dùng `ApiResponseGuard.run(() => _api.xxx())` (`AsyncEither<T?>`) cho endpoint cho phép `data: null` (VD: DELETE/POST chỉ báo `success: true`).
  - Dùng `ApiResponseGuard.runRequired(() => _api.xxx())` (`AsyncEither<T>`) cho endpoint bắt buộc có payload (`data != null`); không coi `false`, `0`, `""`, `[]` là lỗi.
  - Chỉ dùng `ResultUtils.guardRemote(...)` cho endpoint không bọc `BaseResponse`.
- `ResultUtils.failureFrom(error)` giữ nguyên đầy đủ: `message`, `code` (`error.code`), `httpStatus` (null khi chưa nhận HTTP response — không dùng HTTP `0`), `details` (hỗ trợ List/Map/primitive, đọc chuỗi validation qua `failure.detailMessages`), `requestId`, `retryAfterSeconds` (`Retry-After`), `localErrorKind` (`network`, `timeout`, `cancelled`, `invalidResponse`), và tự loại bỏ HTML gateway body (502/503/504) để không lộ HTML lên UI.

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
