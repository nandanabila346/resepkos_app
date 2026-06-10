import 'package:flutter/material.dart';

import '../services/api_service.dart';

class AddShoppingScreen extends StatefulWidget {
  const AddShoppingScreen({super.key});

  @override
  State<AddShoppingScreen> createState() =>
      _AddShoppingScreenState();
}

class _AddShoppingScreenState
    extends State<AddShoppingScreen> {

  final namaController =
      TextEditingController();

  bool isLoading = false;

  Future<void> saveItem() async {

    if (namaController.text.isEmpty) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    final result =
        await ApiService.addShoppingItem(
      namaBarang:
          namaController.text,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content:
            Text(result["message"] ??
                "Berhasil"),
      ),
    );

    Navigator.pop(
      context,
      true,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tambah Barang",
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
                    "Nama Barang",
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
                        : saveItem,
                child: const Text(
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