import 'package:flutter/material.dart';
import '../models/user_input.dart';
import '../services/user_input_services.dart';
import '../widgets/custom_text_field.dart';

class DemoInputPage extends StatefulWidget {
  const DemoInputPage({super.key});

  @override
  State<DemoInputPage> createState() => _DemoInputPageState();
}

class _DemoInputPageState extends State<DemoInputPage> {
  final field1Controller = TextEditingController();
  final field2Controller = TextEditingController();
  final field3Controller = TextEditingController();
  final field4Controller = TextEditingController();
  final idController = TextEditingController();

  final service = UserInputService();

  @override
  void dispose() {
    field1Controller.dispose();
    field2Controller.dispose();
    field3Controller.dispose();
    field4Controller.dispose();
    idController.dispose();
    super.dispose();
  }

  void handleSubmit() {
    final input = UserInput(
      field1: field1Controller.text,
      field2: field2Controller.text,
      field3: field3Controller.text,
      field4: field4Controller.text,
    );

    final savedId = service.save(input);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Saved with ID: $savedId")),
    );

    field1Controller.clear();
    field2Controller.clear();
    field3Controller.clear();
    field4Controller.clear();

    setState(() {});
  }

  void handleViewById() {
    final id = int.tryParse(idController.text);
    if (id != null) {
      final result = service.getById(id);
      if (result != null) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text("Entry ID: ${result.id}"),
            content: Text(
              "Field1: ${result.field1}\n"
                  "Field2: ${result.field2}\n"
                  "Field3: ${result.field3}\n"
                  "Field4: ${result.field4}",
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("No entry found for that ID")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Demo Input Page")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomTextField(label: "Field 1", controller: field1Controller),
            CustomTextField(label: "Field 2", controller: field2Controller),
            CustomTextField(label: "Field 3", controller: field3Controller),
            CustomTextField(label: "Field 4", controller: field4Controller),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: handleSubmit,
              child: const Text("Submit"),
            ),
            const SizedBox(height: 20),
            CustomTextField(label: "Enter ID to view", controller: idController),
            ElevatedButton(
              onPressed: handleViewById,
              child: const Text("View Entry by ID"),
            ),
          ],
        ),
      ),
    );
  }
}