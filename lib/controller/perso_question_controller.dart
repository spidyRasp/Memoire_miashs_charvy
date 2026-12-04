import 'package:get/get.dart';
import 'package:ades/model/type_ev.dart';
import 'package:ades/services/type_ev_services.dart';
import 'package:ades/data/types_data.dart';
import 'package:ades/controller/user_selection_controller.dart';
import 'package:material_ui/material_ui.dart';

class TypeEvController extends ChangeNotifier {
  final TypeEvService service = TypeEvService();

  List<TypeEv> types = [];

  Set<int> get selectedIds => Get.find<UserSelectionController>().selectedEvIds;

  bool isLoading = false;

  Future<void> loadTypeEv() async {
    isLoading = true;
    notifyListeners();

    try {
      types = await service.fetchTypeEv();
      if (types.isEmpty) {
        types = typesEvFallback;
      }
    } catch (e) {
      types = typesEvFallback;
    }

    isLoading = false;
    notifyListeners();
  }

  void toggle(int id, bool isSelected) {
    Get.find<UserSelectionController>().toggleEv(id, isSelected);
    notifyListeners();
  }

  /// "Je ne sais pas" : coche toutes les options en même temps
  void selectionnerToutes() {
    final profil = Get.find<UserSelectionController>();
    for (final type in types) {
      profil.toggleEv(type.id, true);
    }
    notifyListeners();
  }
}
