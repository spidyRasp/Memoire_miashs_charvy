import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:ades/controller/accessibilite_controller.dart';
import 'package:material_ui/material_ui.dart';

class AccessibilitePage extends StatelessWidget {
  const AccessibilitePage({super.key});

  String _libelleMode(ModeAffichage mode) {
    switch (mode) {
      case ModeAffichage.normal:
        return 'Clair';
      case ModeAffichage.sombre:
        return 'Sombre';
      case ModeAffichage.contrasteEleve:
        return 'Contraste élevé';
    }
  }

  IconData _iconeMode(ModeAffichage mode) {
    switch (mode) {
      case ModeAffichage.normal:
        return Icons.light_mode_outlined;
      case ModeAffichage.sombre:
        return Icons.dark_mode_outlined;
      case ModeAffichage.contrasteEleve:
        return Icons.contrast;
    }
  }

  @override
  Widget build(BuildContext context) {
    final accessibilite = Get.find<AccessibiliteController>();
    final ScrollController scrollController = ScrollController();

    return Obx(() {
      late Color fond;
      late Color couleurBande;
      late Color couleurTexteSurBande;
      late Color texte;
      late Color texteSecondaire;
      late Color couleurAccent;
      late Color fondCarte;
      late Color bordure;
      late Color fondSelection;
      late Color texteSelection;
      late String cheminLogo;
      late Color couleurScrollbar;
      late Color couleurCadreBoutonNonSelected;
      late Color couleurBoutonNonSelected;

      switch (accessibilite.mode.value) {
        case ModeAffichage.normal:
          fond = const Color(0xFFF5F7FC);
          couleurBande = const Color(0xFF204AAE);
          couleurTexteSurBande = const Color(0xFFFFFFFF);
          texte = const Color(0xFF204AAE);
          texteSecondaire = const Color(0xFF000000);
          couleurAccent = const Color(0xFF204AAE);
          fondCarte = Colors.white;
          bordure = const Color(0xFF204AAE);
          fondSelection = const Color(0xFFFFFFFF);
          texteSelection = const Color(0xFF204AAE);
          cheminLogo = 'assets/logo_blanc.png';
          couleurScrollbar = const Color(0xFF204AAE);
          couleurCadreBoutonNonSelected = const Color(0xFF204AAE);
          couleurBoutonNonSelected = const Color(0xFFC4C4C4);
          break;

        case ModeAffichage.sombre:
          fond = const Color(0xFF204AAE);
          couleurBande = const Color(0xFFFFFFFF);
          couleurTexteSurBande = const Color(0xFF204AAE);
          texte = Colors.white;
          texteSecondaire = Colors.white;
          couleurAccent = Colors.white;
          fondCarte = const Color(0xFF173A8C);
          bordure = Colors.white;
          fondSelection = Colors.white;
          texteSelection = const Color(0xFF204AAE);
          cheminLogo = 'assets/logo.png';
          couleurScrollbar = Colors.white;
          couleurCadreBoutonNonSelected = const Color(0xFFC4C4C4);
          couleurBoutonNonSelected = const Color(0xFF000000);
          break;

        case ModeAffichage.contrasteEleve:
          fond = Colors.black;
          couleurBande = Colors.black;
          couleurTexteSurBande = Colors.white;
          texte = Colors.white;
          texteSecondaire = Colors.white;
          couleurAccent = const Color(0xFFFFFF00);
          fondCarte = Colors.black;
          bordure = Colors.white;
          fondSelection = const Color(0xFFFFFF00);
          texteSelection = Colors.black;
          cheminLogo = 'assets/logo_blanc.png';
          couleurScrollbar = Colors.white;
          couleurCadreBoutonNonSelected = const Color(0xFFC4C4C4);
          couleurBoutonNonSelected = const Color(0xFF000000);
          break;
      }

      final pourcentageZoom = (accessibilite.zoomTexte.value * 100).round();

      VoidCallback? actionMoins;
      if (accessibilite.peutZoomerMoins) {
        actionMoins = accessibilite.zoomerMoins;
      }

      VoidCallback? actionPlus;
      if (accessibilite.peutZoomerPlus) {
        actionPlus = accessibilite.zoomerPlus;
      }

      return Scaffold(
        backgroundColor: fond,
        // Donne un nom à l'écran : annoncé par le lecteur d'écran à
        // l'ouverture de la page.
        body: Semantics(
          scopesRoute: true,
          namesRoute: true,
          explicitChildNodes: true,
          label: 'Accessibilité',
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: {
                PointerDeviceKind.touch,
                PointerDeviceKind.mouse,
                PointerDeviceKind.trackpad,
              },
            ),
            child: RawScrollbar(
              controller: scrollController,
              thumbColor: couleurScrollbar,
              thumbVisibility: true,
              thickness: 7,
              radius: const Radius.circular(10),
              child: SingleChildScrollView(
                controller: scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 100),
                      decoration: BoxDecoration(
                        color: couleurBande,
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
                              cheminLogo,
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
                                    color: couleurTexteSurBande,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // SECTION MODE D'AFFICHAGE
                          Semantics(
                            header: true,
                            child: Text(
                              "Mode d'affichage",
                              style: TextStyle(
                                color: texte,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),

                          ...ModeAffichage.values.map((mode) {
                            final selectionne =
                                accessibilite.mode.value == mode;

                            Color couleurFondLigne;
                            Color couleurBordureLigne;
                            double epaisseurBordure;
                            Color couleurTexteLigne;
                            Color couleurCoche;
                            FontWeight graisseTexte;
                            IconData iconeCoche;

                            if (selectionne) {
                              couleurFondLigne = fondSelection;
                              couleurBordureLigne = couleurAccent;
                              epaisseurBordure = 3;
                              couleurTexteLigne = texteSelection;
                              couleurCoche = texteSelection;
                              graisseTexte = FontWeight.bold;
                              iconeCoche = Icons.check_circle;
                            } else {
                              couleurFondLigne = fondCarte;
                              couleurBordureLigne = bordure;
                              epaisseurBordure = 1.2;
                              couleurTexteLigne = texte;
                              couleurCoche = texteSecondaire;
                              graisseTexte = FontWeight.w500;
                              iconeCoche = Icons.circle_outlined;
                            }

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Semantics(
                                container: true,
                                inMutuallyExclusiveGroup: true,
                                checked: selectionne,
                                label: _libelleMode(mode),
                                onTap: () => accessibilite.changerMode(mode),
                                excludeSemantics: true,
                                child: Material(
                                  color: couleurFondLigne,
                                  borderRadius: BorderRadius.circular(10),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(10),
                                    onTap: () =>
                                        accessibilite.changerMode(mode),
                                    child: Container(
                                      // Zone tactile d'au moins 48 px de haut.
                                      constraints:
                                          const BoxConstraints(minHeight: 52),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: couleurBordureLigne,
                                          width: epaisseurBordure,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            _iconeMode(mode),
                                            size: 22,
                                            color: couleurTexteLigne,
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            child: Text(
                                              _libelleMode(mode),
                                              style: TextStyle(
                                                color: couleurTexteLigne,
                                                fontSize: 18,
                                                fontWeight: graisseTexte,
                                              ),
                                            ),
                                          ),
                                          Icon(
                                            iconeCoche,
                                            color: couleurCoche,
                                            size: 22,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),

                          const SizedBox(height: 24),

// taille texte
                          Semantics(
                            header: true,
                            child: Text(
                              'Taille du texte',
                              style: TextStyle(
                                color: texte,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: fondCarte,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: bordure,
                                width: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    IconButton.filled(
                                      tooltip: 'Réduire le texte',
                                      constraints: const BoxConstraints(
                                        minWidth: 48,
                                        minHeight: 48,
                                      ),
                                      onPressed: actionMoins,
                                      style: IconButton.styleFrom(
                                        backgroundColor: fondSelection,
                                        foregroundColor: texteSelection,
                                        disabledBackgroundColor:
                                            couleurBoutonNonSelected,
                                        disabledForegroundColor:
                                            couleurCadreBoutonNonSelected,
                                      ),
                                      icon: const Icon(Icons.remove),
                                    ),
                                    const SizedBox(width: 24),
                                    Semantics(
                                      liveRegion: true,
                                      label:
                                          'Taille du texte : $pourcentageZoom pour cent',
                                      excludeSemantics: true,
                                      child: Text(
                                        '$pourcentageZoom %',
                                        style: TextStyle(
                                          color: texte,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                    IconButton.filled(
                                      tooltip: 'Agrandir le texte',
                                      constraints: const BoxConstraints(
                                        minWidth: 48,
                                        minHeight: 48,
                                      ),
                                      onPressed: actionPlus,
                                      style: IconButton.styleFrom(
                                        backgroundColor: fondSelection,
                                        foregroundColor: texteSelection,
                                        disabledBackgroundColor:
                                            couleurBoutonNonSelected,
                                        disabledForegroundColor:
                                            couleurCadreBoutonNonSelected,
                                      ),
                                      icon: const Icon(Icons.add),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton.icon(
                                    onPressed: accessibilite.reinitialiserZoom,
                                    icon: const Icon(Icons.restart_alt),
                                    label: const Text('Réinitialiser le zoom'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: texte,
                                      side: BorderSide(
                                        color: bordure,
                                        width: 1,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
