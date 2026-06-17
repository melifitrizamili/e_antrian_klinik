class AntrianModel {
  final int id;
  final int nomor;
  final String namaPasien;
  final String nik;
  final String namaPoli;
  final String status;
  final String userId;
  final DateTime tanggal; // Field baru untuk kebutuhan riwayat bulanan

  AntrianModel({
    required this.id,
    required this.nomor,
    required this.namaPasien,
    required this.nik,
    required this.namaPoli,
    required this.status,
    required this.userId,
    required this.tanggal,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'nomor': nomor,
    'namaPasien': namaPasien,
    'nik': nik,
    'namaPoli': namaPoli.trim(),
    'status': status,
    'userId': userId,
    'tanggal': tanggal.toIso8601String(), // Simpan DateTime ke String
  };

  factory AntrianModel.fromMap(Map<String, dynamic> map) => AntrianModel(
    id: map['id'],
    nomor: map['nomor'],
    namaPasien: map['namaPasien'] ?? '',
    nik: map['nik'] ?? '-',
    namaPoli: (map['namaPoli'] as String).trim(),
    status: map['status'] ?? 'menunggu',
    userId: map['userId'] ?? '',
    tanggal: map['tanggal'] != null
        ? DateTime.parse(map['tanggal'])
        : DateTime.now(), // Default ke sekarang jika null
  );

  AntrianModel copyWith({
    int? id,
    int? nomor,
    String? namaPasien,
    String? nik,
    String? namaPoli,
    String? status,
    String? userId,
    DateTime? tanggal,
  }) => AntrianModel(
    id: id ?? this.id,
    nomor: nomor ?? this.nomor,
    namaPasien: namaPasien ?? this.namaPasien,
    nik: nik ?? this.nik,
    namaPoli: namaPoli ?? this.namaPoli,
    status: status ?? this.status,
    userId: userId ?? this.userId,
    tanggal: tanggal ?? this.tanggal,
  );
}
