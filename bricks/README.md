# Mason Bricks (`base_bloc_cubit`)

Thư mục này chứa 2 Mason brick dùng chung để khởi tạo dự án mới và sinh nhanh module Clean Architecture + BLoC/Cubit:

- `bricks/core_base`: Áp toàn bộ `core/`, `lib/`, `test/`, `assets/env/`, `build.yaml`, `AGENTS.md`, `.agents/` vào project Flutter mới tạo (`flutter create <app>`) mà **không đụng vào `android/` hay `ios/`**.
- `bricks/feature_clean_bloc`: Sinh nhanh 1 feature chuẩn gồm 17 file (`domains`, `data`, `presentations` 4 phần kèm `components/widgets/`, `bloc_test`).

## Đồng bộ sau khi chỉnh sửa base

Sau khi sửa code trong `lib/`, `core/`, `AGENTS.md` hoặc `.agents/` ở repo `base_bloc_cubit`, chạy 1 lệnh để cập nhật lại `bricks/core_base/__brick__/`:

```bash
dart run tool/sync_bricks.dart
```

## Áp dụng sang dự án mới qua Git

Trong dự án mới (ví dụ `sys_marketing` vừa chạy `flutter create`), cấu hình `mason.yaml`:

```yaml
bricks:
  core_base:
    git:
      url: <URL_REPO_BASE_BLOC_CUBIT>
      path: bricks/core_base
      ref: main
  feature_clean_bloc:
    git:
      url: <URL_REPO_BASE_BLOC_CUBIT>
      path: bricks/feature_clean_bloc
      ref: main
```

Chạy:

```bash
mason get
mason make core_base --project_name sys_marketing --app_name "Sys Marketing"
```

Khi tạo feature mới trong dự án:

```bash
mason make feature_clean_bloc --name facebook_pages
```

Sau khi tạo feature mới, hook `post_gen.dart` của `feature_clean_bloc` sẽ tự động đăng ký `*Api` vào `lib/core/di/remote_api_module.dart` và thêm `@TypedGoRoute` kế thừa `AppRouteData` vào `lib/presentations/routes.dart`. Bạn chỉ cần tùy chỉnh path/params (nếu có) rồi chạy `dart run build_runner build --delete-conflicting-outputs`.

## Cập nhật Mason Bricks & Mason CLI

Khi repo `base_bloc_cubit` có thay đổi mới trên brick:

```bash
# Cập nhật toàn bộ brick trong mason.yaml lên bản mới nhất
mason upgrade

# Nếu cài brick global (mason add -g)
mason upgrade -g

# Xóa cache nếu git branch chưa tự kéo commit mới nhất
mason cache clear && mason upgrade

# Cập nhật bản Mason CLI (mason_cli)
mason update
```
