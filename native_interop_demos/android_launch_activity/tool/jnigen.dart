import 'dart:io';

import 'package:jnigen/jnigen.dart';

Future<void> main(List<String> args) async {
  final packageRoot = Platform.script.resolve('../');
  Directory.current = packageRoot.toFilePath();
  await JniGenerator(
    output: Output(
      dart: DartOutput(
        path: packageRoot.resolve('lib/gen/android.g.dart'),
        structure: OutputStructure.singleFile,
      ),
    ),
    input: Input(
      androidSdk: AndroidSdk(addGradleDeps: true),
      classPath: [
        packageRoot.resolve('build/app/tmp/kotlin-classes/release/'),
      ],
      classes: [
        // provided by Android OS
        'android.os.Bundle',
        'android.content.Intent',
        'android.content.Context',
        // Needed so it can be referenced from Dart
        'com.example.android_launch_activity.SecondActivity',
      ],
    ),
  ).generate();
}
