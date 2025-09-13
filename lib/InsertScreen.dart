import 'package:flutter/material.dart';
import 'APIHelper.dart';

class InsertScreen extends StatefulWidget {
  final Map<String, dynamic>? student;

  const InsertScreen({super.key, this.student});

  @override
  State<InsertScreen> createState() => _InsertScreenState();
}

class _InsertScreenState extends State<InsertScreen> {
  final _name = TextEditingController();
  final _city = TextEditingController();
  final api = APIHelper();

  @override
  void initState() {
    super.initState();
    if (widget.student != null) {
      _name.text = widget.student!['name'];
      _city.text = widget.student!['city'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.student == null ? "Add Student" : "Edit Student"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: _name, decoration: const InputDecoration(labelText: "Name")),
          TextField(controller: _city, decoration: const InputDecoration(labelText: "City")),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () async {
            if (widget.student == null) {
              await api.addStudent(_name.text, _city.text);
            } else {
              await api.updateStudent(widget.student!['id'], _name.text, _city.text);
            }
            if (context.mounted) Navigator.pop(context, true);
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}
