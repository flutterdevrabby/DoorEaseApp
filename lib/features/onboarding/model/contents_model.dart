

import '../../../gen/assets.gen.dart';

class ContentModel {
  final String images;
  final String titile;
  final String discription;

  ContentModel(
      {required this.images, required this.titile, required this.discription});
}

List<ContentModel> contents = [
  ContentModel(
    titile: "Accurate Measurements Made Easy",
    images: Assets.images.onboardingOne.path,
    discription:
        "Quickly measure, manage, and organize your door measurement projects with ease, accuracy, efficiency, flexibility, convenience, and precision.",
  ),
  ContentModel(
    titile: "Visual Guidance for Perfect Measurements",
    images: Assets.images.onboardingTwo.path,
    discription:
        "Get clear visual instructions for hinge sizes, strike points, and more for accurate and efficient measurements.",
  ),
  ContentModel(
    titile: "Perfectly Measured Doors for the Ideal Fit!",
    images: Assets.images.onboardingThree.path,
    discription:
        "Measure your door in a few easy steps for a perfect fit. Accurate results ensure your door looks great and functions perfectly. ",
  )
];
