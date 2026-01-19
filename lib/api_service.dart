import 'dart:convert';

import 'product_model.dart';
import 'package:http/http.dart' as http;

class ApiService{

  // ฟังก์ชั่นดึงข้อมูลสินค้า
  static Future<List<Product>> fetchProduct() async {
    final response = await http.get(Uri.parse("https://6964b1fde8ce952ce1f28baa.mockapi.io/products"));

    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e) => Product.fromJson(e)).toList();
    }else{
      throw Exception('โหลดข้อมูลไม่สำเร็จ');
    }
  }

}