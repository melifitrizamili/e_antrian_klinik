import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart'; // Pastikan package ini terinstall
import '../../providers/antrian_provider.dart';
import '../../models/antrian_model.dart';

class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Bulanan"),
        backgroundColor: const Color(0xFF0D9AA5),
        foregroundColor: Colors.white,
      ),
      body: Consumer<AntrianProvider>(
        builder: (context, provider, child) {
          // 1. Filter hanya antrian yang statusnya 'selesai'
          final riwayatList = provider.antrianList
              .where((e) => e.status == 'selesai')
              .toList();

          if (riwayatList.isEmpty) {
            return const Center(child: Text("Belum ada riwayat"));
          }

          // 2. Kelompokkan data berdasarkan Bulan-Tahun
          final Map<String, List<AntrianModel>> groupedRiwayat = {};

          // Mengurutkan dari yang terbaru ke terlama
          riwayatList.sort((a, b) => b.tanggal.compareTo(a.tanggal));

          for (var item in riwayatList) {
            // Contoh format: "Juni 2026"
            String bulanTahun = DateFormat(
              'MMMM yyyy',
              'id_ID',
            ).format(item.tanggal);
            if (!groupedRiwayat.containsKey(bulanTahun)) {
              groupedRiwayat[bulanTahun] = [];
            }
            groupedRiwayat[bulanTahun]!.add(item);
          }

          // 3. Tampilkan list dengan header per bulan
          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: groupedRiwayat.keys.length,
            itemBuilder: (context, index) {
              String bulanTahun = groupedRiwayat.keys.elementAt(index);
              List<AntrianModel> listPerBulan = groupedRiwayat[bulanTahun]!;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Bulan
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 5,
                    ),
                    child: Text(
                      bulanTahun.toUpperCase(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D9AA5),
                      ),
                    ),
                  ),
                  // List Antrian di bulan tersebut
                  ...listPerBulan.map(
                    (antrian) => Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                        ),
                        title: Text(
                          "Antrian ${antrian.nomor} - ${antrian.namaPoli}",
                        ),
                        subtitle: Text(
                          "Pasien: ${antrian.namaPasien}\nTanggal: ${DateFormat('dd MMM yyyy').format(antrian.tanggal)}",
                        ),
                        isThreeLine: true,
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
