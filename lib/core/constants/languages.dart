class AppLanguage {
  final String name;
  final String nativeName;
  final String code;

  const AppLanguage({
    required this.name,
    required this.nativeName,
    required this.code,
  });
}

const supportedLanguages = [
  AppLanguage(name: 'English', nativeName: 'English', code: 'en'),
  AppLanguage(name: 'Malayalam', nativeName: 'മലയാളം', code: 'ml'),
  AppLanguage(name: 'Hindi', nativeName: 'हिन्दी', code: 'hi'),
  AppLanguage(name: 'Tamil', nativeName: 'தமிழ்', code: 'ta'), //------transilation completed
  AppLanguage(name: 'Kannada', nativeName: 'ಕನ್ನಡ', code: 'kn'),
  AppLanguage(name: 'Spanish', nativeName: 'Español', code: 'es'),
  AppLanguage(name: 'French', nativeName: 'Français', code: 'fr'),
  AppLanguage(name: 'Arabic', nativeName: 'العربية', code: 'ar'),
  AppLanguage(name: 'Portuguese', nativeName: 'Português', code: 'pt'),
  AppLanguage(name: 'German', nativeName: 'Deutsch', code: 'de'),
  AppLanguage(name: 'Chinese', nativeName: '中文', code: 'zh'),
];