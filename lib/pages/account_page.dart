import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/account_controller.dart';

class AccountPage extends GetView<AccountController> {
  const AccountPage({Key? key}) : super(key: key);

  static const Color primaryPurple = Color(0xFF6A1B9A); // Ungu Dominan
  static const Color accentBlue = Color(0xFF1E88E5);    // Biru Aksen
  static const Color softPurple = Color(0xFFF3E5F5);    // Ungu Lembut

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Obx(() {
        if (controller.isLoading.value && controller.user.value == null) {
          return const Center(
            child: CircularProgressIndicator(color: primaryPurple),
          );
        }

        final userData = controller.user.value;

        return RefreshIndicator(
          color: primaryPurple,
          onRefresh: controller.fetchUserProfile,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // ========================================================
                // 1. HEADER GRADASI UNGU-BIRU & PROFIL TENGAH
                // ========================================================
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(20, 54, 20, 64),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [primaryPurple, accentBlue],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Profil Peserta',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Foto Profil Tengah
                          GestureDetector(
                            onTap: () => Get.toNamed('/profile-detail'),
                            child: Container(
                              width: 88,
                              height: 88,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                border: Border.all(color: Colors.white, width: 3),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.18),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                                image: (userData?.photo != null &&
                                        userData!.photo!.isNotEmpty)
                                    ? DecorationImage(
                                        image: NetworkImage(userData.photo!),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                              child: (userData?.photo == null ||
                                      userData!.photo!.isEmpty)
                                  ? const Icon(
                                      Icons.person_rounded,
                                      size: 48,
                                      color: primaryPurple,
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 12),
                          // Nama User
                          Text(
                            userData?.name ?? 'Nama Peserta',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          // Email User
                          Text(
                            userData?.email ?? 'peserta@pelatihan.id',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.88),
                              fontSize: 13.5,
                            ),
                          ),
                          const SizedBox(height: 10),
                          // Badge Role & ID
                          // Container(
                          //   padding: const EdgeInsets.symmetric(
                          //       horizontal: 14, vertical: 4),
                          //   decoration: BoxDecoration(
                          //     color: Colors.white.withOpacity(0.2),
                          //     borderRadius: BorderRadius.circular(20),
                          //   ),
                          //   // child: Text(
                          //   //   '${(userData?.role ?? 'Peserta').toUpperCase()}  •  ID #${userData?.id ?? '-'}',
                          //   //   style: const TextStyle(
                          //   //     color: Colors.white,
                          //   //     fontSize: 11.5,
                          //   //     fontWeight: FontWeight.w600,
                          //   //     letterSpacing: 0.5,
                          //   //   ),
                          //   // ),
                          // ),
                        ],
                      ),
                    ),

                    // ========================================================
                    // 2. KARTU RINGKASAN AKTIVITAS PELATIHAN (OVERLAPPING)
                    // ========================================================
                    Positioned(
                      bottom: -36,
                      left: 20,
                      right: 20,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: primaryPurple.withOpacity(0.08),
                              blurRadius: 15,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildStatColumn('2', 'Diikuti', primaryPurple),
                            _buildVerticalDivider(),
                            _buildStatColumn('1', 'Selesai', accentBlue),
                            _buildVerticalDivider(),
                            _buildStatColumn('1', 'Sertifikat', primaryPurple),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 54),

                // ========================================================
                // 3. MENU AKUN ESENSIAL SISTEM PELATIHAN KERJA
                // ========================================================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Informasi & Akun',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D2D2D),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Column(
                          children: [
                            _buildMenuTile(
                              icon: Icons.badge_outlined,
                              color: primaryPurple,
                              title: 'Detail Data Peserta',
                              subtitle: 'Foto, ID, nama, email, dan role',
                              onTap: () => Get.toNamed('/profile-detail'),
                            ),
                            Divider(height: 1, color: Colors.grey.shade100),
                            _buildMenuTile(
                              icon: Icons.edit_outlined,
                              color: accentBlue,
                              title: 'Edit Profil',
                              subtitle: 'Perbarui nama dan foto profil',
                              onTap: () {
                                Get.snackbar(
                                  'Info',
                                  'Fitur Edit Profil siap dihubungkan ke API',
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                              },
                            ),
                            Divider(height: 1, color: Colors.grey.shade100),
                            _buildMenuTile(
                              icon: Icons.workspace_premium_outlined,
                              color: primaryPurple,
                              title: 'Sertifikat Kelulusan',
                              subtitle: 'Unduh sertifikat pelatihan kerja',
                              onTap: () {},
                            ),
                            Divider(height: 1, color: Colors.grey.shade100),
                            _buildMenuTile(
                              icon: Icons.lock_outline_rounded,
                              color: accentBlue,
                              title: 'Keamanan Akun',
                              subtitle: 'Ubah password login Anda',
                              onTap: () {},
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ========================================================
                      // 4. TOMBOL LOGOUT
                      // ========================================================
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: softPurple,
                            foregroundColor: primaryPurple,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: controller.logout,
                          icon: const Icon(Icons.logout_rounded, size: 20),
                          label: const Text(
                            'Keluar dari Sistem',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildStatColumn(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 32,
      width: 1,
      color: Colors.grey.shade200,
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1C1C1C),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}