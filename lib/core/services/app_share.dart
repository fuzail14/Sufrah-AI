import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

/// Hands text or a card image to the OS share sheet (Instagram, WhatsApp, X).
/// Tests override [shareProvider].
class AppShare {
  const AppShare();

  Future<void> share(String text) => Share.share(text);

  Future<void> shareImage({
    required Uint8List bytes,
    required String text,
    String filename = 'sufrah-week.png',
  }) {
    return Share.shareXFiles(
      [
        XFile.fromData(
          bytes,
          mimeType: 'image/png',
          name: filename,
        ),
      ],
      text: text,
    );
  }
}

final shareProvider = Provider<AppShare>((ref) => const AppShare());
