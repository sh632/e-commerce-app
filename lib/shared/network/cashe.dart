
import 'package:shared_preferences/shared_preferences.dart';

// class SharedPreferencesHelper {
//   static  SharedPreferences? sharedPreferences;
//
//   static Future init() async {
//     sharedPreferences = await SharedPreferences.getInstance();
//   }
//
//
//   static Future<bool> saveData({required String key, required dynamic value})
//   async {
//     if (value is String){return await sharedPreferences!.setString(key, value);}
//     if(value is bool){return await sharedPreferences!.setBool(key, value);}
//     if(value is int ){return await sharedPreferences!.setInt(key, value);}
//     if(value is double ){return await sharedPreferences!.setDouble(key, value);}
//     return false;
//   }
//
//
//   static dynamic getData({required String key})
//   {
//     return sharedPreferences!.get(key);
//   }
//
//
//   static Future<bool> removeData({required String key})
//   async{
//     return await sharedPreferences!.remove(key);
//   }
//
//
// }


class Cashe{
  static late SharedPreferences sharedPreferences ;
  static Cashe_Init()async{
    sharedPreferences =await SharedPreferences.getInstance();
  }

  //set(save)           {key , value}
  //get()
  //delete
  //clear

  //insert
static Future<bool> save({required String key, required String value})async{
    return await sharedPreferences.setString(key, value);
}

//get
static Future< String> get({required String key})async{
    return await sharedPreferences.getString(key) ?? "";
}

//delete

Future<bool> delete({required String key})async{
   return await sharedPreferences.remove(key);
}

  bool containsKey({required String key}) {
    return sharedPreferences.containsKey(key);
  }








}