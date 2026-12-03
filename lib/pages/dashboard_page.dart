import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/account_controller.dart';
import 'account_page.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({Key? key}) : super(key: key);

  static const Color primaryPurple = Color(0xFF6A1B9A);
  static const Color accentBlue = Color(0xFF1E88E5);
  static const Color softPurple = Color(0xFFF3E5F5);

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const _HomeTabView(),
      const _MyTrainingTabView(),
      const AccountPage(),
    ];

    return Obx(
      () => Scaffold(
        backgroundColor: const Color(0xFFF8F9FC),
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: pages,
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(color: primaryPurple.withOpacity(0.1), width: 1),
            ),
            boxShadow: [
              BoxShadow(
                color: primaryPurple.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              indicatorColor: softPurple,
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: primaryPurple,
                  );
                }
                return TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                );
              }),
            ),
            child: NavigationBar(
              height: 68,
              backgroundColor: Colors.white,
              elevation: 0,
              selectedIndex: controller.currentIndex.value,
              onDestinationSelected: controller.changeTab,
              destinations: [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined, color: Colors.grey.shade600),
                  selectedIcon: const Icon(Icons.home_rounded, color: primaryPurple),
                  label: 'Beranda',
                ),
                NavigationDestination(
                  icon: Icon(Icons.menu_book_outlined, color: Colors.grey.shade600),
                  selectedIcon: const Icon(Icons.menu_book_rounded, color: primaryPurple),
                  label: 'Pelatihan',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline_rounded, color: Colors.grey.shade600),
                  selectedIcon: const Icon(Icons.person_rounded, color: primaryPurple),
                  label: 'Akun',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// TAB 1: TAMPILAN HOME SISTEM PELATIHAN KERJA
// ============================================================================
class _HomeTabView extends StatelessWidget {
  const _HomeTabView();

  static const Color primaryPurple = Color(0xFF6A1B9A);
  static const Color accentBlue = Color(0xFF1E88E5);
  static const Color softPurple = Color(0xFFF3E5F5);

  @override
  Widget build(BuildContext context) {
    final accountController = Get.find<AccountController>();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        children: [
          // 1. Header Sambutan User
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Halo, Selamat Datang 👋',
                      style: TextStyle(fontSize: 13.5, color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 4),
                    Obx(
                      () => Text(
                        accountController.user.value?.name ?? 'Peserta Pelatihan',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1C1C1C),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: primaryPurple.withOpacity(0.15)),
                ),
                child: IconButton(
                  icon: const Icon(Icons.notifications_outlined, color: primaryPurple),
                  onPressed: () {},
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // 2. Banner Utama (Gradasi Ungu - Biru)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [primaryPurple, accentBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: primaryPurple.withOpacity(0.25),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Sistem Pelatihan Kerja',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Siapkan Diri Menghadapi Dunia Industri',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: primaryPurple,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          'Jelajahi Kelas',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.workspace_premium_rounded,
                    size: 46,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 3. Statistik Ringkas (2 Kartu)
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  icon: Icons.play_circle_fill_rounded,
                  iconColor: primaryPurple,
                  bgColor: softPurple,
                  count: '2 Program',
                  label: 'Pelatihan Aktif',
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _buildStatCard(
                  icon: Icons.verified_rounded,
                  iconColor: accentBlue,
                  bgColor: const Color(0xFFE3F2FD),
                  count: '1 Sertifikat',
                  label: 'Telah Lulus',
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // 4. Kategori Bidang Keahlian
          const Text(
            'Bidang Pelatihan',
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C1C1C),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCategoryItem(Icons.code_rounded, 'IT & Web', primaryPurple),
              _buildCategoryItem(Icons.design_services_rounded, 'Desain', accentBlue),
              _buildCategoryItem(Icons.campaign_rounded, 'Marketing', primaryPurple),
              _buildCategoryItem(Icons.calculate_rounded, 'Administrasi', accentBlue),
            ],
          ),

          const SizedBox(height: 24),

          // 5. Rekomendasi Program Pelatihan
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Program Unggulan',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C1C1C),
                ),
              ),
              Text(
                'Lihat Semua',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: accentBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildTrainingCard(
            title: 'Fullstack Web Development (Laravel & Flutter)',
            category: 'Teknologi Informasi',
            duration: '4 Minggu • Online & Praktik',
            badgeColor: primaryPurple,
          ),
          const SizedBox(height: 12),
          _buildTrainingCard(
            title: 'Digital Marketing & Manajemen Media Sosial',
            category: 'Bisnis & Pemasaran',
            duration: '2 Minggu • Bersertifikat',
            badgeColor: accentBlue,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required String count,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  count,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C1C1C),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(IconData icon, String title, Color color) {
    return Column(
      children: [
        Container(
          width: 62,
          height: 62,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withOpacity(0.2)),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2D2D2D),
          ),
        ),
      ],
    );
  }

  Widget _buildTrainingCard({
    required String title,
    required String category,
    required String duration,
    required Color badgeColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: badgeColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.school_rounded, color: badgeColor, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                    color: badgeColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C1C1C),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  duration,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400),
        ],
      ),
    );
  }
}
class _MyTrainingTabView extends StatelessWidget {
  const _MyTrainingTabView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          'Pelatihan Saya',
          style: TextStyle(
            color: Color(0xFF1C1C1C),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color(0xFFF3E5F5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  size: 48,
                  color: Color(0xFF6A1B9A),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Belum Ada Jadwal Aktif Hari Ini',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                'Daftar program pelatihan Anda akan muncul di halaman ini.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}