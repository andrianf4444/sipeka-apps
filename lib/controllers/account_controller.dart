import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import '../models/user_model.dart';

class AccountController extends GetxController {
  var isLoading = true.obs;
  var user = Rxn<UserModel>();
  final temp = GetStorage();

  // Disamakan dengan Base URL di login_controller.dart Anda
  final String baseUrl = 'http://localhost:8000/api';

  @override
  void onInit() {
    super.onInit();
    // Muat data awal dari GetStorage terlebih dahulu agar langsung tampil tanpa jeda
    loadLocalUser();
    // Kemudian sinkronkan data terbaru dari endpoint /api/user
    fetchUserProfile();
  }

  void loadLocalUser() {
    if (temp.hasData('name') || temp.hasData('email')) {
      user.value = UserModel(
        name: temp.read('name'),
        email: temp.read('email'),
      );
    }
  }

  Future<void> fetchUserProfile() async {
    try {
      isLoading(true);
      String? token = temp.read('token');

      final response = await http.get(
        Uri.parse('$baseUrl/user'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        user.value = UserModel.fromJson(responseBody);

        // Perbarui data di GetStorage jika ada perubahan dari server
        if (user.value?.name != null) temp.write('name', user.value!.name);
        if (user.value?.email != null) temp.write('email', user.value!.email);
      } else {
        print('Gagal memuat profil (${response.statusCode}): ${response.body}');
      }
    } catch (e) {
      print('Error fetchUserProfile: $e');
    } finally {
      isLoading(false);
    }
  }

  void logout() {
    temp.remove('token');
    temp.remove('name');
    temp.remove('email');
    Get.offAllNamed('/login');
  }
}