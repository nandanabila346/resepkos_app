import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../providers/recipe_provider.dart';
import '../services/api_service.dart';

import 'login_screen.dart';
import 'add_recipe_screen.dart';
import 'edit_recipe_screen.dart';
import 'detail_recipe_screen.dart';
import 'meal_plan_screen.dart';
import 'shopping_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context
          .read<RecipeProvider>()
          .getRecipes();
    });
  }

  Future<void> logout() async {

    final prefs =
        await SharedPreferences
            .getInstance();

    await prefs.remove(
      "username",
    );

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final provider =
        context.watch<
            RecipeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "ResepKos",
        ),
        centerTitle: true,

        actions: [

          IconButton(
            icon: const Icon(
              Icons.calendar_month,
            ),
            onPressed: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const MealPlanScreen(),
                ),
              );
            },
          ),

          IconButton(
            icon: const Icon(
              Icons.shopping_cart,
            ),
            onPressed: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const ShoppingScreen(),
                ),
              );
            },
          ),

          IconButton(
            icon: const Icon(
              Icons.logout,
            ),
            onPressed: logout,
          ),

        ],
      ),

      body: provider.isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : provider.recipes.isEmpty

              ? const Center(
                  child: Text(
                    "Belum ada resep",
                  ),
                )

              : RefreshIndicator(
                  onRefresh: () async {

                    await context
                        .read<
                            RecipeProvider>()
                        .getRecipes();
                  },
                  child: ListView.builder(
                    itemCount:
                        provider
                            .recipes.length,

                    itemBuilder:
                        (context, index) {

                      final recipe =
                          provider
                              .recipes[index];

                      return Card(
                        margin:
                            const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),

                        child: ListTile(

                          leading:
                              const CircleAvatar(
                            child: Icon(
                              Icons.restaurant,
                            ),
                          ),

                          title: Text(
                            recipe.namaResep,
                          ),

                          subtitle: Text(
                            "Rp ${recipe.biaya}",
                          ),

                          onTap: () {

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    DetailRecipeScreen(
                                  recipe:
                                      recipe,
                                ),
                              ),
                            );
                          },

                          trailing:
                              PopupMenuButton<
                                  String>(

                            onSelected:
                                (value) async {

                              if (value ==
                                  "edit") {

                                final result =
                                    await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (_) =>
                                            EditRecipeScreen(
                                      recipe:
                                          recipe,
                                    ),
                                  ),
                                );

                                if (result ==
                                    true) {

                                  if (!mounted)
                                    return;

                                  context
                                      .read<
                                          RecipeProvider>()
                                      .getRecipes();
                                }
                              }

                              if (value ==
                                  "delete") {

                                final result =
                                    await ApiService
                                        .deleteRecipe(
                                  recipe.id
                                      .toString(),
                                );

                                if (!mounted)
                                  return;

                                ScaffoldMessenger
                                        .of(
                                            context)
                                    .showSnackBar(
                                  SnackBar(
                                    content:
                                        Text(
                                      result[
                                          "message"],
                                    ),
                                  ),
                                );

                                context
                                    .read<
                                        RecipeProvider>()
                                    .getRecipes();
                              }
                            },

                            itemBuilder:
                                (context) => [

                              const PopupMenuItem(
                                value:
                                    "edit",
                                child: Text(
                                  "Edit",
                                ),
                              ),

                              const PopupMenuItem(
                                value:
                                    "delete",
                                child: Text(
                                  "Hapus",
                                ),
                              ),

                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

      floatingActionButton:
          FloatingActionButton(
        child: const Icon(
          Icons.add,
        ),

        onPressed: () async {

          final result =
              await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddRecipeScreen(),
            ),
          );

          if (result == true) {

            if (!mounted) return;

            context
                .read<
                    RecipeProvider>()
                .getRecipes();
          }
        },
      ),
    );
  }
}