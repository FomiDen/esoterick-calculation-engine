import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../models/interpretation.dart';
import '../data/interpretations_data.dart';

class StorageService {

  static const fileName =
      'interpretations.json';

  /// LOAD
  static Future<List<Interpretation>>
      loadInterpretations() async {

    try {

      final directory =
          await getApplicationDocumentsDirectory();

      final file = File(
        '${directory.path}/$fileName',
      );

      /// если файла нет
      if (!await file.exists()) {

        final defaultItems =
            InterpretationsData.items;

        final jsonString =
            jsonEncode(

          defaultItems
              .map((e) => e.toJson())
              .toList(),
        );

        await file.writeAsString(
          jsonString,
        );

        return defaultItems;
      }

      final jsonString =
          await file.readAsString();

      final List<dynamic> jsonData =
          json.decode(jsonString);

      return jsonData
          .map(

            (item) =>
                Interpretation.fromJson(item),
          )
          .toList();
    }

    catch (e) {

      return InterpretationsData.items;
    }
  }

  /// SAVE
  static Future<void>
      saveInterpretations(

    List<Interpretation> items,
  ) async {

    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      '${directory.path}/$fileName',
    );

    final jsonString =
        const JsonEncoder.withIndent(
      '  ',
    ).convert(

      items
          .map((e) => e.toJson())
          .toList(),
    );

    await file.writeAsString(
      jsonString,
    );
  }
}