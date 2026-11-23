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
      androidSdk: AndroidSdk(
        addGradleDeps: true,
        androidExample: packageRoot.resolve('example/'),
      ),
      classes: [
        // provided by Android OS
        'android.app.Application',
        'androidx.activity.ComponentActivity',
        'androidx.fragment.app.FragmentActivity',
        'androidx.activity.result.ActivityResult',
        'androidx.core.app.ActivityCompat',
        'androidx.activity.result.ActivityResultCallback',
        'androidx.activity.result.ActivityResultLauncher',
        'androidx.activity.result.contract.ActivityResultContract',
        'android.content.Intent',
        'androidx.core.content.ContextCompat',
        'android.Manifest',
        'android.content.pm.PackageManager',
      ],
    ),
  ).generate();
}
