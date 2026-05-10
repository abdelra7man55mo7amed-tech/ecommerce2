import 'package:ecommerce2/Apis/Requst_category.dart';
import 'package:ecommerce2/model/model_category_product.dart';
class ReposCatgeory{
  final RequstCategory requstCategory;
  const ReposCatgeory({required this.requstCategory});
  Future<List<String>> getAllcategory () async {
    return await requstCategory.getAllcategory();
  }
  Future<List<ModelCategoryProduct>> getAllcategoty(String catName) async {
    return await requstCategory.getAllproduct(catName);
  }
}