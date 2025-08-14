import 'package:flutter/material.dart';
import 'list_makanan_olahraga.dart';
import 'chart_screen.dart';
import 'data_table_screen.dart';
import 'profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    ChartScreen(),
    DataTableScreen(),
    ListMakananOlahraga(),
    ProfileScreen(),
  ];

  final List<String> _titles = [
    'Grafik Kolesterol',
    'Data Kolesterol',
    'List Makanan dan Olahraga',
    'Profil Pengguna',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Icon _navIcon(IconData icon, bool selected) {
    return Icon(icon, color: selected ? Colors.blue.shade700 : Colors.grey);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        centerTitle: true,
        backgroundColor: Colors.blue.shade400,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 0), // Atur sesuai kebutuhan
          child: _screens[_selectedIndex],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue.shade400,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        items: [
          BottomNavigationBarItem(
            icon: _navIcon(Icons.show_chart, _selectedIndex == 0),
            label: 'Grafik',
          ),
          BottomNavigationBarItem(
            icon: _navIcon(Icons.table_chart, _selectedIndex == 1),
            label: 'Data',
          ),
          BottomNavigationBarItem(
            icon: _navIcon(Icons.list, _selectedIndex == 2),
            label: 'List',
          ),
          BottomNavigationBarItem(
            icon: _navIcon(Icons.person, _selectedIndex == 3),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
