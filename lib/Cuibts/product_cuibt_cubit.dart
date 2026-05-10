import 'package:bloc/bloc.dart';
import 'package:ecommerce2/Cuibts/category_cuibt_cubit.dart';
import 'package:ecommerce2/model/model_category_product.dart';
import 'package:ecommerce2/repos/repos_catgeory.dart';
import 'package:meta/meta.dart';


class ProductCuibtCubit extends Cubit<CategoryCuibtState> {
  final ReposCatgeory reposCatgeory;
  ProductCuibtCubit(this.reposCatgeory) : super(CategoryCuibtInitial());
  void getProduct(String catName) async {
    emit(Loading());
    try{
      final List<ModelCategoryProduct> allproduct = await reposCatgeory.getAllcategoty(catName);
      emit(SuccessProduct(allproduct));
    }catch(e){
      emit(Error(e.toString()));
    }
  }
}
