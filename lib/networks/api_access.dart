import 'package:door_manage_app/features/auth/sign_in/data/model/sign_in_response_mode.dart';
import 'package:rxdart/rxdart.dart';

import '../features/auth/forget_password/data/model/forget_password_response_model.dart';
import '../features/auth/forget_password/data/rx_forget_pass/rx.dart';
import '../features/auth/forget_password_otp_verify/data/model/forget_otp_response_model.dart';
import '../features/auth/forget_password_otp_verify/data/model/forget_resend_otp_response_model.dart';
import '../features/auth/forget_password_otp_verify/data/rx_post_forget_otp_verified/rx.dart';
import '../features/auth/forget_password_otp_verify/data/rx_post_resend_forget_otp_verified/rx.dart';
import '../features/auth/otp_verify/data/model/signup_otp_verified_response_mode.dart';
import '../features/auth/otp_verify/data/rx_post_otp_verified/rx.dart';
import '../features/auth/otp_verify/data/rx_post_resend_otp_verified/rx.dart';
import '../features/auth/reset_password/data/model/reset_password_response_model.dart';
import '../features/auth/reset_password/data/rx_post_reset_password/rx.dart';
import '../features/auth/sign_in/data/rx_post_signin/rx.dart';
import '../features/auth/sign_up/data/model/sign_up_response_mode.dart';
import '../features/auth/sign_up/data/rx_post_signup/rx.dart';
import '../features/edit_profile/data/edit_profile/rx.dart';
import '../features/home/data/rx_get_recent/rx.dart';
import '../features/home/model/measurement_response.dart';
import '../features/measure/data/rx_get_saved_measure/rx.dart';
import '../features/measure/data/rx_get_submitted_measure/rx.dart';
import '../features/measurement_details/data/rx_delete_measurement/rx.dart';
import '../features/measurement_details/data/rx_get_measurement_details/rx.dart';
import '../features/measurement_details/data/rx_submit_measurement/rx.dart';
import '../features/measurement_details/model/measurement_details_response.dart';
import '../features/notification/data/rx_clear_notification/rx.dart';
import '../features/notification/data/rx_get_notification/rx.dart';
import '../features/notification/model/notification_response.dart';
import '../features/privacy_policy/data/rx_get_policy/rx.dart';
import '../features/profile/data/get_profile/rx.dart';
import '../features/profile/model/profile_respose.dart';
import '../features/profile/presentation/widget/change_password/data/rx_change_password/rx.dart';
import '../features/settings/data/rx_get_settings/rx.dart';
import '../features/settings/model/settings_response.dart';
import '../features/start_measurment/data/rx_save_measurement/rx.dart';
import '../features/start_measurment/model/save_measurement_response.dart';
import '../features/terms_and_service/data/rx_get_terms/rx.dart';
import '../features/terms_and_service/model/term_response.dart';

SignInRx signInRx = SignInRx(
  empty: SignInResponseModel(),
  dataFetcher: BehaviorSubject<SignInResponseModel>(),
);

SignUpRx signupRx = SignUpRx(
  empty: SignupResponseModel(),
  dataFetcher: BehaviorSubject<SignupResponseModel>(),
);

SignUpOtpVerifiedRx signUpOtpVerifiedRx = SignUpOtpVerifiedRx(
  empty: SignupOtpVerifiedResponseModel(),
  dataFetcher: BehaviorSubject<SignupOtpVerifiedResponseModel>(),
);

SignUpResendOtpVerifiedRx signUpResendOtpVerifiedRx= SignUpResendOtpVerifiedRx(
  empty: SignupOtpVerifiedResponseModel(),
  dataFetcher: BehaviorSubject<SignupOtpVerifiedResponseModel>(),
);


 ResetPasswordRx  resetPasswordRx=  ResetPasswordRx(
  empty: ResetPasswordResponseModel(),
  dataFetcher: BehaviorSubject<ResetPasswordResponseModel>(),
);


ForgetPasswordRx  forgetPasswordRx=  ForgetPasswordRx(
  empty: ForgetPasswordResponseModel(),
  dataFetcher: BehaviorSubject<ForgetPasswordResponseModel>(),
);

ForgetOtpRx  forgetOtpRx=  ForgetOtpRx(
  empty:  ForgetOtpResponseModel(),
  dataFetcher: BehaviorSubject< ForgetOtpResponseModel>(),
);


ForgetResendOtpRx  forgetResendOtpRx=  ForgetResendOtpRx(
  empty:  ForgetResendOtpResponseModel(),
  dataFetcher: BehaviorSubject<ForgetResendOtpResponseModel>(),
);





///////////////





ChangePasswordRx changePasswordRx = ChangePasswordRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);

UserProfileRx userProfileRxObj = UserProfileRx(
  empty: ProfileResponse(),
  dataFetcher: BehaviorSubject<ProfileResponse>(),
);

UpdateProfileRx updateProfileRxObj = UpdateProfileRx(
  empty: (),
  dataFetcher: BehaviorSubject<Map>(),
);

GetRecentMeasureRx getRecentMeasureRx = GetRecentMeasureRx(
  empty: MeasurementResponse(),
  dataFetcher: BehaviorSubject<MeasurementResponse>(),
);

GetSavedMeasureRx getSavedMeasureRx = GetSavedMeasureRx(
  empty: MeasurementResponse(),
  dataFetcher: BehaviorSubject<MeasurementResponse>(),
);

GetSubmittedMeasureRx getSubmittedMeasureRx = GetSubmittedMeasureRx(
  empty: MeasurementResponse(),
  dataFetcher: BehaviorSubject<MeasurementResponse>(),
);

GetMeasurementDetailsRx getMeasurementDetailsRx = GetMeasurementDetailsRx(
  empty: MeasurementDetailsResponse(),
  dataFetcher: BehaviorSubject<MeasurementDetailsResponse>(),
);

DeleteMeasurementRx deleteMeasurementRx = DeleteMeasurementRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);

GetTermRx getTermRx = GetTermRx(
  empty: TermResponse(),
  dataFetcher: BehaviorSubject<TermResponse>(),
);

GetPolicyRx getPolicyRx = GetPolicyRx(
  empty: TermResponse(),
  dataFetcher: BehaviorSubject<TermResponse>(),
);

GetNotificationRx getNotificationRx = GetNotificationRx(
  empty: NotificationResponse(),
  dataFetcher: BehaviorSubject<NotificationResponse>(),
);

ClearNotificationRx clearNotificationRx = ClearNotificationRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);

SaveMeasurementRx saveMeasurementRx = SaveMeasurementRx(
  empty: SaveMeasurementResponse(),
  dataFetcher: BehaviorSubject<SaveMeasurementResponse>(),
);

SubmitMeasurementRx submitMeasurementRx = SubmitMeasurementRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);

GetSettingsRx getSettingsRx = GetSettingsRx(
  empty: SettingsResponse(),
  dataFetcher: BehaviorSubject<SettingsResponse>(),
);
