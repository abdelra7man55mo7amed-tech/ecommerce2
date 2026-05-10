import 'package:bloc/bloc.dart';
import 'package:ecommerce2/model/model_category_product.dart';
import 'package:ecommerce2/repos/repos_catgeory.dart';
import 'package:meta/meta.dart';

part 'category_cuibt_state.dart';

class CategoryCuibtCubit extends Cubit<CategoryCuibtState> {
  final ReposCatgeory reposCatgeory;
  CategoryCuibtCubit(this.reposCatgeory) : super(CategoryCuibtInitial());
  void showCategory() async {
    emit(Loading());
    try{
      final List<String> allCategory = await reposCatgeory.getAllcategory();
      emit(Success(allCategory));
    }catch(e){
      emit(Error(e.toString()));
    }
  }
}