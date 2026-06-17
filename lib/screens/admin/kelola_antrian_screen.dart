import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:e_antrian_klinik/models/antrian_model.dart';
import 'package:e_antrian_klinik/providers/antrian_provider.dart';

class KelolaAntrianScreen extends StatefulWidget {
  final AntrianModel? antrian;
  const KelolaAntrianScreen({super.key, this.antrian});

  @override
  State<KelolaAntrianScreen> createState() => _KelolaAntrianScreenState();
}

class _KelolaAntrianScreenState extends State<KelolaAntrianScreen> {
  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    await flutterTts.setLanguage("id-ID");
    await flutterTts.setSpeechRate(0.45);
    await flutterTts.setVolume(1.0);
  }

  @override
  void dispose() {
    flutterTts.stop(); // Hentikan suara jika layar ditutup
    super.dispose();
  }

  void _panggilSuaraAI(String nomor, String nama, String poli) async {
    await flutterTts.speak(
      "Nomor antrian $nomor, atas nama $nama, silakan menuju $poli",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Panggil Antrian",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal.shade700,
        foregroundColor: Colors.white,
      ),
      body: Consumer<AntrianProvider>(
        builder: (context, provider, child) {
          // 1. Cek jika data antrian dari parameter null
          if (widget.antrian == null) {
            return const Center(
              child: Text("Silakan pilih pasien dari daftar antrian."),
            );
          }

          // 2. Ambil data terbaru dari provider agar status selalu update
          final currentAntrian = provider.antrianList.firstWhere(
            (e) => e.id == widget.antrian!.id,
            orElse: () => widget.antrian!,
          );

          String formattedNomor =
              "A-${currentAntrian.nomor.toString().padLeft(3, '0')}";

          return Column(
            children: [
              // Header Info Antrian
              Container(
                width: double.infinity,
                color: Colors.teal.shade700,
                padding: const EdgeInsets.symmetric(
                  vertical: 32,
                  horizontal: 16,
                ),
                child: Column(
                  children: [
                    Text(
                      currentAntrian.status.toUpperCase(),
                      style: const TextStyle(color: Colors.white70),
                    ),
                    Text(
                      formattedNomor,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      currentAntrian.namaPasien,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    const SizedBox(height: 12),
                    Chip(
                      label: Text(currentAntrian.namaPoli),
                      backgroundColor: Colors.teal.shade50,
                    ),
                  ],
                ),
              ),

              // Tombol Aksi
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade600,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 54),
                        ),
                        onPressed: () {
                          provider.updateStatus(currentAntrian.id, "dipanggil");
                          _panggilSuaraAI(
                            formattedNomor,
                            currentAntrian.namaPasien,
                            currentAntrian.namaPoli,
                          );
                        },
                        icon: const Icon(Icons.volume_up),
                        label: const Text("Panggil Suara AI"),
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.teal.shade700,
                          minimumSize: const Size(double.infinity, 54),
                        ),
                        onPressed: () {
                          provider.updateStatus(currentAntrian.id, "selesai");
                          Navigator.pop(context);
                        },
                        child: const Text("Selesai / Lewati"),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
