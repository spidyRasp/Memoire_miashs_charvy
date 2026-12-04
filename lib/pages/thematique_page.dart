import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:ades/controller/accessibilite_controller.dart';
import 'package:ades/controller/theme_controllers.dart';
import 'package:ades/controller/answers_store_controller.dart';
import 'package:ades/controller/user_selection_controller.dart';
import 'package:ades/controller/question_filter.dart';
import 'package:ades/data/question_items_data.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ades/model/answer.dart';

class ThematiquePage extends StatefulWidget {
  const ThematiquePage({super.key});

  @override
  State<ThematiquePage> createState() => _ThematiquePageState();
}

class _ThematiquePageState extends State<ThematiquePage> {
  final CategoriesController controller = Get.put(CategoriesController());

  final AccessibiliteController accessibilite =
      Get.find<AccessibiliteController>();

  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Calcul de la progression réelle d'un thème
  double _progression(
    AnswersStoreController store,
    int categorieId,
  ) {
    final profil = Get.find<UserSelectionController>();

    final questions = filterQuestionsForUserByCategorie(
      questionItems,
      profil,
      categorieId,
    );

    if (questions.isEmpty) return 0;

    List<Answer> answers;
    if (store.answersByCategorie[categorieId] != null) {
      answers = store.answersByCategorie[categorieId]!;
    } else {
      answers = [];
    }

    final answeredIds = <int>{};

    var savedQuestions;
    if (store.questionsByCategorie[categorieId] != null) {
      savedQuestions = store.questionsByCategorie[categorieId]!;
    } else {
      savedQuestions = [];
    }

    for (var i = 0; i < answers.length && i < savedQuestions.length; i++) {
      List<int> selected;
      if (answers[i].selectedOptions != null) {
        selected = answers[i].selectedOptions!;
      } else {
        selected = [];
      }

      if (selected.isNotEmpty) {
        answeredIds.add(savedQuestions[i].id);
      }
    }

    final answeredCount =
        questions.where((question) => answeredIds.contains(question.id)).length;

    return (answeredCount / questions.length).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final AnswersStoreController store = Get.find<AnswersStoreController>();

    // Obx : reconstruit juste ce qu'il faut quand le mode change.
    return Obx(() {
      // couleur de la page
      late Color couleurFond; //                 fond de la page
      late Color couleurBande; //                bande du haut
      late Color couleurTexteSurBande; //        "Handi'App" dans la bande
      late String cheminLogo; //                 logo dans la bande
      late Color couleurNumeroFond; //           rond du numéro (1, 2, 3)
      late Color couleurNumeroTexte; //          chiffre dans le rond
      late Color couleurTheme1Fond; //           rectangle du thème 1
      late Color couleurTheme2Fond; //           rectangle du thème 2
      late Color couleurTheme3Fond; //           rectangle du thème 3
      late Color
          couleurThemeTexte; //           nom du thème (dans le rectangle)
      late Color
          couleurProgressBordure; //      contour de la barre de progression
      late Color couleurProgressFond; //         fond de la barre de progression
      late Color couleurProgressRemplissage; //  partie remplie de la barre
      late Color couleurBoutonFond; //           bouton "Voir les réponses"
      late Color couleurBoutonTexte; //          texte/icône de ce bouton
      late Color couleurTexteVide; //            message "Aucune catégorie"
      late Color couleurSpinner; //              roue de chargement
      late Color couleurScrollbar; //            barre de défilement

      switch (accessibilite.mode.value) {
        case ModeAffichage.normal:
          couleurFond = const Color(0xFFFFFFFF);
          couleurBande = const Color(0xFF204AAE);
          couleurTexteSurBande = const Color(0xFFFFFFFF);
          cheminLogo = 'assets/logo_blanc.png';
          couleurNumeroFond = const Color(0xFF204AAE);
          couleurNumeroTexte = const Color(0xFFFFFFFF);
          couleurTheme1Fond = const Color(0xFF7DCDC3);
          couleurTheme2Fond = const Color(0xFFFFB4AF);
          couleurTheme3Fond = const Color(0xFFFFA26E);
          couleurThemeTexte = const Color(0xFF000000);
          couleurProgressBordure = const Color(0xFF204AAE);
          couleurProgressFond = const Color(0xFFFFFFFF);
          couleurProgressRemplissage = const Color(0xFF204AAE);
          couleurBoutonFond = const Color(0xFF204AAE);
          couleurBoutonTexte = const Color(0xFFFFFFFF);
          couleurTexteVide = const Color(0xFF000000);
          couleurSpinner = const Color(0xFF204AAE);
          couleurScrollbar = const Color(0xFF204AAE);
          break;

        case ModeAffichage.sombre:
          couleurFond = const Color(0xFF204AAE);
          couleurBande = const Color(0xFFFFFFFF);
          couleurTexteSurBande = const Color(0xFF204AAE);
          cheminLogo = 'assets/logo.png';
          couleurNumeroFond = const Color(0xFFFFFFFF);
          couleurNumeroTexte = const Color(0xFF204AAE);
          couleurTheme1Fond = const Color(0xFF7DCDC3);
          couleurTheme2Fond = const Color(0xFFFFB4AF);
          couleurTheme3Fond = const Color(0xFFFFA26E);
          couleurThemeTexte = const Color(0xFF000000);
          couleurProgressBordure = const Color(0xFFFFFFFF);
          couleurProgressFond = const Color(0xFF204AAE);
          couleurProgressRemplissage = const Color(0xFFFFFFFF);
          couleurBoutonFond = const Color(0xFFFFFFFF);
          couleurBoutonTexte = const Color(0xFF204AAE);
          couleurTexteVide = const Color(0xFFFFFFFF);
          couleurSpinner = const Color(0xFFFFFFFF);
          couleurScrollbar = const Color(0xFFFFFFFF);
          break;

        case ModeAffichage.contrasteEleve:
          couleurFond = const Color(0xFF000000);
          couleurBande = const Color(0xFF000000);
          couleurTexteSurBande = const Color(0xFFFFFFFF);
          cheminLogo = 'assets/logo_blanc.png';
          couleurNumeroFond = const Color(0xFFFFFFFF);
          couleurNumeroTexte = const Color(0xFF000000);
          couleurTheme1Fond = const Color(0xFFFFFFFF);
          couleurTheme2Fond = const Color(0xFFFFFFFF);
          couleurTheme3Fond = const Color(0xFFFFFFFF);
          couleurThemeTexte = const Color(0xFF000000);
          couleurProgressBordure = const Color(0xFFFFFFFF);
          couleurProgressFond = const Color(0xFF000000);
          couleurProgressRemplissage = const Color(0xFFFFFFFF);
          couleurBoutonFond = const Color(0xFFFFFFFF);
          couleurBoutonTexte = const Color(0xFF000000);
          couleurTexteVide = const Color(0xFFFFFFFF);
          couleurSpinner = const Color(0xFFFFFFFF);
          couleurScrollbar = const Color(0xFFFFFFFF);
          break;
      }

      // Couleur du rectangle selon la position du thème
      Color couleurThemeFond(int index) {
        switch (index) {
          case 0:
            return couleurTheme1Fond;
          case 1:
            return couleurTheme2Fond;
          case 2:
            return couleurTheme3Fond;
          default:
            return couleurTheme1Fond;
        }
      }

      return Semantics(
          scopesRoute: true,
          namesRoute: true,
          explicitChildNodes: true,
          label: "Choix de la thématique",
          child: Scaffold(
            backgroundColor: couleurFond,
            body: SafeArea(
              child: GetBuilder<CategoriesController>(
                builder: (_) {
                  if (controller.isLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        semanticsLabel: 'Chargement en cours',
                        color: couleurSpinner,
                      ),
                    );
                  }

                  if (controller.categories.isEmpty) {
                    return Center(
                      child: Text(
                        'Aucune catégorie',
                        style: TextStyle(
                          fontSize: 18,
                          color: couleurTexteVide,
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: [
                      // -------------------------------------------------------
                      // BANDEAU AVEC LOGO
                      // -------------------------------------------------------
                      Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(minHeight: 100),
                        decoration: BoxDecoration(
                          color: couleurBande,
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(50),
                            bottomRight: Radius.circular(50),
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

// liste défilante
                      Expanded(
                        child: ScrollConfiguration(
                          behavior: ScrollConfiguration.of(context).copyWith(
                            dragDevices: {
                              PointerDeviceKind.touch,
                              PointerDeviceKind.mouse,
                              PointerDeviceKind.trackpad,
                            },
                          ),
                          child: RawScrollbar(
                            controller: _scrollController,
                            thumbColor: couleurScrollbar,
                            thumbVisibility: true,
                            thickness: 8,
                            radius: const Radius.circular(10),
                            child: GetBuilder<AnswersStoreController>(
                              builder: (_) {
                                return ListView.builder(
                                  controller: _scrollController,
                                  padding: const EdgeInsets.fromLTRB(
                                    24,
                                    30,
                                    24,
                                    30,
                                  ),
                                  itemCount: controller.categories.length + 1,
                                  itemBuilder: (context, index) {
                                    // bouton voir les réponses
                                    if (index == controller.categories.length) {
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          top: 4,
                                          bottom: 10,
                                        ),
                                        child: Center(
                                          child: ElevatedButton.icon(
                                            onPressed: () {
                                              Navigator.pushNamed(
                                                context,
                                                '/resultats',
                                              );
                                            },
                                            icon: const Icon(
                                              Icons.fact_check_outlined,
                                              size: 20,
                                            ),
                                            label: const Text(
                                              'Voir les réponses',
                                            ),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  couleurBoutonFond,
                                              foregroundColor:
                                                  couleurBoutonTexte,
                                              elevation: 0,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 22,
                                                vertical: 14,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              textStyle: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }

                                    final cat = controller.categories[index];

                                    final bool isRight = index.isEven;

                                    Alignment alignementTheme;
                                    CrossAxisAlignment alignementColonne;
                                    MainAxisAlignment alignementLigne;

                                    if (isRight) {
                                      alignementTheme = Alignment.centerRight;
                                      alignementColonne =
                                          CrossAxisAlignment.end;
                                      alignementLigne = MainAxisAlignment.end;
                                    } else {
                                      alignementTheme = Alignment.centerLeft;
                                      alignementColonne =
                                          CrossAxisAlignment.start;
                                      alignementLigne = MainAxisAlignment.start;
                                    }

                                    final double progress = _progression(
                                      store,
                                      cat.id,
                                    );

                                    return Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 32,
                                      ),
                                      child: Align(
                                        alignment: alignementTheme,
                                        child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.84,
                                          child: Semantics(
                                              container: true,
                                              button: true,
                                              label:
                                                  'Thème ${index + 1} : ${cat.nom}',
                                              value:
                                                  '${(progress * 100).round()} pour cent des questions répondues',
                                              onTap: () => Navigator.pushNamed(
                                                  context, '/questions',
                                                  arguments: cat),
                                              excludeSemantics: true,
                                              child: GestureDetector(
                                                onTap: () {
                                                  //print(
                                                  //"catégorie tapée: "
                                                  //"id=${cat.id} "
                                                  //"nom=${cat.nom}",
                                                  //);

                                                  Navigator.pushNamed(
                                                    context,
                                                    '/questions',
                                                    arguments: cat,
                                                  );
                                                },
                                                child: Column(
                                                  crossAxisAlignment:
                                                      alignementColonne,
                                                  children: [
                                                    // numéro + nom du thème
                                                    Row(
                                                      mainAxisAlignment:
                                                          alignementLigne,
                                                      children: [
                                                        // Numéro
                                                        Container(
                                                          width: 48,
                                                          height: 48,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration:
                                                              BoxDecoration(
                                                            color:
                                                                couleurNumeroFond,
                                                            shape:
                                                                BoxShape.circle,
                                                          ),
                                                          child: Text(
                                                            '${index + 1}',
                                                            style: TextStyle(
                                                              color:
                                                                  couleurNumeroTexte,
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),

                                                        const SizedBox(
                                                            width: 12),

                                                        Flexible(
                                                          child: Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                              horizontal: 18,
                                                              vertical: 14,
                                                            ),
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  couleurThemeFond(
                                                                index,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                10,
                                                              ),
                                                            ),
                                                            child: Text(
                                                              cat.nom,
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: TextStyle(
                                                                color:
                                                                    couleurThemeTexte,
                                                                fontSize: 19,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),

                                                    const SizedBox(height: 10),

// barre progression
                                                    SizedBox(
                                                      width: 230,
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(2),
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              couleurProgressFond,
                                                          border: Border.all(
                                                            color:
                                                                couleurProgressBordure,
                                                            width: 2,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(6),
                                                          child:
                                                              LinearProgressIndicator(
                                                            value: progress,
                                                            minHeight: 8,
                                                            backgroundColor:
                                                                couleurProgressFond,
                                                            color:
                                                                couleurProgressRemplissage,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ));
    });
  }
}
