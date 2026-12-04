import 'package:ades/model/question_item.dart';
import 'package:ades/controller/user_selection_controller.dart';

List<QuestionItem> filterQuestionsForUser(
  List<QuestionItem> all,
  UserSelectionController profil,
) {
  bool matches(List<int> questionIds, Set<int> selected) {
    if (selected.isEmpty) return true;
    return questionIds.any((id) => selected.contains(id));
  }

  return all.where((q) {
    return matches(q.conditionHandicapIds, profil.selectedHandicapIds) &&
        matches(q.conditionLieuIds, profil.selectedLieuIds) &&
        matches(q.conditionEvIds, profil.selectedEvIds);
  }).toList();
}

// Communication=2, Attitude=3), en plus du filtrage par conditions.
List<QuestionItem> filterQuestionsForUserByCategorie(
  List<QuestionItem> all,
  UserSelectionController profil,
  int categorieId,
) {
  return filterQuestionsForUser(
    all.where((q) => q.categorieId == categorieId).toList(),
    profil,
  );
}
