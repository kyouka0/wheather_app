import 'package:flutter/material.dart';
import 'package:wheather_app/models/wheather_model.dart';
import 'package:wheather_app/services/wheather_service.dart';

class WheatherProvider extends ChangeNotifier {
  WheatherModel? model;

  Future<void> getWheather() async {
    model = await WheatherService.getWheather();
    notifyListeners();
  }
}
