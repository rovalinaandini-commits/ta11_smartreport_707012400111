class Laporan {
  final int id;
  final String judul;
  final String kategori;
  final String lokasi;
  final String deskripsi;
  final String tanggal;
  final String status;

  Laporan({
    required this.id,
    required this.judul,
    required this.kategori,
    required this.lokasi,
    required this.deskripsi,
    required this.tanggal,
    required this.status,
  });

  factory Laporan.fromMap(Map<String, dynamic> map) {
    return Laporan(
      id: map['id'],
      judul: map['judul'] ?? '',
      kategori: map['kategori'] ?? '',
      lokasi: map['lokasi'] ?? '',
      deskripsi: map['deskripsi'] ?? '',
      tanggal: map['tanggal'] ?? '',
      status: map['status'] ?? 'Baru',
    );
  }
}
