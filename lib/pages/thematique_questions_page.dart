import 'package:ades/controller/accessibilite_controller.dart';
import 'package:ades/controller/questions_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:ades/model/categorie.dart';
import 'package:material_ui/material_ui.dart';

class ThematiqueQuestionsPage extends StatefulWidget {
  const ThematiqueQuestionsPage({super.key});

  @override
  State<ThematiqueQuestionsPage> createState() =>
      _ThematiqueQuestionsPageState();
}

class _ThematiqueQuestionsPageState extends State<ThematiqueQuestionsPage> {
  final QuestionController _controller = Get.put(QuestionController());

  // Déclarer le contrôleur de scroll pour la liste des questions/réponses
  final ScrollController scrollController = ScrollController();

  // Les couleurs dépendent du mode (normal/sombre/contraste) : elles
  // n'existent que dans le Obx de build(), donc cette méthode ne peut
  // pas les "voir" toute seule -> on les reçoit en paramètres.
  BoxDecoration _answerDecoration({
    required bool selected,
    required Color fondSelected,
    required Color fondNonSelected,
    required Color bordSelected,
    required Color bordNonSelected,
  }) {
    // Les couleurs dépendent de l'état de la réponse (cochée ou non).
    Color fond;
    Color bordure;
    double epaisseurBordure;

    if (selected) {
      fond = fondSelected;
      bordure = bordSelected;
      // Réponse cochée : bordure plus épaisse, pour la repérer
      // autrement que par la couleur.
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
    final categorie = ModalRoute.of(context)!.settings.arguments as Categorie;
    final accessibilite = Get.find<AccessibiliteController>();

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, result) async {
        if (didPop) {
          Get.delete<QuestionController>();
        }
      },
      // Obx : reconstruit juste ce qu'il faut quand le mode change.
      child: Obx(() {
        late Color couleurFond;
        late Color couleurBande;
        late Color couleurTexteSurBande;
        late Color couleurTexteVide;
        late Color couleurQuestion;
        late Color couleurProgress;
        late Color couleurProgressFond;
        late Color couleurCompteur;
        late Color couleurBoutonFond;
        late Color couleurBoutonTexte;
        late Color couleurBoutonDesactiveFond;
        late Color couleurBoutonDesactiveTexte;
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

        switch (accessibilite.mode.value) {
          case ModeAffichage.normal:
            couleurFond = const Color(0xFFFFFFFF);
            couleurBande = const Color(0xFF204AAE);
            couleurTexteSurBande = const Color(0xFFFFFFFF);
            couleurTexteVide = Colors.black87;
            couleurQuestion = const Color(0xFF204AAE);
            couleurProgress = const Color(0xFF204AAE);
            couleurProgressFond = const Color(0xFFE0E0E0);
            couleurCompteur = const Color(0xFF204AAE);
            couleurBoutonFond = const Color(0xFF204AAE);
            couleurBoutonTexte = const Color(0xFFFFFFFF);
            couleurBoutonDesactiveFond = const Color(0xFFCAC4C4);
            couleurBoutonDesactiveTexte = const Color(0xFF000000);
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
            break;

          case ModeAffichage.sombre:
            couleurFond = const Color(0xFF204AAE);
            couleurBande = const Color(0xFFFFFFFF);
            couleurTexteSurBande = const Color(0xFF204AAE);
            couleurTexteVide = Colors.white;
            couleurQuestion = Colors.white;
            couleurProgress = Colors.white;
            couleurProgressFond = const Color(0xFF5B7BC8);
            couleurCompteur = Colors.white;
            couleurBoutonFond = Colors.white;
            couleurBoutonTexte = const Color(0xFF204AAE);
            couleurBoutonDesactiveFond = const Color(0xFFCAC4C4);
            couleurBoutonDesactiveTexte = const Color(0xFF000000);
            couleurlettreSelected = const Color(0xFFFFFFFF);
            couleurlettreNonSelected = const Color(0xFFFFFFFF);
            couleurlettreBordSelected = const Color(0xFF38613F);
            couleurlettreBordNonSelected = const Color(0xFF204AAE);
            couleurTexteSelected = const Color(0xFF38613F);
            couleurTexteNonSelected = const Color(0xFF204AAE);
            couleurCadreIntSelected = const Color(0xFFFFFFFF);
            couleurCadreIntNonSelected = const Color(0xFFFFFFFF);
            couleurCadreSelected = const Color(0xFFFFFFFF);
            couleurCadreNonSelected = const Color(0xFF204AAE);
            couleurcheck = const Color(0xFF38613F);
            couleurBordCheckSelected = const Color(0xFF38613F);
            couleurBordCheckNonSelected = const Color(0xFF204AAE);
            couleurIntCheck = const Color(0xFFFFFFFF);
            couleurScrollbar = Colors.white;
            break;

          case ModeAffichage.contrasteEleve:
            couleurFond = Colors.black;
            couleurBande = Colors.black;
            couleurTexteSurBande = Colors.white;
            couleurTexteVide = Colors.white;
            couleurQuestion = Colors.white;
            couleurProgress = Colors.white;
            couleurProgressFond = const Color(0xFF404040);
            couleurCompteur = Colors.white;
            couleurBoutonFond = Colors.white;
            couleurBoutonTexte = Colors.black;
            couleurBoutonDesactiveFond = const Color(0xFFCAC4C4);
            couleurBoutonDesactiveTexte = const Color(0xFF000000);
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
            break;
        }

        return Semantics(
          scopesRoute: true,
          namesRoute: true,
          explicitChildNodes: true,
          label: categorie.nom,
          child: Scaffold(
            backgroundColor: couleurFond,
            body: Column(
              children: [
                // ---------------------------------------------------------
                // EN-TÊTE DE LA THÉMATIQUE
                // ---------------------------------------------------------
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(minHeight: 100),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: couleurBande,
                    borderRadius: const BorderRadius.only(
                      bottomRight: Radius.circular(50),
                      bottomLeft: Radius.circular(50),
                    ),
                  ),
                  child: Center(
                    child: Semantics(
                      header: true,
                      child: Text(
                        categorie.nom,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: couleurTexteSurBande,
                          fontSize: 26,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                ),

// contenu questions

                Expanded(
                  child: GetBuilder<QuestionController>(
                    builder: (_) {
                      if (_controller.questions.isEmpty) {
                        return Center(
                          child: Text(
                            'Aucune question',
                            style: TextStyle(
                              fontSize: 18,
                              color: couleurTexteVide,
                            ),
                          ),
                        );
                      }

                      final question =
                          _controller.questions[_controller.selectedQuestion];

                      final currentQuestion = _controller.selectedQuestion + 1;

                      final totalQuestions = _controller.questions.length;

                      final progress = currentQuestion / totalQuestions;

                      VoidCallback? actionPrecedent;
                      if (_controller.selectedQuestion > 0) {
                        // à partir de question 2
                        actionPrecedent = () {
                          _controller.presedent();
                        };
                      }

                      return Column(
                        children: [
// barre progression
                          Padding(
                            padding: const EdgeInsets.fromLTRB(
                              24,
                              16,
                              24,
                              0,
                            ),
                            child: Semantics(
                              container: true,
                              liveRegion: true,
                              label:
                                  'Question $currentQuestion sur $totalQuestions',
                              excludeSemantics: true,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: couleurProgress,
                                          width: 1.5,
                                        ),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: LinearProgressIndicator(
                                          value: progress,
                                          minHeight: 10,
                                          backgroundColor: couleurProgressFond,
                                          color: couleurProgress,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    "$currentQuestion / $totalQuestions",
                                    style: TextStyle(
                                      color: couleurCompteur,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),

// question + réponse

                          Expanded(
                            child: ScrollConfiguration(
                              behavior:
                                  ScrollConfiguration.of(context).copyWith(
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
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      // Question
                                      Semantics(
                                        header: true,
                                        child: Text(
                                          question.texte,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: couleurQuestion,
                                            fontSize: 22,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 30),

                                      // Réponses
                                      ...List.generate(
                                        question.propositions.length,
                                        (index) {
                                          final proposition =
                                              question.propositions[index];

                                          final selected = _controller.answers[
                                                  _controller.selectedQuestion]
                                              .isOptionSelected(index);

                                          final letter =
                                              String.fromCharCode(65 + index);

                                          String? indicationNeutre;
                                          if (proposition.catRep == 'Neutre') {
                                            indicationNeutre =
                                                'Réponse neutre : elle décoche les autres réponses';
                                          }

                                          Color couleurBordCase;
                                          Color couleurFondPastille;
                                          Color couleurLettrePastille;
                                          Color couleurTexteReponse;

                                          if (selected) {
                                            couleurBordCase =
                                                couleurBordCheckSelected;
                                            couleurFondPastille =
                                                couleurlettreBordSelected;
                                            couleurLettrePastille =
                                                couleurlettreSelected;
                                            couleurTexteReponse =
                                                couleurTexteSelected;
                                          } else {
                                            couleurBordCase =
                                                couleurBordCheckNonSelected;
                                            couleurFondPastille =
                                                couleurlettreBordNonSelected;
                                            couleurLettrePastille =
                                                couleurlettreNonSelected;
                                            couleurTexteReponse =
                                                couleurTexteNonSelected;
                                          }

                                          return Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 12,
                                            ),
                                            decoration: _answerDecoration(
                                              selected: selected,
                                              fondSelected:
                                                  couleurCadreIntSelected,
                                              fondNonSelected:
                                                  couleurCadreIntNonSelected,
                                              bordSelected:
                                                  couleurCadreSelected,
                                              bordNonSelected:
                                                  couleurCadreNonSelected,
                                            ),
                                            child: Semantics(
                                                hint: indicationNeutre,
                                                child: CheckboxListTile(
                                                  value: selected,
                                                  side: BorderSide(
                                                    color: couleurBordCase,
                                                    width: 1,
                                                  ),
                                                  onChanged: (value) {
                                                    if (value != null) {
                                                      _controller.toggleCheck(
                                                        value,
                                                        index,
                                                      );
                                                    }
                                                  },

// badge A / B / C / D...
                                                  secondary: Semantics(
                                                      label: 'Réponse $letter',
                                                      excludeSemantics: true,
                                                      child: Container(
                                                        width: 34,
                                                        height: 34,
                                                        alignment:
                                                            Alignment.center,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              couleurFondPastille,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(50),
                                                        ),
                                                        child: Text(
                                                          letter,
                                                          style: TextStyle(
                                                            color:
                                                                couleurLettrePastille,
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      )),

                                                  // Texte de la réponse
                                                  title: Text(
                                                    proposition.texte,
                                                    style: TextStyle(
                                                      color:
                                                          couleurTexteReponse,
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),

                                                  // Checkbox
                                                  activeColor: couleurIntCheck,
                                                  checkColor: couleurcheck,
                                                  controlAffinity:
                                                      ListTileControlAffinity
                                                          .trailing,

                                                  contentPadding:
                                                      const EdgeInsets
                                                          .symmetric(
                                                    horizontal: 14,
                                                    vertical: 6,
                                                  ),
                                                )),
                                          );
                                        },
                                      ),

                                      const SizedBox(height: 10),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),

// bouton bas de page
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.fromLTRB(
                              24,
                              12,
                              24,
                              20,
                            ),
                            color: couleurFond,
                            child: Column(
                              children: [
                                ElevatedButton(
                                  // bouton précédent
                                  onPressed: actionPrecedent,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: couleurBoutonFond,
                                    foregroundColor: couleurBoutonTexte,
                                    disabledBackgroundColor:
                                        couleurBoutonDesactiveFond,
                                    disabledForegroundColor:
                                        couleurBoutonDesactiveTexte,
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
                                  // bouton valider
                                  onPressed: () {
                                    _controller.progress();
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
                                        "Valider",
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
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
