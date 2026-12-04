import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ades/model/type_handi.dart';

class TypeHandiService {
  final String baseUrl = "http://ton-api.com/api/type_Handi";

  Future<List<TypeHandi>> fetchTypeHandi() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => TypeHandi.fromJson(e)).toList();
    } else {
      throw Exception("Erreur API TypeHandi");
    }
  }
}