import 'package:dio/dio.dart';
import 'package:ecommerce2/model/model_category_product.dart';
class RequstCategory{
  final dio = Dio();
    Future<List<String>> getAllcategory () async {
    try{
      final Response response = await dio.get("https://dummyjson.com/products/category-list"); 
      return List<String>.from(response.data); 
    }on DioException catch(e){
      throw handelError(e);
    }
  }
    Future<List<ModelCategoryProduct>> getAllproduct (String catName) async {
    try{
      final Response response = await dio.get("https://dummyjson.com/products/category/$catName"); 
      final List data = response.data["products"];
      final List<ModelCategoryProduct> allCats = data.map((el) => ModelCategoryProduct.fromMap(el)).toList();
      return allCats;
    }on DioException catch(e){
      throw handelError(e);
    }
  }
  String handelError(DioException error){
    if(error.type == DioExceptionType.connectionTimeout){
      return "Error connectionTimeout";
    }else if(error.type == DioExceptionType.receiveTimeout){
      return "Error receiveTimeout";
    }else if(error.type == DioExceptionType.connectionError){
      return "no Internet";
    }else if(error.type == DioExceptionType.badResponse){
      return "Server Error";
    }else{
      return "Unecpected Error";
    }
  }
}