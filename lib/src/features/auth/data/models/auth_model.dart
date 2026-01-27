import 'package:network/mapper/base_model.dart';

class AuthModel extends Model {
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final int expiresIn;

  const AuthModel({
    required this.accessToken,
    required this.tokenType,
    required this.expiresIn,
    required this.refreshToken,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    final accessToken = json['access_token'] as String? ?? '';
    final refreshToken = json['refresh_token'] as String? ?? '';
    final tokenType = json['token_type'] as String? ?? 'Bearer';
    final expiresIn = (json['expires_in'] as num?)?.toInt() ?? 0;

    return AuthModel(
      accessToken: accessToken,
      tokenType: tokenType,
      expiresIn: expiresIn,
      refreshToken: refreshToken,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'token_type': tokenType,
      'expires_in': expiresIn,
      'refresh_token': refreshToken,
    };
  }

  @override
  Model fromJson(Map<String, dynamic> json) {
    final accessToken = json['access_token'] as String? ?? '';
    final refreshToken = json['refresh_token'] as String? ?? '';
    final tokenType = json['token_type'] as String? ?? 'Bearer';
    final expiresIn = (json['expires_in'] as num?)?.toInt() ?? 0;

    return AuthModel(
      accessToken: accessToken,
      tokenType: tokenType,
      expiresIn: expiresIn,
      refreshToken: refreshToken,
    );
  }
}
