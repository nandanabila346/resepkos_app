import 'package:flutter/material.dart';

import '../models/recipe_model.dart';

class DetailRecipeScreen extends StatelessWidget {
  final Recipe recipe;

  const DetailRecipeScreen({
    super.key,
    required this.recipe,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(
          recipe.namaResep,
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Text(
              recipe.namaResep,
              style: const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Biaya: Rp ${recipe.biaya}",
              style: const TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Bahan",
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(recipe.bahan),

            const SizedBox(height: 20),

            const Text(
              "Langkah Memasak",
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(recipe.langkah),

          ],
        ),
      ),
    );
  }
}