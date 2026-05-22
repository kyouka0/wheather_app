import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:wheather_app/models/auth_model.dart';
import 'package:wheather_app/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? model;
  Future<void> login(String email, String password) async {
    model = await AuthService.login(email, password);
    notifyListeners();
  }

  Future<void> signUp(
    String email,
    String password,
    String name,
    String phone,
  ) async {
    model = await AuthService.signUp(email, password, name, phone);
    notifyListeners();
  }
}
