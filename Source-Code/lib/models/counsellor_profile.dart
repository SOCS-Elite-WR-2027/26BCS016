/// Local profile for a trusted school counsellor contact.
class CounsellorProfile {
  const CounsellorProfile({
    required this.id,
    required this.displayName,
    required this.role,
    required this.email,
    required this.availability,
    this.isFictionalDemo = true,
  });

  final String id;
  final String displayName;
  final String role;
  final String email;
  final String availability;
  final bool isFictionalDemo;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'displayName': displayName,
        'role': role,
        'email': email,
        'availability': availability,
        'isFictionalDemo': isFictionalDemo,
      };

  factory CounsellorProfile.fromJson(Map<String, dynamic> json) {
    return CounsellorProfile(
      id: json['id'] as String,
      displayName: json['displayName'] as String,
      role: json['role'] as String,
      email: json['email'] as String,
      availability: json['availability'] as String,
      isFictionalDemo: json['isFictionalDemo'] as bool? ?? true,
    );
  }
}
