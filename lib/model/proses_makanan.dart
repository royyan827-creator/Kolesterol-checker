// To parse this JSON data, do
//
//     final prosesMakanan = prosesMakananFromJson(jsonString);

import 'dart:convert';

ProsesMakanan prosesMakananFromJson(String str) => ProsesMakanan.fromJson(json.decode(str));

String prosesMakananToJson(ProsesMakanan data) => json.encode(data.toJson());

class ProsesMakanan {
    bool isSuccess;
    String message;
    Data data;

    ProsesMakanan({
        required this.isSuccess,
        required this.message,
        required this.data,
    });

    factory ProsesMakanan.fromJson(Map<String, dynamic> json) => ProsesMakanan(
        isSuccess: json["isSuccess"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "isSuccess": isSuccess,
        "message": message,
        "data": data.toJson(),
    };
}

class Data {
    int id;
    String nama;
    String kategori;
    String deskripsi;
    String manfaat;
    dynamic gambar;

    Data({
        required this.id,
        required this.nama,
        required this.kategori,
        required this.deskripsi,
        required this.manfaat,
        required this.gambar,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        nama: json["nama"],
        kategori: json["kategori"],
        deskripsi: json["deskripsi"],
        manfaat: json["manfaat"],
        gambar: json["gambar"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nama": nama,
        "kategori": kategori,
        "deskripsi": deskripsi,
        "manfaat": manfaat,
        "gambar": gambar,
    };
}
