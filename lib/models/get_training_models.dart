// To parse this JSON data, do
//
//     final getTrainingModels = getTrainingModelsFromJson(jsonString);

import 'dart:convert';

GetTrainingModels getTrainingModelsFromJson(String str) =>
    GetTrainingModels.fromJson(json.decode(str));

String getTrainingModelsToJson(GetTrainingModels data) =>
    json.encode(data.toJson());

class GetTrainingModels {
  String message;
  List<Datum> data;

  GetTrainingModels({required this.message, required this.data});

  factory GetTrainingModels.fromJson(Map<String, dynamic> json) =>
      GetTrainingModels(
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  int id;
  String title;

  Datum({required this.id, required this.title});

  factory Datum.fromJson(Map<String, dynamic> json) =>
      Datum(id: json["id"], title: json["title"]);

  Map<String, dynamic> toJson() => {"id": id, "title": title};
}
