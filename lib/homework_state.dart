import '/homework.dart';

class HomeworkState {
  final List<Homework> homeworkList;

  HomeworkState({required this.homeworkList});

  /// initial state is just an empty list
  factory HomeworkState.initial() {
    return HomeworkState(homeworkList: []);
  }
}