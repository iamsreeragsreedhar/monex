import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:monex/feature/Addacount/Data/datasouce/add_acount_souce.dart';
import 'package:monex/feature/Addacount/Data/repository/add_repo_impl.dart';
import 'package:monex/feature/Addacount/Domain/repository/add_account_repository.dart';
import 'package:monex/feature/Addacount/Domain/usecase/add_account_usecase.dart';
import 'package:monex/feature/Addacount/Presentation/bloc/addaccount/addaccount_bloc.dart';
import 'package:monex/feature/Auth/Data/datasource/auth_source.dart';
import 'package:monex/feature/Auth/Data/repository/auth_repo_impl.dart';
import 'package:monex/feature/Auth/Domain/repository/auth_repository.dart';
import 'package:monex/feature/Auth/Domain/usecase/googlesignin_usecase.dart';
import 'package:monex/feature/Auth/Domain/usecase/login_usecase.dart';
import 'package:monex/feature/Auth/Domain/usecase/password_reset_usecase.dart';
import 'package:monex/feature/Auth/Domain/usecase/sign_up_usecase.dart';
import 'package:monex/feature/Auth/Presentation/bloc/auth/auth_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:monex/feature/Homepage/Data/datasource/home_source.dart';
import 'package:monex/feature/Homepage/Data/repository/account_details_repo.dart';
import 'package:monex/feature/Homepage/Domain/repository/account_detail_repository.dart';
import 'package:monex/feature/Homepage/Domain/usecase/account_detail_usecase.dart';
import 'package:monex/feature/Homepage/Presentation/bloc/home_bloc.dart';

final sl = GetIt.instance;
Future<void> Initdependency() async {
  ////firebase
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  sl.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn(scopes: ['email']));

  //////Signup
  sl.registerLazySingleton<AuthSource>(
    () => SignupSourceImpl(sl(), sl(), auth: sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => SignupRepoImpl(datasource: sl()),
  );
  sl.registerLazySingleton<SignUpUsecase>(() => SignUpUsecase(repo: sl()));
  sl.registerLazySingleton<LoginUsecase>(() => LoginUsecase(repo: sl()));
  sl.registerLazySingleton<PasswordResetUsecase>(
    () => PasswordResetUsecase(repo: sl()),
  );

  sl.registerLazySingleton<GooglesigninUsecase>(
    () => GooglesigninUsecase(authrepo: sl()),
  );

  ///////////Addaccount
  sl.registerLazySingleton<AddAcountSouce>(
    () => AddAcountSouceImpl(store: sl()),
  );
  sl.registerLazySingleton<AddAccountRepository>(
    () => AddRepoImpl(datasource: sl()),
  );
  sl.registerLazySingleton<AddAccountUsecase>(
    () => AddAccountUsecase(addaccountrepo: sl()),
  );

  ///homepage
  sl.registerLazySingleton<HomeSource>(() => HomeSourceImpl(store: sl()));
  sl.registerLazySingleton<HomeRepository>(() => HomeRepoImpl(source: sl()));
  sl.registerLazySingleton<AccountDetailUsecase>(
    () => AccountDetailUsecase(repo: sl()),
  );

  //////Bloc
  sl.registerFactory(() => AddaccountBloc(sl()));
  sl.registerFactory(() => HomeBloc(sl()));
  sl.registerFactory(() => AuthBloc(sl(), sl(), sl(), sl()));
}
