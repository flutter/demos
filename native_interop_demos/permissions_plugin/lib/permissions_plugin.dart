import 'package:flutter/foundation.dart';
import 'package:jni/jni.dart';
import 'package:jni_flutter/jni_flutter.dart';

import 'gen/android.g.dart';
import 'permissions_plugin_platform_interface.dart';

class PermissionsPlugin {
  Future<String?> getPlatformVersion() {
    return PermissionsPluginPlatform.instance.getPlatformVersion();
  }

  bool checkPermission(JObject context, String permission) {
    // Returns a simple true or false if the permission has been granted
    return using((arena) {
      final androidContext = context.as(Context.type)..releasedBy(arena);
      final result = ContextCompat.checkSelfPermission(
        androidContext,
        permission.toJString()..releasedBy(arena),
      );
      return result == PackageManager.PERMISSION_GRANTED;
    });
  }

  int checkAndRequestPermission(
    JObject context,
    String permission,
    Function callback,
  ) {
    return using((arena) {
      final androidContext = context.as(Context.type)..releasedBy(arena);
      final jPermission = permission.toJString()..releasedBy(arena);
      // Do I have permission?
      if (ContextCompat.checkSelfPermission(androidContext, jPermission) ==
          PackageManager.PERMISSION_GRANTED) {
        callback();
        return 0;
      }

      final engineId = PlatformDispatcher.instance.engineId;
      if (engineId == null) {
        return -1;
      }

      final activity = androidActivity(engineId)
          ?.as(Activity.type, releaseOriginal: true)
        ?..releasedBy(arena);
      if (activity == null) {
        return -1;
      }

      if (ActivityCompat.shouldShowRequestPermissionRationale(
        activity,
        jPermission,
      )) {
        // Has the user denied the permission before?
        // Give a reason why I need the permission
        debugPrint('I should ask for permission');
        // TODO: Flow to show UI to reshow perms dialog
        return -2;
      } else {
        // Ask for permission
        final permissions = JArray.of(JString.type, [jPermission])
          ..releasedBy(arena);
        ActivityCompat.requestPermissions(activity, permissions, 0);
      }
      return 0;
    });
  }
}
