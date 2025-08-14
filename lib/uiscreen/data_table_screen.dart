import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:kolestrol_checker/uiscreen/list_makanan_olahraga.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/kolestrol_model.dart';
import 'package:intl/intl.dart';
// Ganti dengan path sesuai struktur project-mu

class DataTableScreen extends StatefulWidget {
  const DataTableScreen({super.key});

  @override
  _DataTableScreenState createState() => _DataTableScreenState();
}

class _DataTableScreenState extends State<DataTableScreen> {
  late Future<List<Datum>> _futureData;

  final _formKey = GlobalKey<FormState>();
  final _ldlController = TextEditingController();
  final _hdlController = TextEditingController();
  final _trigliseridaController = TextEditingController();
  final _totalKolesterolController = TextEditingController();
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _futureData = _fetchPemeriksaanData();
  }

  Future<List<Datum>> _fetchPemeriksaanData() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('id');

    if (userId == null) throw Exception('User tidak login');

    final url = Uri.parse(
      'http://192.168.210.66/kolestrol-cek/getKolestrol.php?user_id=$userId',
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final kolestrolModel = modelKolestrolFromJson(response.body);
      return kolestrolModel.data;
    } else {
      throw Exception('Gagal memuat data: ${response.statusCode}');
    }
  }

  void _showKategoriDialog(BuildContext context, Datum data) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('LDL: ${data.kategoriLdl}'),
                Text('HDL: ${data.kategoriHdl}'),
                Text('Total Kolesterol: ${data.kategoriTotal}'),
                Text('Trigliserida: ${data.kategoriTri}'),
                const Divider(),
                const Text(
                  'Kategori Overall:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(data.kategoriOverall),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Tutup'),
              ),
            ],
          ),
    );
  }

  void _showInputModal() {
    _ldlController.clear();
    _hdlController.clear();
    _trigliseridaController.clear();
    _totalKolesterolController.clear();
    _selectedDate = null;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              left: 20,
              right: 20,
              top: 20,
            ),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Text(
                      'Input Data Kolesterol',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      controller: _ldlController,
                      decoration: const InputDecoration(
                        labelText: 'LDL',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (val) => val!.isEmpty ? 'Isi LDL' : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _hdlController,
                      decoration: const InputDecoration(
                        labelText: 'HDL',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (val) => val!.isEmpty ? 'Isi HDL' : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _trigliseridaController,
                      decoration: const InputDecoration(
                        labelText: 'Trigliserida',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator:
                          (val) => val!.isEmpty ? 'Isi Trigliserida' : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _totalKolesterolController,
                      decoration: const InputDecoration(
                        labelText: 'Total Kolesterol',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator:
                          (val) => val!.isEmpty ? 'Isi Total Kolesterol' : null,
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _selectedDate == null
                                ? 'Pilih Tanggal Pemeriksaan'
                                : 'Tanggal: ${DateFormat('yyyy-MM-dd').format(_selectedDate!)}',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        TextButton.icon(
                          icon: const Icon(Icons.calendar_today),
                          label: const Text('Pilih Tanggal'),
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2100),
                            );
                            if (picked != null) {
                              setState(() {
                                _selectedDate = picked;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.save),
                        onPressed: _submitData,
                        label: const Text('Simpan Data'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
    );
  }

  void _showRekomendasiDialog(String kategori) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Perhatian!'),
            content: Text(
              'Status kolesterol Anda saat ini adalah "$kategori". '
              'Disarankan untuk memperhatikan pola makan dan gaya hidup.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Tutup'),
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.restaurant_menu),
                label: const Text('Lihat Makanan dan Olahraga'),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ListMakananOlahraga()),
                  );
                },
              ),
            ],
          ),
    );
  }

  void _showPesanNormal(String kategori) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Kondisi Kolesterol Anda'),
          content: Text(
            'Kategori: $kategori\n\nSelamat! Kadar kolesterol Anda normal.\nTetap jaga pola makan, olahraga rutin, dan gaya hidup sehat ya!',
          ),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  void _submitData() async {
    if (!_formKey.currentState!.validate() || _selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap lengkapi semua data termasuk tanggal'),
        ),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('id');

    if (userId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('User tidak ditemukan')));
      return;
    }

    final response = await http.post(
      Uri.parse('http://192.168.210.66/kolestrol-cek/inputKolestrol.php'),
      body: {
        'user_id': userId.toString(),
        'ldl': _ldlController.text,
        'hdl': _hdlController.text,
        'trigliserida': _trigliseridaController.text,
        'total_kolesterol': _totalKolesterolController.text,
        'tgl_periksa': DateFormat('yyyy-MM-dd').format(_selectedDate!),
      },
    );

    final resData = jsonDecode(response.body);

    if (resData['value'] == 1) {
      Navigator.pop(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(resData['message'])));
      setState(() {
        _futureData = _fetchPemeriksaanData();
      });

      final kategori =
          resData['data']?['kategori_overall']?.toString().toLowerCase() ?? '';

      if (kategori.contains('perlu perhatian') ||
          kategori.contains('tinggi') ||
          kategori.contains('gawat')) {
        _showRekomendasiDialog(resData['data']['kategori_overall']);
      } else if (kategori.contains('normal')) {
        _showPesanNormal(resData['data']['kategori_overall']);
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(resData['message'] ?? 'Gagal menyimpan data')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Datum>>(
        future: _futureData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Terjadi kesalahan: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  const Text(
                    'Belum ada data pemeriksaan',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Silakan tambahkan data pertama Anda.',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: _showInputModal,
                    icon: const Icon(Icons.add),
                    label: const Text('Tambah Data'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade400,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          final dataList = snapshot.data!;

          return SingleChildScrollView(
            scrollDirection:
                Axis.vertical, // Scroll vertikal untuk melihat semua baris
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal, // Scroll horizontal untuk kolom
              child: DataTable(
                columnSpacing: 24,
                headingRowColor: MaterialStateProperty.all(
                  Colors.blue.shade100,
                ),
                border: TableBorder.all(color: Colors.grey.shade300),
                columns: const [
                  DataColumn(label: Text('Tanggal')),
                  DataColumn(label: Text('LDL')),
                  DataColumn(label: Text('HDL')),
                  DataColumn(label: Text('Total')),
                  DataColumn(label: Text('Trigliserida')),
                ],
                rows:
                    dataList.map((data) {
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              data.tglPeriksa.toLocal().toString().split(
                                ' ',
                              )[0],
                            ),
                          ),
                          DataCell(Text(data.ldl.toString())),
                          DataCell(Text(data.hdl.toString())),
                          DataCell(Text(data.totalKolesterol.toString())),
                          DataCell(Text(data.trigliserida.toString())),
                        ],
                        onSelectChanged: (selected) {
                          if (selected ?? false) {
                            _showKategoriDialog(context, data);
                          }
                        },
                      );
                    }).toList(),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showInputModal,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Data'),
        backgroundColor: Colors.blue.shade400,
      ),
    );
  }
}
