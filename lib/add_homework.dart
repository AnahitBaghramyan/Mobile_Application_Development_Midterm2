import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '/homework_event.dart';
import '/homework_bloc.dart';

class AddHomeworkScreen extends StatefulWidget {
  const AddHomeworkScreen({Key? key}) : super(key: key);

  @override
  State<AddHomeworkScreen> createState() => _AddHomeworkScreenState();
}

class _AddHomeworkScreenState extends State<AddHomeworkScreen> {
  // form key for validation
  final _formKey = GlobalKey<FormState>();

  // controllers for text fields
  final _subjectController = TextEditingController();
  final _descriptionController = TextEditingController();

  // selected due date
  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    // Clean up controllers
    _subjectController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// date picker dialog
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveHomework() {
    if (_formKey.currentState!.validate()) {
      // adding homework with the help of BLoC
      context.read<HomeworkBloc>().add(
        AddHomework(
          subject: _subjectController.text.trim(),
          description: _descriptionController.text.trim(),
          dueDate: _selectedDate,
        ),
      );

      // navigation back to homework list
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Homework'),
        backgroundColor: Colors.greenAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // subject field
              TextFormField(
                controller: _subjectController,
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  prefixIcon: Icon(Icons.subject),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a subject';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Description field
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // due date picker
              ListTile(
                tileColor: Colors.grey[200],
                leading: const Icon(Icons.calendar_today),
                title: const Text('Due Date'),
                subtitle: Text(DateFormat('MMM dd, yyyy').format(_selectedDate)),
                trailing: const Icon(Icons.arrow_drop_down),
                onTap: () => _selectDate(context),
              ),
              const SizedBox(height: 24),

              // save button
              ElevatedButton(
                onPressed: _saveHomework,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey, // <-- ADD THIS: Sets the button's background
                  foregroundColor: Colors.black, // <-- ADD THIS: Sets the text/icon color
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Save Homework',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}