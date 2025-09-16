import 'dart:convert';

GetBatchModels getBatchModelsFromJson(String str) =>
    GetBatchModels.fromJson(json.decode(str));

class GetBatchModels {
  String message;
  List<BatchDatum> data;

  GetBatchModels({required this.message, required this.data});

  factory GetBatchModels.fromJson(Map<String, dynamic> json) => GetBatchModels(
    message: json["message"],
    data: List<BatchDatum>.from(
      json["data"].map((x) => BatchDatum.fromJson(x)),
    ),
  );
}

class BatchDatum {
  int id;
  String batchKe;
  String startDate;
  String endDate;
  List<TrainingInBatch> trainings;

  BatchDatum({
    required this.id,
    required this.batchKe,
    required this.startDate,
    required this.endDate,
    required this.trainings,
  });

  factory BatchDatum.fromJson(Map<String, dynamic> json) => BatchDatum(
    id: json["id"],
    batchKe: json["batch_ke"],
    startDate: json["start_date"],
    endDate: json["end_date"],
    trainings: List<TrainingInBatch>.from(
      json["trainings"].map((x) => TrainingInBatch.fromJson(x)),
    ),
  );
}

class TrainingInBatch {
  int id;
  String title;

  TrainingInBatch({required this.id, required this.title});

  factory TrainingInBatch.fromJson(Map<String, dynamic> json) =>
      TrainingInBatch(id: json["id"], title: json["title"]);
}
