// To parse this JSON data, do
//
//     final getMakanan = getMakananFromJson(jsonString);

import 'dart:convert';

GetMakanan getMakananFromJson(String str) => GetMakanan.fromJson(json.decode(str));

String getMakananToJson(GetMakanan data) => json.encode(data.toJson());

class GetMakanan {
    bool isSuccess;
    String message;
    List<Datum> data;

    GetMakanan({
        required this.isSuccess,
        required this.message,
        required this.data,
    });

    factory GetMakanan.fromJson(Map<String, dynamic> json) => GetMakanan(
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
    String kategori;
    String deskripsi;
    String manfaat;
    String? gambar;
    DateTime createdAt;

    Datum({
        required this.id,
        required this.nama,
        required this.kategori,
        required this.deskripsi,
        required this.manfaat,
        required this.gambar,
        required this.createdAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        nama: json["nama"],
        kategori: json["kategori"],
        deskripsi: json["deskripsi"],
        manfaat: json["manfaat"],
        gambar: json["gambar"],
        createdAt: DateTime.parse(json["created_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nama": nama,
        "kategori": kategori,
        "deskripsi": deskripsi,
        "manfaat": manfaat,
        "gambar": gambar,
        "created_at": createdAt.toIso8601String(),
    };
}
