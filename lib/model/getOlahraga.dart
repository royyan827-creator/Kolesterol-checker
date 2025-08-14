// To parse this JSON data, do
//
//     final getOlahraga = getOlahragaFromJson(jsonString);

import 'dart:convert';

GetOlahraga getOlahragaFromJson(String str) => GetOlahraga.fromJson(json.decode(str));

String getOlahragaToJson(GetOlahraga data) => json.encode(data.toJson());

class GetOlahraga {
    bool isSuccess;
    String message;
    List<Datum> data;

    GetOlahraga({
        required this.isSuccess,
        required this.message,
        required this.data,
    });

    factory GetOlahraga.fromJson(Map<String, dynamic> json) => GetOlahraga(
        isSuccess: json["isSuccess"],
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "isSuccess": isSuccess,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class Datum {
    int id;
    String nama;
    String jenis;
    String deskripsi;
    String durasi;
    String manfaat;
    dynamic gambar;
    DateTime createdAt;

    Datum({
        required this.id,
        required this.nama,
        required this.jenis,
        required this.deskripsi,
        required this.durasi,
        required this.manfaat,
        required this.gambar,
        required this.createdAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        nama: json["nama"],
        jenis: json["jenis"],
        deskripsi: json["deskripsi"],
        durasi: json["durasi"],
        manfaat: json["manfaat"],
        gambar: json["gambar"],
        createdAt: DateTime.parse(json["created_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nama": nama,
        "jenis": jenis,
        "deskripsi": deskripsi,
        "durasi": durasi,
        "manfaat": manfaat,
        "gambar": gambar,
        "created_at": createdAt.toIso8601String(),
    };
}
