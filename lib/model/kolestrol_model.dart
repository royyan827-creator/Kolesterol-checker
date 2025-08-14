// To parse this JSON data, do
//
//     final modelKolestrol = modelKolestrolFromJson(jsonString);

import 'dart:convert';

ModelKolestrol modelKolestrolFromJson(String str) =>
    ModelKolestrol.fromJson(json.decode(str));

String modelKolestrolToJson(ModelKolestrol data) =>
    json.encode(data.toJson());

class ModelKolestrol {
  bool isSuccess;
  String message;
  List<Datum> data;

  ModelKolestrol({
    required this.isSuccess,
    required this.message,
    required this.data,
  });

  factory ModelKolestrol.fromJson(Map<String, dynamic> json) => ModelKolestrol(
        isSuccess: json["isSuccess"],
        message: json["message"],
        data: json["data"] != null
            ? List<Datum>.from(json["data"].map((x) => Datum.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "isSuccess": isSuccess,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  int id;
  int totalKolesterol;
  int ldl;
  int hdl;
  int trigliserida;
  String kategoriLdl;
  String kategoriHdl;
  String kategoriTotal;
  String kategoriTri;
  String kategoriOverall;
  String keterangan;
  DateTime tglPeriksa;

  Datum({
    required this.id,
    required this.totalKolesterol,
    required this.ldl,
    required this.hdl,
    required this.trigliserida,
    required this.kategoriLdl,
    required this.kategoriHdl,
    required this.kategoriTotal,
    required this.kategoriTri,
    required this.kategoriOverall,
    required this.keterangan,
    required this.tglPeriksa,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        totalKolesterol: json["total_kolesterol"],
        ldl: json["ldl"],
        hdl: json["hdl"],
        trigliserida: json["trigliserida"],
        kategoriLdl: json["kategori_ldl"],
        kategoriHdl: json["kategori_hdl"],
        kategoriTotal: json["kategori_total"],
        kategoriTri: json["kategori_tri"],
        kategoriOverall: json["kategori_overall"],
        keterangan: json["keterangan"],
        tglPeriksa: DateTime.parse(json["tgl_periksa"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "total_kolesterol": totalKolesterol,
        "ldl": ldl,
        "hdl": hdl,
        "trigliserida": trigliserida,
        "kategori_ldl": kategoriLdl,
        "kategori_hdl": kategoriHdl,
        "kategori_total": kategoriTotal,
        "kategori_tri": kategoriTri,
        "kategori_overall": kategoriOverall,
        "keterangan": keterangan,
        "tgl_periksa":
            "${tglPeriksa.year.toString().padLeft(4, '0')}-${tglPeriksa.month.toString().padLeft(2, '0')}-${tglPeriksa.day.toString().padLeft(2, '0')}",
      };
}
