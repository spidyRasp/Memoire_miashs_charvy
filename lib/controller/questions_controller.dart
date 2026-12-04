import 'package:ades/data/question_items_data.dart';
import 'package:get/get.dart';
import 'package:ades/model/question_item.dart';
import 'package:ades/model/categorie.dart';
import 'package:ades/controller/user_selection_controller.dart';
import 'package:ades/controller/answers_store_controller.dart';
import 'package:ades/controller/question_filter.dart';

import '../model/answer.dart';

class QuestionController extends GetxController {
  List<QuestionItem> questions = [];

  int selectedQuestion = 0;
  List<Answer> answers = [];
  Categorie? selectedCategorie;

  @override
  void onInit() {
    super.onInit();
    checkTheme();
  }

  void checkTheme() {
    final Categorie categorie = Get.arguments as Categorie;
    selectedCategorie = categorie;

    final profil = Get.find<UserSelectionController>();
    //print("EV=${profil.selectedEvIds} LIEU=${profil.selectedLieuIds} HANDICAP=${profil.selectedHandicapIds}");

    questions = filterQuestionsForUserByCategorie(
      questionItems,
      profil,
      categorie.id,
    );
    //print("questions retenues pour catégorie ${categorie.id}: ${questions.length}");

    selectedQuestion = 0;
    answers = List.generate(
      questions.length,
      (index) => Answer(questionNumber: index, selectedOptions: []),
    );
    update();
  }

  void toggleCheck(bool value, int index) {
    final question = questions[selectedQuestion];
    final selection = answers[selectedQuestion].selectedOptions;
    if (selection == null) return;

    final bool estNeutre = question.propositions[index].catRep == 'Neutre';

    if (value) {
      if (estNeutre) {
        // neutre fait oublier les autres reps
        selection.clear();
      } else {
        // vrai décoche neutre
        selection.removeWhere(
          (i) => question.propositions[i].catRep == 'Neutre',
        );
      }
      selection.add(index);
    } else {
      selection.remove(index);
    }
    Get.find<AnswersStoreController>().saveAnswers(
      selectedCategorie!.id,
      questions,
      answers,
    );
    update();
  }

  void progress() {
    if (selectedQuestion < questions.length - 1 &&
        answers[selectedQuestion].selectedOptions!.isNotEmpty) {
      selectedQuestion = selectedQuestion + 1;
      update();
    } else if (selectedQuestion == questions.length - 1 &&
        answers[selectedQuestion].selectedOptions!.isNotEmpty) {
      for (Answer answer in answers) {
        answer.selectedOptions!.sort();
        update();
      }

      Get.find<AnswersStoreController>().saveAnswers(
        selectedCategorie!.id,
        questions,
        answers,
      );

      Get.back(result: true);
      Get.delete<QuestionController>();
    }
  }

  void presedent() {
    if (selectedQuestion == 0) {
      Get.back();
      Get.delete<QuestionController>();
    } else {
      selectedQuestion--;
    }
    update();
  }
}
