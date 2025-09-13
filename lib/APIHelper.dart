import 'dart:convert';
import 'package:http/http.dart' as http;

class APIHelper {
  final String baseUrl = "https://68c584c3a712aaca2b68ff29.mockapi.io/student";

  Future<List<dynamic>> getStudents() async {
    final res = await http.get(Uri.parse(baseUrl));
    return json.decode(res.body);
  }

  Future<void> addStudent(String name, String city) async {
    await http.post(Uri.parse(baseUrl),
        body: {"name": name, "city": city});
  }

  Future<void> updateStudent(String id, String name, String city) async {
    await http.put(Uri.parse("$baseUrl/$id"),
        body: {"name": name, "city": city});
  }

  Future<void> deleteStudent(String id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}
