import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:package_info_plus/package_info_plus.dart';

Future<void> initService() async {
  final service = FlutterBackgroundService();
  await service.configure(
      iosConfiguration: IosConfiguration(
        autoStart: true,
        onForeground: onStart,
        onBackground: onIosBackground,
      ),
      androidConfiguration: AndroidConfiguration(
          onStart: onStart, isForegroundMode: true, autoStart: true));
}

@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  DartPluginRegistrant.ensureInitialized();

  if (service is AndroidServiceInstance) {
    service.on('setAsForeground').listen((event) {
      service.setAsForegroundService();
    });

    service.on('setAsBackground').listen((event) {
      service.setAsBackgroundService();
    });
  }

  service.on('stopService').listen((event) {
    service.stopSelf();
  });

  Timer.periodic(Duration(seconds: 1), (timer) async {
    if (service is AndroidServiceInstance) {
      if (await service.isForegroundService()) {
        final deviceInfo = await getSystemInfo();
        service.setForegroundNotificationInfo(
            title: "Device Information", content: deviceInfo /*"Testing Content"*/);
      }
    }

    // TODO: --- perform actual tasks here ---

    debugPrint('Background service is running: ${DateTime.now()}');
    service.invoke('update');
  });
}

@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  return true;
}

Future<String> getSystemInfo() async {
  final deviceInfo = DeviceInfoPlugin();
  String appPart;

  final packageInfo = await PackageInfo.fromPlatform();
  appPart =
      '${packageInfo.appName} ${packageInfo.version} + ${packageInfo.buildNumber} (${packageInfo.packageName})';

  if (Platform.isAndroid) {
    final android = await deviceInfo.androidInfo;
    return '$appPart · android ${android.version.release} (sdk ${android.version.sdkInt}) · ${android.manufacturer} ${android.model}${android.isPhysicalDevice ? '' : ' [emulator]'}';
  } else if (Platform.isIOS) {
    final ios = await deviceInfo.iosInfo;
    return '$appPart · ios ${ios.systemVersion} · ${ios.name} ${ios.model} ${ios.isPhysicalDevice ? '' : ' [simulator] '}';
  } else {
    return '$appPart · ${Platform.operatingSystem} ${Platform.operatingSystemVersion}';
  }
}
