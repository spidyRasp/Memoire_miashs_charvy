import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:printing/printing.dart';
import 'package:ades/controller/accessibilite_controller.dart';
import 'package:ades/controller/results_flow_controller.dart';
import 'package:ades/services/preconisations_pdf_service.dart';
import 'package:material_ui/material_ui.dart';

class _Couleurs {
  final Color couleurFond; //                fond de la page
  final Color couleurBande; //               bande du haut
  final Color couleurTexteSurBande; //       "Handi'App" dans la bande
  final String cheminLogo; //                logo dans la bande
  final Color couleurTitre; //               titre "Vos réponses"
  final Color couleurSousTitre; //           phrases d'introduction en gras
  final Color couleurTexte; //               texte courant et listes
  final Color couleurBoutonFond; //          fond des boutons
  final Color couleurBoutonTexte; //         texte/icône des boutons
  final Color couleurBoutonDesactiveFond; // bouton grisé (génération du PDF)
  final Color couleurBoutonDesactiveTexte; //texte du bouton grisé
  final Color couleurScrollbar; //           barre de défilement

  const _Couleurs({
    required this.couleurFond,
    required this.couleurBande,
    required this.couleurTexteSurBande,
    required this.cheminLogo,
    required this.couleurTitre,
    required this.couleurSousTitre,
    required this.couleurTexte,
    required this.couleurBoutonFond,
    required this.couleurBoutonTexte,
    required this.couleurBoutonDesactiveFond,
    required this.couleurBoutonDesactiveTexte,
    required this.couleurScrollbar,
  });

  static const _Couleurs normal = _Couleurs(
    couleurFond: Color(0xFFFFFFFF),
    couleurBande: Color(0xFF204AAE),
    couleurTexteSurBande: Color(0xFFFFFFFF),
    cheminLogo: 'assets/logo_blanc.png',
    couleurTitre: Color(0xFF204AAE),
    couleurSousTitre: Color(0xFF204AAE),
    couleurTexte: Color(0xFF000000),
    couleurBoutonFond: Color(0xFF204AAE),
    couleurBoutonTexte: Color(0xFFFFFFFF),
    couleurBoutonDesactiveFond: Color(0xFFCAC4C4),
    couleurBoutonDesactiveTexte: Color(0xFF000000),
    couleurScrollbar: Color(0xFF204AAE),
  );

  static const _Couleurs sombre = _Couleurs(
    couleurFond: Color(0xFF204AAE),
    couleurBande: Color(0xFFFFFFFF),
    couleurTexteSurBande: Color(0xFF204AAE),
    cheminLogo: 'assets/logo.png',
    couleurTitre: Color(0xFFFFFFFF),
    couleurSousTitre: Color(0xFFFFFFFF),
    couleurTexte: Color(0xFFFFFFFF),
    couleurBoutonFond: Color(0xFFFFFFFF),
    couleurBoutonTexte: Color(0xFF204AAE),
    couleurBoutonDesactiveFond: Color(0xFFCAC4C4),
    couleurBoutonDesactiveTexte: Color(0xFF000000),
    couleurScrollbar: Color(0xFFFFFFFF),
  );

  static const _Couleurs contrasteEleve = _Couleurs(
    couleurFond: Color(0xFF000000),
    couleurBande: Color(0xFF000000),
    couleurTexteSurBande: Color(0xFFFFFFFF),
    cheminLogo: 'assets/logo_blanc.png',
    couleurTitre: Color(0xFFFFFFFF),
    couleurSousTitre: Color(0xFFFFFFFF),
    couleurTexte: Color(0xFFFFFFFF),
    couleurBoutonFond: Color(0xFFFFFFFF),
    couleurBoutonTexte: Color(0xFF000000),
    couleurBoutonDesactiveFond: Color(0xFFCAC4C4),
    couleurBoutonDesactiveTexte: Color(0xFF000000),
    couleurScrollbar: Color(0xFFFFFFFF),
  );

  static _Couleurs pour(ModeAffichage mode) {
    switch (mode) {
      case ModeAffichage.normal:
        return normal;
      case ModeAffichage.sombre:
        return sombre;
      case ModeAffichage.contrasteEleve:
        return contrasteEleve;
    }
  }
}

class ResultsFlowPage extends StatefulWidget {
  const ResultsFlowPage({super.key});

  @override
  State<ResultsFlowPage> createState() => _ResultsFlowPageState();
}

class _ResultsFlowPageState extends State<ResultsFlowPage> {
  late final ResultsFlowController controller;

  final AccessibiliteController accessibilite =
      Get.find<AccessibiliteController>();

  // Un contrôleur de défilement par sous-page : chacune repart ainsi
  // toujours en haut, sans hériter de la position de la précédente.
  final List<ScrollController> _scrollControllers = List.generate(
    ResultsFlowController.nbPages,
    (_) => ScrollController(),
  );

