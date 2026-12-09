import 'dart:io';

import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final shouldRunPubGet = context.vars['run_pub_get'] == true;
  if (!shouldRunPubGet) return;

  final coreDir = Directory('${Directory.current.path}/core');
  if (coreDir.existsSync()) {
    final coreProgress = context.logger.progress(
      'Running flutter pub get in core/',
    );
    final coreResult = await Process.run(
      'flutter',
      ['pub', 'get'],
      workingDirectory: coreDir.path,
      runInShell: true,
    );
    if (coreResult.exitCode != 0) {
      coreProgress.fail('flutter pub get failed in core/');
      context.logger.err('${coreResult.stderr}');
      return;
    }
    coreProgress.complete('Completed flutter pub get in core/');
  }

  final rootProgress = context.logger.progress('Running flutter pub get');
  final rootResult = await Process.run(
    'flutter',
    ['pub', 'get'],
    workingDirectory: Directory.current.path,
    runInShell: true,
  );
  if (rootResult.exitCode != 0) {
    rootProgress.fail('flutter pub get failed');
    context.logger.err('${rootResult.stderr}');
    return;
  }
  rootProgress.complete('Completed flutter pub get');
}
