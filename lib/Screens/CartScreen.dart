import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ProductDetails.dart';

class Cartscreen extends StatelessWidget {
  const Cartscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<profileCubit>(context);

    return BlocConsumer<profileCubit, profileState>(
      listener: (context, state) {
      },
      builder: (context, state) {
        if (state is CartLoading) {
          return Scaffold(
            appBar: AppBar(
              title: Text("Your Cart"),
              centerTitle: true,
            ),
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is CartError) {
          return Scaffold(
            appBar: AppBar(
              title: Text("Your Cart"),
              centerTitle: true,
            ),
            body: Center(child: Text("Error while loading data ")),
          );
        }

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xffFFFCEF),
            title: Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Text(
                "Your Cart ☆彡",
                style: GoogleFonts.acme(
                  fontSize: 45,
                  color: const Color(0xffA23443),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            centerTitle: true,
          ),
          backgroundColor:const Color(0xffFFFCEF),
          body: Padding(
            padding: const EdgeInsets.only(top: 40, left: 10, right: 8, bottom: 8),
            child: Column(
              children: [
                cubit.cartProduct.isEmpty
                    ?const Center(child: Text("Cart is Empty"))
                    : Expanded(
                  child: ListView.separated(
                    separatorBuilder: (context, index) {
                      return const SizedBox(height: 15);
                    },
                    itemCount: cubit.cartProduct.length,
                    itemBuilder: (context, index) {
                      final product = cubit.cartProduct[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Productdetails(product: product)),
                          );
                        },
                        child: Container(
                          height: 250,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: const Color(0xffEBD9BB).withOpacity(0.9),
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    product.image!,
                                    height: 180,
                                    width: 150,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 7),
                                    Text(
                                      product.name!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.lobster(
                                        color: const Color(0xffA23443),
                                        fontSize: 27,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      product.description!,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.rubik(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        const SizedBox(width: 10),
                                        Text(
                                          "Curren Price  ${product.price} \$",
                                          style: GoogleFonts.pacifico(
                                            color:const Color(0xffA23443),
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      "Old Price : ${product.old_price} \$",
                                      style: GoogleFonts.pacifico(
                                        //color:const Color(0xffA23443),
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                    Text(
                                      "Discount : ${product.discount} \%",
                                      style: GoogleFonts.pacifico(
                                        //color:const Color(0xffA23443),
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,

                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  child: Container(
                    decoration: BoxDecoration(
                        color: const Color(0xffEBD9BB).withOpacity(0.9),
                        borderRadius: BorderRadius.circular(20)),
                    width: double.infinity,
                    height: 80,
                    child: Center(
                      child: Text(
                        "Total Price :  ${cubit.totalprice.toString()} \$",
                        style: GoogleFonts.lobster(
                          color: const Color(0xffA23443),
                          fontWeight: FontWeight.bold,
                          fontSize: 33,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
