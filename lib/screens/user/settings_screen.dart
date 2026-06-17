import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/settings_provider.dart'; // Pastikan path ini benar

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Kita memanggil provider untuk memantau perubahan
    final settings = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pengaturan"),
        backgroundColor: const Color(0xFF0D9AA5),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          // Grup Akun
          const ListTile(
            title: Text(
              "Akun",
              style: TextStyle(
                color: Color(0xFF0D9AA5),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: const Text("Ganti Password"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Tambahkan navigasi ke halaman Ganti Password di sini
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const ChangePasswordScreen()));
            },
          ),
          const Divider(),

          // Grup Preferensi
          const ListTile(
            title: Text(
              "Preferensi",
              style: TextStyle(
                color: Color(0xFF0D9AA5),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.notifications_none),
            title: const Text("Notifikasi Antrian"),
            value: settings.notificationsEnabled, // Mengambil dari provider
            onChanged: (bool value) {
              settings.toggleNotifications(value); // Menyimpan ke provider
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text("Mode Gelap"),
            value: settings.isDarkMode, // Mengambil dari provider
            onChanged: (bool value) {
              settings.toggleDarkMode(value); // Menyimpan ke provider
            },
          ),

          // Grup Info
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("Versi Aplikasi"),
            trailing: const Text("1.0.0"),
          ),
        ],
      ),
    );
  }
}
