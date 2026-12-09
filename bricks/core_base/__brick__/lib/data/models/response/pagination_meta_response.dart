import 'package:core/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pagination_meta_response.g.dart';

/// Pagination metadata returned inside `data.meta`.
@JsonSerializable()
class PageMeta extends Equatable {
  const PageMeta({
    this.page = 1,
    this.limit = 20,
    this.total = 0,
    this.totalPages = 0,
  });

  @JsonKey(defaultValue: 1)
  final int page;
  @JsonKey(defaultValue: 20)
  final int limit;
  @JsonKey(defaultValue: 0)
  final int total;
  @JsonKey(defaultValue: 0)
  final int totalPages;

  bool get hasNextPage => page < totalPages;
  bool get hasPreviousPage => page > 1;

  factory PageMeta.fromJson(Map<String, dynamic> json) =>
      _$PageMetaFromJson(json);

  Map<String, dynamic> toJson() => _$PageMetaToJson(this);

  @override
  List<Object?> get props => [page, limit, total, totalPages];
}

/// Paginated payload `{ "items": [...], "meta": { ... } }` inside `BaseResponse.data`.
@JsonSerializable(genericArgumentFactories: true)
class PageData<T> extends Equatable {
  const PageData({
    this.items = const [],
    this.meta = const PageMeta(),
  });

  @JsonKey(defaultValue: [])
  final List<T> items;
  final PageMeta meta;

  factory PageData.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$PageDataFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$PageDataToJson(this, toJsonT);

  @override
  List<Object?> get props => [items, meta];
}
