import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';
import 'package:carousel_slider/carousel_slider.dart';  // استيراد حزمة carousel_slider
import '../Models/productsModel.dart';

class Productdetails extends StatelessWidget {
  final ProductModel product;
  const Productdetails({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<profileCubit, profileState>(
      listener: (context, state) {},
      builder: (context, state) {
        final cubit = BlocProvider.of<profileCubit>(context);
        return Scaffold(
          backgroundColor:const Color(0xffFFFCEF),
          appBar: AppBar(
            backgroundColor:const Color(0xffFFFCEF),
            title: Text(
              "Product Details",
              style: GoogleFonts.lobster(
                  fontSize: 33,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff473835)),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CarouselSlider.builder(
                        itemCount: product.images?.length ?? 0,
                        itemBuilder: (context, index, realIndex) {
                          String imageUrl = product.images![index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                height: 400,
                                width: 400,
                                decoration: BoxDecoration(
                                  color: const Color(0xffEBD9BB).withOpacity(0.9),
                                  border: Border.all(
                                    color: const Color(0xffA23443),
                                    width: 3,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Image.network(
                                  imageUrl,
                                  fit: BoxFit.fill,
                                  width: 400,
                                ),
                              ),
                            ),
                          );
                        },
                        options: CarouselOptions(
                          autoPlay: true,
                          enlargeCenterPage: true,
                          aspectRatio: 16 / 9,
                          viewportFraction: 0.8,
                          enlargeStrategy: CenterPageEnlargeStrategy.scale,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Text(
                        product.name!,
                        style: GoogleFonts.pacifico(
                          fontSize: 33,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xffA23443),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text(
                        product.description!,
                        style: GoogleFonts.acme(
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xff3D1E14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Current Price : ${product.price.toString()} \$",
                      style: GoogleFonts.pacifico(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xff7D4F51),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (product.old_price! > 0)
                      Text(
                        'Old Price: \$${product.old_price}',
                        style: GoogleFonts.pacifico(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    const SizedBox(height: 20),
                    if (product.discount! > 0)
                      Text(
                        'Discount: ${product.discount}%',
                        style: GoogleFonts.pacifico(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.red.shade400,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}


