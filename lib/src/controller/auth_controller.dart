import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_api_part2/src/pages/home_screen.dart';
import 'package:flutter_application_api_part2/src/service/auth_service.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final AuthService authService = AuthService();

  //Text Field
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  RxBool isLoading = false.obs;
  RxBool isVisibility = false.obs;

  Future<void> login() async {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        backgroundColor: Colors.red,
        'Warning',
        'Please Enter Your Username and Password',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    try {
      isLoading.value = true;

      final user = await authService.login(username, password);

      Get.off(HomeScreen());

      Get.snackbar(
        'Login Success',
        'Wellcome your Home Page',
        backgroundColor: Colors.green,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      throw Exception(e);
    }
  }

  void togglePass() {
    isVisibility.value =! isVisibility.value;
  }
}
