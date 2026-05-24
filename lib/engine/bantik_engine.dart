import 'matrix.dart';

class BantikEngine {
  /// проверяем ВСЕ бантики (пока только 2 для теста)
  static List<String> evaluate(Matrix m) {
    final results = <String>[];

    if (_bantik1(m)) {
      results.add("Бантик 1 активен (1 ↔ 2)");
    }

    if (_bantik2(m)) {
      results.add("Бантик 2 активен (1 ↔ 4)");
    }

    return results;
  }

  /// Бантик 1: 1 ↔ 2
  static bool _bantik1(Matrix m) {
    return (
      (m.get(1) >= 3 && m.get(2) == 2) ||
      (m.get(1) == 2 && m.get(2) >= 3) ||
      (m.get(1) >= 3 && m.get(2) >= 3)
    );
  }

  /// Бантик 2: 1 ↔ 4
  static bool _bantik2(Matrix m) {
    return (
      (m.get(1) >= 3 && m.get(4) == 1) ||
      (m.get(4) >= 3 && m.get(1) == 2) ||
      (m.get(4) >= 2 && m.get(1) >= 3)
    );
  }
}