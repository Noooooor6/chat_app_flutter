import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthEvent>((event, emit) async {
      if (event is LoginEvent) {
        emit(LoginLoading());
        try {
          UserCredential userCredential = await FirebaseAuth.instance
              .signInWithEmailAndPassword(
                email: event.email,
                password: event.password,
              );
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
    });
  }
}
