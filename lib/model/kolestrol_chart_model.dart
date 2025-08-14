// To parse this JSON data, do
//
//     final modelKolestrolChart = modelKolestrolChartFromJson(jsonString);

import 'dart:convert';

ModelKolestrolChart modelKolestrolChartFromJson(String str) =>
    ModelKolestrolChart.fromJson(json.decode(str));

class ModelKolestrolChart {
  bool isSuccess;
  String message;
  List<Datum> data;

  ModelKolestrolChart({
    required this.isSuccess,
    required this.message,
    required this.data,
  });

  factory ModelKolestrolChart.fromJson(Map<String, dynamic> json) =>
      ModelKolestrolChart(
        isSuccess: json["isSuccess"],
        message: json["message"],
        data:
            json["data"] == null
                ? []
                : List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );
}

class Datum {
  int id;
  double ldl;
  double hdl;
  double totalKolesterol;
  double trigliserida;
  String kategoriOverall;
  DateTime tglPeriksa;

  Datum({
    required this.id,
    required this.ldl,
    required this.hdl,
    required this.totalKolesterol,
    required this.trigliserida,
    required this.kategoriOverall,
    required this.tglPeriksa,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    ldl: (json["ldl"] as num).toDouble(),
    hdl: (json["hdl"] as num).toDouble(),
    totalKolesterol: (json["total_kolesterol"] as num).toDouble(),
    trigliserida: (json["trigliserida"] as num).toDouble(),
    kategoriOverall: json["kategori_overall"],
    tglPeriksa: DateTime.parse(json["tgl_periksa"]),
  );
}
