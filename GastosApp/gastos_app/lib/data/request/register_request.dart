class RegisterRequest {
  final String fullName;
  final String username;
  final String password;

  RegisterRequest({
    required this.fullName,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    "fullName": fullName,
    "username": username,
    "password": password,
  };
}
