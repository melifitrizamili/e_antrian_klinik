import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/antrian_provider.dart';

class LaporanScreen extends StatelessWidget {
  const LaporanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Menggunakan Consumer agar data update otomatis jika ada perubahan di provider
    return Scaffold(
      appBar: AppBar(
        title: const Text("Laporan", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal.shade700,
        elevation: 0,
      ),
      body: Consumer<AntrianProvider>(
        builder: (context, provider, child) {
          final total = provider.antrianList.length;
          final selesai = provider.antrianList
              .where((e) => e.status == "selesai")
              .length;
          final menunggu = provider.antrianList
              .where((e) => e.status == "menunggu")
              .length;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Text(
                    "Ringkasan Statistik",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _card("Total Antrian", total, Icons.receipt_long, Colors.blue),
                _card("Menunggu", menunggu, Icons.schedule, Colors.orange),
                _card("Selesai", selesai, Icons.check_circle, Colors.green),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _card(String title, int value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: Text(
          "$value",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}
