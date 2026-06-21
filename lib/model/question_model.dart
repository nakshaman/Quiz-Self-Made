class QuestionModel {
  final String question;
  final List<String> answers;
  const QuestionModel(this.question, this.answers);
  List<String> getShuffledAnswer() {
    final shuffleAnswers = List.of(answers);
    shuffleAnswers.shuffle();
    return shuffleAnswers;
  }
}
