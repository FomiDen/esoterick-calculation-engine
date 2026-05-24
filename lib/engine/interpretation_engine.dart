import '../data/interpretations_data.dart';

import '../models/interpretation.dart';

class InterpretationEngine {

  static List<Interpretation>
      getByPotential(

    String potential,
  ) {

    return InterpretationsData.items
        .where(

          (item) =>
              item.potential ==
              potential,
        )
        .toList();
  }
}