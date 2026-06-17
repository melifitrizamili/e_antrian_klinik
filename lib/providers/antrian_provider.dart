import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:e_antrian_klinik/models/antrian_model.dart';
import 'package:e_antrian_klinik/utils/notification_service.dart';

class AntrianProvider with ChangeNotifier {
  List<AntrianModel> _antrianList = [];
  int _counter = 0;
  bool _isInitialized = false;

  final int durasiPerOrang = 15;
  final int durasiIstirahat = 60;

  bool get isInitialized => _isInitialized;
  List<AntrianModel> get antrianList => _antrianList;

  AntrianProvider() {
    _initData();
  }

  // --- METODE YANG DIBUTUHKAN ADMIN DASHBOARD ---
  List<AntrianModel> getByPoli(String namaPoli) {
    String target = namaPoli.trim().toLowerCase();
    return _antrianList
        .where((e) => e.namaPoli.trim().toLowerCase() == target)
        .toList();
  }

  // --- GETTER UNTUK PENGELOMPOKAN LAPORAN ---
  Map<String, List<AntrianModel>> get antrianPerPoli {
    final Map<String, List<AntrianModel>> map = {};
    for (var antrian in _antrianList) {
      if (!map.containsKey(antrian.namaPoli)) {
        map[antrian.namaPoli] = [];
      }
      map[antrian.namaPoli]!.add(antrian);
    }
    return map;
  }

  Future<void> _initData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final int lastMonth =
          prefs.getInt('bulan_terakhir') ?? DateTime.now().month;
      final int currentMonth = DateTime.now().month;

      // LOGIKA RESET BULANAN OTOMATIS
      if (lastMonth != currentMonth) {
        await prefs.remove('list_antrian');
        _antrianList = [];
        _counter = 0;
        await prefs.setInt('bulan_terakhir', currentMonth);
        await _saveToDisk();
      } else {
        await _loadFromDisk();
      }
    } catch (e) {
      debugPrint("Error init: $e");
    } finally {
      _isInitialized = true;
      notifyListeners();
    }
  }

  Future<void> _loadFromDisk() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('list_antrian');
    if (data != null) {
      try {
        final List<dynamic> decoded = json.decode(data);
        _antrianList = decoded.map((e) => AntrianModel.fromMap(e)).toList();
        _counter = prefs.getInt('counter_antrian') ?? 0;
      } catch (e) {
        _antrianList = [];
      }
    }
    notifyListeners();
  }

  Future<void> _saveToDisk() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'list_antrian',
      json.encode(_antrianList.map((e) => e.toMap()).toList()),
    );
    await prefs.setInt('counter_antrian', _counter);
  }

  String getEstimasiWaktu(String userId) {
    final antrianUser = _antrianList.firstWhere(
      (a) => a.userId == userId && a.status == 'menunggu',
      orElse: () => AntrianModel(
        id: 0,
        nomor: 0,
        namaPasien: '',
        nik: '',
        namaPoli: '',
        status: 'selesai',
        userId: '',
        tanggal: DateTime.now(),
      ),
    );

    if (antrianUser.id == 0) return "Belum mengambil antrian";

    final antrianPoliSama = _antrianList
        .where(
          (a) => a.status == 'menunggu' && a.namaPoli == antrianUser.namaPoli,
        )
        .toList();

    final index = antrianPoliSama.indexOf(antrianUser);
    if (index == 0) return "Sekarang giliran Anda!";

    int totalMenit = index * durasiPerOrang;
    if (totalMenit > 240) totalMenit += durasiIstirahat;

    return "Estimasi waktu tunggu: $totalMenit menit";
  }

  void ambilAntrian({
    required String namaPasien,
    required String namaPoli,
    required String userId,
  }) {
    _counter++;
    final antrianBaru = AntrianModel(
      id: _counter,
      nomor: _counter,
      namaPasien: namaPasien,
      nik: "-",
      namaPoli: namaPoli.trim(),
      status: "menunggu",
      userId: userId,
      tanggal: DateTime.now(),
    );
    _antrianList.add(antrianBaru);
    _saveToDisk();
    notifyListeners();
  }

  void ambilAntrianViaKtp({
    required String namaPasien,
    required String nik,
    required String namaPoli,
    required String userId,
  }) {
    _counter++;
    final antrianBaru = AntrianModel(
      id: _counter,
      nomor: _counter,
      namaPasien: namaPasien,
      nik: nik,
      namaPoli: namaPoli.trim(),
      status: "menunggu",
      userId: userId,
      tanggal: DateTime.now(),
    );
    _antrianList.add(antrianBaru);
    _saveToDisk();
    notifyListeners();
  }

  void updateStatus(int id, String status) async {
    final index = _antrianList.indexWhere((e) => e.id == id);
    if (index != -1) {
      _antrianList[index] = _antrianList[index].copyWith(status: status);
      await _saveToDisk();
      notifyListeners();
      if (status == "dipanggil") {
        await NotificationService.showNotification(
          title: "Antrian Dipanggil",
          body:
              "Nomor ${_antrianList[index].nomor} (${_antrianList[index].namaPasien})",
        );
      }
    }
  }
}
