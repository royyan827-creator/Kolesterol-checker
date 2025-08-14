import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../model/kolestrol_chart_model.dart';

class ChartScreen extends StatefulWidget {
  const ChartScreen({super.key});

  @override
  _ChartScreenState createState() => _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> {
  String _selectedRange = 'Mingguan';
  List<FlSpot> _chartData = [];
  bool _isLoading = true;
  int? _userId;
  List<Datum> _rawData = [];

  @override
  void initState() {
    super.initState();
    _loadUserSession();
  }

  Future<void> _loadUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    final idFromPrefs = prefs.getInt('id');
    if (idFromPrefs != null) {
      setState(() {
        _userId = idFromPrefs;
      });
      await fetchChartData();
    } else {
      setState(() {
        _isLoading = false;
      });
      print('User ID tidak ditemukan di SharedPreferences');
    }
  }

  Future<void> fetchChartData() async {
    if (_userId == null) return;

    setState(() {
      _isLoading = true;
    });

    final url = Uri.parse(
      'http://192.168.210.66/kolestrol-cek/getKolestrolChart.php'
      '?filter=$_selectedRange&user_id=$_userId',
    );

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final model = modelKolestrolChartFromJson(response.body);

        if (model.isSuccess) {
          _rawData = model.data;
          List<FlSpot> spots = [];
          for (int i = 0; i < _rawData.length; i++) {
            final yValue = _rawData[i].totalKolesterol;
            spots.add(FlSpot(i.toDouble(), yValue));
          }
          setState(() {
            _chartData = spots;
          });
        } else {
          print('API gagal: ${model.message}');
          setState(() {
            _chartData = [];
          });
        }
      } else {
        print('Server error: ${response.statusCode}');
      }
    } catch (e) {
      print('Fetch error: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _changeRange(String range) {
    setState(() {
      _selectedRange = range;
    });
    fetchChartData();
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = Colors.red.shade400;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ToggleButtons(
              borderRadius: BorderRadius.circular(20),
              isSelected: [
                _selectedRange == 'Mingguan',
                _selectedRange == 'Bulanan',
              ],
              onPressed: (index) {
                _changeRange(['Mingguan', 'Bulanan'][index]);
              },
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text('Mingguan'),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text('Bulanan'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child:
                  _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : _chartData.isEmpty
                      ? const Center(child: Text('Tidak ada data'))
                      : LineChart(
                        LineChartData(
                          minY: 0,
                          lineBarsData: [
                            LineChartBarData(
                              spots: _chartData,
                              isCurved: true,
                              barWidth: 3,
                              color: accentColor,
                              dotData: const FlDotData(show: true),
                              belowBarData: BarAreaData(
                                show: true,
                                color: accentColor.withOpacity(0.2),
                              ),
                            ),
                          ],
                          titlesData: FlTitlesData(
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                interval: 1,
                                getTitlesWidget: (value, meta) {
                                  final index = value.toInt();
                                  if (index < 0 || index >= _rawData.length) {
                                    return const Text('');
                                  }
                                  final date =
                                      _rawData[index].tglPeriksa.toLocal();
                                  final label = "${date.day}/${date.month}";
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Text(
                                      label,
                                      style: const TextStyle(fontSize: 10),
                                    ),
                                  );
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                interval: 10,
                                getTitlesWidget:
                                    (value, meta) => Text(
                                      value.toInt().toString(),
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                reservedSize: 40,
                              ),
                            ),
                            topTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            rightTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                          ),
                          gridData: const FlGridData(show: true),
                          borderData: FlBorderData(
                            show: true,
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                        ),
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
