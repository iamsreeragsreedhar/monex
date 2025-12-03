import 'package:monex/feature/Auth/Domain/entity/signup_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Signupmodel extends SignupEntity {
  Signupmodel({
    required super.username,
    required super.email,
    required super.password,
    required super.confirmpass,
    required super.phone,
  });

  factory Signupmodel.fromFirebaseuser(User? user) {
    return Signupmodel(
      username: user!.displayName ?? "",
      email: user.email ?? "",
      password: "",
      confirmpass: "",
      phone: user.phoneNumber ?? "",
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "username": username,
      "email": email,
      "phone": phone,
      "createdAt": DateTime.now().toIso8601String(),
    };
  }

  factory Signupmodel.fromEntity(SignupEntity entity) {
    return Signupmodel(
      username: entity.username,
      email: entity.email,
      password: entity.password,
      confirmpass: entity.confirmpass,
      phone: entity.phone,
    );
  }
  // factory Signupmodel.fromJson(Map<String, dynamic> json) {
  //   return Signupmodel(
  //     username: json['username'] ?? "",
  //     email: json['email'] ?? "",
  //     password: json['password'] ?? "",
  //     confirmpass: json['confirmpass'] ?? "",
  //     phone: json['phone'] ?? 0
  //   );
  // }
}
