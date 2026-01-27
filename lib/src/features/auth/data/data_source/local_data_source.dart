import '../../../../core/domain/local_data_source/secure_storage_service.dart';
import '../models/auth_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveToken(AuthModel token);
  Future<String?> getAccessToken();
  Future<void> clearToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SecureStorageService storage;

  AuthLocalDataSourceImpl(this.storage);

  @override
  Future<void> saveToken(AuthModel token) async {
    final expiresAt = DateTime.now()
        .add(Duration(seconds: token.expiresIn))
        .millisecondsSinceEpoch;

    await Future.wait([
      storage.write(SecureKeys.accessToken, token.accessToken),
      storage.write(SecureKeys.refreshToken, token.refreshToken),
      storage.write(SecureKeys.tokenType, token.tokenType),
      storage.write(SecureKeys.expiresAt, expiresAt.toString()),
    ]);
  }

  @override
  Future<String?> getAccessToken() {
    return storage.read(SecureKeys.accessToken);
  }

  @override
  Future<void> clearToken() {
    return storage.deleteAll();
  }
}
