import 'package:flutter/material.dart';

import '../models/interpretation.dart';

import '../data/interpretations_data.dart';

import '../services/storage_service.dart';

class EditInterpretationScreen
    extends StatefulWidget {

  final Interpretation interpretation;

  const EditInterpretationScreen({

    super.key,

    required this.interpretation,
  });

  @override
  State<EditInterpretationScreen>
      createState() =>
          _EditInterpretationScreenState();
}

class _EditInterpretationScreenState
    extends State<EditInterpretationScreen> {

  late TextEditingController controller;

  late String selectedGender;

  late String selectedAgeGroup;

  @override
  void initState() {

    super.initState();

    controller = TextEditingController(
      text: widget.interpretation.text,
    );

    selectedGender =
        widget.interpretation.gender;

    selectedAgeGroup =
        widget.interpretation.ageGroup;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Редактор",
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: SingleChildScrollView(

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Text(

                widget.interpretation.potential,

                style: const TextStyle(

                  fontSize: 20,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(

                value: selectedGender,

                decoration: const InputDecoration(

                  labelText: "Пол",

                  border:
                      OutlineInputBorder(),
                ),

                items: const [

                  DropdownMenuItem(

                    value: "all",

                    child: Text("Все"),
                  ),

                  DropdownMenuItem(

                    value: "male",

                    child: Text("Мужчина"),
                  ),

                  DropdownMenuItem(

                    value: "female",

                    child: Text("Женщина"),
                  ),
                ],

                onChanged: (value) {

                  setState(() {

                    selectedGender =
                        value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(

                value: selectedAgeGroup,

                decoration: const InputDecoration(

                  labelText: "Возраст",

                  border:
                      OutlineInputBorder(),
                ),

                items: const [

                  DropdownMenuItem(

                    value: "all",

                    child: Text("Все"),
                  ),

                  DropdownMenuItem(

                    value: "child",

                    child: Text("Ребёнок"),
                  ),

                  DropdownMenuItem(

                    value: "adult",

                    child: Text("Взрослый"),
                  ),
                ],

                onChanged: (value) {

                  setState(() {

                    selectedAgeGroup =
                        value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              TextField(

                controller: controller,

                maxLines: 15,

                decoration: const InputDecoration(

                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(

                onPressed: () async {

                  widget.interpretation.text =
                      controller.text;

                  widget.interpretation.gender =
                      selectedGender;

                  widget.interpretation.ageGroup =
                      selectedAgeGroup;

                  await StorageService
                      .saveInterpretations(
                    InterpretationsData.items,
                  );

                  if (context.mounted) {

                    Navigator.pop(context);
                  }
                },

                child: const Text(
                  "Сохранить",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}