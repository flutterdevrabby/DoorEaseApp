import 'dart:developer';

import 'package:door_manage_app/features/auth/sign_in/presentation/sign_in_screen.dart';
import 'package:flutter/material.dart';

import 'constants/app_constants.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';
import 'helpers/di.dart';
import 'helpers/helpers_method.dart';
import 'navigation_screen.dart';
import 'networks/api_access.dart';
import 'networks/dio/dio.dart';
import 'splash_screen.dart';


class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  @override
  void initState() {
    loadInitialData();
    super.initState();
  }

  bool _isLoading = true;

  Future<void> loadInitialData() async {
    await setInitValue();
  //  getTermRx.getTerm();
    //getPolicyRx.getPolicy();

    bool data = appData.read(kKeyIsLoggedIn) ?? false;
    // log("Decice ID======> ${appData.read(kKeyDeviceID)}");
    if (data) {
      String token = appData.read(kKeyAccessToken);
      log("Token is ===========> $token");
      DioSingleton.instance.update(token);
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const SplashScreen();
    } else {
      return appData.read(KKeyIsFirstTime)
          ? OnboardingScreen()
          : appData.read(kKeyIsLoggedIn)
              ? NavigationBarScreen()
              : SignInScreen();
    }
  }
}
