import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/Uitls/constants.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';

class ChangePassword extends StatelessWidget {
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();

  ChangePassword({super.key});

  @override
  Widget build(BuildContext context) {

    var cubit = BlocProvider.of<profileCubit>(context);
    return Scaffold(
      backgroundColor:const Color(0xffFFFCEF),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Update Your Password ❀",style: GoogleFonts.acme(
              fontSize: 35,
              color:const Color(0xffA23443),
              fontWeight: FontWeight.bold,

            ),),
            const SizedBox(height: 50,),
            TextFormField(
              controller: currentPasswordController,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  ),
                  labelText: "Current Password",
              ),
            ),
            const SizedBox(height: 40,),
            TextFormField(
              controller: newPasswordController,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide:const BorderSide(
                         color: Colors.black,
                           width: 3.0,
                    ),
                  ),
                  labelText: "New Password"
              ),
            ),
            const SizedBox(height: 50,),

            BlocConsumer<profileCubit, profileState>(
              listener: (context, state) {
                if(state is ChangPasswordSuccessful){
                  ShowSnackBarWidget(
                      context,
                      "Password Updated",
                      true
                  );
                }
                if(state is ChangPasswordError){
                  ShowSnackBarWidget(
                      context,
                       state.error,
                      true
                  );
                  Navigator.pop(context);
                }
              },
              builder: (context, state) {
                return MaterialButton(
                  onPressed: () {
                    if (currentPasswordController.text.trim() ==      // تحذف لو فيه مسافه او حاجه
                        currentPassword) {
                      if (newPasswordController.text.length >= 6) {
                        cubit.ChangePassword(
                          userCurrentPassword: currentPassword!,
                          newPassword: newPasswordController.text,
                        );
                      }
                      else {
                        ShowSnackBarWidget(
                            context,
                            "Password must ba at least 6 characters.",
                            false
                        );
                      }
                    }
                    else {
                      ShowSnackBarWidget(
                          context,
                          "please update your password and try again.",
                          false
                      );
                    }
                  },
                  child: Container(
                      decoration: BoxDecoration(
                          color:const Color(0xffA23443).withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20)
                      ),
                      width: 200,
                      height: 50,
                      child: Center(child: Text("Update",
                        style: GoogleFonts.acme(
                          color:const Color(0xffA23443),
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                        ),
                      ),
                      ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }



  void ShowSnackBarWidget(
      BuildContext context,
      String message,
      bool isSuccessOrFailed
      ) {
    ScaffoldMessenger.of(context).
    showSnackBar(
      SnackBar(content: Text(message),
        backgroundColor: isSuccessOrFailed ? Colors.green : Colors.red,
      ),
    );
  }


}
