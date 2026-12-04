import 'package:get/get.dart';

// À enregistrer une seule fois, de façon permanente, au démarrage de l'application
class UserSelectionController extends GetxController {
  final RxSet<int> selectedEvIds = <int>{}.obs;
  final RxSet<int> selectedLieuIds = <int>{}.obs;
  final RxSet<int> selectedHandicapIds = <int>{}.obs;

  void toggleEv(int id, bool isSelected) {
    if (isSelected) {
      selectedEvIds.add(id);
    } else {
      selectedEvIds.remove(id);
    }
  }

  void toggleLieu(int id, bool isSelected) {
    if (isSelected) {
      selectedLieuIds.add(id);
    } else {
      selectedLieuIds.remove(id);
    }
  }

  void toggleHandicap(int id, bool isSelected) {
    if (isSelected) {
      selectedHandicapIds.add(id);
    } else {
      selectedHandicapIds.remove(id);
    }
  }

// si nouvelle évaluation
  void reset() {
    selectedEvIds.clear();
    selectedLieuIds.clear();
    selectedHandicapIds.clear();
  }
}
