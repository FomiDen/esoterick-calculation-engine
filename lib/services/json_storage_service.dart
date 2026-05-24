import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import '../models/interpretation.dart';

class JsonStorageService {

  static const fileName =
      "interpretations.json";

  /// load
  static Future<List<Interpretation>>
      loadInterpretations() async {

    final dir =
        await getApplicationDocumentsDirectory();

    final file =
        File("${dir.path}/$fileName");

    String jsonString;

    /// если уже есть сохранённый файл
    if (await file.exists()) {

      jsonString =
          await file.readAsString();

    } else {

      /// первая загрузка из assets
      jsonString = await rootBundle.loadString(
        "assets/data/interpretations.json",
      );

      await file.writeAsString(jsonString);
    }

    final List decoded =
        jsonDecode(jsonString);

    return decoded
        .map(
          (e) => Interpretation.fromJson(e),
        )
        .toList();
  }

  /// save
  static Future<void>
      saveInterpretations(
    List<Interpretation> items,
  ) async {

    final dir =
        await getApplicationDocumentsDirectory();

    final file =
        File("${dir.path}/$fileName");

    final jsonString = jsonEncode(

      items
          .map((e) => e.toJson())
          .toList(),
    );

    await file.writeAsString(jsonString);
  }
}