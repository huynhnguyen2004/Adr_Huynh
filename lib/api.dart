import 'package:dio/dio.dart';
import 'product.dart';

class Api {
  Future<List<Product>> getAllProducts() async {
    var dio = Dio();
    var response = await dio.request('https://fakestoreapi.com/products');
    List<Product> listProduct = [];
    if (response.statusCode == 200) {
      List data = response.data;
      listProduct = data.map((x)=>Product.fromJson(x)).toList();
    } 
    else {
      print('loi roi ku');
    }
    return listProduct;
  }
}
var test_api = Api();