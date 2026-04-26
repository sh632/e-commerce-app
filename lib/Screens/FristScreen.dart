import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/Screens/HomeScreen.dart';
import 'package:shop_app/Screens/LayoutScreen.dart';
import 'package:shop_app/Screens/LoginScreen.dart';

class Fristscreen extends StatefulWidget {
  const Fristscreen({super.key});

  @override
  State<Fristscreen> createState() => _FristscreenState();
}

class _FristscreenState extends State<Fristscreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 10),() {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) =>const Loginscreen(),
          ));
    },);
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color(0xffFBE4B8),
      body: Padding(
        padding: const EdgeInsets.only(top: 40,bottom:10),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Welcome to ⁦✿....",
                style: GoogleFonts.lobsterTwo(
                  fontSize:45,
                  color:const Color(0xff565B6E),
                  fontWeight: FontWeight.bold,
                ),),
              CircleAvatar(
                backgroundColor:const Color(0xffFBE4B8),
                radius: 200,
                child: Image.asset("assets/get_mobile_2.jpg",
                  height: 300,
                  width: 300,
                  fit: BoxFit.cover,
                ),
              ),
              Text("Sira Store ⁦✿",
                style: GoogleFonts.lobsterTwo(
                  fontSize:52,
                  color:const Color(0xff565B6E),
                  fontWeight: FontWeight.bold,
                ),)
            ],
          ),
        ),
      ),
    );
  }
}










/*class Fristscreen extends StatefulWidget {
  const Fristscreen({super.key});

  @override
  State<Fristscreen> createState() => _FristscreenState();
}

class _FristscreenState extends State<Fristscreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 10),() {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) =>const Loginscreen(),
          ));
    },);
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color(0xffFBE4B8),
      body: Padding(
        padding: const EdgeInsets.only(top: 40,bottom:10),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Welcome to ⁦✿....",
                style: GoogleFonts.lobsterTwo(
                  fontSize:45,
                  color:const Color(0xff565B6E),
                  fontWeight: FontWeight.bold,
                ),),
              CircleAvatar(
                backgroundColor:const Color(0xffFBE4B8),
                radius: 200,
                child: Image.asset("assets/get_mobile_2.jpg",
                  height: 300,
                  width: 300,
                  fit: BoxFit.cover,
                ),
              ),
              Text("Sira Store ⁦✿",
                style: GoogleFonts.lobsterTwo(
                  fontSize:52,
                  color:const Color(0xff565B6E),
                  fontWeight: FontWeight.bold,
                ),)
            ],
          ),
        ),
      ),
    );
  }
}    */