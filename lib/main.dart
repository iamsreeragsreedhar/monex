import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/Routes/routes.dart';
import 'package:monex/core/di/service_locator.dart';
import 'package:monex/feature/Addacount/Presentation/bloc/addaccount/addaccount_bloc.dart';
import 'package:monex/feature/Auth/Presentation/bloc/auth/auth_bloc.dart';
import 'package:monex/feature/Homepage/Presentation/bloc/home_bloc.dart';
import 'package:monex/feature/splash_screen/splash_screen.dart';
import 'package:monex/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Initdependency();
  CustomQuickAlert.initialize(navigatorKey);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc(sl(), sl(), sl(), sl())),
        BlocProvider(create: (context) => AddaccountBloc(sl())),
        BlocProvider(create: (context) => HomeBloc(sl())),
      ],
      child: MaterialApp.router(
        routerConfig: routes,
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
      ),
    );
  }
}
