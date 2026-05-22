import 'package:dio/dio.dart';
import 'package:wheather_app/models/wheather_model.dart';

class WheatherService {
  static Dio dio = Dio();
  static Future<WheatherModel> getWheather() async {
    try {
      Response response = await dio.get(
        "https://iats.runasp.net/api/Country/GetCountries",
      );
      return WheatherModel.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (Othererror) {
      throw Exception(Othererror);
    }
  }
}
