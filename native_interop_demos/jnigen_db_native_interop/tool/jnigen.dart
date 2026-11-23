import 'dart:io';

import 'package:jnigen/jnigen.dart';

Future<void> main(List<String> args) async {
  final packageRoot = Platform.script.resolve('../');
  Directory.current = packageRoot.toFilePath();
  await JniGenerator(
    output: Output(
      dart: DartOutput(
        path: packageRoot.resolve('lib/gen/leveldb/'),
        structure: OutputStructure.packageStructure,
      ),
    ),
    input: Input(
      mavenDownloads: MavenDownloads(
        sourceDeps: ['org.iq80.leveldb:leveldb:0.12'],
      ),
      classes: [
        'org.iq80.leveldb.DB',
        'org.iq80.leveldb.Options',
        'org.iq80.leveldb.DBIterator',
        'org.iq80.leveldb.impl.Iq80DBFactory',
        'org.iq80.leveldb.impl.SeekingIteratorAdapter',
        'java.io.File',
      ],
    ),
  ).generate();
}
