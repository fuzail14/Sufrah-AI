import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Holds the active locale. Flipping this between `en` and `ar` re-lays the
/// entire tree LTR <-> RTL, because [MaterialApp] derives [Directionality]
/// from the locale automatically.
class LocaleController extends Notifier<Locale> {
  @override
  Locale build() => const Locale('en');

  void setLocale(Locale locale) => state = locale;

  void toggle() {
    state = state.languageCode == 'ar'
        ? const Locale('en')
        : const Locale('ar');
  }

  bool get isArabic => state.languageCode == 'ar';
}

final localeControllerProvider =
    NotifierProvider<LocaleController, Locale>(LocaleController.new);

/// Convenience selector for widgets that only care about text direction.
final isArabicProvider = Provider<bool>(
  (ref) => ref.watch(localeControllerProvider).languageCode == 'ar',
);
