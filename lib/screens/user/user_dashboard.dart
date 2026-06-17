import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/antrian_provider.dart';
import '../../models/antrian_model.dart';
import '../../widgets/menu_card.dart';
import 'pilih_poli_screen.dart';
import 'status_antrian_screen.dart';
import 'riwayat_screen.dart';
import 'profile_screen.dart';
import 'scan_ktp_screen.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final user = auth.currentUser;
    String namaUser = user?.username ?? "Pasien";
    String userId = user?.id ?? "";

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D9AA5),
        foregroundColor: Colors.white,
        title: const Text("Dashboard Pasien"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              auth.logout();
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFF0D9AA5),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Halo, $namaUser 👋",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // Card Antrian
            Consumer<AntrianProvider>(
              builder: (context, antrianProvider, child) {
                final myAntrian = antrianProvider.antrianList.firstWhere(
                  (e) => e.userId == userId && e.status != 'selesai',
                  orElse: () => AntrianModel(
                    id: 0,
                    nomor: 0,
                    namaPasien: '-',
                    nik: '-',
                    namaPoli: '-',
                    status: 'Kosong',
                    userId: '',
                    tanggal: DateTime.now(),
                  ),
                );
                bool hasAntrian = myAntrian.id != 0;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(color: Colors.grey.shade300, blurRadius: 8),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoColumn(
                        "Poli",
                        hasAntrian ? myAntrian.namaPoli : "-",
                      ),
                      _buildInfoColumn(
                        "Nomor",
                        hasAntrian
                            ? "A-${myAntrian.nomor.toString().padLeft(3, '0')}"
                            : "-",
                      ),
                      _buildInfoColumn(
                        "Status",
                        hasAntrian ? myAntrian.status : "-",
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Menu Grid
            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  MenuCard(
                    title: "Pilih Poli",
                    icon: Icons.local_hospital,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PilihPoliScreen(),
                      ),
                    ),
                  ),
                  MenuCard(
                    title: "Status Antrian",
                    icon: Icons.list_alt,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const StatusAntrianScreen(),
                      ),
                    ),
                  ),
                  MenuCard(
                    title: "Scan KTP Pasien",
                    icon: Icons.qr_code_scanner,
                    onTap: () async {
                      final hasilScan = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ScanKtpScreen(),
                        ),
                      );
                      if (hasilScan != null && context.mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PilihPoliScreen(dataPasien: hasilScan),
                          ),
                        );
                      }
                    },
                  ),
                  MenuCard(
                    title: "Riwayat",
                    icon: Icons.history,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RiwayatScreen(),
                      ),
                    ),
                  ),
                  MenuCard(
                    title: "Profile",
                    icon: Icons.person,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfileScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}
