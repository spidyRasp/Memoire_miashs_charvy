import 'package:get/get.dart';
import 'package:ades/model/answer.dart';
import 'package:ades/model/question_item.dart';
import 'package:ades/model/preconisation_row.dart';
import 'package:ades/data/question_items_data.dart';
import 'package:ades/controller/user_selection_controller.dart';
import 'package:ades/controller/question_filter.dart';

// Mémorise les réponses de l'utilisateur pour chaque thème, après la fin des questions du thèmes

class AnswersStoreController extends GetxController {
  final Map<int, List<QuestionItem>> questionsByCategorie = {};

  final Map<int, List<Answer>> answersByCategorie = {};

  void saveAnswers(
    int categorieId,
    List<QuestionItem> questions,
    List<Answer> answers,
  ) {
    questionsByCategorie[categorieId] = List.of(questions);
    answersByCategorie[categorieId] = List.of(answers);
    update();
  }

  // obligation de faire au moins 1 choix
  bool isCompleted(int categorieId) {
    final answers = answersByCategorie[categorieId];
    if (answers == null || answers.isEmpty) return false;
    return answers.every(
      (a) => a.selectedOptions != null && a.selectedOptions!.isNotEmpty,
    );
  }

// les "bien"
  List<String> bienPour(int categorieId) => _repsPour(categorieId, 'Bien');

// les "pas bien"
  List<String> attentionPour(int categorieId) {
    var questions;
    if (questionsByCategorie[categorieId] != null) {
      questions = questionsByCategorie[categorieId]!;
    } else {
      questions = [];
    }

    var answers;
    if (answersByCategorie[categorieId] != null) {
      answers = answersByCategorie[categorieId]!;
    } else {
      answers = [];
    }
    final reps = <String>[];

    for (var i = 0; i < answers.length && i < questions.length; i++) {
      final question = questions[i];
      List<int> selected;
      if (answers[i].selectedOptions != null) {
        selected = answers[i].selectedOptions!;
      } else {
        selected = [];
      }
      if (selected.isEmpty) continue; // question pas encore répondue

      // "neutre"
      if (_aReponseNeutre(question, selected)) continue;

      for (var index = 0; index < question.propositions.length; index++) {
        final proposition = question.propositions[index];
        final estCochee = selected.contains(index);

        final estPointDAttention =
            (proposition.catRep == 'Pas bien' && estCochee) ||
                (proposition.catRep == 'Bien' && !estCochee);

        if (estPointDAttention) {
          reps.add(proposition.rep);
        }
      }
    }
    return reps;
  }

  bool _aReponseNeutre(QuestionItem question, List<int> selected) {
    for (final index in selected) {
      final existe = index >= 0 && index < question.propositions.length;
      if (existe && question.propositions[index].catRep == 'Neutre') {
        return true;
      }
    }
    return false;
  }

  List<String> _repsPour(int categorieId, String catRep) {
    var questions;
    if (questionsByCategorie[categorieId] != null) {
      questions = questionsByCategorie[categorieId]!;
    } else {
      questions = [];
    }

    var answers;
    if (answersByCategorie[categorieId] != null) {
      answers = answersByCategorie[categorieId]!;
    } else {
      answers = [];
    }
    final reps = <String>[];

    for (var i = 0; i < answers.length && i < questions.length; i++) {
      final question = questions[i];
      List<int> selected;
      if (answers[i].selectedOptions != null) {
        selected = answers[i].selectedOptions!;
      } else {
        selected = [];
      }

      if (_aReponseNeutre(question, selected)) continue;

      for (final optionIndex in selected) {
        if (optionIndex < 0 || optionIndex >= question.propositions.length) {
          continue;
        }
        final proposition = question.propositions[optionIndex];
        if (proposition.catRep == catRep) {
          reps.add(proposition.rep);
        }
      }
    }
    return reps;
  }

  List<String> preconisationsAmeliorer() {
    final preconisations = <String>[];

    for (final categorieId in questionsByCategorie.keys) {
      var questions;
      if (questionsByCategorie[categorieId] != null) {
        questions = questionsByCategorie[categorieId]!;
      } else {
        questions = [];
      }

      var answers;
      if (answersByCategorie[categorieId] != null) {
        answers = answersByCategorie[categorieId]!;
      } else {
        answers = [];
      }

      for (var i = 0; i < answers.length && i < questions.length; i++) {
        final question = questions[i];
        List<int> selected;
        if (answers[i].selectedOptions != null) {
          selected = answers[i].selectedOptions!;
        } else {
          selected = [];
        }
        final aRepondu = selected.isNotEmpty;

        if (aRepondu &&
            question.preconisation.isNotEmpty &&
            !preconisations.contains(question.preconisation)) {
          preconisations.add(question.preconisation);
        }
      }
    }
    return preconisations;
  }

  Map<int, List<PreconisationRow>> preconisationsParTheme() {
    final result = <int, List<PreconisationRow>>{};
    final profil = Get.find<UserSelectionController>();

    for (final categorieId in [1, 2, 3]) {
      final selectionsParQuestionId = <int, List<int>>{};
      var questionsEnregistrees;
      if (questionsByCategorie[categorieId] != null) {
        questionsEnregistrees = questionsByCategorie[categorieId]!;
      } else {
        questionsEnregistrees = [];
      }

      var reponsesEnregistrees;
      if (answersByCategorie[categorieId] != null) {
        reponsesEnregistrees = answersByCategorie[categorieId]!;
      } else {
        reponsesEnregistrees = [];
      }
      for (var i = 0;
          i < reponsesEnregistrees.length && i < questionsEnregistrees.length;
          i++) {
        List<int> selected;
        if (reponsesEnregistrees[i].selectedOptions != null) {
          selected = reponsesEnregistrees[i].selectedOptions!;
        } else {
          selected = [];
        }

        selectionsParQuestionId[questionsEnregistrees[i].id] = selected;
      }

      final toutesLesQuestions =
          filterQuestionsForUserByCategorie(questionItems, profil, categorieId);

      final rows = <PreconisationRow>[];
      for (final question in toutesLesQuestions) {
        if (question.preconisation.isEmpty) continue;

        List<int> selected;
        if (selectionsParQuestionId[question.id] != null) {
          selected = selectionsParQuestionId[question.id]!;
        } else {
          selected = [];
        }

        final indicesBien = <int>[];
        for (var idx = 0; idx < question.propositions.length; idx++) {
          if (question.propositions[idx].catRep == 'Bien') {
            indicesBien.add(idx);
          }
        }
        final bool realise = selected.isNotEmpty &&
            indicesBien.isNotEmpty &&
            indicesBien.every((idx) => selected.contains(idx));

        rows.add(PreconisationRow(
          preconisation: question.preconisation,
          realise: realise,
        ));
      }

      result[categorieId] = rows;
    }

    return result;
  }

  void reset() {
    questionsByCategorie.clear();
    answersByCategorie.clear();
  }
}
