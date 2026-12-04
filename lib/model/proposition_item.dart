class PropositionItem {
  final int id;
  final int questionId;

  final String texte;

  final String rep;

  // "Bien", "Pas bien" ou "Neutre".
  final String catRep;

  const PropositionItem({
    required this.id,
    required this.questionId,
    required this.texte,
    required this.rep,
    required this.catRep,
  });
}
