import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ades/model/type_lieu.dart';

class TypeLieuService {
  final String baseUrl = "http://ton-api.com/api/type_Lieu";

  Future<List<TypeLieu>> fetchTypeLieu() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => TypeLieu.fromJson(e)).toList();
    } else {
      throw Exception("Erreur API TypeLieu");
    }
  }
}