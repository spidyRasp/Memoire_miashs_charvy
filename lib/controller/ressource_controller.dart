import 'package:get/get.dart';
import 'package:ades/model/ressource.dart';
import 'package:ades/data/ressource_data.dart';

class RessourceController extends GetxController {
  List<Ressource> ressource = [];
  bool isLoading = true;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  void loadCategories() {
    isLoading = true;
    update();

    ressource = List.of(localRessource);
    //print("catégories chargées: ${categories.map((c) => c.nom).toList()}");

    isLoading = false;
    update();
  }
}
