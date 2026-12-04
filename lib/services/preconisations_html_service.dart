import 'package:ades/model/preconisation_row.dart';

//document HTML sémantique (vrais <h1>/<h2>, vrai <table>/<thead>/<th scope="col">, attribut lang="fr" sur <>)
// pour les préconisations, destiné à être converti en PDF via Printing.convertHtml
class PreconisationsHtmlService {
  static String build({
    required Map<int, String> nomsCategorie,
    required Map<int, List<PreconisationRow>> lignesParTheme,
    required List<int> ordreCategories,
  }) {
    final buffer = StringBuffer();

    buffer.writeln('<!DOCTYPE html>');
    buffer.writeln('<html lang="fr">');
    buffer.writeln('<head>');
    buffer.writeln('<meta charset="utf-8">');
    buffer.writeln('<title>Préconisations</title>');
    buffer.writeln('<style>');
    buffer.writeln('''
      body { font-family: Arial, Helvetica, sans-serif; font-size: 14px; color: #000; }
      h1 { font-size: 20px; }
      h2 { font-size: 16px; margin-top: 28px; }
      table { border-collapse: collapse; width: 100%; margin-bottom: 12px; }
      th, td { border: 1px solid #999999; padding: 6px 8px; text-align: left; vertical-align: top; }
      th { background-color: #e0e0e0; }
      td.realise, th.realise { text-align: center; width: 60px; }
      td.responsable, th.responsable, td.date, th.date { width: 110px; }
      a { color: #1a4fba; }
    ''');
    buffer.writeln('</style>');
    buffer.writeln('</head>');
    buffer.writeln('<body>');
    buffer.writeln('<h1>Préconisations</h1>');

    for (final categorieId in ordreCategories) {
      List<PreconisationRow> lignes;
      if (lignesParTheme[categorieId] != null) {
        lignes = lignesParTheme[categorieId]!;
      } else {
        lignes = [];
      }

      String nom;
      if (nomsCategorie[categorieId] != null) {
        nom = nomsCategorie[categorieId]!;
      } else {
        nom = categorieId.toString();
      }

      buffer.writeln('<h2>Thème ${_echapper(nom)}</h2>');
      buffer.writeln('<table>');
      buffer.writeln('<thead>');
      buffer.writeln('<tr>');
      buffer.writeln('<th scope="col">Préconisation</th>');
      buffer.writeln(
          '<th scope="col" class="responsable">Nom du responsable</th>');
      buffer.writeln('<th scope="col" class="date">Date limite</th>');
      buffer.writeln('<th scope="col" class="realise">Réalisé</th>');
      buffer.writeln('</tr>');
      buffer.writeln('</thead>');
      buffer.writeln('<tbody>');

      if (lignes.isEmpty) {
        buffer.writeln('<tr>');
        buffer.writeln(
            '<td>(aucune préconisation pour ce thème pour le moment)</td>');
        buffer.writeln('<td></td><td></td><td class="realise"></td>');
        buffer.writeln('</tr>');
      } else {
        for (final ligne in lignes) {
          String realise = '';
          if (ligne.realise) {
            realise = 'X';
          }

          buffer.writeln('<tr>');
          buffer.writeln(
              '<td>${_contenuPreconisation(ligne.preconisation)}</td>');
          buffer.writeln('<td></td>');
          buffer.writeln('<td></td>');
          buffer.writeln('<td class="realise">$realise</td>');
          buffer.writeln('</tr>');
        }
      }

      buffer.writeln('</tbody>');
      buffer.writeln('</table>');
    }

    buffer.writeln('</body>');
    buffer.writeln('</html>');

    return buffer.toString();
  }

  static String _contenuPreconisation(String texte) {
    final lignes = texte.split('\n');
    final html = StringBuffer();

    for (final ligne in lignes) {
      final estUnLien = ligne.trim().startsWith('http://') ||
          ligne.trim().startsWith('https://');

      if (estUnLien) {
        final url = ligne.trim();
        html.write('<p><a href="${_echapper(url)}">${_echapper(url)}</a></p>');
      } else {
        html.write('<p>${_echapper(ligne)}</p>');
      }
    }

    return html.toString();
  }

  static String _echapper(String texte) {
    return texte
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;');
  }
}
