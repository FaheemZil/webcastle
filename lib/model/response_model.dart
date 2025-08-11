class LoginResponseModel {
  final int errorCode;
  final String message;
  final Map<String, dynamic> data;

  LoginResponseModel({
    required this.errorCode,
    required this.message,
    required this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      errorCode: json['error_code'],
      message: json['message'],
      data: json['data'],
    );
  }
}
