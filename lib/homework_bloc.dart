import 'package:midterm_2/homework.dart';
import 'homework_event.dart';
import 'homework_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


/// BLoC to manage homework tasks
class HomeworkBloc extends Bloc<HomeworkEvent, HomeworkState> {
  HomeworkBloc() : super(HomeworkState.initial()) {
    // handling the AddHomework event
    on<AddHomework>((event, emit) {
      // creating new homework with unique ID
      final newHomework = Homework(
        id: DateTime.now().toString(),
        subject: event.subject,
        description: event.description,
        dueDate: event.dueDate,
      );

      // adding to existing list and emiting the  new state
      final updatedList = List<Homework>.from(state.homeworkList)
        ..add(newHomework);

      emit(HomeworkState(homeworkList: updatedList));
    });

    // handling ToggleHomeworkCompletion event
    on<ToggleHomeworkCompletion>((event, emit) {
      // Find and toggle the homework
      final updatedList = state.homeworkList.map((homework) {
        if (homework.id == event.homeworkId) {
          return homework.copyWith(isCompleted: !homework.isCompleted);
        }
        return homework;
      }).toList();

      emit(HomeworkState(homeworkList: updatedList));
    });
  }
}