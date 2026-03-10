import 'dart:io';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:android_intent_plus/android_intent.dart';

part 'calling_provider.g.dart';

final phoneProvider = StateProvider.autoDispose<String>((ref) => '');

@riverpod
Future<void> launchPhoneDialer(Ref ref, {required String phoneNumber}) async {
  final currentPhoneNumber =
      phoneNumber.isNotEmpty ? phoneNumber : ref.read(phoneProvider);
  final trimmed = currentPhoneNumber.trim();
  if (trimmed.isEmpty) throw Exception('Phone number is empty');

  // On Android we can attempt to place the call directly using ACTION_CALL
  // if the app has CALL_PHONE permission. Otherwise fall back to the dialer.
  if (Platform.isAndroid) {
    // Check and request CALL_PHONE permission
    final status = await Permission.phone.status;
    if (!status.isGranted) {
      final req = await Permission.phone.request();
      if (!req.isGranted) {
        // Permission denied -> fallback to opening the dialer
        final uri = Uri(scheme: 'tel', path: trimmed);
        if (!await canLaunchUrl(uri)) throw Exception('Could not launch phone dialer for $trimmed');
        await launchUrl(uri);
        return;
      }
    }

    // Permission granted -> launch ACTION_CALL intent to place the call directly
    final intent = AndroidIntent(
      action: 'android.intent.action.CALL',
      data: 'tel:$trimmed',
    );
    await intent.launch();
    return;
  }

  // Non-Android platforms: open the default dialer (iOS will prompt the user).
  final uri = Uri(scheme: 'tel', path: trimmed);
  if (!await canLaunchUrl(uri)) throw Exception('Could not launch phone dialer for $trimmed');
  await launchUrl(uri);
}
