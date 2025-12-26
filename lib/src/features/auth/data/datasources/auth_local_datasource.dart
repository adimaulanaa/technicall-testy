import 'package:shared_preferences/shared_preferences.dart';
import 'package:technical_test/src/core/exceptions.dart';
import 'package:technical_test/src/features/auth/data/models/auth_model.dart';
import 'package:technical_test/src/features/auth/domain/entities/auth_entity.dart';

abstract class AuthLocalDataSource {
  Future<bool> login(AuthEntity params);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl();

  @override
  Future<bool> login(AuthEntity params) async {
    // VALIDASI INPUT
    if (params.username == '') {
      throw BadRequestException(message: 'Username kosong');
    }

    if (params.password == '') {
      throw BadRequestException(message: 'Password kosong');
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString('username', params.username ?? '');
      prefs.setString('password', params.password ?? '');
      return true;
    } catch (e) {
      throw BadRequestException(message: e.toString());
    }
  }
}