  @override
  void initState() {
    super.initState();
    controller = Get.put(ResultsFlowController());
    controller.pageIndex = 0; // repart toujours de la première page
  }

  @override
  void dispose() {
    for (final c in _scrollControllers) {
      c.dispose();
    }
    super.dispose();
  }

  ButtonStyle _styleBouton(_Couleurs c) {
    return ElevatedButton.styleFrom(
      backgroundColor: c.couleurBoutonFond,
      foregroundColor: c.couleurBoutonTexte,
      disabledBackgroundColor: c.couleurBoutonDesactiveFond,
      disabledForegroundColor: c.couleurBoutonDesactiveTexte,
      elevation: 0,
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 14,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget _bande(_Couleurs c) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 100),
      decoration: BoxDecoration(
        color: c.couleurBande,
        borderRadius: const BorderRadius.only(
          bottomRight: Radius.circular(50),
          bottomLeft: Radius.circular(50),
        ),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              c.cheminLogo,
              height: 100,
              fit: BoxFit.contain,
              excludeFromSemantics: true,
            ),
            const SizedBox(width: 8),
            Flexible(
                child: Semantics(
                    header: true,
                    child: Text(
                      "Handi'App",
                      style: TextStyle(
                        color: c.couleurTexteSurBande,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ))),
          ],
        ),
      ),
    );
  }

  // barre de défilement constante
  Widget _zoneDefilante({
    required int index,
    required _Couleurs c,
    required Widget child,
  }) {
    final scrollController = _scrollControllers[index];

    return LayoutBuilder(
      key: ValueKey('zone$index'),
      builder: (context, constraints) {
        return ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            dragDevices: {
              PointerDeviceKind.touch,
              PointerDeviceKind.mouse,
              PointerDeviceKind.trackpad,
            },
          ),
          child: RawScrollbar(
            controller: scrollController,
            thumbColor: c.couleurScrollbar,
            thumbVisibility: true,
            thickness: 8,
            radius: const Radius.circular(10),
            child: SingleChildScrollView(
              controller: scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _titre(_Couleurs c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Semantics(
          header: true,
          child: Text(
            "Vos réponses",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: c.couleurTitre,
              fontSize: 26,
              fontWeight: FontWeight.normal,
            ),
          )),
    );
  }

  TextStyle _styleTexte(_Couleurs c) {
    return TextStyle(
      color: c.couleurTexte,
      fontSize: 18,
      height: 1.3,
    );
  }

  Widget _puce(String texte, _Couleurs c) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(child: Text('- ', style: _styleTexte(c))),
        Expanded(child: Text(texte, style: _styleTexte(c))),
      ],
    );
  }

  Widget _bulletList(List<String> items, _Couleurs c) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: _puce('(aucun point)', c),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: _puce(e, c),
              ))
          .toList(),
    );
  }

  // sous-page

  Widget _pageTheme({
    required int categorieId,
    required String introBien,
    required String introAttention,
    required _Couleurs c,
  }) {
    if (!controller.themeComplet(categorieId)) {
      return Center(
        child: Text(
          'Veuillez remplir le thème ${controller.nomCategorie(categorieId)}',
          style: _styleTexte(c),
          textAlign: TextAlign.center,
        ),
      );
    }

    final styleSousTitre = TextStyle(
      color: c.couleurSousTitre,
      fontSize: 18,
      fontWeight: FontWeight.bold,
      height: 1.3,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: _titre(c)),
        Semantics(header: true, child: Text(introBien, style: styleSousTitre)),
        const SizedBox(height: 8),
        _bulletList(controller.pointsBien(categorieId), c),
        const SizedBox(height: 16),
        Semantics(
            header: true, child: Text(introAttention, style: styleSousTitre)),
        const SizedBox(height: 8),
        _bulletList(controller.pointsAttention(categorieId), c),
      ],
    );
  }

  Widget _pagePont(_Couleurs c) {
    VoidCallback? actionTelechargement;
    Widget iconeTelechargement;
    String texteTelechargement;

    if (controller.telechargementEnCours) {
      actionTelechargement = null;
      iconeTelechargement = SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          semanticsLabel: 'Génération en cours',
          color: c.couleurBoutonDesactiveTexte,
        ),
      );
      texteTelechargement = "Génération en cours...";
    } else {
      actionTelechargement = () => _telechargerPreconisations();
      iconeTelechargement = const Icon(Icons.download);
      texteTelechargement = "Télécharger les préconisations";
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: _titre(c)),
        const SizedBox(height: 16),
        Center(
          child: ElevatedButton.icon(
            onPressed: actionTelechargement,
            style: _styleBouton(c),
            icon: iconeTelechargement,
            label: Semantics(
                liveRegion: true,
                child: Text(
                  texteTelechargement,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                )),
          ),
        ),
        const SizedBox(height: 32),
        Text(
          "N’hésitez pas à contacter la mission Handicap et Inclusion "
          "de la ville de Saint-Denis - Pierrefitte "
          "pour plus d’information sur l’accessibilité des événements !",
          style: _styleTexte(c),
        ),
        const SizedBox(height: 32),
        Text(
          "mission.handicap@saintdenis.fr",
          style: _styleTexte(c),
        ),
        const SizedBox(height: 32),
        Text(
          " 01 49 33 68 76 / 06 48 07 07 29",
          style: _styleTexte(c),
        ),
        const SizedBox(height: 32),
        Center(
          child: Text(
            "Retrouvez l'ensemble des conseils détaillés sur la page suivante :",
            textAlign: TextAlign.center,
            style: _styleTexte(c),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ressources');
            },
            style: _styleBouton(c),
            child: const Text(
              "Plus de références sur l'accessibilité des évènements culturels",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _telechargerPreconisations() async {
    controller.telechargementEnCours = true;
    controller.update();

    final chrono = Stopwatch()..start();

    try {
      final lignes = controller.preconisationsParTheme();
      final noms = controller.nomsCategorieParId();
      //print("Préparation des données : ${chrono.elapsedMilliseconds} ms");

      final doc = await PreconisationsPdfService.build(
        nomsCategorie: noms,
        lignesParTheme: lignes,
        ordreCategories: const [1, 2, 3],
      );
      //print(
      // "Construction du PDF (pw.Document) : ${chrono.elapsedMilliseconds} ms (cumulé)");

      final bytes = await doc.save();
      //print(
      //"doc.save() (rendu en octets) : ${chrono.elapsedMilliseconds} ms (cumulé)");

      await Printing.sharePdf(
        bytes: bytes,
        filename: 'preconisations.pdf',
      );
      //print(
      //"Printing.sharePdf (partage/enregistrement) : ${chrono.elapsedMilliseconds} ms (cumulé)");
    } finally {
      chrono.stop();
      controller.telechargementEnCours = false;
      controller.update();
    }
  }

  Widget _pageRessources(_Couleurs c) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
              header: true,
              child: Text(
                "Plus de références sur l'accessibilité culturelle des évènements",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: c.couleurTitre,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              )),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Get.until((route) => route.isFirst);
            },
            style: _styleBouton(c),
            child: const Text(
              "Revenir à l'accueil",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // boutons précédent / suivant, fixes en bas de page
  Widget _barreNavigation(_Couleurs c, int page) {
    final style = _styleBouton(c);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      color: c.couleurFond,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton(
            onPressed: controller.precedent,
            style: style,
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.arrow_back, size: 20),
                SizedBox(width: 8),
                Text(
                  "Précédent",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (page != 3)
            ElevatedButton(
              onPressed: controller.suivant,
              style: style,
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Suivant",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, size: 20),
                ],
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Obx : reconstruit juste ce qu'il faut quand le mode change.
    return Obx(() {
      final c = _Couleurs.pour(accessibilite.mode.value);

      return GetBuilder<ResultsFlowController>(
        builder: (_) {
          final int page = controller.pageIndex;

          final Widget contenu;
          switch (page) {
            case 0:
              contenu = _pageTheme(
                categorieId: 1,
                introBien:
                    "Concernant le lieu, vous avez bien anticipé les points suivants :",
                introAttention:
                    "Néanmoins, il reste quelques points d'attention :",
                c: c,
              );
              break;
            case 1:
              contenu = _pageTheme(
                categorieId: 2,
                introBien:
                    "A propos de la communication, ces éléments sont corrects :",
                introAttention:
                    "Cependant, vous pouvez améliorer ces éléments :",
                c: c,
              );
              break;
            case 2:
              contenu = _pageTheme(
                categorieId: 3,
                introBien:
                    "Au sujet de l'attitude, la réflexion est bonne pour les points suivants :",
                introAttention:
                    "Malgré cela, les sujets peuvent être retravaillés :",
                c: c,
              );
              break;
            case 3:
              contenu = _pagePont(c);
              break;
            default:
              contenu = _pageRessources(c);
          }

          final bool isLastPage = page == ResultsFlowController.nbPages - 1;

          return Scaffold(
            backgroundColor: c.couleurFond,
            body: SafeArea(
              child: Column(
                children: [
                  _bande(c),
                  Expanded(
                    child: _zoneDefilante(
                      index: page,
                      c: c,
                      child: Semantics(
                        container: true,
                        explicitChildNodes: true,
                        liveRegion: true,
                        label:
                            'Page ${page + 1} sur ${ResultsFlowController.nbPages}',
                        child: contenu,
                      ),
                    ),
                  ),
                  if (!isLastPage) _barreNavigation(c, page),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
