import 'dart:convert';

class ProductModel{

  late int? id;
  late String? name;
  late String? description;
  late int? price;
  late int? old_price;
  late int? discount;
  late String? image;
  List<String>? images;

  ProductModel.fromJson({required Map<String,dynamic>data}){
    id = data["id"].toInt();
    name = data["name"].toString();
    description = data["description"].toString();
    price = data["price"].toInt();
    old_price = data["old_price"].toInt();
    discount = data["discount"].toInt();
    image = data["image"].toString();
    images = List<String>.from(data['images'] ?? []);

  }

}

// import 'dart:convert';
//
// class ProductModel {
//   int? id;
//   String? name;
//   String? description;
//   int? price;
//   int? old_price;
//   int? discount;
//   String? image;
//   List<String> images;
//
//   // Constructor to initialize from JSON
//   ProductModel.fromJson({required Map<String, dynamic> data})
//       : id = data['id'] is int ? data['id'] : null,
//         name = data['name']?.toString(),
//         description = data['description']?.toString(),
//         price = data['price'] is int ? data['price'] : null,
//         old_price = data['old_price'] is int ? data['old_price'] : null,
//         discount = data['discount'] is int ? data['discount'] : null,
//         image = data['image']?.toString(),
//         images = List<String>.from(data['images'] ?? []); // Safely handle nullable list
//
//   // Optional: You could also add a method for `toJson()` if you want to serialize the model back to JSON
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'description': description,
//       'price': price,
//       'old_price': old_price,
//       'discount': discount,
//       'image': image,
//       'images': images,
//     };
//   }
// }