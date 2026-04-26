import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/Screens/UpdateProfileData.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';

import 'ChangPassword.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<profileCubit, profileState>(
      listener: (context, state) {},
      builder: (context, state) {
        final cubit = BlocProvider.of<profileCubit>(context);
        if(cubit.userModel == null) cubit.GetUderData();
        return Scaffold(
            backgroundColor:const Color(0xffFFFCEF),
          appBar: AppBar(
            toolbarHeight:70,    //height of appBar
            centerTitle: true,
            backgroundColor:const Color(0xffFFFCEF),
            title: Padding(
              padding: const EdgeInsets.only(top:5),
              child: Text(" Your Profile ♡⁠❀",style: GoogleFonts.pacifico(
                color:const Color(0xffA23443),
                fontSize: 36,
                fontWeight: FontWeight.bold
              ),),
            ),
          ),
           body: cubit.userModel != null ?
               Padding(
                 padding: const EdgeInsets.all(20.0),
                 child: Center(
                   child: Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [
                       CircleAvatar(
                         radius:120,
                         backgroundImage: NetworkImage(cubit.userModel!.data!.image!),
                         //  child: Image.network(cubit.userModel!.data!.image!)
                       ),
                       const SizedBox(height: 30,),
                       Text("Name : ${cubit.userModel!.data!.name!}",style: GoogleFonts.labrada(
                         fontSize: 30,
                         fontWeight: FontWeight.bold,
                         color: const Color(0xff731D10),
                       ),),
                        const SizedBox(height:15,),
                        Text("Email : ${cubit.userModel!.data!.email!}",style: GoogleFonts.labrada(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xff731D10),
                        ),),
                       const SizedBox(height:15,),
                       Text("Phone : ${cubit.userModel!.data!.phone!}",style: GoogleFonts.labrada(
                         fontSize: 25,
                         fontWeight: FontWeight.bold,
                         color: const Color(0xff731D10),
                       ),),
                       const SizedBox(height:15,),
                       MaterialButton(onPressed: () {
                         Navigator.push(context,
                           MaterialPageRoute(builder: (context) => ChangePassword(),)
                         );
                       },
                         child:Container(
                             decoration: BoxDecoration(
                                 color:const Color(0xffA23443).withOpacity(0.3),
                               borderRadius: BorderRadius.circular(20)
                             ),
                             width: 300,
                             height: 50,
                             child: Center(child: Text("Update Password",
                               style: GoogleFonts.acme(
                                 color: Colors.black,
                                 fontWeight: FontWeight.bold,
                                 fontSize: 22
                               ),
                             )
                             )
                         ),
                       ),
                       const SizedBox(height: 25,),
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Text("If you want to Update your Data ",style: GoogleFonts.acme(
                             fontSize: 18
                           ),),
                           const SizedBox(width: 15,),
                           GestureDetector(
                             onTap: () {
                                Navigator.push(context,
                                  MaterialPageRoute(builder: (context) =>Updateprofiledata(),)
                                );
                             },
                             child: Text("Click Here",style: GoogleFonts.acme(
                               fontSize: 20,
                               fontWeight: FontWeight.bold,
                               decoration: TextDecoration.underline,
                               color: const Color(0xffA23443),
                             ),
                             ),
                           )
                         ],
                       )
                     ],

                   ),
                 ),
               )
               :
              const Center(
                 child: CircularProgressIndicator(),
               )
        );
      },
    );
  }
}
