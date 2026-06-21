import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produit.dart';
import '../models/mouvement.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:3000/api';

  static Future<Map<String, dynamic>?> login(String pin) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'pin': pin}),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<List<Produit>> getProduits() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/produits'));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => Produit.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  static Future<List<Produit>> searchProduits(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/produits/search?q=$query'),
      );
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => Produit.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  static Future<Produit?> scanProduit(String lot) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/produits/scan/$lot'),
      );
      if (response.statusCode == 200) {
        return Produit.fromJson(jsonDecode(response.body));
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<List<Mouvement>> getMouvements() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/mouvements'));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => Mouvement.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }
}