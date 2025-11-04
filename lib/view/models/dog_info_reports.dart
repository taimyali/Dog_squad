import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';

class DogInfoReports {
  String name, text, age, distance, image;
  DogInfoReports({
    required this.name,
    required this.text,
    required this.age,
    required this.distance,
    required this.image,
  });
}

List<DogInfoReports> dogInfoRep = [
  DogInfoReports(
    name: AppStrings.sparky,
    text: "Korem ipsum dolor sit amet,\nconsectetur adipiscing.",
    age: "1.5 Years old",
    distance: "3.5 KM Edinburg,\nTexas",
    image: AppAssets.semiCircleDogImg,
  ),
  DogInfoReports(
    name: AppStrings.sparky,
    text: "Korem ipsum dolor sit amet,\nconsectetur adipiscing.",
    age: "1.5 Years old",
    distance: "3.5 KM Edinburg,\nTexas",
    image: AppAssets.semiCircleDogImg,
  ),
  DogInfoReports(
    name: AppStrings.sparky,
    text: "Korem ipsum dolor sit amet,\nconsectetur adipiscing.",
    age: "1.5 Years old",
    distance: "3.5 KM Edinburg,\nTexas",
    image: AppAssets.semiCircleDogImg,
  ),
];
