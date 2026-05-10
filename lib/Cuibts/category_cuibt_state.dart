part of 'category_cuibt_cubit.dart';

@immutable
sealed class CategoryCuibtState {}

final class CategoryCuibtInitial extends CategoryCuibtState {}
class Loading extends CategoryCuibtState{}
class Success extends CategoryCuibtState{
  final List<String> allCategory;
  Success(this.allCategory);
}
class SuccessProduct extends CategoryCuibtState{
  final List<ModelCategoryProduct> allproduct;
  SuccessProduct(this.allproduct);
}
class Error extends CategoryCuibtState{
  final String message;
  Error(this.message);
}
class SearchEmpty extends CategoryCuibtState {}

class SearchError extends CategoryCuibtState {}
class SearchInitial extends CategoryCuibtState {}