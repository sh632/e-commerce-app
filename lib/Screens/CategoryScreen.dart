import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/Models/categoryModel.dart';
import 'package:shop_app/Screens/ProductsOfCategory.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';

class CategoryScreen extends StatelessWidget {
   CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<CategoryModel> allCategories = BlocProvider.of<profileCubit>(context).categories;
    return Scaffold(
        appBar: AppBar(
          backgroundColor:const Color(0xffFFFCEF),
          title: Padding(
            padding: const EdgeInsets.only(top:20,bottom: 20),
            child: Text("All Categories ❀ ",style: GoogleFonts.acme(
                fontSize:43,
                color:const Color(0xffA23443),
                fontWeight: FontWeight.bold
            ),),
          ),
          centerTitle: true,
        ),
        backgroundColor:const Color(0xffFFFCEF),
      body:Padding(
          padding:const EdgeInsets.all(20),
           child: GridView.builder(
               itemCount:allCategories.length ,
               gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(
                   crossAxisCount:2,
                   mainAxisSpacing: 20,
                   crossAxisSpacing: 20,
                    childAspectRatio: 0.7
               ),
               itemBuilder:(context, index) {
                    return GestureDetector(
                      onTap: () {
                         Navigator.push(context, 
                           MaterialPageRoute(
                             builder: (context) =>
                                 ProductsOfCategory(idCategory:allCategories[index].id!,),)
                         );
                      },
                      child: Container(
                       decoration: BoxDecoration(
                           color: const Color(0xffEBD9BB).withOpacity(0.9),
                         borderRadius: BorderRadius.circular(12)
                       ),
                        child: Column(
                          children: [
                            Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                      child: Image.network(allCategories[index].url!,fit: BoxFit.fill,)),
                                )),
                            const SizedBox(height: 10,),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8.0,left:12),
                              child: Text(allCategories[index].name!,style:GoogleFonts.lora(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color:const Color(0xffA23443)

                              ),),
                            )
                          ],
                        ),
                      ),
                    );
               },
           ),
      )
    );
  }
}
