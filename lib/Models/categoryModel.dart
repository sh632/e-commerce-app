class CategoryModel{
  int? id;
  String? url;
  String? name;

  CategoryModel.fromJson({required Map<String,dynamic>data}){
    id = data["id"];
    url = data["image"];
    name = data["name"];
  }

}