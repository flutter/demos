import 'package:graalvm_test/graal/java/lang/CharSequence.dart';
import 'package:graalvm_test/graal/org/graalvm/polyglot/_package.dart' as graal;
import 'package:jni/jni.dart';

void main(List<String> arguments) {
  Jni.spawn(
    classPath: [
      './mvn_jar/collections-24.2.2.jar',
      './mvn_jar/icu4j-24.2.2.jar',
      './mvn_jar/jniutils-24.2.2.jar',
      './mvn_jar/js-language-24.2.2.jar',
      './mvn_jar/nativebridge-24.2.2.jar',
      './mvn_jar/nativeimage-24.2.2.jar',
      './mvn_jar/polyglot-24.2.2.jar',
      './mvn_jar/regex-24.2.2.jar',
      './mvn_jar/truffle-api-24.2.2.jar',
      './mvn_jar/truffle-compiler-24.2.2.jar',
      './mvn_jar/truffle-enterprise-24.2.2.jar',
      './mvn_jar/truffle-runtime-24.2.2.jar',
      './mvn_jar/word-24.2.2.jar',
      './mvn_jar/xz-24.2.2.jar',
    ],
  );

  const jsCode =
      "(function myFun(param){console.log('Hello ' + param + ' from JS');})";

  using((arena) {
    final jsLang = 'js'.toJString()..releasedBy(arena);
    final langs = JArray.of(JString.type, [jsLang])..releasedBy(arena);
    final context = graal.Context.create(langs)?..releasedBy(arena);
    final value = context?.eval$1(
      jsLang,
      jsCode.toJString().as(CharSequence.type, releaseOriginal: true)
        ..releasedBy(arena),
    )?..releasedBy(arena);
    print(value);
    value?.execute(
      JArray.of(JString.type, ['World'.toJString()..releasedBy(arena)])
        ..releasedBy(arena),
    );
  });
}

