class Matrix {

  final Map<int, int> counts;

  Matrix(this.counts);

  int get(int digit) {
    return counts[digit] ?? 0;
  }

  factory Matrix.fromDigits(List<int> digits) {

    final counts = <int, int>{};

    for (int i = 1; i <= 9; i++) {
      counts[i] = 0;
    }

    for (final digit in digits) {

      if (digit == 0) continue;

      counts[digit] = counts[digit]! + 1;
    }

    return Matrix(counts);
  }
}