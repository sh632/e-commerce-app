import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/Screens/HomeScreen.dart';
import 'package:shop_app/Screens/LayoutScreen.dart';
import 'package:shop_app/Screens/RegisterScreen.dart';
import 'package:shop_app/Uitls/MyTextFormField.dart';
import 'package:shop_app/cubite/AuthCubit/auth_cubit.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color(0xffFBE4B8),
      body: Container(
        decoration: const BoxDecoration(
            image: const DecorationImage(
              image: AssetImage(
                  "assets/get_mobile_2.jpg"),
              // fit: BoxFit.cover,
            )
        ),

        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is LoginSuccessful) {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>const LayoutScreen(),
                  ));
            }
            if (state is LoginError) {
              showDialog(context: context, builder: (context) => AlertDialog(
                content:Text(state.message,style:const TextStyle(color:Colors.white),) ,
                backgroundColor: Colors.red,
              ),);
              // ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              //     content: Container(
              //   alignment: Alignment.center,
              //   height: 50,
              //   child: Text(state.message),
              // )));
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                Expanded(
                    flex: 1,
                    child: Container(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 60),
                        child: Text(
                          "Welcome to Sira Store ⁦✿",
                          style: GoogleFonts.lobsterTwo(
                              fontSize:38,
                              fontWeight: FontWeight.bold,
                              color: Colors.black
                           // color:const Color(0xff565B6E).withOpacity(0.9),

                          ),
                        ),
                      ),
                    )),
                Expanded(
                    flex: 2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      height: double.infinity,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.4),
                          //const Color(0xffFBE4B8).withOpacity(0.1),
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(50),
                              topRight: Radius.circular(50))),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 10,
                            ),
                            Text(
                              "Login",
                              style: GoogleFonts.lobster(
                                  fontSize: 45, fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              height: 30,
                            ),
                            Mytextformfield(
                              hentText: "E-mail",
                              prefixicon: const Icon(Icons.email,color: Colors.black,),
                              controller: _emailController,
                              validator: (p0) {
                                final bool emailValid = RegExp(
                                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                    .hasMatch(p0!);
                                if (!emailValid) {
                                  return "This is invalid email";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(
                              height: 25,
                            ),
                            Mytextformfield(
                              isPasseord: true,
                              hentText: "Password",
                              prefixicon: const Icon(Icons.lock,color: Colors.black,),
                              controller: _passwordController,
                              validator: (p0) {},
                            ),
                            const SizedBox(
                              height: 40,
                            ),
                            MaterialButton(
                              height: 60,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20)),
                              child: Text(
                                state is LoginLoading ? "Loading..." : "Login",
                                style: GoogleFonts.abrilFatface(
                                    color:  Color(0xffFBE4B8),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 22),
                              ),
                              minWidth: double.infinity,
                              color: Colors.black,
                              onPressed: () {
                                if (_formKey.currentState!.validate() == true) {
                                  BlocProvider.of<AuthCubit>(context).Login(
                                      email: _emailController.text,
                                      password: _passwordController.text);
                                }
                              },
                            ),
                            const SizedBox(
                              height: 30,
                            ),
                            // RichText(
                            //     text:TextSpan(
                            //       children: [
                            //         TextSpan(text: "Don't have an Account? ",style: GoogleFonts.concertOne(
                            //           color: Colors.black,
                            //           fontSize: 18,
                            //           fontWeight: FontWeight.bold
                            //         )),
                            //         TextSpan(text: "Sign Up",style: GoogleFonts.concertOne(
                            //             color: Color(0xffED602B),
                            //             fontSize: 20,
                            //             fontWeight: FontWeight.bold
                            //         ))
                            //
                            //       ]
                            //     )
                            // ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Don't have an Account?",
                                    style: GoogleFonts.concertOne(
                                        color: Colors.black,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(
                                  width: 10,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacement(context, 
                                      MaterialPageRoute(builder: (context) =>const Registerscreen(),)
                                    );
                                  },
                                  child: Text("Sign Up!",
                                      style: GoogleFonts.concertOne(
                                          color:const Color(0xffA23443),
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold)),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    )),
              ],
            );
          },
        ),
      ),
    );
  }
}
