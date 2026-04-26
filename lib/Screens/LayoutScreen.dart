import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<profileCubit>(context);
    return BlocConsumer<profileCubit,profileState>(
      listener:(context, state) {},
        builder: (context, state) {
          return Scaffold(
             // appBar: AppBar(
             //   centerTitle: true,
             //   toolbarHeight:100,
             //   backgroundColor: const Color(0xffCFE9F0),
             //   title:Text("⁦✿⁦♡ Welcome to Sira Store ⁠♡⁠⁦✿",
             //     style:GoogleFonts.lobster(
             //       fontSize: 28,
             //     color: Colors.black,
             //       fontWeight: FontWeight.bold
             //   ),
             //   ),
             // ),
            backgroundColor: const Color(0xffFFFCEF),
            bottomNavigationBar: BottomNavigationBar(
                backgroundColor: const Color(0xffFFFCEF),
                currentIndex: cubit.buttonNavegatorIndex,
                selectedItemColor:const Color(0xffA23443),
                unselectedItemColor:Color(0xff3D1E14),
                type: BottomNavigationBarType.fixed,
                onTap: (index) {
                  cubit.ChangeNavegatorIndex(index: index);
                },
                items:const [
                  BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
                  BottomNavigationBarItem(icon: Icon(Icons.category),label: "Categories"),
                  BottomNavigationBarItem(icon: Icon(Icons.favorite),label: "Favourite"),
                  BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),label: "Cart"),
                  BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
                ]
            ),
            body: cubit.ScreensLayout[cubit.buttonNavegatorIndex],
          );
        },

    );
  }
}
