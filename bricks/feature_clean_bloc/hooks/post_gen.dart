import 'dart:io';

import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final rawName = context.vars['name']?.toString().trim() ?? '';
  if (rawName.isEmpty) {
    context.logger.warn('Skipping auto-registration: missing feature name.');
    return;
  }

  final snakeName = rawName.snakeCase;
  final pascalName = rawName.pascalCase;
  final camelName = rawName.camelCase;
  final paramName = rawName.paramCase;

  await _registerRoute(
    context,
    snakeName: snakeName,
    pascalName: pascalName,
    paramName: paramName,
  );

  await _registerRemoteApi(
    context,
    snakeName: snakeName,
    pascalName: pascalName,
    camelName: camelName,
  );

  context.logger.info(
    'Next step: run `dart run build_runner build --delete-conflicting-outputs`.',
  );
}

Future<void> _registerRoute(
  HookContext context, {
  required String snakeName,
  required String pascalName,
  required String paramName,
}) async {
  final routesFile = File(
    '${Directory.current.path}/lib/presentations/routes.dart',
  );
  if (!routesFile.existsSync()) {
    context.logger.warn(
      'Skipped route registration: lib/presentations/routes.dart not found.',
    );
    return;
  }

  var content = await routesFile.readAsString();
  final routeClassName = '${pascalName}Route';
  if (RegExp('\\bclass\\s+$routeClassName\\b').hasMatch(content)) {
    context.logger.info(
      '$routeClassName is already registered in lib/presentations/routes.dart.',
    );
    return;
  }

  final importLine = "import 'pages/$snakeName/${snakeName}_screen.dart';";
  content = _insertImport(content, importLine);

  final routeBlock =
      '@TypedGoRoute<$routeClassName>(path: \'/$paramName\')\n'
      'class $routeClassName extends AppRouteData with \$$routeClassName {\n'
      '  const $routeClassName();\n\n'
      '  @override\n'
      '  Widget build(BuildContext context, GoRouterState state) =>\n'
      '      const ${pascalName}Screen();\n'
      '}';

  const anchorRouteConfig = 'final class _RouteConfig';
  const anchorNavigator = 'final class AppNavigator';

  if (content.contains(anchorRouteConfig)) {
    content = content.replaceFirst(
      anchorRouteConfig,
      '$routeBlock\n\n$anchorRouteConfig',
    );
  } else if (content.contains(anchorNavigator)) {
    content = content.replaceFirst(
      anchorNavigator,
      '$routeBlock\n\n$anchorNavigator',
    );
  } else {
    content = '${content.trimRight()}\n\n$routeBlock\n';
  }

  await routesFile.writeAsString(content);
  context.logger.success(
    'Registered $routeClassName in lib/presentations/routes.dart.',
  );
}

Future<void> _registerRemoteApi(
  HookContext context, {
  required String snakeName,
  required String pascalName,
  required String camelName,
}) async {
  final moduleFile = File(
    '${Directory.current.path}/lib/core/di/remote_api_module.dart',
  );
  if (!moduleFile.existsSync()) {
    context.logger.warn(
      'Skipped DI registration: lib/core/di/remote_api_module.dart not found.',
    );
    return;
  }

  var content = await moduleFile.readAsString();
  final apiClassName = '${pascalName}Api';
  final methodName = '${camelName}Api';
  if (RegExp('\\b$apiClassName\\b').hasMatch(content) ||
      content.contains('$methodName(Dio dio)')) {
    context.logger.info(
      '$apiClassName is already registered in lib/core/di/remote_api_module.dart.',
    );
    return;
  }

  final importLine =
      "import '../../data/data_source/remote/$snakeName/${snakeName}_api.dart';";
  content = _insertImport(content, importLine);

  final apiMethodBlock =
      '\n  @lazySingleton\n'
      '  $apiClassName $methodName(Dio dio) => $apiClassName(dio);\n';

  final lastBraceIndex = content.lastIndexOf('}');
  if (lastBraceIndex != -1) {
    final prefix = content.substring(0, lastBraceIndex).trimRight();
    final suffix = content.substring(lastBraceIndex);
    content = '$prefix\n$apiMethodBlock$suffix';
  } else {
    content = '${content.trimRight()}\n$apiMethodBlock';
  }

  await moduleFile.writeAsString(content);
  context.logger.success(
    'Registered $apiClassName in lib/core/di/remote_api_module.dart.',
  );
}

String _insertImport(String content, String importLine) {
  if (content.contains(importLine)) {
    return content;
  }

  final importMatches = RegExp(
    r"^import\s+['"
    '"'
    r"][^'"
    '"'
    r"]+['"
    '"'
    r"];",
    multiLine: true,
  ).allMatches(content).toList();

  if (importMatches.isEmpty) {
    return '$importLine\n\n$content';
  }

  final lastMatch = importMatches.last;
  return '${content.substring(0, lastMatch.end)}\n$importLine${content.substring(lastMatch.end)}';
}
