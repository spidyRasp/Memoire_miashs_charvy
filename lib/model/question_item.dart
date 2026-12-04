import 'proposition_item.dart';

class QuestionItem {
  final int id;
  final String nom;
  final String texte;
  final int categorieId;

  final String preconisation;
  final String lien;

  final List<int> conditionHandicapIds;
  final List<int> conditionLieuIds;
  final List<int> conditionEvIds;

  final List<PropositionItem> propositions;

  const QuestionItem({
    required this.id,
    required this.nom,
    required this.texte,
    required this.categorieId,
    this.preconisation = '',
    this.lien = '',
    this.conditionHandicapIds = const [],
    this.conditionLieuIds = const [],
    this.conditionEvIds = const [],
    this.propositions = const [],
  });
}
