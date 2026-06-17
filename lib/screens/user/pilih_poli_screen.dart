import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/poli_provider.dart';
import 'ambil_antrian_screen.dart';

class PilihPoliScreen extends StatelessWidget {
  // Menambahkan variabel ini adalah kunci agar fungsi scan & mandiri bisa jalan
  final dynamic dataPasien;

  const PilihPoliScreen({super.key, this.dataPasien});

  @override
  Widget build(BuildContext context) {
    final poliProvider = Provider.of<PoliProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "Pilih Layanan Poli",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: poliProvider.list.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final poli = poliProvider.list[index];

          return InkWell(
            onTap: () {
              poliProvider.pilihPoli(poli);
              // Meneruskan dataPasien ke layar selanjutnya
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AmbilAntrianScreen(dataPasien: dataPasien),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.local_hospital,
                      color: Colors.teal.shade700,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      poli.nama,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Colors.grey.shade400),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
