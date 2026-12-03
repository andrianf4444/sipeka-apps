import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/account_controller.dart';

class ProfileDetailPage extends GetView<AccountController> {
  const ProfileDetailPage({Key? key}) : super(key: key);

  static const Color primaryPurple = Color(0xFF6A1B9A);
  static const Color accentBlue = Color(0xFF1E88E5);
  static const Color softPurple = Color(0xFFF3E5F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        foregroundColor: const Color(0xFF1C1C1C),
        title: const Text(
          'Detail Profil',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        final userData = controller.user.value;

        return RefreshIndicator(
          color: primaryPurple,
          onRefresh: controller.fetchUserProfile,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            children: [
              // Foto Profil
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [primaryPurple, accentBlue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: primaryPurple.withOpacity(0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    image: (userData?.photo != null && userData!.photo!.isNotEmpty)
                        ? DecorationImage(
                            image: NetworkImage(userData.photo!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: (userData?.photo == null || userData!.photo!.isEmpty)
                      ? const Icon(
                          Icons.person_rounded,
                          size: 56,
                          color: Colors.white,
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Text(
                  userData?.name ?? '-',
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C1C1C),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: softPurple,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    (userData?.role ?? 'Peserta').toUpperCase(),
                    style: const TextStyle(
                      color: primaryPurple,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // Kartu Informasi Akun
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: [
                    _buildInfoTile(
                      icon: Icons.badge_outlined,
                      iconColor: accentBlue,
                      label: 'ID Pengguna',
                      value: '#${userData?.id ?? '-'}',
                    ),
                    Divider(height: 1, color: Colors.grey.shade200),
                    _buildInfoTile(
                      icon: Icons.person_outline_rounded,
                      iconColor: accentBlue,
                      label: 'Nama Lengkap',
                      value: userData?.name ?? '-',
                    ),
                    Divider(height: 1, color: Colors.grey.shade200),
                    _buildInfoTile(
                      icon: Icons.email_outlined,
                      iconColor: accentBlue,
                      label: 'Email',
                      value: userData?.email ?? '-',
                    ),
                    Divider(height: 1, color: Colors.grey.shade200),
                    _buildInfoTile(
                      icon: Icons.verified_user_outlined,
                      iconColor: accentBlue,
                      label: 'Role',
                      value: userData?.role ?? 'Peserta',
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1C1C1C),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}