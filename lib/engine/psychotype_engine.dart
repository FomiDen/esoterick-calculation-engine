import 'matrix.dart';

import 'rules_repository.dart';

class PsychotypeEngine {

  static String detect(Matrix matrix) {

    final ones = matrix.get(1);

    final twos = matrix.get(2);

    for (final rule
        in RulesRepository.psychotypeRules) {

      final comparison =
          rule.conditions["comparison"];

      /// 1 > 2
      if (comparison == "ones > twos") {

        if (ones > twos) {
          return rule.title;
        }
      }

      /// 2 > 1
      if (comparison == "twos > ones") {

        if (twos > ones) {
          return rule.title;
        }
      }

      /// 1 == 2
      if (comparison == "ones == twos") {

        if (ones == twos) {
          return rule.title;
        }
      }
    }

    return "Не определён";
  }
}