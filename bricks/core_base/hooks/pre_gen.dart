import 'dart:io';

import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final rawProjectName = context.vars['project_name']?.toString().trim() ?? '';
  final fallbackId = rawProjectName.isEmpty
      ? 'com.example.my_app'
      : 'com.example.$rawProjectName';

  var namespace = fallbackId;
  var applicationId = fallbackId;

  final gradleFile = File('${Directory.current.path}/android/app/build.gradle.kts');
  if (gradleFile.existsSync()) {
    final content = await gradleFile.readAsString();
    final nsMatch = RegExp(r'namespace\s*=\s*"([^"]+)"').firstMatch(content);
    final appIdMatch = RegExp(
      r'applicationId\s*=\s*"([^"]+)"',
    ).firstMatch(content);

    if (nsMatch != null && nsMatch.group(1) != null) {
      namespace = nsMatch.group(1)!;
    }
    if (appIdMatch != null && appIdMatch.group(1) != null) {
      applicationId = appIdMatch.group(1)!;
    }
  }

  context.vars = {
    ...context.vars,
    'android_namespace': namespace,
    'android_application_id': applicationId,
  };
}
