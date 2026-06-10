import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/meal_plan_provider.dart';
import 'add_meal_plan_screen.dart';

class MealPlanScreen extends StatefulWidget {
  const MealPlanScreen({super.key});

  @override
  State<MealPlanScreen> createState() =>
      _MealPlanScreenState();
}

class _MealPlanScreenState
    extends State<MealPlanScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context
          .read<MealPlanProvider>()
          .getMealPlans();
    });
  }

  @override
  Widget build(BuildContext context) {

    final provider =
        context.watch<MealPlanProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Meal Planning",
        ),
        centerTitle: true,
      ),

      body: provider.isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : provider.mealPlans.isEmpty

              ? const Center(
                  child: Text(
                    "Belum ada Meal Plan",
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                )

              : RefreshIndicator(
                  onRefresh: () async {
                    await context
                        .read<
                            MealPlanProvider>()
                        .getMealPlans();
                  },
                  child: ListView.builder(
                    itemCount:
                        provider.mealPlans.length,

                    itemBuilder:
                        (context, index) {

                      final meal =
                          provider
                              .mealPlans[index];

                      return Card(
                        margin:
                            const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),

                        elevation: 3,

                        child: ListTile(

                          leading:
                              const CircleAvatar(
                            child: Icon(
                              Icons
                                  .calendar_month,
                            ),
                          ),

                          title: Text(
                            meal.namaMenu,
                            style:
                                const TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            meal.tanggal,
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
                  const AddMealPlanScreen(),
            ),
          );

          if (result == true) {

            if (!mounted) return;

            context
                .read<
                    MealPlanProvider>()
                .getMealPlans();
          }
        },
      ),
    );
  }
}