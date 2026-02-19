class Profile {
  final String email;
  final String firstName;
  final String lastName;
  final String password;
  final String phoneNumber;
  final String bio;
  final DateTime registeredAt;

  Profile({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.password,
    this.phoneNumber = '',
    this.bio = '',
    DateTime? registeredAt,
  }) : registeredAt = registeredAt ?? DateTime.now();
}