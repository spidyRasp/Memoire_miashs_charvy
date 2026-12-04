import 'package:get/get.dart';
import 'package:ades/model/type_lieu.dart';
import 'package:ades/services/type_lieu_services.dart';
import 'package:ades/data/types_data.dart';
import 'package:ades/controller/user_selection_controller.dart';
import 'package:material_ui/material_ui.dart';

class TypeLieuController extends ChangeNotifier {
  final TypeLieuService service = TypeLieuService();

  List<TypeLieu> types = [];

  Set<int> get selectedIds =>
      Get.find<UserSelectionController>().selectedLieuIds;

  bool isLoading = false;

  Future<void> loadTypeLieu() async {
    isLoading = true;
    notifyListeners();

    try {
      types = (await service.fetchTypeLieu()).cast<TypeLieu>();
      if (types.isEmpty) {
        types = typesLieuFallback;
      }
    } catch (e) {
      types = typesLieuFallback;
    }

    isLoading = false;
    notifyListeners();
  }

  void toggle(int id, bool isSelected) {
    Get.find<UserSelectionController>().toggleLieu(id, isSelected);
    notifyListeners();
  }

  /// "Je ne sais pas" : coche toutes les options en même temps
  void selectionnerToutes() {
    final profil = Get.find<UserSelectionController>();
    for (final type in types) {
      profil.toggleLieu(type.id, true);
    }
    notifyListeners();
  }
}
