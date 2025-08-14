// To parse this JSON data, do
//
//     final modelLogin = modelLoginFromJson(jsonString);

import 'dart:convert';

ModelLogin modelLoginFromJson(String str) => ModelLogin.fromJson(json.decode(str));

String modelLoginToJson(ModelLogin data) => json.encode(data.toJson());

class ModelLogin {
    int value;
    String message;
    String id;
    String email;
    String fullname;
    String role;

    ModelLogin({
        required this.value,
        required this.message,
        required this.id,
        required this.email,
        required this.fullname,
        required this.role,
    });

    factory ModelLogin.fromJson(Map<String, dynamic> json) => ModelLogin(
        value: json["value"],
        message: json["message"],
        id: json["id"],
        email: json["email"],
        fullname: json["fullname"],
        role: json["role"],
    );

    Map<String, dynamic> toJson() => {
        "value": value,
        "message": message,
        "id": id,
        "email": email,
        "fullname": fullname,
        "role": role,
    };
}
