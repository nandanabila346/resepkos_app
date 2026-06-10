import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/shopping_provider.dart';
import '../services/api_service.dart';
import 'add_shopping_screen.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() =>
      _ShoppingScreenState();
}

class _ShoppingScreenState
    extends State<ShoppingScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context
          .read<ShoppingProvider>()
          .getItems();
    });
  }

  @override
  Widget build(BuildContext context) {

    final provider =
        context.watch<ShoppingProvider>();

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Shopping List",
        ),
      ),

      body: provider.isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : provider.items.isEmpty

              ? const Center(
                  child: Text(
                    "Belum ada daftar belanja",
                  ),
                )

              : RefreshIndicator(
                  onRefresh: () async {
                    await context
                        .read<
                            ShoppingProvider>()
                        .getItems();
                  },
                  child: ListView.builder(
                    itemCount:
                        provider.items.length,

                    itemBuilder:
                        (context, index) {

                      final item =
                          provider.items[index];

                      return Card(
                        margin:
                            const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),

                        child: ListTile(

                          leading:
                              const Icon(
                            Icons.shopping_cart,
                          ),

                          title: Text(
                            item.namaBarang,
                          ),

                          trailing:
                              IconButton(
                            icon:
                                const Icon(
                              Icons.delete,
                              color:
                                  Colors.red,
                            ),

                            onPressed:
                                () async {

                              final result =
                                  await ApiService
                                      .deleteShoppingItem(
                                item.id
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
                                      ShoppingProvider>()
                                  .getItems();
                            },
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
                  const AddShoppingScreen(),
            ),
          );

          if (result == true) {

            if (!mounted) return;

            context
                .read<
                    ShoppingProvider>()
                .getItems();
          }
        },
      ),
    );
  }
}