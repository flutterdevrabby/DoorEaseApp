// ignore_for_file: unused_element

import 'dart:io';
import 'package:door_manage_app/features/auth/forget_password/presentation/forget_password_screen.dart';
import 'package:door_manage_app/features/auth/sign_up/presentation/sign_up_screen.dart';
import 'package:flutter/cupertino.dart';
import '../features/auth/congratulations_screen/presentation/congratulation_screen.dart';
import '../features/auth/email_verify/presentation/email_verify.dart';
import '../features/auth/forget_password_otp_verify/presentation/forget_password_otp_verify_screen.dart';
import '../features/auth/sign_in/presentation/sign_in_screen.dart';
import '../features/auth/otp_verify/presentation/otp_verify_screen.dart';
import '../features/auth/reset_password/presentation/reset_password_screen.dart';
import '../features/contact_us/presentation/contact_us_screen.dart';
import '../features/edit_profile/presentation/edit_profile_screen.dart';
import '../features/measurement_details/presentation/measurment_details_screen.dart';
import '../features/measurment_submission/presentation/measurment_submission_screen.dart';
import '../features/new_measurement/presentation/new_measurment_screen.dart';
import '../features/notification/presentation/notification_screen.dart';
import '../features/pdf/presentation/pdf_screen.dart';
import '../features/privacy_policy/presentation/privacy_policy_screen.dart';
import '../features/profile/presentation/widget/change_password/presentation/change_password_screen.dart';
import '../features/start_measurment/presentation/start_measurment_screen.dart';
import '../features/start_measurment/presentation/widget/single_rabbet_step/presentation/single_rabbet_step.dart';
import '../features/start_measurment/presentation/widget/step_1/presentation/step_1.dart';
import '../features/start_measurment/presentation/widget/step_2/presentation/step_2.dart';
import '../features/start_measurment/presentation/widget/step_3/presentation/step_3.dart';
import '../features/start_measurment/presentation/widget/step_4/presentation/step_4.dart';
import '../features/start_measurment/presentation/widget/step_5/presentation/step_5.dart';
import '../features/start_measurment/presentation/widget/step_6/presentation/step_6.dart';
import '../features/start_measurment/presentation/widget/step_7/presentation/step_7.dart';
import '../features/start_measurment/presentation/widget/step_8/presentation/step_8.dart';
import '../features/terms_and_service/presentation/terms_and_codition.dart';
import '../features/welcome_screen/presentation/welcome_screen.dart';
import '../navigation_screen.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  static const String navigationScreen = '/NavigationScreen';
  static const String userTypeRoute = '/userTypeRoute';
  static const String signInScreen = '/signInScreen';
  static const String forgetPassword = '/forget_password_screen';
  static const String otpverifyScreen = '/otp_verify_screen';
  static const String resetPasswordScreen = '/reset_password_screen';
  static const String wellComeScreen = '/well_come_screen';
  static const String signUpScreen = '/signUpScreen';
  static const String emailVerifyScreen = '/email_verify_screen';
  static const String congratulationsScreen = '/congratulations_screen';
  static const String navigationBarScreen = '/navigation_Bar_screen';
  static const String changePasswordScreen = '/change_password_screen';
  static const String editProfileScreen = '/edit_profile_screen';
  static const String contactUsScreen = '/contacts_us_screen';
  static const String termsAndCodition = '/terms_and_condition_screen';
  static const String privacyPolicyScreen = '/privacy_policy_screen';
  static const String notificationScreen = '/notification_screen';
  static const String newMeasurmentScreen = '/new_measurment_screen';
  static const String startMeasurmentScreen = '/start_measurment_screen';
  static const String measurmentDetailsScreen = '/measurment_details_screen';
  static const String pdfScreen = '/pdf_screen';
  static const String measurmentSubmissionScreen =
      '/measurment_submission_screen';
  static const String step1 = '/Step1_screen';
  static const String step2 = '/Step2_screen';
  static const String step3 = '/Step3_screen';
  static const String step4 = '/Step4_screen';
  static const String step5 = '/Step5_screen';
  static const String step6 = '/Step6_screen';
  static const String step7 = '/Step7_screen';
  static const String step8 = '/Step8_screen';
  static const String singleRabbetStepScreen = '/single_rabbet_step_screen';

  static const String forgetPasswordOtpVerifyScreen =
      '/forgetPasswordOtpVerifyScreen';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.forgetPasswordOtpVerifyScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ForgetPasswordOtpVerifyScreen(email: args["email"]),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) =>
                    ForgetPasswordOtpVerifyScreen(email: args["email"]),
              );

      case Routes.forgetPassword:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ForgetPasswordScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const ForgetPasswordScreen(),
              );

      case Routes.signInScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const SignInScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const SignInScreen());

      case Routes.otpverifyScreen:
        final args = settings.arguments as Map<String, dynamic>;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: OtpVerifyScreen(email: args['email']),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => OtpVerifyScreen(email: args['email']),
              );

      case Routes.resetPasswordScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ResetPasswordScreen(email: args['email']),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) =>
                    ResetPasswordScreen(email: args['email']),
              );

      case Routes.wellComeScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const WellComeScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const WellComeScreen());
      case Routes.signUpScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const SignUpScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const SignUpScreen());
      case Routes.emailVerifyScreen:
        final args = settings.arguments as Map<String, dynamic>;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EmailVerifyScreen(email: args['email']),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => EmailVerifyScreen(email: args['email']),
              );
      case Routes.congratulationsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const CongratulationScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const CongratulationScreen(),
              );
      case Routes.navigationBarScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const NavigationBarScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const NavigationBarScreen(),
              );
      case Routes.changePasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ChangePasswordScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const ChangePasswordScreen(),
              );
      case Routes.editProfileScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const EditProfileScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const EditProfileScreen(),
              );
      case Routes.contactUsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ContactUsScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const ContactUsScreen());
      case Routes.termsAndCodition:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const TermsAndCodition(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const TermsAndCodition(),
              );
      case Routes.privacyPolicyScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const PrivacyPolicyScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const PrivacyPolicyScreen(),
              );
      case Routes.notificationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const NotificationScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const NotificationScreen(),
              );
      case Routes.newMeasurmentScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const NewMeasurmentScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const NewMeasurmentScreen(),
              );
      case Routes.startMeasurmentScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const StartMeasurmentScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const StartMeasurmentScreen(),
              );
      case Routes.measurmentDetailsScreen:
        final args = settings.arguments as Map?;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: MeasurmentDetailsScreen(id: args?['id']),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => MeasurmentDetailsScreen(id: args?['id']),
              );

      case Routes.pdfScreen:
        final args = settings.arguments as Map?;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: PdfScreen(data: args?['data']),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => PdfScreen(data: args?['data']),
              );
      case Routes.measurmentSubmissionScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const MeasurmentSubmissionScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const MeasurmentSubmissionScreen(),
              );
      case Routes.step1:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: Step1(), settings: settings)
            : CupertinoPageRoute(builder: (context) => Step1());
      case Routes.step2:
        final args = settings.arguments as Map?;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: Step2(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                ),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => Step2(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                ),
              );
      case Routes.step3:
        final args = settings.arguments as Map?;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: Step3(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                ),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => Step3(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                ),
              );
      case Routes.step4:
        final args = settings.arguments as Map?;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: Step4(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                ),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => Step4(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                ),
              );
      case Routes.step5:
        final args = settings.arguments as Map?;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: Step5(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                  firstHingSize: args?['firstHingSize'],
                  secondHingSize: args?['secondHingSize'],
                  thirdHingSize: args?['thirdHingSize'],
                  fourHingSize: args?['fourHingSize'],
                ),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => Step5(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                  firstHingSize: args?['firstHingSize'],
                  secondHingSize: args?['secondHingSize'],
                  thirdHingSize: args?['thirdHingSize'],
                  fourHingSize: args?['fourHingSize'],
                ),
              );
      case Routes.step6:
        final args = settings.arguments as Map?;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: Step6(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                  firstHingSize: args?['firstHingSize'],
                  secondHingSize: args?['secondHingSize'],
                  thirdHingSize: args?['thirdHingSize'],
                  fourHingSize: args?['fourHingSize'],
                  strikeSize: args?['strikeSize'],
                  topStrick: args?['topStrick'],
                  strickhole: args?['strickhole'],
                  thresholdHeight: args?['thresholdHeight'],
                ),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => Step6(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                  firstHingSize: args?['firstHingSize'],
                  secondHingSize: args?['secondHingSize'],
                  thirdHingSize: args?['thirdHingSize'],
                  fourHingSize: args?['fourHingSize'],
                  strikeSize: args?['strikeSize'],
                  topStrick: args?['topStrick'],
                  strickhole: args?['strickhole'],
                  thresholdHeight: args?['thresholdHeight'],
                ),
              );
      case Routes.step7:
        final args = settings.arguments as Map?;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: Step7(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                  firstHingSize: args?['firstHingSize'],
                  secondHingSize: args?['secondHingSize'],
                  thirdHingSize: args?['thirdHingSize'],
                  fourHingSize: args?['fourHingSize'],
                  strikeSize: args?['strikeSize'],
                  topStrick: args?['topStrick'],
                  strickhole: args?['strickhole'],
                  thresholdHeight: args?['thresholdHeight'],
                  frame: args?['frame'],
                ),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => Step7(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                  firstHingSize: args?['firstHingSize'],
                  secondHingSize: args?['secondHingSize'],
                  thirdHingSize: args?['thirdHingSize'],
                  fourHingSize: args?['fourHingSize'],
                  strikeSize: args?['strikeSize'],
                  topStrick: args?['topStrick'],
                  strickhole: args?['strickhole'],
                  thresholdHeight: args?['thresholdHeight'],
                  frame: args?['frame'],
                ),
              );
      case Routes.singleRabbetStepScreen:
        final args = settings.arguments as Map?;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: SingleRabbetStepScreen(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                  firstHingSize: args?['firstHingSize'],
                  secondHingSize: args?['secondHingSize'],
                  thirdHingSize: args?['thirdHingSize'],
                  fourHingSize: args?['fourHingSize'],
                  strikeSize: args?['strikeSize'],
                  topStrick: args?['topStrick'],
                  strickhole: args?['strickhole'],
                  thresholdHeight: args?['thresholdHeight'],
                  frame: args?['frame'],
                ),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => SingleRabbetStepScreen(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                  firstHingSize: args?['firstHingSize'],
                  secondHingSize: args?['secondHingSize'],
                  thirdHingSize: args?['thirdHingSize'],
                  fourHingSize: args?['fourHingSize'],
                  strikeSize: args?['strikeSize'],
                  topStrick: args?['topStrick'],
                  strickhole: args?['strickhole'],
                  thresholdHeight: args?['thresholdHeight'],
                  frame: args?['frame'],
                ),
              );
      case Routes.step8:
        final args = settings.arguments as Map?;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: Step8(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                  firstHingSize: args?['firstHingSize'],
                  secondHingSize: args?['secondHingSize'],
                  thirdHingSize: args?['thirdHingSize'],
                  fourHingSize: args?['fourHingSize'],
                  strikeSize: args?['strikeSize'],
                  topStrick: args?['topStrick'],
                  strickhole: args?['strickhole'],
                  thresholdHeight: args?['thresholdHeight'],
                  frame: args?['frame'],
                  doorThinkness: args?['doorThinkness'],
                  rabbet: args?['rabbet'],
                  stopHeight: args?['stopHeight'],
                  hingeBrackset: args?['hingeBrackset'],
                ),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => Step8(
                  doorName: args?['doorName'],
                  floorNumber: args?['floorNumber'],
                  buildingName: args?['buildingName'],
                  buildingLocation: args?['buildingLocation'],
                  notes: args?['notes'] ?? "",
                  doorpic: args?["doorPic"],
                  floorPlan: args?['floorPlan'],
                  doorSwing: args?['doorSwing'],
                  openingWidth: args?['openingWidth'],
                  openingHeight: args?['openingHeight'],
                  hinge: args?["hinge"],
                  firstHingSize: args?['firstHingSize'],
                  secondHingSize: args?['secondHingSize'],
                  thirdHingSize: args?['thirdHingSize'],
                  fourHingSize: args?['fourHingSize'],
                  strikeSize: args?['strikeSize'],
                  topStrick: args?['topStrick'],
                  strickhole: args?['strickhole'],
                  thresholdHeight: args?['thresholdHeight'],
                  frame: args?['frame'],
                  doorThinkness: args?['doorThinkness'],
                  rabbet: args?['rabbet'],
                  stopHeight: args?['stopHeight'],
                  hingeBrackset: args?['hingeBrackset'],
                ),
              );

      default:
        return null;
    }
  }
}

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
    : super(
        settings: settings,
        reverseTransitionDuration: const Duration(milliseconds: 1),
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return widget;
            },
        transitionDuration: const Duration(milliseconds: 1),
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              return FadeTransition(
                opacity: CurvedAnimation(parent: animation, curve: Curves.ease),
                child: child,
              );
            },
      );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
