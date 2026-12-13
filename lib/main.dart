import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

/// Milestone 0 skeleton only.
///
/// No database, no printer, no WhatsApp, no member/points, no features.
/// The single purpose of this app is to prove that a clean Flutter app
/// built by the standard Gradle / GitHub Actions pipeline opens on a
/// real phone and shows this screen.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laundry Modern',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(title: Text('Laundry Modern — Milestone 0')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Laundry Modern — Milestone 0'),
              SizedBox(height: 12),
              Text('Aplikasi berhasil dibuka.'),
              SizedBox(height: 8),
              Text('Build 10 — 14 Desember 2026'),
            ],
          ),
        ),
      ),
    );
  }
}
