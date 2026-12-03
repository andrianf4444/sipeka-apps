import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var isPasswordHidden = true.obs;
  var isLoading = false.obs;
  final temp = GetStorage();

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        'Peringatan',
        'Email dan password wajib diisi',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading(true);
      final response = await http.post(
        Uri.parse('http://localhost:8000/api/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        temp.write('name', responseBody['user']['name']);
        temp.write('email', responseBody['user']['email']);
        temp.write('token', responseBody['access_token']);
        Get.snackbar(
          'Berhasil',
          'Selamat datang di Sistem Pelatihan Kerja',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFF00B14F),
          colorText: Colors.white,
        );
        Get.offNamed('/dashboard');
      } else {
        final responseBody = jsonDecode(response.body);
        Get.snackbar(
          'Login Gagal',
          responseBody['message'] ?? 'Periksa kembali email dan password Anda',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error Koneksi',
        'Tidak dapat terhubung ke server',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }
}