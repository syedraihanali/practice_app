class ProblemModel {
  final String chapterId;   
  final String subject;   
  final String title;     
  final bool isCompleted;
  final bool isSuggested;

  ProblemModel({
    required this.chapterId,
    required this.subject,
    required this.title,
    required this.isCompleted,
    this.isSuggested = false,
  });
}
