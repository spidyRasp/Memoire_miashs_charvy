import 'package:get/get.dart';
import 'package:ades/model/type_handi.dart';
import 'package:ades/services/type_handi_services.dart';
import 'package:ades/data/types_data.dart';
import 'package:ades/controller/user_selection_controller.dart';
import 'package:material_ui/material_ui.dart';

class TypeHandiController extends ChangeNotifier {
  final TypeHandiService service = TypeHandiService();

  List<TypeHandi> types = [];

  Set<int> get selectedIds =>
      Get.find<UserSelectionController>().selectedHandicapIds;

  bool isLoading = false;

  Future<void> loadTypeHandi() async {
    isLoading = true;
    notifyListeners();

    try {
      types = (await service.fetchTypeHandi()).cast<TypeHandi>();
      if (types.isEmpty) {
        types = typesHandicapFallback;
      }
    } catch (e) {
      types = typesHandicapFallback;
    }

    isLoading = false;
    notifyListeners();
  }

  void toggle(int id, bool isSelected) {
    Get.find<UserSelectionController>().toggleHandicap(id, isSelected);
    notifyListeners();
  }

  /// "Je ne sais pas" : coche toutes les options en même temps
  void selectionnerToutes() {
    final profil = Get.find<UserSelectionController>();
    for (final type in types) {
      profil.toggleHandicap(type.id, true);
    }
    notifyListeners();
  }
}
