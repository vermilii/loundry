# Laundry Modern — Milestone 0

Skeleton bersih (restart), **bukan** kelanjutan kode Stage 3.

- Nama aplikasi: Laundry Modern
- Package Android (provisional): `com.laundrymodern.app`
- Versi: `0.0.1+1`
- minSdk: 24
- Flutter: 3.50.2 (stable), Dart 3.14.2
- Folder ini: `workspace/projects/laundry/milestone-0/`
- Kode Stage 3 lama tidak disentuh dan tetap ada di
  `workspace/projects/laundry/flutter_app/`.

## Ruang lingkup: skeleton saja

Satu layar beranda yang menampilkan:

- `Laundry Modern — Milestone 0`
- `Aplikasi berhasil dibuka.`

Tidak ada database, printer, WhatsApp, member/poin, atau fitur lain.
Tujuannya hanya satu: membuktikan bahwa aplikasi Flutter bersih yang
dibangun dengan cara standar bisa dibuka di HP.

## Hasil verifikasi di sandbox Muse (11 Desember 2026)

- `flutter pub get` — berhasil.
- `flutter analyze` — `No issues found! (ran in 6.5s)`, exit 0.
- `flutter test` — `00:00 +1: All tests passed!`, 1/1 smoke test
  (`Milestone 0 home screen renders`), exit 0.
- `flutter build apk --debug` — **GAGAL di sandbox** (satu kali
  percobaan, sesuai rencana). Lihat bagian "Keterbatasan build" di bawah.
- **Tidak ada APK dari sandbox.** Jangan klaim ada APK Milestone 0
  sampai GitHub Actions berhasil membangunnya.

## Keterbatasan build di sandbox Muse (penting)

Build standar `flutter build apk --debug` gagal di sandbox karena
Gradle Wrapper tidak bisa mengunduh distribusi Gradle — jaringan Java
sandbox memutus/menolak koneksi TLS:

```text
Exception in thread "main" javax.net.ssl.SSLException: Unsupported or unrecognized SSL message
    at java.base/sun.security.ssl.SSLSocketInputRecord.handleUnknownRecord(...)
    at org.gradle.wrapper.Download.downloadInternal(Download.java:58)
    ...
Running Gradle task 'assembleDebug'...                           1,444ms
Gradle task assembleDebug failed with exit code 1
```

Ini keterbatasan yang sama seperti pada Stage 1–3. Karena itu:

- APK dari sandbox **tidak boleh diklaim terbukti**.
- Tidak ada APK yang dirakit manual di Milestone 0 — perakitan manual
  adalah salah satu penyebab yang dicurigai dari force-close APK
  Stage 3, dan dilarang di milestone ini.
- **Jalur verifikasi yang dimaksud adalah GitHub Actions**
  (`.github/workflows/ci.yml`): `flutter analyze`, `flutter test`,
  lalu `flutter build apk --debug` standar, dan APK diunggah sebagai
  artifact.

## Cara menguji di HP (setelah GitHub Actions berhasil)

1. Hubungkan kembali GitHub, lalu push folder `milestone-0/` ini ke
   repository tujuan yang sudah dikonfirmasi pemilik (repository
   tujuan saat ini **belum dikonfirmasi** — jangan push sembarangan).
2. Buka tab **Actions** di GitHub, pastikan workflow **CI** hijau.
3. Unduh artifact `laundry-modern-milestone-0-debug-apk` dari run
   tersebut, ekstrak `app-debug.apk`.
4. Di HP Android, izinkan instalasi dari sumber yang diminta, lalu
   instal APK tersebut.
5. Buka aplikasi **Laundry Modern**.

### Kriteria lolos

Aplikasi terbuka dan menampilkan layar:

- `Laundry Modern — Milestone 0`
- `Aplikasi berhasil dibuka.`

Itu saja. Tidak ada login, tidak ada data, tidak ada fitur yang
perlu dicoba di tahap ini. Kalau aplikasi force-close atau tidak
terbuka, Milestone 0 **belum lolos** — laporkan apa yang terjadi
(merek/model HP, versi Android, dan kapan tepatnya force-close)
agar bisa diperbaiki sebelum fitur apa pun ditambahkan.

## Yang masih tersisa

1. Hubungkan kembali GitHub (saat ini terputus).
2. Konfirmasi repository tujuan push.
3. Push `milestone-0/` dan tunggu GitHub Actions hijau.
4. Uji APK hasil GitHub Actions di HP pemilik.
5. Baru setelah itu, pindahkan fitur dari Stage 1–3 secara bertahap,
   satu milestone terverifikasi pada satu waktu.

## File penting

- `lib/main.dart` — satu-satunya layar aplikasi.
- `test/widget_test.dart` — smoke test layar beranda.
- `.github/workflows/ci.yml` — CI: analyze, test, build APK debug.
- `MILESTONE_0_REPORT.md` — laporan lengkap milestone ini.
- `../artifacts/milestone-0-source.zip` — ekspor ZIP source
  milestone-0 (tanpa `build/` dan `.dart_tool/`).
