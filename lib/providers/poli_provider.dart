import 'package:flutter/material.dart';
import '../models/poli_model.dart';

class PoliProvider extends ChangeNotifier {
  final List<PoliModel> _list = [
    PoliModel(id: 1, nama: "Umum"),
    PoliModel(id: 2, nama: "Gigi"),
    PoliModel(id: 3, nama: "Anak"),
    PoliModel(id: 4, nama: "Kandungan"),
  ];

  List<PoliModel> get list => _list;

  PoliModel? _selected;
  PoliModel? get selected => _selected;

  void pilihPoli(PoliModel poli) {
    _selected = poli;
    notifyListeners();
  }
}
