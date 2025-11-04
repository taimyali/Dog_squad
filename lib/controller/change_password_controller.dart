import 'package:dogsquad/view/exports/exports_all.dart';

class ChangePasswordController extends GetxController {
  TextEditingController existingPassword = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  TextEditingController reEnterPassword = TextEditingController();

  RxString errorMessageExistingPassword = "".obs;
  RxString errorMessageNewPassword = "".obs;
  RxString errorMessageReEnterPassword = "".obs;
}
