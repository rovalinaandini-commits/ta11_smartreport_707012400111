
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_config.dart';
import '../models/laporan_model.dart';

class LaporanService {
  final SupabaseClient _supabase = SupabaseConfig.client;

  // Mengambil semua laporan milik pengguna
  Future<List<Laporan>> getLaporan() async {
    final data = await _supabase
        .from('reports')
        .select()
        .order('created_at', ascending: false);

    return data.map((item) => Laporan.fromMap(item)).toList();
  }

  // Menambahkan laporan baru
  Future<void> tambahLaporan({
    required String judul,
    required String kategori,
    required String lokasi,
    required String deskripsi,
    required String tanggal,
  }) async {
    await _supabase.from('reports').insert({
      'judul': judul,
      'kategori': kategori,
      'lokasi': lokasi,
      'deskripsi': deskripsi,
      'tanggal': tanggal,
      'status': 'Dilaporkan',
    });
  }

  // Mengubah laporan
  Future<void> editLaporan({
    required int id,
    required String judul,
    required String kategori,
    required String lokasi,
    required String deskripsi,
    required String tanggal,
  }) async {
    await _supabase
        .from('reports')
        .update({
          'judul': judul,
          'kategori': kategori,
          'lokasi': lokasi,
          'deskripsi': deskripsi,
          'tanggal': tanggal,
        })
        .eq('id', id);
  }

  // Menghapus laporan
  Future<void> hapusLaporan(int id) async {
    await _supabase
        .from('reports')
        .delete()
        .eq('id', id);
  }
}
