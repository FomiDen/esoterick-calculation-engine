import 'package:flutter/material.dart';

import '../data/interpretations_data.dart';

import 'edit_interpretation_screen.dart';

class AdminScreen extends StatelessWidget {

  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final items = InterpretationsData.items;

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Админка",
        ),
      ),

      body: ListView.builder(

        padding: const EdgeInsets.all(16),

        itemCount: items.length,

        itemBuilder: (context, index) {

          final item = items[index];

          return Card(

            margin: const EdgeInsets.only(
              bottom: 16,
            ),

            child: Padding(

              padding: const EdgeInsets.all(16),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  /// Название
                  Text(

                    item.potential,

                    style: const TextStyle(

                      fontSize: 18,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// Пол
                  Text(
                    "Пол: ${item.gender}",
                  ),

                  /// Возраст
                  Text(
                    "Возраст: ${item.ageGroup}",
                  ),

                  const SizedBox(height: 12),

                  /// Текст трактовки
                  Text(
                    item.text,
                  ),

                  const SizedBox(height: 16),

                  /// Кнопка редактирования
                  ElevatedButton(

                    onPressed: () async {

                      await Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                              EditInterpretationScreen(
                            interpretation: item,
                          ),
                        ),
                      );

                      (context as Element)
                          .markNeedsBuild();
                    },

                    child: const Text(
                      "Редактировать",
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}