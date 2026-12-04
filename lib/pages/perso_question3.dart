import 'package:ades/controller/accessibilite_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:ades/controller/perso_question3_controller.dart';
import 'package:material_ui/material_ui.dart';

class TypeHandiPage extends StatefulWidget {
  const TypeHandiPage({super.key});

  @override
  State<TypeHandiPage> createState() => _TypeHandiPageState();
}

class _TypeHandiPageState extends State<TypeHandiPage> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<TypeHandiController>().loadTypeHandi();
    });
  }

  BoxDecoration _answerDecoration({
    required bool selected,
    required Color fondSelected,
    required Color fondNonSelected,
    required Color bordSelected,
    required Color bordNonSelected,
  }) {
    Color fond;
    Color bordure;
    double epaisseurBordure;

    if (selected) {
      fond = fondSelected;
      bordure = bordSelected;
      epaisseurBordure = 3;
    } else {
      fond = fondNonSelected;
      bordure = bordNonSelected;
      epaisseurBordure = 1;
    }

    return BoxDecoration(
      color: fond,
      borderRadius: BorderRadius.circular(30),
      border: Border.all(
        color: bordure,
        width: epaisseurBordure,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<TypeHandiController>();
    final accessibilite = Get.find<AccessibiliteController>();

    // Obx : reconstruit juste ce qu'il faut quand le mode change.
    return Obx(() {
      late Color couleurFond;
      late Color couleurBande;
      late Color couleurTexteSurBande;
      late Color couleurTitre;
      late Color couleurSousTitre;
      late Color couleurBoutonFond;
      late Color couleurBoutonTexte;
      late Color couleurlettreSelected;
      late Color couleurlettreNonSelected;
      late Color couleurlettreBordSelected;
      late Color couleurlettreBordNonSelected;
      late Color couleurTexteSelected;
      late Color couleurTexteNonSelected;
      late Color couleurCadreIntSelected;
      late Color couleurCadreIntNonSelected;
      late Color couleurCadreSelected;
      late Color couleurCadreNonSelected;
      late Color couleurcheck;
      late Color couleurBordCheckSelected;
      late Color couleurBordCheckNonSelected;
      late Color couleurIntCheck;
      late Color couleurScrollbar;
      late String cheminLogo;

      switch (accessibilite.mode.value) {
        case ModeAffichage.normal:
          couleurFond = const Color(0xFFFFFFFF);
          couleurBande = const Color(0xFF204AAE);
          couleurTexteSurBande = const Color(0xFFFFFFFF);
          couleurTitre = const Color(0xFF204AAE);
          couleurSousTitre = const Color(0xFF000000);
          couleurBoutonFond = const Color(0xFF204AAE);
          couleurBoutonTexte = const Color(0xFFFFFFFF);
          couleurlettreSelected = const Color(0xFF38613F);
          couleurlettreNonSelected = const Color(0xFFFFFFFF);
          couleurlettreBordSelected = const Color(0xFFFFFFFF);
          couleurlettreBordNonSelected = const Color(0xFF204AAE);
          couleurTexteSelected = const Color(0xFFFFFFFF);
          couleurTexteNonSelected = const Color(0xFF204AAE);
          couleurCadreIntSelected = const Color(0xFF38613F);
          couleurCadreIntNonSelected = const Color(0xFFFFFFFF);
          couleurCadreSelected = const Color(0xFF38613F);
          couleurCadreNonSelected = const Color(0xFF204AAE);
          couleurcheck = const Color(0xFF38613F);
          couleurBordCheckSelected = const Color(0xFF38613F);
          couleurBordCheckNonSelected = const Color(0xFF204AAE);
          couleurIntCheck = const Color(0xFFFFFFFF);
          couleurScrollbar = const Color(0xFF204AAE);
          cheminLogo = 'assets/logo_blanc.png';
          break;

        case ModeAffichage.sombre:
          couleurFond = const Color(0xFF204AAE);
          couleurBande = const Color(0xFFFFFFFF);
          couleurTexteSurBande = const Color(0xFF204AAE);
          couleurTitre = Colors.white;
          couleurSousTitre = const Color(0xFFFFFFFF);
          couleurlettreSelected = const Color(0xFFFFFFFF);
          couleurlettreNonSelected = const Color(0xFFFFFFFF);
          couleurlettreBordSelected = const Color(0xFF38613F);
          couleurlettreBordNonSelected = const Color(0xFF204AAE);
          couleurTexteSelected = const Color(0xFF38613F);
          couleurTexteNonSelected = const Color(0xFFFFFFFF);
          couleurCadreIntSelected = const Color(0xFFFFFFFF);
          couleurCadreIntNonSelected = const Color(0xFFFFFFFF);
          couleurCadreSelected = const Color(0xFFFFFFFF);
          couleurCadreNonSelected = const Color(0xFF204AAE);
          couleurcheck = const Color(0xFF38613F);
          couleurBordCheckSelected = const Color(0xFF38613F);
          couleurBordCheckNonSelected = const Color(0xFF204AAE);
          couleurIntCheck = const Color(0xFFFFFFFF);
          couleurBoutonFond = Colors.white;
          couleurBoutonTexte = const Color(0xFF204AAE);
          couleurScrollbar = Colors.white;
          cheminLogo = 'assets/logo.png';
          break;

        case ModeAffichage.contrasteEleve:
          couleurFond = Colors.black;
          couleurBande = Colors.black;
          couleurTexteSurBande = Colors.white;
          couleurTitre = Colors.white;
          couleurSousTitre = const Color(0xFFFFFFFF);
          couleurBoutonFond = Colors.white;
          couleurBoutonTexte = Colors.black;
          couleurlettreSelected = const Color(0xFFDDD473);
          couleurlettreNonSelected = const Color(0xFFFFFFFF);
          couleurlettreBordSelected = const Color(0xFF000000);
          couleurlettreBordNonSelected = const Color(0xFF000000);
          couleurTexteSelected = const Color(0xFF000000);
          couleurTexteNonSelected = const Color(0xFF000000);
          couleurCadreIntSelected = const Color(0xFFDDD473);
          couleurCadreIntNonSelected = const Color(0xFFFFFFFF);
          couleurCadreSelected = const Color(0xFFDDD473);
          couleurCadreNonSelected = const Color(0xFFFFFFFF);
          couleurcheck = const Color(0xFF000000);
          couleurBordCheckSelected = const Color(0xFF000000);
          couleurBordCheckNonSelected = const Color(0xFF204AAE);
          couleurIntCheck = const Color(0xFFDDD473);
          couleurScrollbar = Colors.white;
          cheminLogo = 'assets/logo_blanc.png';
          break;
      }

      Widget contenu;
      if (controller.isLoading) {
        contenu = Center(
          child: CircularProgressIndicator(
            semanticsLabel: 'Chargement en cours',
            color: couleurTitre,
          ),
        );
      } else {
        contenu = ScrollConfiguration(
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
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // titre
                  Semantics(
                      header: true,
                      child: Text(
                        "Quel type de handicap ?",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: couleurTitre,
                          fontSize: 26,
                          fontWeight: FontWeight.normal,
                        ),
                      )),

                  const SizedBox(height: 12),

                  Text(
                    "Sélectionnez une ou plusieurs réponses.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: couleurSousTitre,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // liste
                  ...List.generate(
                    controller.types.length,
                    (index) {
                      final item = controller.types[index];
                      final selected = controller.selectedIds.contains(item.id);
                      final letter = String.fromCharCode(65 + index);

                      Color couleurBordCase;
                      Color couleurFondPastille;
                      Color couleurLettrePastille;
                      Color couleurTexteReponse;

                      if (selected) {
                        couleurBordCase = couleurBordCheckSelected;
                        couleurFondPastille = couleurlettreBordSelected;
                        couleurLettrePastille = couleurlettreSelected;
                        couleurTexteReponse = couleurTexteSelected;
                      } else {
                        couleurBordCase = couleurBordCheckNonSelected;
                        couleurFondPastille = couleurlettreBordNonSelected;
                        couleurLettrePastille = couleurlettreNonSelected;
                        couleurTexteReponse = couleurTexteNonSelected;
                      }

                      return Container(
                        margin: const EdgeInsets.only(
                          bottom: 12,
                        ),
                        decoration: _answerDecoration(
                          selected: selected,
                          fondSelected: couleurCadreIntSelected,
                          fondNonSelected: couleurCadreIntNonSelected,
                          bordSelected: couleurCadreSelected,
                          bordNonSelected: couleurCadreNonSelected,
                        ),
                        child: CheckboxListTile(
                          value: selected,
                          side: BorderSide(
                            color: couleurBordCase,
                            width: 1,
                          ),
                          onChanged: (value) {
                            bool valeurActive;
                            if (value != null) {
                              valeurActive = value;
                            } else {
                              valeurActive = false;
                            }
                            controller.toggle(
                              item.id,
                              valeurActive,
                            );
                          },
                          secondary: Semantics(
                              label: 'Réponse $letter',
                              excludeSemantics: true,
                              child: Container(
                                width: 34,
                                height: 34,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: couleurFondPastille,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: Text(
                                  letter,
                                  style: TextStyle(
                                    color: couleurLettrePastille,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )),
                          title: Text(
                            item.label,
                            style: TextStyle(
                              color: couleurTexteReponse,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          activeColor: couleurIntCheck,
                          checkColor: couleurcheck,
                          controlAffinity: ListTileControlAffinity.trailing,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                        ),
                      );
                    },
                  ),

                  // je ne sais pas
                  Container(
                    margin: const EdgeInsets.only(
                      bottom: 20,
                    ),
                    decoration: _answerDecoration(
                      selected: false,
                      fondSelected: couleurCadreIntSelected,
                      fondNonSelected: couleurCadreIntNonSelected,
                      bordSelected: couleurCadreSelected,
                      bordNonSelected: couleurCadreNonSelected,
                    ),
                    child: Semantics(
                        hint: "Sélectionne toutes les réponses",
                        child: CheckboxListTile(
                          value: false,
                          side: BorderSide(
                            color: couleurBordCheckNonSelected,
                            width: 1,
                          ),
                          onChanged: (_) {
                            controller.selectionnerToutes();
                          },
                          secondary: ExcludeSemantics(
                              child: Container(
                            width: 34,
                            height: 34,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: couleurlettreBordNonSelected,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Text(
                              String.fromCharCode(
                                65 + controller.types.length,
                              ),
                              style: TextStyle(
                                color: couleurlettreNonSelected,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )),
                          title: Text(
                            "Je ne sais pas",
                            style: TextStyle(
                              color: couleurTexteNonSelected,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          activeColor: couleurIntCheck,
                          checkColor: couleurcheck,
                          controlAffinity: ListTileControlAffinity.trailing,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                        )),
                  ),
                ],
              ),
            ),
          ),
        );
      }

      return Semantics(
          scopesRoute: true,
          namesRoute: true,
          explicitChildNodes: true,
          label: "Type de handicap",
          child: Scaffold(
            backgroundColor: couleurFond,
            body: Column(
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
                                ))),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: contenu,
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(
                    24,
                    12,
                    24,
                    20,
                  ),
                  decoration: BoxDecoration(
                    color: couleurFond,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/perso2',
                            (route) => route.settings.name == '/intro',
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: couleurBoutonFond,
                          foregroundColor: couleurBoutonTexte,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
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
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/theme',
                            (route) => route.settings.name == '/intro',
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: couleurBoutonFond,
                          foregroundColor: couleurBoutonTexte,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Terminer",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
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
          ));
    });
  }
}
