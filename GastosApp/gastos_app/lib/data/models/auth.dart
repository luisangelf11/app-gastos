import 'package:gastos_app/data/models/user.dart';

class AuthModel {
  final UserModel user;
  final String token;

  AuthModel({required this.user, required this.token});

  factory AuthModel.fromJson(Map<String, dynamic> json) =>
      AuthModel(user: UserModel.fromJson(json["user"]), token: json["token"]);
}
