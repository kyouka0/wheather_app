import 'package:dio/dio.dart';
import 'package:wheather_app/models/auth_model.dart';

class AuthService {
  static Dio dio = Dio();
  static Future<AuthModel> login(String email, String password) async {
    try {
      Response response = await dio.post(
        'https://librarysystemflutterteam.runasp.net/api/Registration/SignIn',
        data: {"email": email, "password": password},
      );
      return AuthModel.Fromjson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (Othererror) {
      throw Exception(Othererror);
    }
  }

  static Future<AuthModel> signUp(
    String email,
    String password,
    String name,
    String phone,
  ) async {
    try {
      Response response = await dio.post(
        'https://librarysystemflutterteam.runasp.net/api/Registration/SignUp',
        data: {
          "email": email,
          "password": password,
          "name": name,
          "phoneNumber": phone,
        },
      );
      return AuthModel.Fromjson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (Othererror) {
      throw Exception(Othererror);
    }
  }
}
