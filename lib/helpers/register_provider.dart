import 'package:provider/provider.dart';

import '../provider/auth_provider.dart';
import '../provider/sign_in_provider.dart';
import '../provider/sign_up_provider.dart';

var providers = [
  ChangeNotifierProvider<AuthProvider>(create: (context) => AuthProvider()),

  ChangeNotifierProvider<SignInProvider>(create: (context) => SignInProvider()),

  ChangeNotifierProvider<SignupProvider>(create: (context) => SignupProvider()),

];
