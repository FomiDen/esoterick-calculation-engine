import 'package:flutter/material.dart';

import '../engine/matrix.dart';

class MatrixGrid extends StatelessWidget {

  final Matrix matrix;

  const MatrixGrid({

    super.key,

    required this.matrix,
  });

  String buildDigitString(int digit) {

    final count = matrix.get(digit);

    if (count == 0) {
      return "-";
    }

    return List.generate(

      count,

      (_) => digit.toString(),
    ).join();
  }

  @override
  Widget build(BuildContext context) {

    return Center(

      child: Column(

        mainAxisSize: MainAxisSize.min,

        children: [

          buildRow(1, 4, 7),

          buildRow(2, 5, 8),

          buildRow(3, 6, 9),
        ],
      ),
    );
  }

  Widget buildRow(int a, int b, int c) {

    return Row(

      mainAxisSize: MainAxisSize.min,

      children: [

        buildCell(a),

        buildCell(b),

        buildCell(c),
      ],
    );
  }

  Widget buildCell(int digit) {

    return Container(

      width: 100,

      constraints: const BoxConstraints(
        minHeight: 90,
      ),

      margin: const EdgeInsets.all(4),

      padding: const EdgeInsets.symmetric(

        vertical: 10,

        horizontal: 6,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(

          color: Colors.black12,

          width: 1.5,
        ),
      ),

      child: Column(

        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Text(

            digit.toString(),

            style: const TextStyle(

              fontSize: 13,

              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 6),

          Text(

            buildDigitString(digit),

            textAlign: TextAlign.center,

            style: const TextStyle(

              fontSize: 24,

              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}