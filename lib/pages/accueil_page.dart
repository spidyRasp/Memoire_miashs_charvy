import 'package:ades/controller/accessibilite_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final accessibilite = Get.find<AccessibiliteController>();

    final ScrollController scrollController = ScrollController();

    return Obx(() {
      late Color couleurFond;
      late Color couleurTitre;
      late Color couleurSousTitre;
      late Color couleurBoutonFond;
      late Color couleurBoutonTexte;
      late Color couleurScrollbar;

      late List<Color> couleursCards;
      late Color couleurGrandCadreFond;
      late Color couleurGrandCadreBordure;

      switch (accessibilite.mode.value) {
        case ModeAffichage.normal:
          couleurFond = const Color(0xFFFFFFFF);
          couleurTitre = const Color(0xFF204AAE);
          couleurSousTitre = const Color(0xFF000000);
          couleurBoutonFond = const Color(0xFF204AAE);
          couleurBoutonTexte = const Color(0xFFFFFFFF);
          couleurScrollbar = const Color(0xFF204AAE);

          couleursCards = [
            const Color(0xFF1B3B90),
            const Color(0xFF1B5E20),
            const Color(0xFFE65100),
            const Color(0xFF4A148C),
          ];
          couleurGrandCadreFond = const Color(0xFFFFFFFF);
          couleurGrandCadreBordure = const Color(0xFF204AAE);
          break;

        case ModeAffichage.sombre:
          couleurFond = const Color(0xFF204AAE);
          couleurTitre = const Color(0xFFFFFFFF);
          couleurSousTitre = const Color(0xFFFFFFFF);
          couleurBoutonFond = Colors.white;
          couleurBoutonTexte = const Color(0xFF204AAE);
          couleurScrollbar = Colors.white;

          couleursCards = [
            const Color(0xFF1B3B90),
            const Color(0xFF1B5E20),
            const Color(0xFFE65100),
            const Color(0xFF4A148C),
          ];
          couleurGrandCadreFond = const Color(0xFFFFFFFF);
          couleurGrandCadreBordure = Colors.white;
          break;

        case ModeAffichage.contrasteEleve:
          couleurFond = Colors.black;
          couleurTitre = const Color(0xFFFFFFFF);
          couleurSousTitre = const Color(0xFFFFFFFF);
          couleurBoutonFond = Colors.white;
          couleurBoutonTexte = Colors.black;
          couleurScrollbar = Colors.white;

          couleursCards = [
            const Color(0xFFFFFFFF),
            const Color(0xFFFFFFFF),
            const Color(0xFFFFFFFF),
            const Color(0xFFFFFFFF),
          ];
          couleurGrandCadreFond = Colors.black;
          couleurGrandCadreBordure = Colors.white;
          break;
      }

      final double totalWidth = screenWidth * 0.80;
      final double spacing = 12.0;

      return Semantics(
          scopesRoute: true,
          namesRoute: true,
          explicitChildNodes: true,
          label: "Accueil",
          child: Scaffold(
            backgroundColor: couleurFond,
            body: SafeArea(
              child: Center(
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
                    thickness: 8,
                    radius: const Radius.circular(10),
                    child: SingleChildScrollView(
                      controller: scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 30,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // titre
                            Semantics(
                                header: true,
                                child: Text(
                                  "Bienvenue sur Handi'App",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: couleurTitre,
                                    fontSize: screenWidth * 0.10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )),

                            const SizedBox(height: 16),

                            // description
                            Text(
                              "Choisissez votre thématique, et recevez des conseils "
                              "pour rendre votre événement culturel accessible !",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: couleurSousTitre,
                                fontSize: screenWidth * 0.045,
                                fontWeight: FontWeight.normal,
                                height: 1.3,
                              ),
                            ),

                            const SizedBox(height: 30),

                            // picto rectangle
                            Container(
                              width: totalWidth,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: couleurGrandCadreFond,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: couleurGrandCadreBordure,
                                  width: 2,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: (totalWidth - 32 - spacing) / 2,
                                        height: (totalWidth - 32 - spacing) / 2,
                                        child: _buildLogoCard(
                                            couleursCards[0],
                                            'assets/picto_mental.png',
                                            'Handicap mental'),
                                      ),
                                      SizedBox(
                                        width: (totalWidth - 32 - spacing) / 2,
                                        height: (totalWidth - 32 - spacing) / 2,
                                        child: _buildLogoCard(
                                            couleursCards[1],
                                            'assets/picto_visuel.png',
                                            'Handicap visuel'),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: (totalWidth - 32 - spacing) / 2,
                                        height: (totalWidth - 32 - spacing) / 2,
                                        child: _buildLogoCard(
                                            couleursCards[2],
                                            'assets/picto_auditif.png',
                                            'Handicap auditif'),
                                      ),
                                      SizedBox(
                                        width: (totalWidth - 32 - spacing) / 2,
                                        height: (totalWidth - 32 - spacing) / 2,
                                        child: _buildLogoCard(
                                            couleursCards[3],
                                            'assets/picto_moteur.png',
                                            'Handicap moteur'),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 25),

                            // bouton commencer
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pushNamed(
                                    context, '/choix-evaluation');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: couleurBoutonFond,
                                foregroundColor: couleurBoutonTexte,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 50,
                                  vertical: 20,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                "Commencer",
                                style: TextStyle(
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ));
    });
  }

  Widget _buildLogoCard(Color baseColor, String assetPath, String libelle) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            baseColor,
            baseColor.withValues(alpha: 0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Center(
        child: Image.asset(
          assetPath,
          fit: BoxFit.contain,
          semanticLabel: libelle,
        ),
      ),
    );
  }
}
