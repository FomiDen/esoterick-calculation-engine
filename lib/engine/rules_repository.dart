import '../models/rule.dart';

class RulesRepository {

  static List<Rule> psychotypeRules = [

    /// 1 психотип
    Rule(

      title: "1 психотип",

      description:
          "Количество единиц больше количества двоек",

      type: "psychotype",

      conditions: {
        "comparison": "ones > twos",
      },
    ),

    /// 2 психотип
    Rule(

      title: "2 психотип",

      description:
          "Количество двоек больше количества единиц",

      type: "psychotype",

      conditions: {
        "comparison": "twos > ones",
      },
    ),

    /// 3 психотип
    Rule(

      title: "3 психотип",

      description:
          "Количество единиц равно количеству двоек",

      type: "psychotype",

      conditions: {
        "comparison": "ones == twos",
      },
    ),
  ];

  static List<Rule> potentialRules = [

  /// 1 психотип
  Rule(

    title: "1 психотип",

    description:
        "Количество единиц больше количества двоек",

    type: "potential",

    conditions: {
      "comparison": "ones > twos",
    },
  ),

  /// 2 психотип
  Rule(

    title: "2 психотип",

    description:
        "Количество двоек больше количества единиц",

    type: "potential",

    conditions: {
      "comparison": "twos > ones",
    },
  ),

  /// 3 психотип
  Rule(

    title: "3 психотип",

    description:
        "Количество единиц равно количеству двоек",

    type: "potential",

    conditions: {
      "comparison": "ones == twos",
    },
  ),

  /// 777 Ангел
  Rule(

    title: "777 — Ангел",

    description:
        "Три или более семёрок в матрице",

    type: "potential",

    conditions: {
      "digit": 7,
      "minCount": 3,
    },
  ),

  /// 888 Ангел
  Rule(

    title: "888 — Ангел",

    description:
        "Три или более восьмёрок в матрице",

    type: "potential",

    conditions: {
      "digit": 8,
      "minCount": 3,
    },
  ),

  /// Нет 3
  Rule(

    title: "Нет 3",

    description:
        "В матрице отсутствуют тройки",

    type: "potential",

    conditions: {
      "digit": 3,
      "maxCount": 0,
    },
  ),

  /// Нет 6
  Rule(

    title: "Нет 6",

    description:
        "В матрице отсутствуют шестёрки",

    type: "potential",

    conditions: {
      "digit": 6,
      "maxCount": 0,
    },
  ),
];
}