import 'package:provider/provider.dart';

import '../provider/auth_provider.dart';
import '../provider/otp_provider.dart';
import '../provider/reset_password_provider.dart';
import '../provider/sign_in_provider.dart';
import '../provider/sign_up_provider.dart';

var providers = [
  ChangeNotifierProvider<AuthProvider>(create: (context) => AuthProvider()),

  ChangeNotifierProvider<SignInProvider>(create: (context) => SignInProvider()),

  ChangeNotifierProvider<SignupProvider>(create: (context) => SignupProvider()),

    ChangeNotifierProvider<OtpProvider>(create: (context) => OtpProvider()),

    ChangeNotifierProvider<ResetPasswordProvider >(create: (context) => ResetPasswordProvider ()),


];
