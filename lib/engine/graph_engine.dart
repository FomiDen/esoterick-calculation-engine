import '../models/graph_point.dart';

class GraphEngine {

  static List<GraphPoint>
      calculateFate(

    DateTime birthDate,
  ) {

    final day =
        birthDate.day
            .toString()
            .padLeft(2, '0');

    final month =
        birthDate.month
            .toString()
            .padLeft(2, '0');

    final year =
        birthDate.year;

    /// 1704
    final dateNumber =
        int.parse('$day$month');

    /// судьба
    int result =
        dateNumber * year;

    /// если 6 цифр
    String resultString =
        result.toString();

    if (resultString.length == 6) {

      resultString =
          '0$resultString';
    }

    final ages = [
      0,
      12,
      24,
      36,
      48,
      60,
      72,
    ];

    final digits =
        resultString
            .split('')
            .map(int.parse)
            .toList();

    List<GraphPoint> points = [];

    for (int i = 0;
        i < ages.length;
        i++) {

      points.add(

        GraphPoint(

          age: ages[i],

          value: digits[i],
        ),
      );
    }

    return points;
  }

  /// ВОЛЯ
  static List<GraphPoint>
      calculateWill(

    DateTime birthDate,
  ) {

    String day =
        birthDate.day
            .toString()
            .padLeft(2, '0');

    String month =
        birthDate.month
            .toString()
            .padLeft(2, '0');

    final year =
        birthDate.year;

    /// заменяем 0 на 1
    day =
        day.replaceAll('0', '1');

    month =
        month.replaceAll('0', '1');

    final dateNumber =
        int.parse('$day$month');

    int result =
        dateNumber * year;

    String resultString =
        result.toString();

    if (resultString.length == 6) {

      resultString =
          '0$resultString';
    }

    final ages = [
      0,
      12,
      24,
      36,
      48,
      60,
      72,
    ];

    final digits =
        resultString
            .split('')
            .map(int.parse)
            .toList();

    List<GraphPoint> points = [];

    for (int i = 0;
        i < ages.length;
        i++) {

      points.add(

        GraphPoint(

          age: ages[i],

          value: digits[i],
        ),
      );
    }

    return points;
  }
}