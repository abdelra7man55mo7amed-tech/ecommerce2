import 'package:dio/dio.dart';
class ReustSearchProduct{
  final dio = Dio();
  Future<Map<String , dynamic>> research(String text) async {
    Response response = await dio.get("https://dummyjson.com/products/search?q=$text");
    return response.data;
  }
}