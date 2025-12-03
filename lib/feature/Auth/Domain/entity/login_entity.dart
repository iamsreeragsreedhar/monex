import 'package:monex/feature/Auth/Data/model/signup_model.dart';

class LoginEntity {
  final String email;
  final String password;
  UserEntity? userentity;

  LoginEntity({
    required this.email,
    required this.password,
     this.userentity,
  });
}

class UserEntity {
  final String uid;
  final String username;
  final String email;
  final String phone;
  final String createdAt;

  UserEntity({
    required this.uid,
    required this.username,
    required this.email,
    required this.phone,
    required this.createdAt,
  });
}
