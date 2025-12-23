import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gastos_app/constants/keys.dart';
import 'package:gastos_app/core/api_client.dart';
import 'package:gastos_app/core/helpers/jwt.dart';
import 'package:gastos_app/data/models/auth.dart';
import 'package:gastos_app/data/models/user.dart';
import 'package:gastos_app/data/request/login_request.dart';
import 'package:gastos_app/data/request/register_request.dart';

class AuthProvider extends ChangeNotifier {
  final ApiClient _apiClient;
  final FlutterSecureStorage _secureStorage;

  bool _isAutheticated = false;
  bool get isAutheticated => _isAutheticated;

  String? _accessToken;
  String? get accessToken => _accessToken;

  UserModel? _user;
  UserModel? get user => _user;

  AuthProvider(this._apiClient) : _secureStorage = const FlutterSecureStorage();

  Future<void> initializeAuth() async {
    final String? token = await _secureStorage.read(key: Keys.accessToken);
    final String? user = await _secureStorage.read(key: Keys.accessUser);

    if (token != null && user != null) {
      _isAutheticated = true;
      _accessToken = token;
      final jsonMap = jsonDecode(user) as Map<String, dynamic>;
      _user = UserModel.fromJson(jsonMap);
    } else {
      _isAutheticated = false;
      _user = null;
    }
    notifyListeners();
  }

  void forceLogout() {
    if (_isAutheticated) {
      _isAutheticated = false;
      _user = null;

      notifyListeners();
    }
  }

  Future<bool> login(String username, String password) async {
    try {
      final request = LoginRequest(username: username, password: password);
      final res = await _apiClient.post(
        "/auth/login",
        request.toJson(),
        (json) => AuthModel.fromJson(json as Map<String, dynamic>),
      );
      if (res.success && res.data != null) {
        _user = res.data!.user;
        _accessToken = res.data!.token;
        final jsonString = jsonEncode(res.data!.user.toJson());
        await _secureStorage.write(key: Keys.accessUser, value: jsonString);
        await _secureStorage.write(
          key: Keys.accessToken,
          value: res.data!.token,
        );

        _isAutheticated = true;
        notifyListeners();

        Fluttertoast.showToast(msg: "¡Sea bienvenido!");

        return true;
      } else {
        Fluttertoast.showToast(msg: res.messages.join("\n"));

        return false;
      }
    } on DioException catch (e) {
      String errorMessage =
          "Error de conexión. Verifica tu red o intenta más tarde.";

      if (e.response != null) {
        errorMessage =
            "Error del servidor: ${e.response?.statusCode ?? 'Desconocido'}";
      }

      Fluttertoast.showToast(msg: errorMessage);

      return false;
    } catch (e) {
      Fluttertoast.showToast(msg: "Ocurrió un error inesperado.");
      return false;
    }
  }

  Future<void> register(
    String username,
    String password,
    String fullName,
  ) async {
    final request = RegisterRequest(
      fullName: fullName,
      username: username,
      password: password,
    );

    final res = await _apiClient.post(
      "/auth/register",
      request.toJson(),
      null
    );

    if (res.success == true) {
      Fluttertoast.showToast(msg: "¡Su cuenta ha sido creada!");
    } else {
      Fluttertoast.showToast(msg: res.messages.join("\n"));
    }
  }

  Future<void> logout() async {
    await _secureStorage.delete(key: Keys.accessToken);
    await _secureStorage.delete(key: Keys.accessUser);

    _isAutheticated = false;
    _user = null;

    notifyListeners();
    Fluttertoast.showToast(msg: "Su sesión ha sido cerrada.");
  }

  Future<bool> checkAndHandleTokenExpiry(String token) async {

    if (isTokenExpired(token)) {
      await _secureStorage.delete(key: Keys.accessToken);
      await _secureStorage.delete(key: Keys.accessUser);
      _isAutheticated = false;
      notifyListeners();
      return true;
    }
    return false;
  }

  bool isAuthTokenExpiredAndHandled() {
    final token = _accessToken; 
    
    if (token == null) {
        return true; 
    }

    if (isTokenExpired(token)) {

        checkAndHandleTokenExpiry(token); 
        return true; 
    }
    return false;
}
}
