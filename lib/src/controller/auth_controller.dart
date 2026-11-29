
import 'package:flutter/material.dart';
import 'package:flutter_application_api_part2/src/model/models/login_model.dart';
import 'package:flutter_application_api_part2/src/service/auth_service.dart';
import 'package:get/get.dart';


class AuthController extends GetxController {
  final AuthService authService = AuthService();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;

  var user = Rxn<LoginModel>();

  Future<void> login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter username and password',
      );
      return;
    }

    try {
      isLoading.value = true;

      final result = await authService.login(
        username: username,
        password: password,
      );

      user.value = result;

      Get.snackbar(
        'Success',
        'Login successful',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

    } catch (e) {
      Get.snackbar(
        'Login Failed',
        e.toString().replaceFirst('Exception: ', ''),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
