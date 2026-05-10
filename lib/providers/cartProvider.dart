
import 'package:ecommerce2/model/model_category_product.dart';
import 'package:ecommerce2/screens/DB_healper.dart';
import 'package:flutter/material.dart';

class ProviderCart extends ChangeNotifier {
  List<ModelCategoryProduct> carts = [];
  List<ModelCategoryProduct> favs = [];
  List get getCarts => carts;
  List get getFav => favs;
  Future<void> loadChart() async {
    carts = await DBhelper.getproduct();
    notifyListeners();
  }

  Future<void> appProduct(ModelCategoryProduct modelcategoryproduct) async {
    await DBhelper.insertproduct(modelcategoryproduct);
    carts.add(modelcategoryproduct);
    await saveAllPrice(); 
    notifyListeners();
  }

  Future<void> deleteProduct(int id) async {
    await DBhelper.deletProduct(id);
    carts.removeWhere((item) => item.id == id);
    await saveAllPrice(); 
    notifyListeners();
  }

void addOneproduct(ModelCategoryProduct modelCategoryProduct) async {
  int index = carts.indexWhere((item) => item.id == modelCategoryProduct.id);
  if (index != -1) {
    carts[index].number++;
    carts[index].totalPrice =
        carts[index].price * carts[index].number;
    await DBhelper.updateProductNumber(carts[index].id, carts[index].number);
    await DBhelper.updateTotalPrice(
      carts[index].id,
      carts[index].totalPrice,
    );
     await saveAllPrice(); 
    notifyListeners();
  }
}

void minusOneproduct(ModelCategoryProduct modelCategoryProduct) async {
  int index = carts.indexWhere((item) => item.id == modelCategoryProduct.id);
  if (index != -1) {
    if (carts[index].number > 1) {
      carts[index].number--;
      carts[index].totalPrice =
          carts[index].price * carts[index].number;
      await DBhelper.updateProductNumber(carts[index].id, carts[index].number);
      await DBhelper.updateTotalPrice(
        carts[index].id,
        carts[index].totalPrice,
      );
    } else {
      await DBhelper.deletProduct(carts[index].id);
      carts.removeAt(index);
    }
    await saveAllPrice(); 
    notifyListeners();
  }
}
  Future<void> loadFavs() async {
    favs = await DBhelper.getFavProducts();
    notifyListeners();
  }

  Future<void> toggleFav(ModelCategoryProduct product) async {
    await DBhelper.toggleFav(product);
    if (favs.any((e) => e.id == product.id)) {
      favs.removeWhere((e) => e.id == product.id);
    } else {
      favs.add(product);
    }
    notifyListeners();
  }
  Future<void> saveAllPrice() async {
  double total = allPrice;
  await DBhelper.saveAllPrice(total);
}
  double get cartTotal {
    return carts.fold(0, (sum, item) => sum + (item.price * item.number));
  }
  double get allPrice =>
    carts.fold(0, (sum, item) => sum + item.totalPrice);
}