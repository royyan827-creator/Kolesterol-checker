import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/getMakanan.dart';

class ListMakananScreen extends StatefulWidget {
  const ListMakananScreen({super.key});

  @override
  State<ListMakananScreen> createState() => _ListMakananScreenState();
}

class _ListMakananScreenState extends State<ListMakananScreen> {
  late Future<GetMakanan> futureMakanan;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController kategoriController = TextEditingController();
  final TextEditingController deskripsiController = TextEditingController();
  final TextEditingController manfaatController = TextEditingController();

  bool isAdmin = false;

  File? _selectedImage;

  Future<void> checkUserRole() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isAdmin = prefs.getString('role') == 'Admin';
    });
  }

  Future<GetMakanan> fetchMakanan() async {
    final response = await http.get(
      Uri.parse('http://192.168.210.66/kolestrol-cek/getMakanan.php'),
    );

    if (response.statusCode == 200) {
      return getMakananFromJson(response.body);
    } else {
      throw Exception('Gagal mengambil data makanan');
    }
  }

  Future<void> pickImage() async {
    final status = await Permission.photos.request();

    if (status.isGranted) {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 75,
      );

      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
        });
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Izin akses galeri ditolak')),
      );
    }
  }

  Future<void> tambahMakanan() async {
    var uri = Uri.parse(
      'http://192.168.210.66/kolestrol-cek/proses_makanan.php',
    );
    var request = http.MultipartRequest('POST', uri);

    request.fields['nama'] = namaController.text;
    request.fields['kategori'] = kategoriController.text;
    request.fields['deskripsi'] = deskripsiController.text;
    request.fields['manfaat'] = manfaatController.text;

    if (_selectedImage != null) {
      request.files.add(
        await http.MultipartFile.fromPath('gambar', _selectedImage!.path),
      );
    }

    final response = await request.send();

    if (response.statusCode == 200) {
      Navigator.pop(context); // Tutup modal
      setState(() {
        futureMakanan = fetchMakanan(); // Refresh data
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menambahkan data makanan')),
      );
    }
  }

  void showTambahMakananModal() {
    namaController.clear();
    kategoriController.clear();
    deskripsiController.clear();
    manfaatController.clear();
    _selectedImage = null;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Data Makanan'),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: namaController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Makanan',
                    ),
                    validator:
                        (value) => value!.isEmpty ? 'Nama wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: kategoriController,
                    decoration: const InputDecoration(labelText: 'Kategori'),
                    validator:
                        (value) =>
                            value!.isEmpty ? 'Kategori wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: deskripsiController,
                    decoration: const InputDecoration(labelText: 'Deskripsi'),
                  ),
                  TextFormField(
                    controller: manfaatController,
                    decoration: const InputDecoration(labelText: 'Manfaat'),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: pickImage,
                        icon: const Icon(Icons.image),
                        label: const Text('Pilih Gambar'),
                      ),
                      const SizedBox(width: 10),
                      _selectedImage != null
                          ? const Icon(Icons.check_circle, color: Colors.green)
                          : const Icon(Icons.cancel, color: Colors.red),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  tambahMakanan();
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    futureMakanan = fetchMakanan();
    checkUserRole(); // cek session saat layar dibuka
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Makanan')),
      body: FutureBuilder<GetMakanan>(
        future: futureMakanan,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Terjadi kesalahan: ${snapshot.error}'));
          }

          if (!snapshot.hasData || !snapshot.data!.isSuccess) {
            return const Center(child: Text('Data makanan tidak tersedia.'));
          }

          final makananList = snapshot.data!.data;

          return ListView.builder(
            itemCount: makananList.length,
            itemBuilder: (context, index) {
              final makanan = makananList[index];
              final imageUrl =
                  makanan.gambar != null
                      ? "http://192.168.210.66/kolestrol-cek/${makanan.gambar}"
                      : null;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading:
                      imageUrl != null
                          ? Image.network(
                            imageUrl,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          )
                          : const Icon(Icons.fastfood),
                  title: Text(makanan.nama),
                  subtitle: Text(
                    "Kategori: ${makanan.kategori}\nManfaat: ${makanan.manfaat}",
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton:
          isAdmin
              ? FloatingActionButton(
                onPressed: showTambahMakananModal,
                child: const Icon(Icons.add),
              )
              : null,
    );
  }
}
