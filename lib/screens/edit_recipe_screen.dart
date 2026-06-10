import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../services/api_service.dart';

class EditRecipeScreen extends StatefulWidget {
  final Recipe recipe;

  const EditRecipeScreen({
    super.key,
    required this.recipe,
  });

  @override
  State<EditRecipeScreen> createState() =>
      _EditRecipeScreenState();
}

class _EditRecipeScreenState
    extends State<EditRecipeScreen> {

  late TextEditingController namaController;
  late TextEditingController bahanController;
  late TextEditingController langkahController;
  late TextEditingController biayaController;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    namaController =
        TextEditingController(
      text: widget.recipe.namaResep,
    );

    bahanController =
        TextEditingController(
      text: widget.recipe.bahan,
    );

    langkahController =
        TextEditingController(
      text: widget.recipe.langkah,
    );

    biayaController =
        TextEditingController(
      text: widget.recipe.biaya.toString(),
    );
  }

  Future<void> updateRecipe() async {

    setState(() {
      isLoading = true;
    });

    final result =
        await ApiService.updateRecipe(
      id: widget.recipe.id.toString(),
      namaResep: namaController.text,
      bahan: bahanController.text,
      langkah: langkahController.text,
      biaya: biayaController.text,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          result["message"],
        ),
      ),
    );

    Navigator.pop(context, true);

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edit Resep",
        ),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller:
                  namaController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Nama Resep",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  bahanController,
              maxLines: 3,
              decoration:
                  const InputDecoration(
                labelText:
                    "Bahan",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  langkahController,
              maxLines: 4,
              decoration:
                  const InputDecoration(
                labelText:
                    "Langkah",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  biayaController,
              keyboardType:
                  TextInputType.number,
              decoration:
                  const InputDecoration(
                labelText:
                    "Biaya",
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width:
                  double.infinity,
              child: ElevatedButton(
                onPressed:
                    isLoading
                        ? null
                        : updateRecipe,
                child:
                    const Text(
                  "Update",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}