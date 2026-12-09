import 'dart:io';

/// Synchronizes the working reference app (`AGENTS.md`, `.agents/`, `assets/`,
/// `core/`, `lib/`, `test/`, `build.yaml`, `analysis_options.yaml`,
/// `pubspec.yaml`, and Android flavor files `android/app/build.gradle.kts`,
/// `android/app/proguard-rules.pro`) into `bricks/core_base/__brick__/`.
///
/// Run from repository root:
///   dart run tool/sync_bricks.dart
Future<void> main() async {
  final root = Directory.current;
  final pubspecFile = File('${root.path}/pubspec.yaml');
  if (!pubspecFile.existsSync()) {
    stderr.writeln('Error: run this script from the base_bloc_cubit root.');
    exitCode = 1;
    return;
  }

  final brickDir = Directory('${root.path}/bricks/core_base/__brick__');
  if (brickDir.existsSync()) {
    await brickDir.delete(recursive: true);
  }
  await brickDir.create(recursive: true);

  const rootFiles = <String>[
    'AGENTS.md',
    'analysis_options.yaml',
    'build.yaml',
    'pubspec.yaml',
    'android/app/build.gradle.kts',
    'android/app/proguard-rules.pro',
  ];

  const rootDirs = <String>[
    '.agents',
    'assets',
    'core',
    'lib',
    'test',
  ];

  var copiedCount = 0;

  for (final relativePath in rootFiles) {
    final source = File('${root.path}/$relativePath');
    if (!source.existsSync()) continue;
    await _copyTransformedFile(
      source: source,
      relativePath: relativePath,
      destinationRoot: brickDir.path,
    );
    copiedCount++;
  }

  for (final dirName in rootDirs) {
    final sourceDir = Directory('${root.path}/$dirName');
    if (!sourceDir.existsSync()) continue;

    await for (final entity in sourceDir.list(
      recursive: true,
      followLinks: false,
    )) {
      if (entity is! File) continue;
      final relativePath = _relativeTo(entity.path, root.path);
      if (_shouldSkip(relativePath)) continue;

      await _copyTransformedFile(
        source: entity,
        relativePath: relativePath,
        destinationRoot: brickDir.path,
      );
      copiedCount++;
    }
  }

  stdout.writeln(
    'Synced $copiedCount files into bricks/core_base/__brick__/',
  );
}

String _relativeTo(String fullPath, String rootPath) {
  final normalizedRoot = rootPath.endsWith('/') ? rootPath : '$rootPath/';
  if (fullPath.startsWith(normalizedRoot)) {
    return fullPath.substring(normalizedRoot.length);
  }
  return fullPath;
}

bool _shouldSkip(String relativePath) {
  final segments = relativePath.split('/');
  if (segments.contains('.DS_Store')) return true;
  if (segments.contains('.dart_tool')) return true;
  if (segments.contains('build')) return true;
  if (segments.last == 'pubspec.lock') return true;
  if (relativePath.endsWith('.g.dart')) return true;
  if (relativePath.endsWith('.freezed.dart')) return true;
  if (relativePath.endsWith('.config.dart')) return true;
  if (relativePath.startsWith('lib/core/gen/')) return true;
  if (relativePath.startsWith('lib/l10n/gen/')) return true;
  return false;
}

Future<void> _copyTransformedFile({
  required File source,
  required String relativePath,
  required String destinationRoot,
}) async {
  final target = File('$destinationRoot/$relativePath');
  await target.parent.create(recursive: true);

  if (_isBinaryAsset(relativePath)) {
    await source.copy(target.path);
    return;
  }

  var content = await source.readAsString();

  if (relativePath == 'pubspec.yaml') {
    content = content.replaceFirst(
      RegExp(r'^name:\s*base_bloc_cubit\b', multiLine: true),
      'name: {{project_name.snakeCase()}}',
    );
  } else if (relativePath.startsWith('test/') &&
      relativePath.endsWith('.dart')) {
    content = content.replaceAll(
      'package:base_bloc_cubit/',
      'package:{{project_name.snakeCase()}}/',
    );
  } else if (relativePath.startsWith('assets/env/.env.')) {
    content = content.replaceAll('Base App', '{{app_name}}');
  } else if (relativePath == 'android/app/build.gradle.kts') {
    content = content
        .replaceFirst(
          RegExp(r'namespace\s*=\s*"[^"]+"'),
          'namespace = "{{android_namespace}}"',
        )
        .replaceFirst(
          RegExp(r'applicationId\s*=\s*"[^"]+"'),
          'applicationId = "{{android_application_id}}"',
        )
        .replaceAll('Base App', '{{app_name}}');
  } else if (relativePath == 'analysis_options.yaml') {
    content = content.replaceAll(
      RegExp(r'^\s*-\s*bricks/\*\*\r?\n?', multiLine: true),
      '',
    );
  }

  await target.writeAsString(content);
}

bool _isBinaryAsset(String relativePath) {
  const binaryExts = <String>[
    '.png',
    '.jpg',
    '.jpeg',
    '.webp',
    '.gif',
    '.ico',
    '.ttf',
    '.otf',
    '.woff',
    '.woff2',
    '.pdf',
    '.zip',
  ];
  final lower = relativePath.toLowerCase();
  return binaryExts.any(lower.endsWith);
}
