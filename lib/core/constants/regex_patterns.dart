class RegexPatterns {
  static const String email             =    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  static final RegExp whitespace        =    RegExp(r'\s');
  static final RegExp uppercaseLetter   = RegExp(r'[A-Z]');
  static final RegExp specialCharacter  =  RegExp(r'[!@#$%^&*(),.?":{}|<>]');
}