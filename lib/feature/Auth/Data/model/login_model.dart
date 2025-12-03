import 'package:monex/feature/Auth/Data/model/signup_model.dart';
import 'package:monex/feature/Auth/Domain/entity/login_entity.dart';

class LoginModel extends LoginEntity {
  LoginModel({
    required String email,
    required String password,
    required usermodel,
  }) : super(
         email: email,
         password: password,
         userentity: usermodel
       );
}

class UserModel extends UserEntity {
  UserModel({
    required super.uid,
    required super.username,
    required super.email,
    required super.phone,
    required super.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'],
      username: json['username'],
      email: json['email'],
      phone: json['phone'],
      createdAt: json['createdAt'],
    );
  }
}

LoginEntity toLoginEntity(LoginModel model) {
  return LoginEntity(
    email: model.email,
    password: model.password,
    userentity: model.userentity,
  );
}

UserEntity toUserEntity(UserModel model) {
  return UserEntity(
    uid: model.uid,
    username: model.username,
    email: model.email,
    phone: model.phone,
    createdAt: model.createdAt,
  );
}
