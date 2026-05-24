import 'package:flutter/material.dart';

import 'engine/numerology_engine.dart';
import 'engine/bantik_engine.dart';
import 'engine/potential_engine.dart';
import 'engine/interpretation_engine.dart';
import 'engine/ic_engine.dart';
import 'engine/graph_engine.dart';

import 'engine/matrix.dart';

import 'models/rule.dart';
import 'models/interpretation.dart';
import 'models/graph_point.dart';

import 'widgets/matrix_grid.dart';
import 'widgets/fate_graph_widget.dart';

import 'screens/admin_screen.dart';

import 'data/interpretations_data.dart';

import 'services/storage_service.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {

  const App({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  DateTime? selectedDate;

  Matrix? matrix;

  List<String> bantiki = [];

  List<Rule> potentials = [];

  int? icValue;

  List<GraphPoint> fatePoints = [];

  List<GraphPoint> willPoints = [];

  @override
  void initState() {

    super.initState();

    loadData();
  }

  Future<void> loadData() async {

    final items =
        await StorageService
            .loadInterpretations();

    InterpretationsData.items =
        items;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Numerology Engine",
        ),

        actions: [

          IconButton(

            icon: const Icon(
              Icons.admin_panel_settings,
            ),

            onPressed: () {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) =>
                      const AdminScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              /// Заголовок
              const Text(

                "Выбери дату рождения:",

                style: TextStyle(

                  fontSize: 18,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              /// Кнопка даты
              ElevatedButton(

                onPressed: () async {

                  DateTime? picked =
                      await showDatePicker(

                    context: context,

                    firstDate:
                        DateTime(1900),

                    lastDate:
                        DateTime(2100),
                  );

                  if (picked != null) {

                    final m =
                        NumerologyEngine
                            .buildMatrix(
                      picked,
                    );

                    final b =
                        BantikEngine
                            .evaluate(m);

                    final p =
                        PotentialEngine
                            .detect(m);

                    final ic =
                        IcEngine.calculate(
                      picked,
                    );

                    /// ДОБАВЛЯЕМ ИЦ
                    p.add(

                      Rule(

                        title: "ИЦ $ic",

                        description: "",

                        type: "potential",

                        conditions: {},
                      ),
                    );

                    /// ГРАФИК СУДЬБЫ
                    final fate =
                        GraphEngine
                            .calculateFate(
                      picked,
                    );

                    /// ГРАФИК ВОЛИ
                    final will =
                        GraphEngine
                            .calculateWill(
                      picked,
                    );

                    setState(() {

                      selectedDate =
                          picked;

                      matrix = m;

                      bantiki = b;

                      potentials = p;

                      icValue = ic;

                      fatePoints = fate;

                      willPoints = will;
                    });
                  }
                },

                child: const Text(
                  "Выбрать дату",
                ),
              ),

              const SizedBox(height: 20),

              /// ДАТА
              if (selectedDate != null)

                Text(

                  "Выбрано: "
                  "${selectedDate!.day}."
                  "${selectedDate!.month}."
                  "${selectedDate!.year}",

                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),

              const SizedBox(height: 30),

              /// ОСНОВНОЙ КОНТЕНТ
              if (matrix != null) ...[

                /// МАТРИЦА
                const Text(

                  "Матрица",

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                Center(

                  child: MatrixGrid(
                    matrix: matrix!,
                  ),
                ),

                const SizedBox(height: 30),

                /// ПОТЕНЦИАЛЫ
                const Text(

                  "Потенциалы",

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                if (potentials.isEmpty)

                  const Text(
                    "Нет потенциалов",
                  ),

                ...potentials.map(

                  (p) {

                    final List<Interpretation>
                        interpretations =

                        InterpretationEngine
                            .getByPotential(
                      p.title,
                    );

                    return Padding(

                      padding:
                          const EdgeInsets.only(
                        bottom: 20,
                      ),

                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          /// НАЗВАНИЕ
                          Text(

                            "• ${p.title}",

                            style:
                                const TextStyle(

                              fontSize: 16,

                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),

                          const SizedBox(
                            height: 8,
                          ),

                          /// ТРАКТОВКИ
                          ...interpretations.map(

                            (i) => Padding(

                              padding:
                                  const EdgeInsets.only(
                                left: 16,
                                bottom: 6,
                              ),

                              child: Text(
                                i.text,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),

                /// ГРАФИК
                const Text(

                  "График судьбы и воли",

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                FateGraphWidget(

                  fatePoints: fatePoints,

                  willPoints: willPoints,
                ),

                const SizedBox(height: 30),

                /// БАНТИКИ
                const Text(

                  "Бантики",

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                if (bantiki.isEmpty)

                  const Text(
                    "Нет активных бантиков",
                  ),

                ...bantiki.map(

                  (b) => Padding(

                    padding:
                        const EdgeInsets.only(
                      bottom: 6,
                    ),

                    child: Text(

                      "• $b",

                      style:
                          const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}