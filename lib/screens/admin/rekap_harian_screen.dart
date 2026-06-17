import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_antrian_klinik/providers/antrian_provider.dart';

class RekapHarianScreen extends StatelessWidget {
  const RekapHarianScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Rekap Harian")),
      body: Consumer<AntrianProvider>(
        builder: (context, provider, child) {
          final list = provider.antrianList;

          // Menghitung jumlah per kategori
          int total = list.length;
          int menunggu = list.where((e) => e.status == "menunggu").length;
          int dipanggil = list.where((e) => e.status == "dipanggil").length;
          int selesai = list.where((e) => e.status == "selesai").length;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _buildStatCard("Total Pasien", total.toString(), Colors.blue),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        "Menunggu",
                        menunggu.toString(),
                        Colors.orange,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildStatCard(
                        "Selesai",
                        selesai.toString(),
                        Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Divider(),
                Expanded(
                  child: ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final item = list[index];
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text(item.nomor.toString()),
                        ),
                        title: Text(item.namaPasien),
                        subtitle: Text("Poli: ${item.namaPoli}"),
                        trailing: Chip(
                          label: Text(item.status),
                          backgroundColor: item.status == "selesai"
                              ? Colors.green.shade100
                              : Colors.grey.shade200,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
