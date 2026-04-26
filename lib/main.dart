import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/Screens/FristScreen.dart';
import 'package:shop_app/cubite/AuthCubit/auth_cubit.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';
import 'package:shop_app/shared/network/cashe.dart';

import 'Uitls/constants.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Cashe.Cashe_Init();
  token =await Cashe.get(key: "token") ;
  currentPassword =await Cashe.get(key:"password");
  print("token is : $token");
  print("currentPassword : $currentPassword");

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key,});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthCubit()
        ),
        BlocProvider(
          create: (context) => profileCubit()..GetFavourites()..GetBanners()..GetCategories()..GetProduct()..GetUderData()..GetCart(),
        ),
      ],
      child:const MaterialApp(
        debugShowCheckedModeBanner: false,
        home:Fristscreen(),
       // Loginscreen()
        // LayoutScreen()
         //token != null && token != "" ?LayoutScreen():Loginscreen(),
      ),
    );
  }
}

