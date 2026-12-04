import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:ades/controller/accessibilite_controller.dart';
import 'package:material_ui/material_ui.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final accessibilite = Get.find<AccessibiliteController>();

    final ScrollController scrollController = ScrollController();

    // Obx : reconstruit juste ce qu'il faut quand le mode change.
    return Obx(() {
      late Color couleurFond;
      late Color couleurBande;
      late Color couleurTexteSurBande;
      late Color couleurTitre;
      late Color couleurBoutonFond;
      late Color couleurBoutonTexte;
      late String cheminLogo;
      late Color couleurScrollbar;

      switch (accessibilite.mode.value) {
        case ModeAffichage.normal:
          couleurFond = const Color(0xFFFFFFFF);
          couleurBande = const Color(0xFF204AAE);
          couleurTexteSurBande = const Color(0xFFFFFFFF);
          couleurTitre = const Color(0xFF204AAE);
          couleurBoutonFond = const Color(0xFF204AAE);
          couleurBoutonTexte = const Color(0xFFFFFFFF);
          cheminLogo = 'assets/logo_blanc.png';
          couleurScrollbar = const Color(0xFF204AAE);
          break;

        case ModeAffichage.sombre:
          couleurFond = const Color(0xFF204AAE);
          couleurBande = const Color(0xFFFFFFFF);
          couleurTexteSurBande = const Color(0xFF204AAE);
          couleurTitre = Colors.white;
          couleurBoutonFond = Colors.white;
          couleurBoutonTexte = const Color(0xFF204AAE);
          cheminLogo = 'assets/logo.png';
          couleurScrollbar = Colors.white;
          break;

        case ModeAffichage.contrasteEleve:
          couleurFond = Colors.black;
          couleurBande = Colors.black;
          couleurTexteSurBande = Colors.white;
          couleurTitre = Colors.white;
          couleurBoutonFond = Colors.white;
          couleurBoutonTexte = Colors.black;
          cheminLogo = 'assets/logo_blanc.png';
          couleurScrollbar = Colors.white;
          break;
      }

      return Semantics(
          scopesRoute: true,
          namesRoute: true,
          explicitChildNodes: true,
          label: "Menu",
          child: Scaffold(
            backgroundColor: couleurFond,
            body: SafeArea(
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
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // bande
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
                                        ))),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // titre
                        Semantics(
                            header: true,
                            child: Text(
                              "MENU",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: couleurTitre,
                                fontSize: screenWidth * 0.10,
                                fontWeight: FontWeight.normal,
                                height: 1.3,
                              ),
                            )),

                        const SizedBox(height: 30),

                        // accueil
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/accueil');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: couleurBoutonFond,
                            foregroundColor: couleurBoutonTexte,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 14,
                            ),
                          ),
                          child: const Text("Accueil"),
                        ),

                        const SizedBox(height: 15),

                        // thèmes
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/theme');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: couleurBoutonFond,
                            foregroundColor: couleurBoutonTexte,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 14,
                            ),
                          ),
                          child: const Text("Choisir une thématique"),
                        ),

                        const SizedBox(height: 15),

                        // recommandations
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/resultats');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: couleurBoutonFond,
                            foregroundColor: couleurBoutonTexte,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 14,
                            ),
                          ),
                          child: const Text("Recommandations"),
                        ),

                        const SizedBox(height: 15),

                        // ressources
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/ressources');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: couleurBoutonFond,
                            foregroundColor: couleurBoutonTexte,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 14,
                            ),
                          ),
                          child: const Text("Ressources"),
                        ),

                        const SizedBox(height: 30), // Petit espace de fin
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ));
    });
  }
}
