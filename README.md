# Aplikasi Galeri Foto – Kelompok 9

Aplikasi Galeri Foto merupakan proyek mata kuliah **Pemrograman Berorientasi Objek (DTI3019)** menggunakan Flutter dan Supabase.

## Identitas Kelompok

- Kelas: 3B
- Kelompok: 9
- Studi Kasus: Galeri Foto

## Anggota Kelompok

| Nama | NIM | Tugas | Branch |
|---|---|---|---|
| Haditia Dwi Kusuma | 25090054 | Repository & Integrasi | `main` |
| Anggara Dwi Handika | 25090039 | Data & Halaman Galeri | `setup/supabase` |
| M. Albar Zain | 25090057 | Form & Dokumentasi | `docs/readme` |

## Teknologi yang Digunakan

- Flutter
- Dart
- Supabase
- Image Picker

## Struktur Proyek

```text
tugas_pbo_kelompok9/
├── lib/
│   └── services/
├── supabase/
│   └── setup.sql
├── env.example.json
├── env.json
├── pubspec.yaml
└── README.md
```

## Konfigurasi Supabase

Aplikasi menggunakan Supabase sebagai layanan backend untuk pengelolaan data.

Langkah konfigurasi:

1. Buat proyek baru melalui https://supabase.com/.
2. Buka bagian Project Settings.
3. Pilih menu API.
4. Salin Project URL dan anon/public key.
5. Jalankan perintah SQL pada file `supabase/setup.sql` melalui SQL Editor Supabase.

## Konfigurasi Environment

Sebelum menjalankan aplikasi, buat file `env.json` berdasarkan file `env.example.json`.

Langkah-langkah:

1. Salin file `env.example.json`.
2. Ubah nama salinannya menjadi `env.json`.
3. Isi konfigurasi menggunakan URL dan anon key dari proyek Supabase.

Contoh format:

```json
{
  "SUPABASE_URL": "https://your-project.supabase.co",
  "SUPABASE_ANON_KEY": "your-anon-key"
}
```

**Catatan:** File `env.json` tidak boleh diunggah ke repository GitHub karena berisi konfigurasi proyek. Pastikan file tersebut tercantum dalam `.gitignore`.

## Cara Menjalankan Aplikasi

1. Buka folder proyek melalui Android Studio.
2. Buka Terminal.
3. Jalankan perintah berikut:

```bash
flutter pub get
```

4. Pastikan file `env.json` sudah tersedia.
5. Jalankan aplikasi menggunakan perintah berikut setelah konfigurasi environment diterapkan pada kode:

```bash
flutter run --dart-define-from-file=env.json
```

## Dependensi

- `supabase_flutter`: Menghubungkan aplikasi dengan Supabase.
- `image_picker`: Memilih gambar dari perangkat.
- `material_ui`: Komponen tampilan antarmuka.
- `cupertino_icons`: Menyediakan ikon bergaya iOS.

## Tujuan Proyek

Proyek ini dibuat sebagai tugas kelompok mata kuliah Pemrograman Berorientasi Objek untuk menerapkan konsep pemrograman menggunakan Flutter serta integrasi dengan layanan Supabase.

---

**Kelompok 9 – Kelas 3B**