import 'package:flutter/material.dart';
import 'package:kolestrol_checker/uiscreen/data_makanan.dart';
import 'package:kolestrol_checker/uiscreen/data_olahraga.dart';

class ListMakananOlahraga extends StatelessWidget {
  const ListMakananOlahraga({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // Custom TabBar di atas
              Material(
                color: Colors.blue.shade700,
                child: TabBar(
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white70,
                  indicatorColor: Colors.white,
                  tabs: const [
                    Tab(text: 'Makanan'),
                    Tab(text: 'Olahraga'),
                  ],
                ),
              ),
              // Isi untuk masing-masing tab
              Expanded(
                child: TabBarView(
                  children: [
                    ListMakananScreen(),
                    ListOlahragaScreen(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
