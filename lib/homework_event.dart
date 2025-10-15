abstract class HomeworkEvent {}

class AddHomework extends HomeworkEvent {
  final String subject;
  final String description;
  final DateTime dueDate;

  AddHomework({
    required this.subject,
    required this.description,
    required this.dueDate,
  });
}

class ToggleHomeworkCompletion extends HomeworkEvent {
  final String homeworkId;

  ToggleHomeworkCompletion(this.homeworkId);
}