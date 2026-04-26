import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';

class Updateprofiledata extends StatelessWidget {
  final newNameController = TextEditingController();
  final newEmailController = TextEditingController();
  final newPhoneController = TextEditingController();

  Updateprofiledata({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<profileCubit>(context);
    newNameController.text = cubit.userModel!.data!.name!;
    newPhoneController.text = cubit.userModel!.data!.phone!;
    newEmailController.text = cubit.userModel!.data!.email!;


    return Scaffold(
      backgroundColor: const Color(0xffFFFCEF),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Update Your Data ❀", style: GoogleFonts.acme(
              fontSize: 35,
              color: const Color(0xffA23443),
              fontWeight: FontWeight.bold,

            ),),
            const SizedBox(height: 50,),
            TextFormField(
              controller: newNameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)
                ),
                labelText: "New Name",
              ),
            ),
            const SizedBox(height: 30),
            TextFormField(
              controller: newPhoneController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)
                ),
                labelText: "New Phone",
              ),
            ),
            const SizedBox(height: 30),
            TextFormField(
              controller: newEmailController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)
                ),
                labelText: "New Email",
              ),
            ),
            const SizedBox(height: 50),
            BlocConsumer<profileCubit, profileState>(
              listener: (context, state) {
                if(state is ChangDataSuccessful){
                  ShowSnackBarWidget(context,
                      "Your Data Updated Successfully.",
                       true
                  );
                  Navigator.pop(context);
                }
                if(state is ChangDataError){
                  ShowSnackBarWidget(context,
                      state.error,
                      false
                  );
                }
              },
              builder: (context, state) {
                return MaterialButton(
                  onPressed: () {
                    if (newNameController.text.isNotEmpty &&
                        newEmailController.text.isNotEmpty &&
                        newPhoneController.text.isNotEmpty
                    ){
                      cubit.updateUserData(
                          name: newNameController.text,
                          email: newEmailController.text,
                          phone: newPhoneController.text
                      );
                    }
                    else {
                      ShowSnackBarWidget(context,
                          "Your data is not complete..",
                          false
                      );
                    }
                  },
                  child: Container(
                      decoration: BoxDecoration(
                          color: const Color(0xffA23443).withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20)
                      ),
                      width: 200,
                      height: 60,
                      child: Center(child:Text(state is ChangDataLoading ?"Loading..." : "Update",
                        style: GoogleFonts.acme(
                            color:const Color(0xffA23443),
                            fontWeight: FontWeight.bold,
                            fontSize: 30
                        ),
                      )
                      )
                  ),
                );
              },
            ),
          ],
        ),
      ),

    );
  }

  void ShowSnackBarWidget(BuildContext context,
      String message,
      bool isSuccessOrFailed) {
    ScaffoldMessenger.of(context).
    showSnackBar(
      SnackBar(content: Text(message),
        backgroundColor: isSuccessOrFailed ? Colors.green : Colors.red,
      ),
    );
  }

}
