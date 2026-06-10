import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  static const String baseUrl =
      "http://192.168.1.12/resepkos_api";

  // ==========================
  // LOGIN
  // ==========================

  static Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {

    final response = await http.post(
      Uri.parse("$baseUrl/login.php"),
      body: {
        "username": username,
        "password": password,
      },
    );

    return jsonDecode(response.body);
  }

  // ==========================
  // RESEP
  // ==========================

  static Future<List<dynamic>> getRecipes() async {

    final response = await http.get(
      Uri.parse(
        "$baseUrl/get_recipes.php",
      ),
    );

    return jsonDecode(
      response.body,
    );
  }

  static Future<Map<String, dynamic>>
      addRecipe({
    required String namaResep,
    required String bahan,
    required String langkah,
    required String biaya,
  }) async {

    final response = await http.post(
      Uri.parse(
        "$baseUrl/add_recipe.php",
      ),
      body: {
        "nama_resep": namaResep,
        "bahan": bahan,
        "langkah": langkah,
        "biaya": biaya,
      },
    );

    return jsonDecode(
      response.body,
    );
  }

  static Future<Map<String, dynamic>>
      updateRecipe({
    required String id,
    required String namaResep,
    required String bahan,
    required String langkah,
    required String biaya,
  }) async {

    final response = await http.post(
      Uri.parse(
        "$baseUrl/update_recipe.php",
      ),
      body: {
        "id": id,
        "nama_resep": namaResep,
        "bahan": bahan,
        "langkah": langkah,
        "biaya": biaya,
      },
    );

    return jsonDecode(
      response.body,
    );
  }

  static Future<Map<String, dynamic>>
      deleteRecipe(
    String id,
  ) async {

    final response = await http.post(
      Uri.parse(
        "$baseUrl/delete_recipe.php",
      ),
      body: {
        "id": id,
      },
    );

    return jsonDecode(
      response.body,
    );
  }

  // ==========================
  // MEAL PLAN
  // ==========================

  static Future<List<dynamic>>
      getMealPlans() async {

    final response = await http.get(
      Uri.parse(
        "$baseUrl/get_meal_plans.php",
      ),
    );

    return jsonDecode(
      response.body,
    );
  }

  static Future<Map<String, dynamic>>
      addMealPlan({
    required String namaMenu,
    required String tanggal,
  }) async {

    final response = await http.post(
      Uri.parse(
        "$baseUrl/add_meal_plan.php",
      ),
      body: {
        "nama_menu": namaMenu,
        "tanggal": tanggal,
      },
    );

    return jsonDecode(
      response.body,
    );
  }

  static Future<Map<String, dynamic>>
      deleteMealPlan(
    String id,
  ) async {

    final response = await http.post(
      Uri.parse(
        "$baseUrl/delete_meal_plan.php",
      ),
      body: {
        "id": id,
      },
    );

    return jsonDecode(
      response.body,
    );
  }

  // ==========================
  // SHOPPING LIST
  // ==========================

  static Future<List<dynamic>>
      getShoppingLists() async {

    final response = await http.get(
      Uri.parse(
        "$baseUrl/get_shopping_lists.php",
      ),
    );

    return jsonDecode(
      response.body,
    );
  }

  static Future<Map<String, dynamic>>
      addShoppingItem({
    required String namaBarang,
  }) async {

    final response = await http.post(
      Uri.parse(
        "$baseUrl/add_shopping_list.php",
      ),
      body: {
        "nama_barang": namaBarang,
      },
    );

    return jsonDecode(
      response.body,
    );
  }

  static Future<Map<String, dynamic>>
      deleteShoppingItem(
    String id,
  ) async {

    final response = await http.post(
      Uri.parse(
        "$baseUrl/delete_shopping_list.php",
      ),
      body: {
        "id": id,
      },
    );

    return jsonDecode(
      response.body,
    );
  }
}