import 'package:cure_project_1/features/auth/cubit/auth_cubit.dart';
import 'package:cure_project_1/features/auth/pages/sign_in_page.dart';
import 'package:cure_project_1/features/booking/cubit/booking_cubit.dart';
import 'package:cure_project_1/firebase_options.dart';
import 'package:cure_project_1/features/booking/pages/home_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main()async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Hive.initFlutter();
  await Hive.openBox('auth_box');
  await Hive.openBox('bookings_box');
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) => AuthCubit(),
        ),
         BlocProvider<BookingCubit>(
          create: (context) => BookingCubit(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    final authBox=Hive.box('auth_box');
    final bool isLoggedIn=authBox.get('isLoggedIn',defaultValue: false);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      
      home: isLoggedIn ? const HomePage() : SignInPage(),
    );
  }
}
