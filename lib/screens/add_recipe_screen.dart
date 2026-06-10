import 'package:flutter/material.dart';

import '../services/api_service.dart';

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() =>
      _AddRecipeScreenState();
}

class _AddRecipeScreenState
    extends State<AddRecipeScreen> {

  final namaController =
      TextEditingController();

  final bahanController =
      TextEditingController();

  final langkahController =
      TextEditingController();

  final biayaController =
      TextEditingController();

  bool isLoading = false;

  Future<void> saveRecipe() async {

    setState(() {
      isLoading = true;
    });

    try {

      final result =
          await ApiService.addRecipe(
        namaResep:
            namaController.text,
        bahan:
            bahanController.text,
        langkah:
            langkahController.text,
        biaya:
            biayaController.text,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text(result["message"]),
        ),
      );

      Navigator.pop(context, true);

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text("Error: $e"),
        ),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Tambah Resep"),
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
                labelText: "Bahan",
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
                        : saveRecipe,
                child:
                    isLoading
                        ? const CircularProgressIndicator()
                        : const Text(
                            "Simpan",
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}