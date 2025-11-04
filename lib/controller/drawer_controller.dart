import 'package:dogsquad/view/exports/exports_all.dart';

class NavigatorScreen extends GetxController {
  bool isHome = false;
  makeTrue() {
    isHome = true;
    update();
  }

  makeFalse() {
    isHome = false;
    update();
  }
}
