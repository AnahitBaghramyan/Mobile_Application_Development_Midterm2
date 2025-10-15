import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart'; // For date formatting
import '/homework_bloc.dart';
import '/homework_event.dart';
import '/homework_state.dart';


class HomeworkListScreen extends StatelessWidget {
  const HomeworkListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Homework Tracker'),
        backgroundColor: Colors.greenAccent,
      ),
      body: BlocBuilder<HomeworkBloc, HomeworkState>(
        builder: (context, state) {
          // if there is no homework, it should show empty message
          if (state.homeworkList.isEmpty) {
            return const Center(
              child: Text(
                'No homework yet!\nTap + to add one',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            );
          }

          // display for the homework list
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: state.homeworkList.length,
            itemBuilder: (context, index) {
              final homework = state.homeworkList[index];

              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  // checkbox for completion
                  leading: Checkbox(
                    value: homework.isCompleted,
                    onChanged: (value) {
                      // for toggling the completion status
                      context.read<HomeworkBloc>().add(
                        ToggleHomeworkCompletion(homework.id),
                      );
                    },
                  ),
                  // Subject and description
                  title: Text(
                    homework.subject,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: homework.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(homework.description),
                      const SizedBox(height: 4),
                      Text(
                        'Due: ${DateFormat('MMM dd, yyyy').format(homework.dueDate)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  // indicator for completed tasks
                  trailing: homework.isCompleted
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.radio_button_unchecked, color: Colors.grey),
                ),
              );
            },
          );
        },
      ),
      // floating action button for adding homework
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // navigation to add homework screen
          context.push('/add');
        },
        backgroundColor: Colors.grey,
        foregroundColor: Colors.black,
        child: const Icon(Icons.add),
      ),
    );
  }
}