import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Tambahkan ini
import 'package:e_antrian_klinik/screens/admin/admin_dashboard.dart';
import 'package:e_antrian_klinik/screens/admin/laporan_screen.dart';
import 'package:e_antrian_klinik/screens/auth/login_screen.dart';
import 'package:e_antrian_klinik/widgets/menu_card.dart';
import 'package:e_antrian_klinik/providers/antrian_provider.dart'; // Tambahkan ini
import 'package:e_antrian_klinik/models/antrian_model.dart';

class AdminMainScreen extends StatefulWidget {
  const AdminMainScreen({super.key});

  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildHubMenu(),
      AdminDashboard(onAntrianSelected: (antrian) {}),
      const LaporanScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (val) => setState(() => _index = val),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal.shade700,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Utama"),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: "Antrian"),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: "Rekap"),
        ],
      ),
    );
  }

  Widget _buildHubMenu() {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Admin Dashboard",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.teal.shade700,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false,
            ),
          ),
        ],
      ),
      body: Consumer<AntrianProvider>(
        builder: (context, provider, child) {
          final list = provider.antrianList;
          final menunggu = list.where((e) => e.status == "menunggu").length;
          final selesai = list.where((e) => e.status == "selesai").length;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Ringkasan Hari Ini",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                // --- KARTU STATISTIK ---
                Row(
                  children: [
                    _buildStatItem("Total", "${list.length}", Colors.blue),
                    const SizedBox(width: 16),
                    _buildStatItem("Menunggu", "$menunggu", Colors.orange),
                  ],
                ),
                const SizedBox(height: 24),
                // --- MENU GRID ---
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    MenuCard(
                      title: "Daftar Antrian",
                      icon: Icons.list,
                      iconColor: Colors.blue,
                      onTap: () => setState(() => _index = 1),
                    ),
                    MenuCard(
                      title: "Rekap Harian",
                      icon: Icons.analytics,
                      iconColor: Colors.purple,
                      onTap: () => setState(() => _index = 2),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Widget pendukung untuk Statistik
  Widget _buildStatItem(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
