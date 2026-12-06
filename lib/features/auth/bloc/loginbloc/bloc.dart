import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:userfeedback/features/auth/bloc/loginbloc/event.dart';
import 'package:userfeedback/features/auth/bloc/loginbloc/state.dart';
import 'package:userfeedback/features/feedback/servise/googlelogin.dart';


class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final GoogleLogin googleLogin = GoogleLogin();

  LoginBloc() : super(LoginInitial()) {
    on<GoogleLoginEvent>((event, emit) async {
      try {
        emit(LoginLoading());

        final userCredential =
        await googleLogin.signInWithGoogle();

        emit(LoginSuccess(userCredential));
      } catch (e) {
        emit(LoginError(e.toString()));
      }
    });
  }
}