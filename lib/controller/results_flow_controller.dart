import 'package:get/get.dart';
import 'package:ades/controller/answers_store_controller.dart';
import 'package:ades/data/categorie_data.dart';
import 'package:ades/model/preconisation_row.dart';

class ResultsFlowController extends GetxController {
  int pageIndex = 0; // 0..4 : Lieu, Communication, Attitude, pont, ressources

  bool telechargementEnCours = false;

  static const int nbPages = 5;

  // categorieId : Lieu=1, Communication=2, Attitude=3
  static const List<int> categorieIdParPage = [1, 2, 3];

  AnswersStoreController get _store => Get.find<AnswersStoreController>();

  String nomCategorie(int categorieId) {
    return localCategories.firstWhere((c) => c.id == categorieId).nom;
  }

  bool themeComplet(int categorieId) => _store.isCompleted(categorieId);

  List<String> pointsBien(int categorieId) => _store.bienPour(categorieId);

  List<String> pointsAttention(int categorieId) =>
      _store.attentionPour(categorieId);

  List<String> preconisationsAmeliorer() => _store.preconisationsAmeliorer();

  Map<int, List<PreconisationRow>> preconisationsParTheme() =>
      _store.preconisationsParTheme();

  Map<int, String> nomsCategorieParId() => {
        for (final c in localCategories) c.id: c.nom,
      };

  void suivant() {
    if (pageIndex < nbPages - 1) {
      pageIndex++;
      update();
    }
  }

  void precedent() {
    if (pageIndex > 0) {
      pageIndex--;
      update();
    } else {
      Get.back();
    }
  }
}
