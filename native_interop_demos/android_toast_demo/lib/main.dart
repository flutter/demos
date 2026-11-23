// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:android_toast_demo/gen/android/content/Context.dart';
import 'package:android_toast_demo/gen/android/widget/_package.dart';
import 'package:android_toast_demo/gen/java/lang/CharSequence.dart';
import 'package:flutter/material.dart';
import 'package:jni/jni.dart';
import 'package:jni_flutter/jni_flutter.dart';

/// Display DateTime retrieved from Dart
void showToast() {
  using((arena) {
    final context = androidApplicationContext
        .as(Context.type, releaseOriginal: true)
      ..releasedBy(arena);
    final message = 'The time is now ${DateTime.now()}'
        .toJString()
        .as(CharSequence.type, releaseOriginal: true)
      ..releasedBy(arena);

    // Corresponds to this second signature:
    // public static Toast makeText (Context context,
    //              CharSequence text,
    //                int duration)
    // First one uses R namespace resources
    Toast.makeText$1(context, message, Toast.LENGTH_LONG)
      ?..releasedBy(arena)
      ..show();
  });
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text('Show Time'),
              onPressed: () => showToast(),
            ),
          ],
        ),
      ),
    );
  }
}
