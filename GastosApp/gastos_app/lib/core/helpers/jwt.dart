import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

bool isTokenExpired(String token) {
  try {
    final jwt = JWT.decode(token);
    final expirationTimestamp = jwt.payload["exp"];

    if (expirationTimestamp is int) {
      final expiryDate = DateTime.fromMillisecondsSinceEpoch(
        expirationTimestamp * 1000,
      );
      final now = DateTime.now();

      return expiryDate.isBefore(now);
    }

    return false;
  } on JWTException {
    return false;
  }
}

Duration getTokenRemainingTime(String token) {
  try {
    final jwt = JWT.decode(token);
    final expirationTimestamp = jwt.payload["exp"];
    if (expirationTimestamp is int) {
      final expiryDate = DateTime.fromMillisecondsSinceEpoch(
        expirationTimestamp * 1000,
      );
      final now = DateTime.now();

      return expiryDate.difference(now);
    }

    return Duration.zero;
  } on JWTException {
    return Duration.zero;
  }
}