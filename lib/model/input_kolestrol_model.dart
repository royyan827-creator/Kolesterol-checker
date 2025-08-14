// To parse this JSON data, do
//
//     final inputKolestrolModel = inputKolestrolModelFromJson(jsonString);

import 'dart:convert';

InputKolestrolModel inputKolestrolModelFromJson(String str) => InputKolestrolModel.fromJson(json.decode(str));

String inputKolestrolModelToJson(InputKolestrolModel data) => json.encode(data.toJson());

class InputKolestrolModel {
    int value;
    String message;
    Data data;

    InputKolestrolModel({
        required this.value,
        required this.message,
        required this.data,
    });

    factory InputKolestrolModel.fromJson(Map<String, dynamic> json) => InputKolestrolModel(
        value: json["value"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "value": value,
        "message": message,
        "data": data.toJson(),
    };
}

class Data {
    int id;
    int userId;
    int ldl;
    String kategoriLdl;
    int hdl;
    String kategoriHdl;
    int totalKolesterol;
    String kategoriTotal;
    int trigliserida;
    String kategoriTri;
    String kategoriOverall;
    Keterangan keterangan;
    DateTime tglPeriksa;

    Data({
        required this.id,
        required this.userId,
        required this.ldl,
        required this.kategoriLdl,
        required this.hdl,
        required this.kategoriHdl,
        required this.totalKolesterol,
        required this.kategoriTotal,
        required this.trigliserida,
        required this.kategoriTri,
        required this.kategoriOverall,
        required this.keterangan,
        required this.tglPeriksa,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        userId: json["user_id"],
        ldl: json["ldl"],
        kategoriLdl: json["kategori_ldl"],
        hdl: json["hdl"],
        kategoriHdl: json["kategori_hdl"],
        totalKolesterol: json["total_kolesterol"],
        kategoriTotal: json["kategori_total"],
        trigliserida: json["trigliserida"],
        kategoriTri: json["kategori_tri"],
        kategoriOverall: json["kategori_overall"],
        keterangan: Keterangan.fromJson(json["keterangan"]),
        tglPeriksa: DateTime.parse(json["tgl_periksa"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "ldl": ldl,
        "kategori_ldl": kategoriLdl,
        "hdl": hdl,
        "kategori_hdl": kategoriHdl,
        "total_kolesterol": totalKolesterol,
        "kategori_total": kategoriTotal,
        "trigliserida": trigliserida,
        "kategori_tri": kategoriTri,
        "kategori_overall": kategoriOverall,
        "keterangan": keterangan.toJson(),
        "tgl_periksa": "${tglPeriksa.year.toString().padLeft(4, '0')}-${tglPeriksa.month.toString().padLeft(2, '0')}-${tglPeriksa.day.toString().padLeft(2, '0')}",
    };
}

class Keterangan {
    String ldl;
    String hdl;
    String total;
    String tri;
    String overall;

    Keterangan({
        required this.ldl,
        required this.hdl,
        required this.total,
        required this.tri,
        required this.overall,
    });

    factory Keterangan.fromJson(Map<String, dynamic> json) => Keterangan(
        ldl: json["ldl"],
        hdl: json["hdl"],
        total: json["total"],
        tri: json["tri"],
        overall: json["overall"],
    );

    Map<String, dynamic> toJson() => {
        "ldl": ldl,
        "hdl": hdl,
        "total": total,
        "tri": tri,
        "overall": overall,
    };
}
