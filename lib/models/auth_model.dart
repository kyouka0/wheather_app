class AuthModel {
  final bool status;
  final String message;

  AuthModel({required this.status, required this.message});

  factory AuthModel.Fromjson(Map<String, dynamic> json) {
    return AuthModel(status: json["statusCode"], message: json["message"]);
  }
}
