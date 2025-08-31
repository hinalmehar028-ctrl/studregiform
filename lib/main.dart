import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Student Registration",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const StudentRegistrationForm(),
    );
  }
}

class StudentRegistrationForm extends StatefulWidget {
  const StudentRegistrationForm({Key? key}) : super(key: key);

  @override
  State<StudentRegistrationForm> createState() =>
      _StudentRegistrationFormState();
}

class _StudentRegistrationFormState extends State<StudentRegistrationForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _courseController = TextEditingController();

  // Local list to store students
  List<Map<String, String>> students = [];

  void _registerStudent() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        students.add({
          "name": _nameController.text,
          "age": _ageController.text,
          "course": _courseController.text,
        });
        // clear fields after adding
        _nameController.clear();
        _ageController.clear();
        _courseController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Registration Form")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: "Name"),
                    validator: (value) =>
                        value!.isEmpty ? "Enter student name" : null,
                  ),
                  TextFormField(
                    controller: _ageController,
                    decoration: const InputDecoration(labelText: "Age"),
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                        value!.isEmpty ? "Enter age" : null,
                  ),
                  TextFormField(
                    controller: _courseController,
                    decoration: const InputDecoration(labelText: "Course"),
                    validator: (value) =>
                        value!.isEmpty ? "Enter course" : null,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _registerStudent,
                    child: const Text("Register"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Registered Students",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  final student = students[index];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(child: Text(student["age"]!)),
                      title: Text(student["name"]!),
                      subtitle: Text("Course: ${student["course"]}"),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
