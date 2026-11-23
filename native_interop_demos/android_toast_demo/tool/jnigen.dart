import 'dart:io';

import 'package:jnigen/jnigen.dart';

Future<void> main(List<String> args) async {
  final packageRoot = Platform.script.resolve('../');
  Directory.current = packageRoot.toFilePath();
  await JniGenerator(
    output: Output(
      dart: DartOutput(
        path: packageRoot.resolve('lib/gen/'),
        structure: OutputStructure.packageStructure,
      ),
    ),
    input: Input(
      androidSdk: AndroidSdk(addGradleDeps: true),
      classes: [
        'android.widget.Toast', // provided by Android OS
      ],
    ),
  ).generate();
}
