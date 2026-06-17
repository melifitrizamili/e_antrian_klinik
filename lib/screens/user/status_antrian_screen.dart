import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/antrian_provider.dart';
import '../../models/antrian_model.dart';

class StatusAntrianScreen extends StatelessWidget {
  const StatusAntrianScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Status Antrian"),
        backgroundColor: const Color(0xFF0D9AA5),
        foregroundColor: Colors.white,
      ),
      body: Consumer<AntrianProvider>(
        builder: (context, provider, child) {
          if (provider.antrianList.isEmpty) {
            return const Center(child: Text("Belum ada antrian"));
          }

          // Logika Pengelompokan berdasarkan namaPoli
          final Map<String, List<AntrianModel>> groupedAntrian = {};
          for (var item in provider.antrianList) {
            if (item.status != 'selesai') {
              if (!groupedAntrian.containsKey(item.namaPoli)) {
                groupedAntrian[item.namaPoli] = [];
              }
              groupedAntrian[item.namaPoli]!.add(item);
            }
          }

          if (groupedAntrian.isEmpty) {
            return const Center(child: Text("Tidak ada antrian aktif"));
          }

          return ListView(
            padding: const EdgeInsets.all(10),
            children: groupedAntrian.entries.map((entry) {
              String namaPoli = entry.key;
              List<AntrianModel> antrianDiPoli = entry.value;

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ExpansionTile(
                  leading: const Icon(
                    Icons.local_hospital,
                    color: Color(0xFF0D9AA5),
                  ),
                  title: Text(
                    namaPoli,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("${antrianDiPoli.length} antrian aktif"),
                  children: antrianDiPoli.map((antrian) {
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(
                          0xFF0D9AA5,
                        ).withOpacity(0.1),
                        child: Text("${antrian.nomor}"),
                      ),
                      title: Text(antrian.namaPasien),
                      subtitle: Text("Status: ${antrian.status}"),
                      trailing: const Icon(Icons.chevron_right),
                    );
                  }).toList(),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
