import 'package:dogsquad/view/exports/exports_all.dart';

class CreateNewPasswordController extends GetxController {
  TextEditingController setNewPassword = TextEditingController();
  TextEditingController reEnterPassowrd = TextEditingController();

  RxString errorMessageSetNewpassword = "".obs;
  RxString errorMessageReEnterpassword = "".obs;
}
