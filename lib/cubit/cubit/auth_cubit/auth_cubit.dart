import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> UserSignIn({
    required String email,
    required String password,
  }) async {
    emit(LoginLoading());
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      emit(LoginSuccess());
    } on FirebaseAuthException catch (e) {
      print(e.toString());
      if (e.code == 'user-not-found') {
        emit(LoginFailure(errmessage: 'user not found'));
      } else if (e.code == 'wrong-password') {
        emit(LoginFailure(errmessage: 'wrong password'));
      } else if (e.code == 'invalid-credential') {
        emit(LoginFailure(errmessage: 'invalid email or password'));
      } else {
        emit(LoginFailure(errmessage: e.message ?? 'Login failed'));
      }
    } catch (e) {
      emit(LoginFailure(errmessage: e.toString()));
    }
  }

  String? email, password;
  Future<void> UserRegister({
    required String email,
    required String password,
  }) async {
    emit(RegisterLoading());
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      emit(RegisterSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        emit(RegisterFailure(errmessage: 'weak password'));
      } else if (e.code == 'email-already-in-use') {
        emit(RegisterFailure(errmessage: 'email already in use'));
      } else if (e.code == 'invalid-email') {
        emit(RegisterFailure(errmessage: 'invalid email format'));
      } else {
        emit(RegisterFailure(errmessage: e.message ?? 'Registration failed'));
      }
    } catch (e) {
      emit(RegisterFailure(errmessage: e.toString()));
    }
  }
}
