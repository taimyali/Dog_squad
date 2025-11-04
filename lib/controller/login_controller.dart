// ignore_for_file: unused_local_variable

import '../view/core/app_strings.dart';
import '../view/exports/exports_all.dart';

class LoginController extends GetxController {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordControllerOtp = TextEditingController();
  TextEditingController confirmPassControllerOtp = TextEditingController();

  RxString errorMessageUsername = "".obs;
  RxString errorMessagePassword = "".obs;
  RxString errorMessageEmail = "".obs;

  RxString errorMessagePasswordOtp = "".obs;
  RxString errorMessageConfirmPassOtp = "".obs;

  RxBool rememberMe = false.obs;
  RxBool obscurePassword = true.obs;
  RxBool obscurePasswordOtp = true.obs;
  RxBool obscureConfirmPasswordOtp = true.obs;
  RxBool showResetPwdFields = false.obs;

  validateUsername() {
    if (usernameController.text.trim().isEmpty) {
      errorMessageUsername.value = "Please Enter UserName";
    } else {
      errorMessageUsername.value = "Please Enter Username";
    }
  }

  validatePassword() {
    if (passwordController.text.trim().isEmpty) {
      errorMessagePassword.value = "Please Enter Password";
    } else {
      errorMessagePassword.value = "";
    }
  }

  validaeEmail() {
    final bool emailValid = RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(emailController.text.trim());
    if (emailController.text.trim().isEmpty) {
      errorMessageEmail.value = "Please Enter Correct Email";
    }
  }

  void login() {
    validateUsername();
    validatePassword();
    if (errorMessagePassword.value == "" && errorMessageUsername.value == "") {
      // Get.to(LandingScreen());
    } else {
      Get.snackbar(
        AppStrings.error,
        AppStrings.allFieldIsRequired,
        // backgroundColor: Colors.black.withOpacity(0.5)
      );
      // ignore: avoid_print
      print("Login validation failed");
    }
  }

  void getOtp() {
    validaeEmail();
    if (errorMessageEmail.value == "") {
      // Get.to();
    }
  }

  validatePasswordOtp() {
    if (passwordControllerOtp.text.trim().isEmpty) {
      errorMessagePasswordOtp.value = "Please Enter Password";
    } else if (passwordControllerOtp.text.trim().length < 8) {
      errorMessagePasswordOtp.value = "Password should be Minimum 8 Characters";
    } else {
      errorMessagePasswordOtp.value = "";
    }
  }

  validateConfirmPasswordOtp() {
    if (confirmPassControllerOtp.text.trim().isEmpty) {
      errorMessageConfirmPassOtp.value = "Please Enter Password";
    } else if (passwordControllerOtp.text.trim() !=
        confirmPassControllerOtp.text.trim()) {
      errorMessageConfirmPassOtp.value = "Password didn't matched";
    } else {
      errorMessageConfirmPassOtp.value = "";
    }
  }

  void setNewPassword() {
    validatePasswordOtp();
    validateConfirmPasswordOtp();

    if (errorMessagePassword.value == "" &&
        errorMessageConfirmPassOtp.value == "") {
      // Get.off( LandingScreen());
    }
  }
}
