import 'package:islami_app/core/gen/assets.gen.dart';

class OnboardingDataModel {
  final AssetGenImage image;
  final String title;
  final String description;

  const OnboardingDataModel({
    required this.image,
    required this.title,
    this.description = '',
  });
}
