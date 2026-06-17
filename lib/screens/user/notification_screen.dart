import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/antrian_provider.dart';
import '../../providers/auth_provider.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = Provider.of<AuthProvider>(
      context,
      listen: false,
    ).currentUser?.id;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifikasi Antrian"),
        backgroundColor: const Color(0xFF0D9AA5),
      ),
      body: Consumer<AntrianProvider>(
        builder: (context, antrianProvider, child) {
          // Filter hanya antrian milik user yang sedang login
          final myNotifs = antrianProvider.antrianList
              .where((antrian) => antrian.userId == userId)
              .toList()
              .reversed // Tampilkan yang terbaru di atas
              .toList();

          if (myNotifs.isEmpty) {
            return const Center(child: Text("Belum ada riwayat notifikasi."));
          }

          return ListView.builder(
            itemCount: myNotifs.length,
            itemBuilder: (context, index) {
              final item = myNotifs[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: Icon(
                    item.status == 'selesai'
                        ? Icons.check_circle
                        : Icons.access_time,
                    color: item.status == 'selesai'
                        ? Colors.green
                        : Colors.orange,
                  ),
                  title: Text("Poli: ${item.namaPoli}"),
                  subtitle: Text("Status: ${item.status.toUpperCase()}"),
                  trailing: Text("A-${item.nomor.toString().padLeft(3, '0')}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
