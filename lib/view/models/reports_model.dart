import 'package:dogsquad/view/core/app_strings.dart';

class DogReports {
  String title, name, date, text;
  DogReports({
    required this.title,
    required this.name,
    required this.date,
    required this.text,
  });
}

List<DogReports> dogReports = [
  DogReports(
    title: "Report 1",
    name: AppStrings.sparky,
    date: "March 1, 2023 to March 7, 2023",
    text: "Korem ipsum dolor sit amet, consectetur adipiscing elit.",
  ),
  DogReports(
    title: "Report 2",
    name: AppStrings.sparky,
    date: "March 1, 2023 to March 7, 2023",
    text: "Korem ipsum dolor sit amet, consectetur adipiscing elit.",
  ),
  DogReports(
    title: "Report 3",
    name: AppStrings.sparky,
    date: "March 1, 2023 to March 7, 2023",
    text: "Korem ipsum dolor sit amet, consectetur adipiscing elit.",
  ),
];
