import 'package:flutter/material.dart';

import '../services/api_service.dart';

class AddMealPlanScreen
    extends StatefulWidget {

  const AddMealPlanScreen({
    super.key,
  });

  @override
  State<AddMealPlanScreen>
      createState() =>
          _AddMealPlanScreenState();
}

class _AddMealPlanScreenState
    extends State<AddMealPlanScreen> {

  final namaController =
      TextEditingController();

  final tanggalController =
      TextEditingController();

  bool isLoading = false;

  Future<void> saveMealPlan() async {

    setState(() {
      isLoading = true;
    });

    try {

      final result =
          await ApiService.addMealPlan(
        namaMenu:
            namaController.text,
        tanggal:
            tanggalController.text,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text(result["message"]),
        ),
      );

      Navigator.pop(
        context,
        true,
      );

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
        title: const Text(
          "Tambah Meal Plan",
        ),
      ),

      body: Padding(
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
                    "Nama Menu",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            TextField(
              controller:
                  tanggalController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Tanggal (YYYY-MM-DD)",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            SizedBox(
              width:
                  double.infinity,
              child: ElevatedButton(
                onPressed:
                    isLoading
                        ? null
                        : saveMealPlan,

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