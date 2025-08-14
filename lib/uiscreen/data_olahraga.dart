import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/getOlahraga.dart';

class ListOlahragaScreen extends StatefulWidget {
  const ListOlahragaScreen({super.key});

  @override
  State<ListOlahragaScreen> createState() => _ListOlahragaScreenState();
}

class _ListOlahragaScreenState extends State<ListOlahragaScreen> {
  late Future<GetOlahraga> futureOlahraga;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController jenisController = TextEditingController();
  final TextEditingController durasiController = TextEditingController();
  final TextEditingController manfaatController = TextEditingController();
  File? _selectedImage;

  bool isAdmin = false;

  Future<void> checkUserRole() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  setState(() {
    isAdmin = prefs.getString('role') == 'Admin';
  });
}


  Future<GetOlahraga> fetchOlahraga() async {
    final response = await http.get(Uri.parse('http://192.168.210.66/kolestrol-cek/getOlahraga.php'));

    if (response.statusCode == 200) {
      return getOlahragaFromJson(response.body);
    } else {
      throw Exception('Gagal mengambil data olahraga');
    }
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 75);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> tambahOlahraga() async {
    var uri = Uri.parse('http://192.168.210.66/kolestrol-cek/proses_olahraga.php');
    var request = http.MultipartRequest('POST', uri);

    request.fields['nama'] = namaController.text;
    request.fields['jenis'] = jenisController.text;
    request.fields['durasi'] = durasiController.text;
    request.fields['manfaat'] = manfaatController.text;

    if (_selectedImage != null) {
      request.files.add(await http.MultipartFile.fromPath('gambar', _selectedImage!.path));
    }

    final response = await request.send();

    if (response.statusCode == 200) {
      Navigator.pop(context);
      setState(() {
        futureOlahraga = fetchOlahraga();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menambahkan data olahraga')),
      );
    }
  }

  void showTambahOlahragaModal() {
    namaController.clear();
    jenisController.clear();
    durasiController.clear();
    manfaatController.clear();
    _selectedImage = null;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Data Olahraga'),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: namaController,
                    decoration: const InputDecoration(labelText: 'Nama Olahraga'),
                    validator: (value) => value!.isEmpty ? 'Nama wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: jenisController,
                    decoration: const InputDecoration(labelText: 'Jenis Olahraga'),
                    validator: (value) => value!.isEmpty ? 'Jenis wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: durasiController,
                    decoration: const InputDecoration(labelText: 'Durasi'),
                    validator: (value) => value!.isEmpty ? 'Durasi wajib diisi' : null,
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
                  tambahOlahraga();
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
    futureOlahraga = fetchOlahraga();
    checkUserRole();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Olahraga')),
      body: FutureBuilder<GetOlahraga>(
        future: futureOlahraga,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Terjadi kesalahan: ${snapshot.error}'));
          }

          if (!snapshot.hasData || !snapshot.data!.isSuccess) {
            return const Center(child: Text('Data olahraga tidak tersedia.'));
          }

          final olahragaList = snapshot.data!.data;

          return ListView.builder(
            itemCount: olahragaList.length,
            itemBuilder: (context, index) {
              final olahraga = olahragaList[index];
              final imageUrl = olahraga.gambar != null
                  ? "http://192.168.210.66/kolestrol-cek/${olahraga.gambar}"
                  : null;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: imageUrl != null
                      ? Image.network(imageUrl, width: 60, height: 60, fit: BoxFit.cover)
                      : const Icon(Icons.fitness_center),
                  title: Text(olahraga.nama),
                  subtitle: Text("Jenis: ${olahraga.jenis}\nDurasi: ${olahraga.durasi}\nManfaat: ${olahraga.manfaat}"),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: isAdmin
    ? FloatingActionButton(
        onPressed: showTambahOlahragaModal,
        child: const Icon(Icons.add),
      )
    : null,

    );
  }
}
