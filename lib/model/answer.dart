class Answer {
  int questionNumber;
  List<int>? selectedOptions = [];

  Answer({required this.questionNumber, this.selectedOptions});

  bool isOptionSelected(int optionIndex) {
    if (selectedOptions == null) {
      return false;
    } else {
      return selectedOptions!.contains(optionIndex);
    }
  }
}
