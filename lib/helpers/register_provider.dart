
import 'package:provider/provider.dart';

import '../provider/auth_provider.dart';

var providers = [
  ChangeNotifierProvider<AuthProvider>(create: (context) => AuthProvider()),
  // ChangeNotifierProvider<OfferProvider>(create: (context) => OfferProvider()),
  // ChangeNotifierProvider<ResturentProfileProvider>(
  //     create: (context) => ResturentProfileProvider()),
  // ChangeNotifierProvider<OwnerAreaProvider>(
  //     create: (context) => OwnerAreaProvider()),
  // ChangeNotifierProvider<FilterProvider>(
  //     create: (context) => FilterProvider()),
  // ChangeNotifierProvider<OwnerTimePickProvider>(
  //     create: (context) => OwnerTimePickProvider()),
  // ChangeNotifierProvider<CategoryProvider>(
  //     create: (context) => CategoryProvider()),
];
