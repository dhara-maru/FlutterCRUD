import 'package:flutter/material.dart';
import 'APIHelper.dart';
import 'InsertScreen.dart';

class ViewScreen extends StatefulWidget {
  const ViewScreen({super.key});

  @override
  State<ViewScreen> createState() => _ViewScreenState();
}

class _ViewScreenState extends State<ViewScreen> {
  final api = APIHelper();
  late Future<List<dynamic>> students;

  @override
  void initState() {
    super.initState();
    students = api.getStudents();
  }

  void refresh() {
    setState(() {
      students = api.getStudents();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Students")),
      body: FutureBuilder(
        future: students,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (c, i) {
              final s = data[i];
              return ListTile(
                title: Text(s['name']),
                subtitle: Text(s['city']),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        final updated = await showDialog(
                          context: context,
                          builder: (_) => InsertScreen(student: s),
                        );
                        if (updated == true) refresh();
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () async {
                        await api.deleteStudent(s['id']);
                        refresh();
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final added = await showDialog(
            context: context,
            builder: (_) => const InsertScreen(),
          );
          if (added == true) refresh();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
