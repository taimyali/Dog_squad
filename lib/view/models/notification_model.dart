import 'package:dogsquad/view/core/app_assets.dart';
import 'package:dogsquad/view/core/app_strings.dart';

class NotificationModel {
  String img, personName, pm;
  NotificationModel({
    required this.img,
    required this.personName,
    required this.pm,
  });
}

List<NotificationModel> notificationModel = [
  NotificationModel(
    img: AppAssets.notificationImage,
    personName: "Jenny Wilson",
    pm: "Norem ipsum dolor sit amet, consectetur\nadipiscing elit. Nunc vulputate libero.",
  ),
  NotificationModel(
    img: AppAssets.notificationImage,
    personName: AppStrings.name,
    pm: "Norem ipsum dolor sit amet, consectetur\nadipiscing elit. Nunc vulputate libero.",
  ),
  NotificationModel(
    img: AppAssets.notificationImage,
    personName: AppStrings.name,
    pm: "Norem ipsum dolor sit amet, consectetur\nadipiscing elit. Nunc vulputate libero.",
  ),
  NotificationModel(
    img: AppAssets.notificationImage,
    personName: AppStrings.name,
    pm: "Norem ipsum dolor sit amet, consectetur\nadipiscing elit. Nunc vulputate libero.",
  ),
  NotificationModel(
    img: AppAssets.notificationImage,
    personName: AppStrings.name,
    pm: "Norem ipsum dolor sit amet, consectetur\nadipiscing elit. Nunc vulputate libero.",
  ),
  NotificationModel(
    img: AppAssets.notificationImage,
    personName: AppStrings.name,
    pm: "Norem ipsum dolor sit amet, consectetur\nadipiscing elit. Nunc vulputate libero.",
  ),
  NotificationModel(
    img: AppAssets.notificationImage,
    personName: AppStrings.name,
    pm: "Norem ipsum dolor sit amet, consectetur\nadipiscing elit. Nunc vulputate libero.",
  ),
];
