class UserModel {
  final int? id;
  final String? name;
  final String? email;
  final String? role;
  final String? photo;
  final String? createdAt;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.role,
    this.photo,
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final data = json['user'] ?? json['data'] ?? json;
    return UserModel(
      id: data['id'],
      name: data['name'],
      email: data['email'],
      // Menangani jika role berupa String (misal: 'admin') atau Object (misal: {'name': 'admin'})
      role: data['role'] is Map ? data['role']['name'] : data['role']?.toString(),
      // Menangani variasi nama kolom foto di Laravel (photo / avatar / profile_photo_url)
      photo: data['photo'] ?? data['avatar'] ?? data['profile_photo_url'],
      createdAt: data['created_at'],
    );
  }
}