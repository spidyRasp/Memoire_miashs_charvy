import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ades/model/type_ev.dart';

class TypeEvService {
  final String baseUrl = "http://ton-api.com/api/type_ev";

  Future<List<TypeEv>> fetchTypeEv() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => TypeEv.fromJson(e)).toList();
    } else {
      throw Exception("Erreur API TypeEv");
    }
  }
}