import 'dart:io';

import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  await _ensureManifestAppNameLabel(context);
  await _ensureGitignoreRules(context);

  final shouldRunPubGet = context.vars['run_pub_get'] == true;
  if (!shouldRunPubGet) return;

  final coreDir = Directory('${Directory.current.path}/core');
  if (coreDir.existsSync()) {
    final ok = await _runStep(
      context: context,
      label: 'flutter pub get in core/',
      executable: 'flutter',
      arguments: const ['pub', 'get'],
      workingDirectory: coreDir.path,
    );
    if (!ok) return;
  }

  final rootOk = await _runStep(
    context: context,
    label: 'flutter pub get',
    executable: 'flutter',
    arguments: const ['pub', 'get'],
    workingDirectory: Directory.current.path,
  );
  if (!rootOk) return;

  final l10nOk = await _runStep(
    context: context,
    label: 'dart run intl_utils:generate',
    executable: 'dart',
    arguments: const ['run', 'intl_utils:generate'],
    workingDirectory: Directory.current.path,
  );
  if (!l10nOk) return;

  await _runStep(
    context: context,
    label: 'dart run build_runner build --delete-conflicting-outputs',
    executable: 'dart',
    arguments: const ['run', 'build_runner', 'build', '--delete-conflicting-outputs'],
    workingDirectory: Directory.current.path,
  );
}

Future<bool> _runStep({
  required HookContext context,
  required String label,
  required String executable,
  required List<String> arguments,
  required String workingDirectory,
}) async {
  final progress = context.logger.progress('Running $label');
  final result = await Process.run(
    executable,
    arguments,
    workingDirectory: workingDirectory,
    runInShell: true,
  );
  if (result.exitCode != 0) {
    progress.fail('$label failed');
    context.logger.err('${result.stderr}');
    return false;
  }
  progress.complete('Completed $label');
  return true;
}

Future<void> _ensureManifestAppNameLabel(HookContext context) async {
  final manifestFile = File(
    '${Directory.current.path}/android/app/src/main/AndroidManifest.xml',
  );
  if (!manifestFile.existsSync()) return;

  final content = await manifestFile.readAsString();
  final updated = content.replaceFirst(
    RegExp(r'android:label="[^"]*"'),
    'android:label="@string/app_name"',
  );
  if (updated != content) {
    await manifestFile.writeAsString(updated);
    context.logger.info(
      'Updated android:label to @string/app_name in AndroidManifest.xml',
    );
  }
}

Future<void> _ensureGitignoreRules(HookContext context) async {
  final gitignoreFile = File('${Directory.current.path}/.gitignore');
  var content = gitignoreFile.existsSync()
      ? await gitignoreFile.readAsString()
      : '';

  const requiredEntries = <String>[
    'core/build/',
    'core/.dart_tool/',
    '*.g.dart',
    '*.freezed.dart',
    '*.config.dart',
    'lib/core/gen/',
    'lib/l10n/gen/',
  ];

  final lines = content.split(RegExp(r'\r?\n')).map((e) => e.trim()).toSet();
  final missing = requiredEntries.where((entry) => !lines.contains(entry)).toList();
  if (missing.isEmpty) return;

  final buffer = StringBuffer(content.trimRight());
  if (buffer.isNotEmpty) {
    buffer.writeln();
    buffer.writeln();
  }
  buffer.writeln('# Core & generated code (do not commit)');
  for (final entry in missing) {
    buffer.writeln(entry);
  }
  await gitignoreFile.writeAsString(buffer.toString());
  context.logger.info('Updated .gitignore with core and generated file rules');
}
