// To parse this JSON data, do
//
//     final prosesOlahraga = prosesOlahragaFromJson(jsonString);

import 'dart:convert';

ProsesOlahraga prosesOlahragaFromJson(String str) => ProsesOlahraga.fromJson(json.decode(str));

String prosesOlahragaToJson(ProsesOlahraga data) => json.encode(data.toJson());

class ProsesOlahraga {
    bool isSuccess;
    String message;
    Data data;

    ProsesOlahraga({
        required this.isSuccess,
        required this.message,
        required this.data,
    });

    factory ProsesOlahraga.fromJson(Map<String, dynamic> json) => ProsesOlahraga(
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
    String jenis;
    String deskripsi;
    String durasi;
    String manfaat;
    dynamic gambar;

    Data({
        required this.id,
        required this.nama,
        required this.jenis,
        required this.deskripsi,
        required this.durasi,
        required this.manfaat,
        required this.gambar,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        nama: json["nama"],
        jenis: json["jenis"],
        deskripsi: json["deskripsi"],
        durasi: json["durasi"],
        manfaat: json["manfaat"],
        gambar: json["gambar"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nama": nama,
        "jenis": jenis,
        "deskripsi": deskripsi,
        "durasi": durasi,
        "manfaat": manfaat,
        "gambar": gambar,
    };
}
