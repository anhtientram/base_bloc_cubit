---
name: verify-quality-gate
description: >-
  Runs the mandatory architectural, codegen, static analysis, and test quality
  gate before finishing any task or committing code. Use when reviewing changes,
  finishing a feature, or checking project health.
---

# Verify Quality Gate

Quy trình kiểm tra chất lượng bắt buộc trước khi bàn giao hoặc commit code.

## Steps

### 1. Kiểm tra ranh giới kiến trúc bằng tìm kiếm nhanh
Chạy các lệnh kiểm tra vi phạm quy tắc (kết quả mong đợi: không có vi phạm):

```bash
# 1. Cubit/Bloc KHÔNG được import Flutter UI, AppLocalization, SnackBarHelper, AppNavigator
grep -rnE "flutter/material|flutter/widgets|l10n|SnackBarHelper|AppNavigator|WidgetUtils|BuildContext" lib/presentations/pages/*/{cubit,bloc}/ || echo "OK: Cubit/Bloc clean"

# 2. Presentations KHÔNG được import trực tiếp tầng data (models/data_source/mapper) hoặc dio/retrofit
grep -rnE "data/models|data/data_source|data/mapper|package:dio|package:retrofit" lib/presentations/ || echo "OK: Presentations boundary clean"

# 3. Hạn chế hardcode mã màu hex ngoài lib/core/themes/
grep -rnE "Color\(0x" lib/presentations/ || echo "OK: No raw hex colors in UI"

# 4. Kiểm tra KHÔNG có file generated nào bị track/commit trong Git
git ls-files | grep -E "(\.g\.dart|\.freezed\.dart|\.config\.dart|lib/core/gen/|lib/l10n/gen/)" && echo "FAIL: Generated files are tracked in Git!" || echo "OK: No generated files tracked in Git"
```

### 2. Đồng bộ Codegen (khi có thay đổi `.arb`, DTO, API, DI hoặc Assets)
```bash
dart run intl_utils:generate
dart run build_runner build --delete-conflicting-outputs
```

### 3. Phân tích tĩnh (`flutter analyze`)
Cả `core` và root app đều phải trả về `No issues found!`:
```bash
cd core && flutter analyze && cd .. && flutter analyze
```

### 4. Chạy toàn bộ Unit & Widget Tests
```bash
flutter test
```

### 5. Checklist xác nhận cuối cùng
- Đã có đủ 4 phần trong `presentations/pages/<feature>/` (`screen`, `components`, `cubit`/`bloc`, `models`).
- Lỗi ưu tiên message từ API trước, có fallback từ `AppLocalization` khi `errorMessage` rỗng/`null`.
- Shared widget dùng chung dễ tùy biến (không hardcode style/text).
- Không còn package dư thừa hoặc import không sử dụng.
