# Laporan Milestone 0 — Laundry Modern 0.0.1+1

Tanggal: 11 Desember 2026
Jenis: Restart bersih (skeleton), **bukan** kelanjutan Stage 3.
Package Android (provisional): `com.laundrymodern.app`
Versi: `0.0.1+1`, minSdk 24
Flutter: 3.50.2 (stable), Dart 3.14.2
SDK: `~/workspace/toolchains/flutter/bin/flutter`

Kode Stage 3 (`flutter_app/`), `artifacts/` lama, dan `docs/` lama
**tidak diubah** dalam milestone ini.

## File yang dibuat

Folder baru: `workspace/projects/laundry/milestone-0/`

- `pubspec.yaml` — nama `laundry_modern`, versi `0.0.1+1`,
  dependensi hanya `flutter` + `material_ui` (pengganti
  `package:flutter/material.dart` yang sudah deprecated di Flutter 3.50).
- `lib/main.dart` — satu layar: `Laundry Modern — Milestone 0` dan
  `Aplikasi berhasil dibuka.` Tanpa database, printer, WhatsApp,
  member/poin, atau fitur lain.
- `test/widget_test.dart` — satu smoke test:
  `Milestone 0 home screen renders`.
- `android/app/build.gradle.kts` — `namespace` dan `applicationId`
  `com.laundrymodern.app`, `minSdk = 24`.
- `android/app/src/main/AndroidManifest.xml` — label `Laundry Modern`.
- `.github/workflows/ci.yml` — CI GitHub Actions (push/PR):
  `flutter pub get`, `flutter analyze`, `flutter test`,
  `flutter build apk --debug` standar, lalu upload artifact APK.
  Tidak ada perakitan APK manual.
- `README.md` — ruang lingkup, cara uji di HP, kriteria lolos,
  dan keterbatasan build sandbox.
- `MILESTONE_0_REPORT.md` — laporan ini.
- Repo git lokal di dalam `milestone-0/` (initial commit, tanpa
  remote, tanpa push).
- ZIP source: `workspace/projects/laundry/artifacts/milestone-0-source.zip`
  (source saja, tanpa `build/`, `.dart_tool/`, dan `.git/`).

File lain di folder ini adalah hasil standar `flutter create`
(platform iOS/macOS/Linux/Windows/Web tetap ada sebagai template,
tetapi target milestone ini hanya Android).

## Hasil `flutter analyze` (verbatim)

```text
Analyzing milestone-0...
No issues found! (ran in 6.5s)
```

Exit code: 0.

Catatan: percobaan pertama memakai `package:flutter/material.dart`
menghasilkan 1 error + 1 info, karena di Flutter 3.50 paket itu
sudah deprecated dan digantikan `package:material_ui/material_ui.dart`,
dan `Scaffold` tidak lagi bisa `const`. Kode diperbaiki ke
`material_ui` (sesuai template `flutter create` 3.50), lalu analyze
bersih seperti di atas.

## Hasil `flutter test` (verbatim)

```text
00:00 +0: loading /home/hatch/workspace/projects/laundry/milestone-0/test/widget_test.dart
00:00 +0: Milestone 0 home screen renders
00:00 +1: All tests passed!
```

Exit code: 0. 1/1 test lolos.

## Hasil percobaan `flutter build apk --debug` (verbatim, 1x)

**GAGAL di sandbox Muse.** Tidak ada APK yang dihasilkan, dan tidak
ada APK yang dirakit manual sebagai pengganti.

```text
Running Gradle task 'assembleDebug'...
Exception in thread "main" javax.net.ssl.SSLException: Unsupported or unrecognized SSL message
	at java.base/sun.security.ssl.SSLSocketInputRecord.handleUnknownRecord(SSLSocketInputRecord.java:457)
	at java.base/sun.security.ssl.SSLSocketInputRecord.decode(SSLSocketInputRecord.java:175)
	at java.base/sun.security.ssl.SSLTransport.decode(SSLTransport.java:111)
	at java.base/sun.security.ssl.SSLSocketImpl.decode(SSLSocketImpl.java:1509)
	at java.base/sun.security.ssl.SSLSocketImpl.readHandshakeRecord(SSLSocketImpl.java:1424)
	at java.base/sun.security.ssl.SSLSocketImpl.startHandshake(SSLSocketImpl.java:455)
	at java.base/sun.security.ssl.SSLSocketImpl.startHandshake(SSLSocketImpl.java:426)
	at java.base/sun.net.www.protocol.https.HttpsClient.afterConnect(HttpsClient.java:596)
	at java.base/sun.net.www.protocol.https.AbstractDelegateHttpsURLConnection.connect(AbstractDelegateHttpsURLConnection.java:190)
	at java.base/sun.net.www.protocol.http.HttpURLConnection.getInputStream0(HttpURLConnection.java:1719)
	at java.base/sun.net.www.protocol.http.HttpURLConnection.getInputStream(HttpURLConnection.java:1644)
	at java.base/sun.net.www.protocol.https.HttpsURLConnectionImpl.getInputStream(HttpsURLConnectionImpl.java:224)
	at org.gradle.wrapper.Download.downloadInternal(Download.java:58)
	at org.gradle.wrapper.Download.download(Download.java:44)
	at org.gradle.wrapper.Install$1.call(Install.java:61)
	at org.gradle.wrapper.Install$1.call(Install.java:48)
	at org.gradle.wrapper.ExclusiveFileAccessManager.access(ExclusiveFileAccessManager.java:65)
	at org.gradle.wrapper.Install.createDist(Install.java:48)
	at org.gradle.wrapper.WrapperExecutor.execute(WrapperExecutor.java:128)
	at org.gradle.wrapper.GradleWrapperMain.main(GradleWrapperMain.java:61)
	Suppressed: java.net.SocketException: Broken pipe
		...
Running Gradle task 'assembleDebug'...                           1,444ms
Gradle task assembleDebug failed with exit code 1
```

Penyebab: Gradle Wrapper tidak bisa mengunduh distribusi Gradle —
jaringan Java sandbox menolak koneksi TLS. Ini keterbatasan sandbox
yang sama seperti pada Stage 1–3, bukan kesalahan kode aplikasi
(analyze dan test lolos).

## APK

**Tidak ada APK.** `build/app/outputs/flutter-apk/app-debug.apk`
tidak ada. SHA-256: tidak ada (tidak ada file untuk di-hash).

APK Milestone 0 hanya boleh dianggap ada setelah GitHub Actions
(`.github/workflows/ci.yml`) berhasil membangunnya dan artifact-nya
diunduh dari sana.

## Yang masih tersisa

1. Hubungkan kembali GitHub (saat ini terputus).
2. Konfirmasi repository tujuan push dengan pemilik.
3. Push `milestone-0/` ke repository tujuan (bukan dari sandbox
   tanpa persetujuan — tidak ada remote yang dipasang di repo lokal ini).
4. Pastikan workflow CI GitHub Actions hijau dan unduh APK debug
   dari artifact-nya.
5. Uji APK di HP pemilik. Kriteria lolos: aplikasi terbuka dan
   menampilkan `Laundry Modern — Milestone 0` dan
   `Aplikasi berhasil dibuka.`
6. **Milestone 0 belum terbukti bisa dibuka di HP** sampai langkah 5
   dilakukan pemilik. Jangan lanjut menambah fitur sebelum itu.
