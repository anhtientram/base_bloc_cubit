part of '{{name.snakeCase()}}_cubit.dart';

enum {{name.pascalCase()}}Status { initial, loading, success, error }

enum {{name.pascalCase()}}Action { none, load }

class {{name.pascalCase()}}State extends Equatable {
  const {{name.pascalCase()}}State({
    this.status = {{name.pascalCase()}}Status.initial,
    this.action = {{name.pascalCase()}}Action.none,
    this.items = const [],
    this.errorMessage,
  });

  final {{name.pascalCase()}}Status status;
  final {{name.pascalCase()}}Action action;
  final List<{{name.pascalCase()}}ItemModel> items;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, action, items, errorMessage];

  {{name.pascalCase()}}State copyWith({
    {{name.pascalCase()}}Status? status,
    {{name.pascalCase()}}Action? action,
    List<{{name.pascalCase()}}ItemModel>? items,
    String? errorMessage,
  }) {
    return {{name.pascalCase()}}State(
      status: status ?? this.status,
      action: action ?? this.action,
      items: items ?? this.items,
      errorMessage: errorMessage,
    );
  }
}
