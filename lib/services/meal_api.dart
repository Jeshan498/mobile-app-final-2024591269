import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  static const Duration timeout = Duration(seconds: 10);

  Future<Map<String, dynamic>> _get(String path) async {
    final response =
        await http.get(Uri.parse('$baseUrl/$path')).timeout(timeout);

    if (response.statusCode != 200) {
      throw Exception('Server error (${response.statusCode})');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');
    final List? list = data['categories'];
    if (list == null) return [];
    return list.map((json) => Category.fromJson(json)).toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data =
        await _get('filter.php?c=${Uri.encodeQueryComponent(category)}');
    final List? list = data['meals'];
    if (list == null) return [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  Future<Meal> fetchMealDetails(String id) async {
    final data = await _get('lookup.php?i=${Uri.encodeQueryComponent(id)}');
    final List? list = data['meals'];
    if (list == null || list.isEmpty) {
      throw Exception('Meal not found');
    }
    return Meal.fromJson(list.first);
  }

  Future<List<Meal>> searchMeals(String query) async {
    final data = await _get('search.php?s=${Uri.encodeQueryComponent(query)}');
    final List? list = data['meals'];
    if (list == null) return [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  Future<Meal> fetchRandomMeal() async {
    final data = await _get('random.php');
    final List? list = data['meals'];
    if (list == null || list.isEmpty) {
      throw Exception('No random meal found');
    }
    return Meal.fromJson(list.first);
  }

  static String errorMessage(Object error) {
    if (error is SocketException || error is http.ClientException) {
      return 'No internet connection.\nPlease check your network and try again.';
    }
    if (error is TimeoutException) {
      return 'The server is taking too long to answer.\nPlease try again.';
    }
    return 'Something went wrong while loading data.\nPlease try again.';
  }
}
