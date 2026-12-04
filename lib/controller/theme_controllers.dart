import 'package:get/get.dart';
import 'package:ades/model/categorie.dart';
import 'package:ades/data/categorie_data.dart';

class CategoriesController extends GetxController {
  List<Categorie> categories = [];
  bool isLoading = true;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  void loadCategories() {
    isLoading = true;
    update();

    categories = List.of(localCategories);
    //print("catégories chargées: ${categories.map((c) => c.nom).toList()}");

    isLoading = false;
    update();
  }
}
