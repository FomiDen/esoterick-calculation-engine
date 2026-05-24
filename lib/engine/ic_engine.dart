class IcEngine {

  static int calculate(DateTime date) {

    final digits =

        "${date.day}"
        "${date.month}"
        "${date.year}"
            .replaceAll(".", "")
            .split("");

    int sum = digits.fold(

      0,

      (prev, e) =>
          prev + int.parse(e),
    );

    while (sum > 9) {

      sum = sum
          .toString()
          .split("")
          .fold(

            0,

            (prev, e) =>
                prev + int.parse(e),
          );
    }

    return sum;
  }
}