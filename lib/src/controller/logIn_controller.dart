import 'package:get/get.dart';

class LoginController extends GetxController {
  RxBool isSelected = false.obs;

  void toggleSelection() {
    isSelected.value = !isSelected.value;
  }
}
