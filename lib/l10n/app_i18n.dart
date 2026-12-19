import 'dart:ui';

enum AppLanguage { system, zh, en }

class AppLanguageOption {
  const AppLanguageOption({
    required this.language,
    required this.nativeName,
    this.localeCode,
  });

  final AppLanguage language;
  final String nativeName;
  final String? localeCode;
}

class AppI18n {
  AppI18n._();

  /// Register new languages here to expose them in the language menu.
  static const List<AppLanguageOption> options = [
    AppLanguageOption(
      language: AppLanguage.zh,
      nativeName: '简体中文',
      localeCode: 'zh',
    ),
    AppLanguageOption(
      language: AppLanguage.en,
      nativeName: 'English',
      localeCode: 'en',
    ),
  ];

  static AppLanguage _language = AppLanguage.zh;

  static AppLanguage get language => _language;

  static set language(AppLanguage value) {
    _language = value;
  }

  static bool get isEnglish {
    switch (_language) {
      case AppLanguage.zh:
        return false;
      case AppLanguage.en:
        return true;
      case AppLanguage.system:
        final code = PlatformDispatcher.instance.locale.languageCode
            .toLowerCase();
        return code != 'zh';
    }
  }
}

String tr(String zh, String en) => AppI18n.isEnglish ? en : zh;
