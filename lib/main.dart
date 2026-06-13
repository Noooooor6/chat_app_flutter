import 'dart:async' as BlocOverrides;

import 'package:chat_app_flutter/Bloc/auth_bloc/bloc/auth_bloc.dart';
import 'package:chat_app_flutter/Bloc_observer/simple_bloc_observer.dart';
import 'package:chat_app_flutter/cubit/cubit/auth_cubit/auth_cubit.dart';
import 'package:chat_app_flutter/cubit/cubit/chat_cubit/cubit/chat_cubit.dart';
import 'package:chat_app_flutter/firebase_options.dart';
import 'package:chat_app_flutter/screens/Chat_screen.dart';
import 'package:chat_app_flutter/screens/Register_screen.dart';
import 'package:chat_app_flutter/screens/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  Bloc.observer = MyBlocObserver();
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc()),
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => ChatCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          LoginScreen.id: (context) => LoginScreen(),
          RegisterScreen.id: (context) => RegisterScreen(),
          ChatScreen.id: (context) => ChatScreen(),
        },
        initialRoute: LoginScreen.id,
      ),
    );
  }
}
