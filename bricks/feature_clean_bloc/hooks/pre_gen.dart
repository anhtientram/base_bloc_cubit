import 'dart:io';

import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final pubspecFile = File('${Directory.current.path}/pubspec.yaml');
  var projectName = 'app';

  if (pubspecFile.existsSync()) {
    final content = await pubspecFile.readAsString();
    final match = RegExp(
      r'^name:\s*([a-zA-Z0-9_]+)',
      multiLine: true,
    ).firstMatch(content);
    if (match != null && match.group(1) != null) {
      projectName = match.group(1)!;
    }
  }

  context.vars = {
    ...context.vars,
    'project_name': projectName,
  };
}
