import '../models/rule.dart';

import 'matrix.dart';
import 'rules_repository.dart';

class PotentialEngine {

  static List<Rule> detect(Matrix matrix) {

    final List<Rule> matched = [];

    final ones = matrix.get(1);
    final twos = matrix.get(2);

    for (final rule
        in RulesRepository.potentialRules) {

      final conditions = rule.conditions;

      /// ones > twos
      if (conditions["comparison"] ==
          "ones > twos") {

        if (ones > twos) {
          matched.add(rule);
        }
      }

      /// twos > ones
      if (conditions["comparison"] ==
          "twos > ones") {

        if (twos > ones) {
          matched.add(rule);
        }
      }

      /// ones == twos
      if (conditions["comparison"] ==
          "ones == twos") {

        if (ones == twos) {
          matched.add(rule);
        }
      }

      /// digit count
      if (conditions.containsKey("digit")) {

        final digit = conditions["digit"];

        final count = matrix.get(digit);

        /// minCount
        if (conditions.containsKey("minCount")) {

          final minCount = conditions["minCount"];

          if (count >= minCount) {
            matched.add(rule);
          }
        }

        /// maxCount
        if (conditions.containsKey("maxCount")) {

          final maxCount = conditions["maxCount"];

          if (count <= maxCount) {
            matched.add(rule);
          }
        }
      }
    }

    return matched;
  }
}