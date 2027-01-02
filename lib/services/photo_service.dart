
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/photo.dart';

/// Semua akses ke Supabase (database + storage) ada di class ini.
class PhotoService {
  SupabaseClient get _db => Supabase.instance.client;
  static const String _tabel = 'photos';
  static const String _bucket = 'photos';

  /// Daftar foto realtime.
  Stream<List<Photo>> streamPhotos() {
    return _db
        .from(_tabel)
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .map((rows) => rows.map(Photo.fromMap).toList());
  }

  /// Mengambil daftar foto.
  Future<List<Photo>> getPhotos({String? keyword}) async {
    try {
      var query = _db.from(_tabel).select();
      if (keyword != null && keyword.isNotEmpty) {
        query = query.ilike('title', '%$keyword%');
      }
      final rows = await query.order('created_at', ascending: false);
      return rows.map(Photo.fromMap).toList();
    } catch (e) {
      throw Exception('Gagal memuat foto: $e');
    }
  }

  /// Mengunggah gambar ke Storage.
  Future<String> _unggah(XFile image) async {
    final bytes = await image.readAsBytes();
    final ext = image.name.contains('.')
        ? image.name.split('.').last.toLowerCase()
        : 'jpg';
    final path = '${DateTime.now().millisecondsSinceEpoch}.$ext';

    await _db.storage.from(_bucket).uploadBinary(
      path,
      bytes,
      fileOptions: FileOptions(
        contentType: ext == 'png' ? 'image/png' : 'image/jpeg',
      ),
    );
    return path;
  }

  String _urlPublik(String path) =>
      _db.storage.from(_bucket).getPublicUrl(path);

  Future<void> _hapusFile(String path) async {
    try {
      await _db.storage.from(_bucket).remove([path]);
    } catch (_) {
      // File gagal dihapus, data utama tetap aman.
    }
  }

  /// Menambahkan foto.
  Future<Photo> createPhoto({
    required String title,
    String? description,
    required XFile image,
  }) async {
    final path = await _unggah(image);
    try {
      final row = await _db.from(_tabel).insert({
        'title': title,
        'description': description,
        'image_url': _urlPublik(path),
        'image_path': path,
      }).select().single();

      return Photo.fromMap(row);
    } catch (e) {
      await _hapusFile(path);
      throw Exception('Gagal menyimpan foto: $e');
    }
  }

  /// Memperbarui foto.
  Future<Photo> updatePhoto({
    required Photo photo,
    required String title,
    String? description,
    XFile? newImage,
  }) async {
    final data = <String, dynamic>{
      'title': title,
      'description': description,
    };

    String? pathBaru;

    if (newImage != null) {
      pathBaru = await _unggah(newImage);
      data['image_url'] = _urlPublik(pathBaru);
      data['image_path'] = pathBaru;
    }

    final Map<String, dynamic> row;

    try {
      row = await _db
          .from(_tabel)
          .update(data)
          .eq('id', photo.id)
          .select()
          .single();
    } catch (e) {
      if (pathBaru != null) await _hapusFile(pathBaru);
      throw Exception('Gagal memperbarui foto: $e');
    }

    if (pathBaru != null) await _hapusFile(photo.imagePath);
    return Photo.fromMap(row);
  }

  /// Menghapus foto.
  Future<void> deletePhoto(Photo photo) async {
    try {
      await _db.from(_tabel).delete().eq('id', photo.id);
    } catch (e) {
      throw Exception('Gagal menghapus foto: $e');
    }

    await _hapusFile(photo.imagePath);
  }
}
