import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_info.dart';
import 'pages/home_page.dart';

/*
void main() {
  runApp(const GaleriApp());
}
*/
const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');

const String supabaseAnonkey = String.fromEnvironment('SUPABASE_ANON_KEY');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (supabaseUrl.isEmpty || supabaseAnonkey.isEmpty) {
    runApp(
      const PesanApp(
        'SUPABASE_URL atau SUPABASE_ANON_KEY belum diisi. \n'
        'Jalankan dengan: flutter run --dart-define-from-file=env.json',
      ),
    );
    return;
  }
  //await: tunggu koneksi Supabase siap sebelum aplikasi tampil
  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonkey);
}

class GaleriApp extends StatelessWidget {
  const GaleriApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

//Aplikasi kecil untuk menampilkan pesan bila konfigurasi belum selesai
class PesanApp extends StatelessWidget {
  final String pesan;

  const PesanApp(this.pesan, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(pesan, textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }
}
