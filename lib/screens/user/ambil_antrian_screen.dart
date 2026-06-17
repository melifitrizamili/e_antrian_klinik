import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_antrian_klinik/providers/antrian_provider.dart';
import 'package:e_antrian_klinik/providers/poli_provider.dart';
import 'package:e_antrian_klinik/providers/auth_provider.dart';

class AmbilAntrianScreen extends StatefulWidget {
  final dynamic dataPasien;

  const AmbilAntrianScreen({super.key, this.dataPasien});

  @override
  State<AmbilAntrianScreen> createState() => _AmbilAntrianScreenState();
}

class _AmbilAntrianScreenState extends State<AmbilAntrianScreen> {
  final TextEditingController _namaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.dataPasien != null) {
      _namaController.text = widget.dataPasien['nama'] ?? "";
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "Ambil Antrian",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      // Menggunakan Consumer3 untuk memantau Antrian, Poli, dan Auth
      body: Consumer3<AntrianProvider, PoliProvider, AuthProvider>(
        builder: (context, antrian, poli, auth, child) {
          final selectedPoli = poli.selected;
          final currentUser = auth.currentUser;

          // Nama diambil otomatis dari akun login jika controller kosong
          if (_namaController.text.isEmpty && currentUser != null) {
            _namaController.text = currentUser.username;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text("Poli: ${selectedPoli?.nama ?? '-'}"),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _namaController,
                      readOnly: true, // Nama tidak bisa diedit karena otomatis
                      decoration: const InputDecoration(
                        labelText: "Nama Pasien",
                        border: OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Widget Estimasi Waktu
                    if (currentUser != null)
                      Card(
                        color: Colors.teal.shade50,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            antrian.getEstimasiWaktu(currentUser.id),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0D9AA5),
                            ),
                          ),
                        ),
                      ),

                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: selectedPoli == null
                          ? null
                          : () {
                              if (_namaController.text.trim().isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Nama tidak boleh kosong"),
                                  ),
                                );
                                return;
                              }

                              antrian.ambilAntrian(
                                namaPasien: _namaController.text.trim(),
                                namaPoli: selectedPoli.nama.trim(),
                                userId: currentUser!.id,
                              );

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Antrian berhasil diambil"),
                                ),
                              );
                              Navigator.pop(context);
                            },
                      child: const Text("Ambil Nomor Antrian"),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
