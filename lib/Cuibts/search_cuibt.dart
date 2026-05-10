import 'package:ecommerce2/Cuibts/category_cuibt_cubit.dart';
import 'package:ecommerce2/repos/repos_serach.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchCuibt extends Cubit<CategoryCuibtState> {
  final ReposSerach reposSerach;

  SearchCuibt(this.reposSerach)
      : super(CategoryCuibtInitial());

  Future<void> searchProduct(String text) async {

    if (text.trim().isEmpty) {
      emit(SearchInitial());
      return;
    }

    emit(Loading());

    try {
      final products =
          await reposSerach.researchRepos(text);

      final filtered = products.where((item) {
        return item.title
            .toLowerCase()
            .startsWith(
              text.toLowerCase(),
            );
      }).toList();

      if (filtered.isEmpty) {
        emit(SearchEmpty());
      } else {
        emit(SuccessProduct(filtered));
      }

    } catch (e) {
      emit(SearchError());
    }
  }
}