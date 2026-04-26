import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/Screens/HomeScreen.dart';
import 'package:shop_app/Screens/LayoutScreen.dart';
import 'package:shop_app/Screens/LoginScreen.dart';
import 'package:shop_app/Uitls/MyTextFormField.dart';
import 'package:shop_app/cubite/AuthCubit/auth_cubit.dart';


class Registerscreen extends StatefulWidget {
  const Registerscreen({super.key});

  @override
  State<Registerscreen> createState() => _RegisterscreenState();
}

class _RegisterscreenState extends State<Registerscreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit,AuthState>(
      listener:(context, state) {
        if(state is RegisterSuccessful){
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) =>const LayoutScreen(),)
          );
        }
        else if(state is RegisterError){
          showDialog(context: context, builder: (context) => AlertDialog(
            content:Text(state.message,style:const TextStyle(color:Colors.white),) ,
            backgroundColor: Colors.red,
          ),);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor:const Color(0xffFFFCEF),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Sign Up",
                    style: GoogleFonts.lobster(
                        fontSize: 45,
                        fontWeight: FontWeight.bold,
                      color:const Color(0xffA23443),
                    ),
                  ),
                  const SizedBox(height: 40,),
                  Mytextformfield(
                    hentText: "Name",
                    prefixicon:const Icon(Icons.person),
                    controller:_nameController,
                    validator: (p0) {

                    },
                  ),
                  const SizedBox(height: 20,),
                  Mytextformfield(
                    hentText: "Phone",
                    prefixicon:const Icon(Icons.phone),
                    controller:_phoneController,
                    validator: (p0) {

                    },
                  ),
                  const SizedBox(height: 20,),
                  Mytextformfield(
                    hentText: "E-mail",
                    prefixicon:const Icon(Icons.email_outlined),
                    controller: _emailController,
                    validator: (p0) {
                      final bool emailValid =
                      RegExp(
                          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                          .hasMatch(p0!);
                      if (!emailValid) {
                        return "This is invalid email";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20,),
                  Mytextformfield(
                    isPasseord: true,
                    hentText: "password",
                    prefixicon:const Icon(Icons.lock_outline),
                    controller:_passwordController,
                    validator: (p0) {

                    },
                  ),
                  const SizedBox(height: 30,),
                  MaterialButton(
                    color: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)
                    ),
                    minWidth: double.infinity,
                    padding:const EdgeInsets.all(15),
                    child: Text("Sign Up",style: GoogleFonts.specialElite(
                        fontSize: 28,
                        color:const Color(0xffFFFCEF),
                        fontWeight: FontWeight.bold
                    ),),
                    onPressed: () {
                      if(_formKey.currentState!.validate()){
                        BlocProvider.of<AuthCubit>(context).Register(
                            name: _nameController.text,
                            email: _emailController.text,
                            password:_passwordController.text,
                            phone: _phoneController.text
                        );
                      }
                    },),
                  const SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const  Text("Already have an account! ",style:TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15
                      ),),
                      const SizedBox(width: 20,),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) =>const Loginscreen(),)
                          );
                        },
                        child:Text("Login?",style:GoogleFonts.lobster(
                            fontWeight: FontWeight.bold,
                            fontSize: 25,
                          color:const Color(0xffA23443),
                        ),),
                      )
                    ],
                  )

                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
