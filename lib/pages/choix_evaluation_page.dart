import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:ades/controller/accessibilite_controller.dart';
import 'package:ades/controller/user_selection_controller.dart';
import 'package:ades/controller/answers_store_controller.dart';
import 'package:material_ui/material_ui.dart';

class ChoixEvaluationPage extends StatelessWidget {
  const ChoixEvaluationPage({super.key});

  bool _evaluationEnCours() {
    final profil = Get.find<UserSelectionController>();
    final reponses = Get.find<AnswersStoreController>();

    final aDesConditions = profil.selectedEvIds.isNotEmpty ||
        profil.selectedLieuIds.isNotEmpty ||
        profil.selectedHandicapIds.isNotEmpty;

    final aDesReponses = reponses.answersByCategorie.isNotEmpty;

    return aDesConditions || aDesReponses;
  }

  ButtonStyle _buttonStyle({
    required Color fond,
    required Color texte,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: fond,
      foregroundColor: texte,
      elevation: 0,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 14,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }

  ButtonStyle _disabledButtonStyle({
    required Color fond,
    required Color texte,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: fond,
      foregroundColor: texte,
      disabledBackgroundColor: fond,
      disabledForegroundColor: texte,
      elevation: 0,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 14,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(
          color: fond,
          width: 1,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final enCours = _evaluationEnCours();
    final accessibilite = Get.find<AccessibiliteController>();

    final ScrollController scrollController = ScrollController();

    // Obx : reconstruit juste ce qu'il faut quand le mode change.
    return Obx(() {
      late Color couleurFond;
      late Color couleurBande;
      late Color couleurTexteSurBande;
      late Color couleurTexte;
      late Color couleurBoutonFondActif;
      late Color couleurBoutonFondNonActif;
      late Color couleurBoutonTexteActif;
      late Color couleurBoutonTexteNonActif;
      late String cheminLogo;
      late Color couleurScrollbar;

      switch (accessibilite.mode.value) {
        case ModeAffichage.normal:
          couleurFond = const Color(0xFFFFFFFF);
          couleurBande = const Color(0xFF204AAE);
          couleurTexteSurBande = const Color(0xFFFFFFFF);
          couleurTexte = const Color(0xFF204AAE);
          couleurBoutonFondActif = const Color(0xFF204AAE);
          couleurBoutonFondNonActif = const Color(0xFF204AAE);
          couleurBoutonTexteActif = const Color(0xFFFFFFFF);
          couleurBoutonTexteNonActif = const Color(0xFFC4C4C4);
          cheminLogo = 'assets/logo_blanc.png';
          couleurScrollbar = const Color(0xFF204AAE);
          break;

        case ModeAffichage.sombre:
          couleurFond = const Color(0xFF204AAE);
          couleurBande = const Color(0xFFFFFFFF);
          couleurTexteSurBande = const Color(0xFF204AAE);
          couleurTexte = Colors.white;
          couleurBoutonFondActif = const Color(0xFFFFFFFF);
          couleurBoutonFondNonActif = const Color(0xFFC4C4C4);
          couleurBoutonTexteActif = const Color(0xFF204AAE);
          couleurBoutonTexteNonActif = const Color(0xFF000000);
          cheminLogo = 'assets/logo.png';
          couleurScrollbar = Colors.white;
          break;

        case ModeAffichage.contrasteEleve:
          couleurFond = Colors.black;
          couleurBande = Colors.black;
          couleurTexteSurBande = Colors.white;
          couleurTexte = Colors.white;
          couleurBoutonFondActif = const Color(0xFFFFFFFF);
          couleurBoutonFondNonActif = const Color(0xFFC4C4C4);
          couleurBoutonTexteActif = Colors.black;
          couleurBoutonTexteNonActif = const Color(0xFF000000);
          cheminLogo = 'assets/logo_blanc.png';
          couleurScrollbar = Colors.white;
          break;
      }

      VoidCallback? actionReprendre;
      ButtonStyle styleReprendre;

      if (enCours) {
        actionReprendre = () {
          Navigator.pushNamed(context, '/theme');
        };
        styleReprendre = _buttonStyle(
          fond: couleurBoutonFondActif,
          texte: couleurBoutonTexteActif,
        );
      } else {
        actionReprendre = null;
        styleReprendre = _disabledButtonStyle(
          fond: couleurBoutonFondNonActif,
          texte: couleurBoutonTexteNonActif,
        );
      }

      return Semantics(
          scopesRoute: true,
          namesRoute: true,
          explicitChildNodes: true,
          label: "Choix de l'évaluation",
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
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: MediaQuery.of(context).size.height -
                            MediaQuery.of(context).padding.top,
                      ),
                      child: Column(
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

                          const SizedBox(height: 45),

                          // questions
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Semantics(
                                header: true,
                                child: Text(
                                  "Que souhaitez-vous faire ?",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: couleurTexte,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )),
                          ),

                          const SizedBox(height: 32),

                          // bouton reprendre
                          ElevatedButton(
                            onPressed: actionReprendre,
                            style: styleReprendre,
                            child: const Text(
                              "Reprendre l'évaluation en cours",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          if (!enCours) ...[
                            const SizedBox(height: 8),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 24),
                              child: Text(
                                "Aucune évaluation en cours pour le moment.",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: couleurTexte,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],

                          const SizedBox(height: 24),

                          // bouton nouveau projet
                          ElevatedButton(
                            onPressed: () {
                              Get.find<UserSelectionController>().reset();
                              Get.find<AnswersStoreController>().reset();

                              Navigator.pushNamed(context, '/perso1');
                            },
                            style: _buttonStyle(
                              fond: couleurBoutonFondActif,
                              texte: couleurBoutonTexteActif,
                            ),
                            child: const Text(
                              "Évaluation d'un nouveau projet",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ));
    });
  }
}
