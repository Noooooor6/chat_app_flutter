import 'package:chat_app_flutter/Constants.dart';
import 'package:chat_app_flutter/componentes/Custom_Button.dart';
import 'package:chat_app_flutter/componentes/Text_field.dart';
import 'package:chat_app_flutter/cubit/cubit/auth_cubit/auth_cubit.dart';
import 'package:chat_app_flutter/helper/Show_snakBar.dart';
import 'package:chat_app_flutter/screens/Chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterScreen extends StatelessWidget {
  String? email;

  String? password;
  static String id = 'RegisterPage';

  bool isLoading = false;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is RegisterLoading) {
          isLoading = true;
        } else if (state is RegisterSuccess) {
          Navigator.pushNamed(context, ChatScreen.id, arguments: email);
          isLoading = false;
        } else if (state is RegisterFailure) {
          ShowSnakBar(context, state.errmessage);
          isLoading = false;
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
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
                          'REGISTER',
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
                          BlocProvider.of<AuthCubit>(context).UserRegister(
                            email: email!.trim(),
                            password: password!.trim(),
                          );
                        }
                      },
                      text: 'Register',
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',

                          style: TextStyle(color: Colors.white),
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Login',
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
        );
      },
    );
  }
}
