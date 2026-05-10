import 'package:ecommerce2/Apis/Reust_search_product.dart';
import 'package:ecommerce2/model/model_category_product.dart';

class ReposSerach{
  final ReustSearchProduct reustSearchProduct;
  const ReposSerach(this.reustSearchProduct);
  Future<List<ModelCategoryProduct>> researchRepos(String text) async{
    var data = await reustSearchProduct.research(text);
    List products = data["products"];
    return products
        .map((e) => ModelCategoryProduct.fromMap(e))
        .toList();
  }
}