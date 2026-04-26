import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
import 'package:shop_app/Uitls/constants.dart';
import 'package:shop_app/shared/network/cashe.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  // Register 

void Register({
    required String name,
    required String email,
    required String password,
    required String phone
})async{
      emit( RegisterLoading());
      Response response=  await http.
      post(Uri.parse("https://student.valuxapps.com/api/register"),
      body: {
      "name":name,
      "phone":phone,
      "email":email,
      "password":password
    },
      headers: {
       "lang":"en"
    }
  );
      var responseBody = jsonDecode(response.body);
      if(responseBody["status"]==true){
        emit(RegisterSuccessful());
      }
      else{
        emit(RegisterError(message:responseBody["message"]));
      }
}

/// Login
///
  void Login({
    required String email,
    required String password,
  })async{
    emit( LoginLoading());
    try{
      Response response=  await http.
      post(Uri.parse("https://student.valuxapps.com/api/login"),
          body: {
            "email":email,
            "password":password,
          },
          headers: {
            "lang":"en"
          }
      );
      if(response.statusCode==200){
        var data = jsonDecode(response.body);
        if(data["status"]==true){
          debugPrint("Login success and Data :$data");
          await Cashe.save(key:"token", value:data["data"]["token"]);
          await Cashe.save(key:"password", value: password);
          token = await Cashe.get(key: "token");
          currentPassword = await Cashe.get(key: "password");
          emit(LoginSuccessful());
        }
        else{
          debugPrint("Login Error and response :${data["message"]}");
          emit(LoginError(message:data["message"] ));
        }
      }
    }
        catch(error){
      emit(LoginError(message: error.toString()));
        }

  }

}
