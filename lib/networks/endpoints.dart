// ignore_for_file: constant_identifier_names

// const String url = String.fromEnvironment("BASE_URL");
// const String url = "http://192.168.40.77:8000";
const String url = "http://127.0.0.1:8000";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

final class EndPoints {
  EndPoints._();
  static String signUp() => "/signup";
  static String signin() => "/signin";
  static String signUpOtpverify() => "/verify-otp";
   static String signUpResendOtpverify() => "/resend-otp";
   static String resetPassword() => "/reset-password";
     static String forgetPassword() => "/forget-password";
     static String forgetOtpVerify() => "/verify-reset-otp";
      static String forgetResendOtp() => "/resend-reset-otp";


  static String logout() => "/api/logout";
  static String changePassword() => "/api/update-password";
  static String verifyOtp() => "/api/register-otp-verify";
  // Forget Pass

  static String verifyForgetPass() => "/api/verify-otp";
  static String resetPass() => "/api/reset-password";
  static String sendOtp() => "/api/password/request-otp";
  static String category() => "/api/categories";
  static String userAllAddress() => "/api/categories";
  static String addAddress() => "/api/categories";
  static String userEditAddress(int id) => "/api/categories";
  static String notification() => "/api/categories";
  static String deleteNotification(int id) => "/api/categories";
  static String viewProfile() => "/api/profile";
  static String updateProfile() => "/api/update-profile";

  static String recentMeasure() => "/api/resent-measurements";
  static String savedMeasure() => "/api/save-measurements/list";
  static String submittedMeasure() => "/api/submit-measurements/list";
  static String getMeasurementDetails(int id) => "/api/measurement/details/$id";
  static String deleteMeasurement(int id) => "/api/delete-measurement/$id";
  static String getTerm() => "/api/terms-and-condition";
  static String getPolicy() => "/api/privacy-policy";

  static String getNotification() => "/api/my-notifications";
  static String clearNotification() => "/api/delete-notifications";
  static String saveMeasurement() => "/api/save/measurement/store";
  static String submitMeasurement() => "/api/submit/measurement/store";

  static String getSettings() => "/api/app-setting";
}
