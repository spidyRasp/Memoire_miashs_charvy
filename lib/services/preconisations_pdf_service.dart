import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:ades/model/preconisation_row.dart';

// police sans-serif (Helvetica)
// taille de texte courant à 12pt

const double _tailleTitre = 22;
const double _tailleSousTitre = 16;
const double _tailleTexte = 12;

class PreconisationsPdfService {
  static Future<pw.Document> build({
    required Map<int, String> nomsCategorie,
    required Map<int, List<PreconisationRow>> lignesParTheme,
    required List<int> ordreCategories,
  }) async {
    final doc = pw.Document(
      title:
          "Préconisations d'accessibilité - Handi'App", // meta-données pour le lecteur d'écran
      author: "Handi'App",
      subject: "Préconisations pour rendre un événement culturel accessible",
      creator: "Handi'App",
      theme: pw.ThemeData.withFont(
        base: pw.Font.helvetica(),
        bold: pw.Font.helveticaBold(),
      ),
    );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) {
          final widgets = <pw.Widget>[
            pw.Header(
              level: 0,
              child: pw.Text(
                'Préconisations',
                style: pw.TextStyle(
                  fontSize: _tailleTitre,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(height: 16),
          ];

          for (final categorieId in ordreCategories) {
            List<PreconisationRow> lignes;
            if (lignesParTheme[categorieId] != null) {
              lignes = lignesParTheme[categorieId]!;
            } else {
              lignes = [];
            }

            String nomCategorie;
            if (nomsCategorie[categorieId] != null) {
              nomCategorie = nomsCategorie[categorieId]!;
            } else {
              nomCategorie = categorieId.toString();
            }

            widgets.add(
              pw.Header(
                level: 1,
                child: pw.Text(
                  'Thème $nomCategorie',
                  style: pw.TextStyle(
                    fontSize: _tailleSousTitre,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
            );
            widgets.add(pw.SizedBox(height: 6));
            widgets.add(_tableauTheme(lignes));
            widgets.add(pw.SizedBox(height: 20));
          }

          return widgets;
        },
      ),
    );

    return doc;
  }

  static const _largeurs = {
    0: pw.FlexColumnWidth(5), // Préconisation
    1: pw.FlexColumnWidth(1.5), // Nom du responsable
    2: pw.FlexColumnWidth(1.5), // Date limite
    3: pw.FlexColumnWidth(1.5), // Réalisé
  };

// Contenu de la colonne "Préconisation"
  static pw.Widget _contenuPreconisation(String texte) {
    final lignes = texte.split('\n');

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: lignes.map((ligne) {
        final estUnLien = ligne.trim().startsWith('http://') ||
            ligne.trim().startsWith('https://');

        if (estUnLien) {
          final url = ligne.trim();
          return pw.UrlLink(
            destination: url,
            child: pw.Text(
              url,
              style: pw.TextStyle(
                fontSize: _tailleTexte,
                color: PdfColors.blue,
                decoration: pw.TextDecoration.underline,
              ),
            ),
          );
        }

        return pw.Text(ligne, style: pw.TextStyle(fontSize: _tailleTexte));
      }).toList(),
    );
  }

  static pw.Widget _tableauTheme(List<PreconisationRow> lignes) {
    final List<List<dynamic>> data;

    if (lignes.isEmpty) {
      data = [
        [
          '(aucune préconisation pour ce thème pour le moment)',
          '',
          '',
          '',
        ],
      ];
    } else {
      data = lignes.map((ligne) {
// « X » dans la colonne Réalisé si la préconisation est acquise.
        String realise = '';
        if (ligne.realise) {
          realise = 'X';
        }

        return [
          _contenuPreconisation(ligne.preconisation),
          '',
          '',
          realise,
        ];
      }).toList();
    }

    return pw.TableHelper.fromTextArray(
      headers: const [
        'Préconisation',
        'Nom du responsable',
        'Date limite',
        'Réalisé',
      ],
      data: data,
      headerStyle: pw.TextStyle(
        fontSize: _tailleTexte,
        fontWeight: pw.FontWeight.bold,
      ),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
      cellStyle: pw.TextStyle(fontSize: _tailleTexte),
      cellAlignment: pw.Alignment.centerLeft,
      cellAlignments: {3: pw.Alignment.center},
      cellPadding: const pw.EdgeInsets.all(6),
      columnWidths: _largeurs,
      border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
    );
  }
}
