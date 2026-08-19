import 'dart:async';

import 'package:cubit/cubit/auth/authState.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  void login(String email , String password)async{
    emit(AuthLoadingState());
   await Future.delayed(Duration(seconds: 3));
    if(email == "hemantlowanshi7697@gmail.com" && password == "hemant7697"){
      emit(AuthSuccessState());
    }
    else{
      emit(AuthFailureState("Email or Password Incorrect"));
    }
  }
}