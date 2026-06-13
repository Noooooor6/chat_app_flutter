import 'package:chat_app_flutter/Bloc/auth_bloc/bloc/auth_bloc.dart';
import 'package:chat_app_flutter/Constants.dart';
import 'package:chat_app_flutter/componentes/Custom_Button.dart';
import 'package:chat_app_flutter/componentes/Text_field.dart';
import 'package:chat_app_flutter/cubit/cubit/chat_cubit/cubit/chat_cubit.dart';
import 'package:chat_app_flutter/helper/Show_snakBar.dart';
import 'package:chat_app_flutter/screens/Chat_screen.dart';
import 'package:chat_app_flutter/screens/Register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginScreen extends StatelessWidget {
  bool isLoading = false;
  static String id = 'LoginScreen';
  String? email, password;

  GlobalKey<FormState> formKey = GlobalKey();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LoginLoading) {
          isLoading = true;
        } else if (state is LoginSuccess) {
          BlocProvider.of<ChatCubit>(context).getMessages();
          Navigator.pushNamed(context, ChatScreen.id, arguments: email);
          isLoading = false;
        } else if (state is LoginFailure) {
          ShowSnakBar(context, state.errmessage);
          isLoading = false;
        }
      },
      builder: (context, state) => ModalProgressHUD(
        inAsyncCall: isLoading,
        child: Scaffold(
          backgroundColor: KPrimaryColor,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Spacer(flex: 1),
                  Image.asset('assets/images/scholar.png'),
                  const Text(
                    'Scholar Chat',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'pacifico',
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 50),
                  Row(
                    children: [
                      const Text(
                        'LOGIN',
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  CustomTextFormField(
                    onChanged: (data) {
                      email = data;
                    },
                    hint: 'Email',
                    label: 'Email',
                  ),
                  SizedBox(height: 18),
                  CustomTextFormField(
                    obscure: true,
                    onChanged: (data) {
                      password = data;
                    },
                    hint: 'Password',
                    label: 'Password',
                  ),
                  SizedBox(height: 18),
                  CustomBtn(
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        BlocProvider.of<AuthBloc>(context).add(
                          LoginEvent(
                            email: email!.trim(),
                            password: password!.trim(),
                          ),
                        );
                      } else {}
                    },
                    text: 'LOGIN',
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'dont have an account? ',

                        style: TextStyle(color: Colors.white),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, RegisterScreen.id);
                        },
                        child: Text(
                          'Register',
                          style: TextStyle(color: Color(0xffC7EDE6)),
                        ),
                      ),
                    ],
                  ),
                  Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
