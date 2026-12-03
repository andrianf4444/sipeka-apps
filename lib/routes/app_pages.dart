import 'package:get/get.dart';
import '../binding/dashboard.dart';
import '../pages/login_page.dart';
import '../pages/register_page.dart';
import '../pages/dashboard_page.dart';
import '../pages/account_page.dart';
import '../pages/profile_detail_page.dart'; // Import halaman detail profil

class AppPages {
  static const initial = '/login';

  static final routes = [
    GetPage(
      name: '/login',
      page: () => const LoginPage(),
    ),
    GetPage(
      name: '/register',
      page: () => const RegisterPage(),
    ),
    GetPage(
      name: '/dashboard',
      page: () => const DashboardPage(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: '/account',
      page: () => const AccountPage(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: '/profile-detail',
      page: () => const ProfileDetailPage(),
    ),
  ];
}