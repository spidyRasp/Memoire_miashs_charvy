class PreconisationRow {
  final String preconisation;

  final bool realise;

  final String lien;

  const PreconisationRow({
    required this.preconisation,
    required this.realise,
    this.lien = '',
  });
}
