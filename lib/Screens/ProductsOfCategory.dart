import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/Screens/ProductDetails.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';

import '../Models/productsModel.dart';

class ProductsOfCategory extends StatelessWidget {
  final int idCategory;
  const ProductsOfCategory({super.key,required this.idCategory});

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<profileCubit>(context);
    cubit.getProductsByCategory(idCategory);
    return BlocConsumer<profileCubit,profileState>(
      listener: (context, state) {
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Color(0xffFFFCEF),
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: Color(0xffFFFCEF),
            title: Text("Products of Category ",
              style: GoogleFonts.lobster(
                fontSize: 38,
                fontWeight: FontWeight.bold,
                color:const Color(0xffA23443),

              ),),
          ),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
                itemCount: cubit.products.length,
                itemBuilder: (context, index) {
                  final products = cubit.products[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(context, 
                        MaterialPageRoute(builder: (context) => Productdetails(product: products),)
                      );
                    },
                    child: Container(
                      height: 300,
                      child: Card(
                        color: const Color(0xffEBD9BB).withOpacity(0.9),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: ClipRRect(
                                 borderRadius: BorderRadius.circular(20),
                                  child: Image.network(products.image!,width:150,height: 250,fit: BoxFit.fill,)),
                            ),
                            Expanded(
                              //flex: 6,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(products.name!,style: GoogleFonts.lobster(
                                    fontSize:24,
                                    fontWeight: FontWeight.bold,
                                    color:const Color(0xffA23443)
                                  ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 6,),
                                  Text(products.description!,style: GoogleFonts.itim(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blueGrey.shade900
                    
                                  ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines:4,
                                  ),
                                  const SizedBox(height: 6,),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("${products.old_price.toString()} \$ ",
                                        style: GoogleFonts.pacifico(
                                        fontSize: 20,
                                          decoration: TextDecoration.lineThrough,
                                          color: Colors.grey.shade600
                                      ),
                                      ),
                                      const SizedBox(width:20),
                                      Text("${products.price.toString()} \$ ",
                                        style: GoogleFonts.lobster(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                    
                                      ),),
                                    ],
                                  ),
                                  const SizedBox(height: 10,),
                                  if (products.discount! > 0)
                                    Text(
                                      'Discount: ${products.discount}%',
                                      style: GoogleFonts.itim(
                                          fontSize:22,
                                          fontWeight: FontWeight.bold,
                                        color: Color(0xffA23443).withOpacity(0.9),
                                      ),
                                    ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
            ),
          ),
        );

      },
    );
  }
}
