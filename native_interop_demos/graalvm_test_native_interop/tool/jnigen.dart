import 'dart:io';

import 'package:jnigen/jnigen.dart';

Future<void> main(List<String> args) async {
  final packageRoot = Platform.script.resolve('../');
  Directory.current = packageRoot.toFilePath();
  await JniGenerator(
    output: Output(
      dart: DartOutput(
        path: packageRoot.resolve('lib/graal/'),
        structure: OutputStructure.packageStructure,
      ),
    ),
    input: Input(
      mavenDownloads: MavenDownloads(
        jarOnlyDeps: [
          'org.graalvm.polyglot:polyglot:24.2.1',
          'org.graalvm.polyglot:js:24.2.2',
        ],
      ),
      classes: [
        'org.graalvm.polyglot.Context',
        'org.graalvm.polyglot.Value',
      ],
    ),
  ).generate();
}
