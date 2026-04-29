class UserProfile {
  final int id;
  final String name;
  final String email;
  final String city;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.city,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    final address = json['address'] as Map<String, dynamic>?;
    return UserProfile(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      city: address?['city'] ?? 'Ciudad no disponible',
    );
  }
}
