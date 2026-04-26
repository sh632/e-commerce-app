import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';

import 'ProductDetails.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<profileCubit>(context);
    return BlocConsumer<profileCubit, profileState>(
      listener: (context, state) {
      },
      builder: (context, state) {
        if (state is GetFavouriteLoading) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Color(0xffFFFCEF),
              title: Padding(
                padding: const EdgeInsets.only(top: 20, bottom: 20),
                child: Text(
                  "Your Fav Products ♡⁠ ",
                  style: GoogleFonts.acme(
                      fontSize: 40,
                      color: const Color(0xffA23443),
                      fontWeight: FontWeight.bold),
                ),
              ),
              centerTitle: true,
            ),
            backgroundColor: Color(0xffFFFCEF),
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        } else if (state is GetFavouriteError) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Color(0xffFFFCEF),
              title: Padding(
                padding: const EdgeInsets.only(top: 20, bottom: 20),
                child: Text(
                  "Your Fav Products ♡⁠ ",
                  style: GoogleFonts.acme(
                      fontSize: 40,
                      color: const Color(0xffA23443),
                      fontWeight: FontWeight.bold),
                ),
              ),
              centerTitle: true,
            ),
            backgroundColor: Color(0xffFFFCEF),
            body: Center(
              child: Text(
                "Error loading favorites.",
                style: GoogleFonts.acme(fontSize: 20, color: Colors.red),
              ),
            ),
          );
        } else {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Color(0xffFFFCEF),
              title: Padding(
                padding: const EdgeInsets.only(top: 20, bottom: 20),
                child: Text(
                  "Your Fav Products ♡⁠ ",
                  style: GoogleFonts.acme(
                      fontSize: 40,
                      color: const Color(0xffA23443),
                      fontWeight: FontWeight.bold),
                ),
              ),
              centerTitle: true,
            ),
            backgroundColor: Color(0xffFFFCEF),
            body: Padding(
              padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 2),
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50)),
                      hintText: "Search",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: const Color(0xffEBD9BB).withOpacity(0.3),
                    ),
                  ),
                  const SizedBox(height: 26),
                  Expanded(
                    child: cubit.fav.isNotEmpty
                        ? ListView.builder(
                      itemCount: cubit.fav.length,
                      itemBuilder: (context, index) {
                        final product = cubit.fav[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Productdetails(product: product),
                              ),
                            );
                          },
                          child: Container(
                            height: 230,
                            child: Card(
                              color: const Color(0xffEBD9BB).withOpacity(0.9),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.network(
                                        product.image!,
                                        height: 200,
                                        width: 130,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        const SizedBox(height: 6),
                                        Text(
                                          product.name!,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.lobster(
                                            color: Color(0xffA23443),
                                            fontSize: 25,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          product.description!,
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.rubik(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "${product.price!}\$",
                                              style: GoogleFonts.lobsterTwo(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 25,
                                              ),
                                            ),
                                            const SizedBox(width: 30),
                                            Text(
                                              "${product.old_price!} \$",
                                              style: const TextStyle(
                                                color: Color(0xffA23443),
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15,
                                                decoration: TextDecoration.lineThrough,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 7),
                                        MaterialButton(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          color: Color(0xffA23443).withOpacity(0.3),
                                          onPressed: () {
                                            cubit.RemoveAndAddFavourite(
                                                idProduct: product.id.toString());
                                          },
                                          child: Text(
                                            "Remove",
                                            style: GoogleFonts.acme(
                                              color: Colors.black,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    )
                        : Center(
                      child: Text(
                        "No favorite products yet.",
                        style: GoogleFonts.acme(
                          fontSize: 20,
                          color: const Color(0xffA23443),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}

