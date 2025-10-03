// ignore_for_file: constant_identifier_names

final class AppRegExpText {
  AppRegExpText._();
// Regular Expression
  static String kRegExpEmail =
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
  static String kRegExpPhone =
      // ignore: prefer_adjacent_string_concatenation
      "(\\+[0-9]+[\\- \\.]*)?(\\([0-9]+\\)[\\- \\.]*)?" +
          "([0-9][0-9\\- \\.]+[0-9])";

  static String patternMail =
      r"^(([^<>()[\]\\.,;:\s@\']+(\.[^<>()[\]\\.,;:\s@\']+)*)|(\'.+\'))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$";
}

const String kKeyAccessToken = "kKeyAccessToken";
const String kKeyRole = "kKeyRole";
const String kKeyUserFirstName = "kKeyUserFirstName";
const String kKeyUserLastName = "kKeyUserLastName";
const String kKeyIsLoggedIn = "kKeyIsLoggedIn";
const String kKeyDeviceID = "kKeyDeviceID";
const String kKeyFCMToken = "kKeyFCMToken";
const String KKeyUserId = "KKeyUserId";
const String kKeyLanguage = 'language';
const String kKeyLanguageCode = 'language_code';
const String kKeyCountryCode = 'language_code';
const String KKeyCountryAccessToken = 'KKeyCountryAccessToken';
const String KKeyIsLangaugePage = 'KKeyIsLangaugePage';
const String KKeyIsFirstTime = 'KKeyIsFirstTime';
const String KKeyIsAdminFirstTime = 'KKeyIsAdminFirstTime';
const String KKeyIsPaymentMethodAdded = 'KKeyIsPaymentMethodAdded';
const String KKeyPhoneNumber = 'KKeyPhoneNumber';
const String KKeyEmail = 'KKeyEmail';
const String otp = 'otp_code';

const String kKeyEnglish = 'en';
const String kKeyIndonesia = 'id';
const String kKeyArabic = 'ar';
const String kKeyGermany = 'de';
const String kKeyPortuguese = 'pt';
const String kKeyFrench = 'fr';
const String kKeyGerman = 'de';
const String kKeyHausa = 'ha';

const List<String> kLanguagesKey = [
  kKeyEnglish,
  kKeyHausa,
];
const Map languages = <String, String>{
  kKeyEnglish: "English",
  kKeyHausa: "Hausa"
};

const Map countriesCode = <String, String>{
  kKeyEnglish: "US",
  kKeyHausa: "NG"
};
