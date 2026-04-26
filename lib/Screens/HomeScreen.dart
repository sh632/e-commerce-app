import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/Screens/ProductDetails.dart';
import 'package:shop_app/cubite/ProfileCubit/profile_cubit.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:carousel_slider/carousel_slider.dart'; // Import the carousel_slider package

import '../Models/productsModel.dart';

class Homescreen extends StatelessWidget {
  // final PageController pageController = PageController();
  Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<profileCubit>(context);
    return BlocConsumer<profileCubit, profileState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: Scaffold(
            backgroundColor: const Color(0xffFFFCEF),
            body: Padding(
              padding: const EdgeInsets.only(left: 12, right: 12, bottom: 5),
              child: ListView(
                shrinkWrap: true,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: TextFormField(
                      onChanged: (value) {
                        cubit.SearchProducts(word: value);
                      },
                      decoration: InputDecoration(
                        fillColor: const Color(0xffFBE4B8).withOpacity(0.1),
                        filled: true,
                        contentPadding: EdgeInsets.zero,
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.black,
                        ),
                        hintText: "Search",
                        suffixIcon: const Icon(
                          Icons.clear,
                          color: Colors.black,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  cubit.banner.isEmpty
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : SizedBox(
                          height: 150,
                          width: double.infinity,
                          child: CarouselSlider.builder(
                            itemCount: cubit.banner.length,
                            itemBuilder: (context, index, realIndex) {
                              return Container(
                                margin: const EdgeInsets.only(
                                    right: 8), // Separate images
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.network(
                                    cubit.banner[index].url!,
                                    fit: BoxFit.fill,
                                    width: 400,
                                  ),
                                ),
                              );
                            },
                            options: CarouselOptions(
                              autoPlay: true,
                              enlargeCenterPage: true,
                              aspectRatio: 16 / 9,
                              viewportFraction: 0.9,
                              enlargeStrategy: CenterPageEnlargeStrategy.scale,
                            ),
                          ),
                        ),
                  const SizedBox(height: 10),
                  // Center(
                  //   child: SmoothPageIndicator(
                  //     controller: pageController,
                  //     count: cubit.banner.length,
                  //     axisDirection: Axis.horizontal,
                  //     effect: const SlideEffect(
                  //       spacing: 8.0,
                  //       radius: 25,
                  //       dotWidth: 12,
                  //       dotHeight: 16.0,
                  //       paintStyle: PaintingStyle.stroke,
                  //       strokeWidth: 1.5,
                  //       dotColor: Colors.black,
                  //       activeDotColor: Colors.black,
                  //     ),
                  //   ),
                  // ),
                  // const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Categories",
                        style: GoogleFonts.lora(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 28,
                        ),
                      ),
                      Text(
                        "View all",
                        style: GoogleFonts.lora(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xffA23443),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  cubit.categories.isEmpty
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : SizedBox(
                          height: 100,
                          width: double.infinity,
                          child: ListView.separated(
                            separatorBuilder: (context, index) {
                              return const SizedBox(width: 10);
                            },
                            physics: const BouncingScrollPhysics(),
                            itemCount: cubit.categories.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              return CircleAvatar(
                                radius: 47,
                                backgroundColor: const Color(0xff3D1E14),
                                child: CircleAvatar(
                                  radius: 44,
                                  backgroundImage: NetworkImage(
                                    cubit.categories[index].url!,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Products",
                        style: GoogleFonts.lora(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 28,
                        ),
                      ),
                      Text(
                        "View all",
                        style: GoogleFonts.lora(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xffA23443),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  cubit.product.isEmpty
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: cubit.SearchProduct.isEmpty
                              ? cubit.product.length
                              : cubit.SearchProduct.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 10,
                                  crossAxisSpacing: 12,
                                  childAspectRatio: 0.8),
                          itemBuilder: (context, index) {
                            final product = cubit.product[index];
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
                              child: PrductItem(
                                  productmodel: cubit.SearchProduct.isEmpty
                                      ? cubit.product[index]
                                      : cubit.SearchProduct[index],
                                  cubit: cubit
                              ),
                            );
                          },
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

Widget PrductItem(
    {required ProductModel productmodel, required profileCubit cubit}) {
  return Container(
    decoration: BoxDecoration(
        color: const Color(0xffEBD9BB).withOpacity(0.9),
        borderRadius: BorderRadius.circular(20)),
    //color:  Color(0xff018ABE).withOpacity(0.2),
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
    child: Column(
      children: [
        Expanded(
          flex: 5,
          child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                productmodel.image!,
                fit: BoxFit.fill,
                height: 70,
                width: double.infinity,
              )),
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          productmodel.name!,
          style: const TextStyle(
              color: Colors.black,
              fontSize: 19,
              fontWeight: FontWeight.bold,
              overflow: TextOverflow.ellipsis),
        ),
        const SizedBox(height: 7),
        Row(
          children: [
            Expanded(
                flex: 3,
                child: Row(
                  children: [
                    Text(
                      "${productmodel.price!} \$",
                      style: const TextStyle(
                          color: Color(0xffA23443),
                          fontWeight: FontWeight.bold,
                          fontSize: 15),
                    ),
                    const SizedBox(
                      width: 15,
                    ),
                    Text(
                      "${productmodel.old_price!} \$",
                      style: TextStyle(
                          color: Colors.grey.shade700,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          decoration: TextDecoration.lineThrough),
                    ),
                  ],
                )),
            GestureDetector(
              onTap: () {
                cubit.RemoveAndAddFavourite(
                    idProduct: productmodel.id.toString());
              },
              child: Icon(
                Icons.favorite,
                color: cubit.favId.contains(productmodel.id.toString())
                    ? Colors.pink
                    : Colors.grey.shade700,
              ),
            ),
            // GestureDetector(
            //   onTap: () {
            //
            //   },
            //   child: Icon(Icons.shopping_cart,
            //     color: cubit.idCart.contains(productmodel.id.toString())?
            //     Colors.indigo:
            //     Colors.black,
            //   ),
            // )
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Row(
          children: [
            Expanded(
                flex: 3,
                child: Row(
                  children: [
                    Text(
                      " dis : ${productmodel.discount!} \%",
                      style: const TextStyle(
                          color: Color(0xffA23443),
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                  ],
                )),

            CircleAvatar(
              backgroundColor: const Color(0xffA23443).withOpacity(0.6),
              child: GestureDetector(
                onTap: () {
                  cubit.AddAndRemoveProductFromCart(
                      id: productmodel.id.toString());
                },
                child: Icon(
                  Icons.shopping_cart,
                  color: cubit.idCart.contains(productmodel.id.toString())
                      ? const Color(0xffEBD9BB)
                      : Colors.black,
                ),
              ),
            )

            // OutlinedButton(
            //      style: OutlinedButton.styleFrom(
            //        backgroundColor:Color(0xff018ABE),
            //        side:const BorderSide(
            //          color:Color(0xff018ABE),
            //        ),
            //        fixedSize: Size(40,50)
            //
            //      ),
            //     onPressed:() {
            //
            //     },
            //     child: Icon(
            //       Icons.shopping_cart,
            //       color: cubit.idCart.contains(productmodel.id.toString())?
            //       Colors.yellow:
            //       Colors.black,
            //     ),
            // ),
          ],
        )
      ],
    ),
  );
}
