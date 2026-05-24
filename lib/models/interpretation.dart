class Interpretation {

  String potential;

  String gender;

  String ageGroup;

  String text;

  Interpretation({

    required this.potential,

    required this.gender,

    required this.ageGroup,

    required this.text,
  });

  /// TO JSON
  Map<String, dynamic> toJson() {

    return {

      "potential": potential,

      "gender": gender,

      "ageGroup": ageGroup,

      "text": text,
    };
  }

  /// FROM JSON
  factory Interpretation.fromJson(
    Map<String, dynamic> json,
  ) {

    return Interpretation(

      potential:
          json["potential"],

      gender:
          json["gender"],

      ageGroup:
          json["ageGroup"],

      text:
          json["text"],
    );
  }
}