import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens an https URL in the device browser (or the partner app, if Universal
/// Links / App Links take over).
///
/// Tests override [urlLauncherProvider] so the export modal can be asserted
/// without leaving the widget tree.
class AppUrlLauncher {
  const AppUrlLauncher();

  Future<bool> open(Uri url) {
    return launchUrl(url, mode: LaunchMode.externalApplication);
  }
}

final urlLauncherProvider = Provider<AppUrlLauncher>(
  (ref) => const AppUrlLauncher(),
);
