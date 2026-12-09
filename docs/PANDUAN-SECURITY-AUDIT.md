# Panduan Web Security Audit & Bug Hunter

Modul ini melakukan **pemeriksaan keamanan nyata dan non-destruktif** terhadap website milik sendiri
atau website yang sudah memberikan izin pengujian.

## 1. Hak akses

- Route: `/security`
- Middleware: `role:admin,owner` + `permission:security.scan` + `throttle:30,1`
- Permission `security.scan` harus tersedia di `role_permissions` (jalankan `PermissionSeeder`).
- Owner selalu lolos; Admin hanya jika permission diberikan.

## 2. Verifikasi target

1. Buka **Security Audit → Target & Scan**.
2. Tambah target (nama + URL).
3. Jika host sama dengan `APP_URL`, target **langsung terverifikasi**.
4. Untuk domain lain:
   - buat file `https://domain-anda/.well-known/tabita-security-verify.txt`,
   - isi dengan token yang ditampilkan di tabel target,
   - klik **Verifikasi**.
5. Untuk host tunnel aktif (`*.trycloudflare.com` yang tercatat di state file),
   sistem membuat file verifikasi tersebut otomatis di `public/.well-known/`.
6. Klik **Mulai Scan** hanya setelah status **TERVERIFIKASI**.

Alamat IP, `localhost`, dan metadata cloud ditolak untuk mencegah SSRF.

## 3. Jenis pengujian

| Jenis | Cakupan |
|---|---|
| Full Audit | Semua modul |
| Reconnaissance | Teknologi, response HTTP, halaman publik, konfigurasi server |
| Web Application | Input reflection, XSS/SQLi non-destruktif, authorization, session, API |
| Database | Konfigurasi DB & deteksi dump terekspos (tanpa mengambil data) |
| Security Configuration | HTTPS, security headers, cookie flags, CORS, debug, file sensitif, directory listing |
| Laravel Specific | APP_DEBUG, session, CSRF, route protection, mass assignment, hashing, raw SQL, upload, role separation, isolasi pembeli |

Semua payload hanya GET/HEAD dengan marker jinak. Tidak ada brute force, DoS, hapus data,
atau pengunduhan database.

## 4. Proses scan

- Scan masuk antrean `RunSecurityScan`.
- Jika `SECURITY_SCAN_SYNC=true`, scan langsung berjalan di request (cocok untuk lokal/testing).
- Gunakan queue worker di produksi:

```bash
php artisan queue:work --stop-when-empty
```

- Progres ditampilkan real-time lewat terminal-style log yang di-polling tiap 1,5 detik.
- Tombol **Stop** menandai `stop_requested_at`; scanner berhenti di pemeriksaan berikutnya.

## 5. Hasil & skor

- Score = `100 − Σ(weight severity × jumlah temuan)`, minimum 0.
- Bobot: Critical 25, High 15, Medium 7, Low 2.
- Setiap temuan memuat nama, endpoint, risiko, penjelasan, bukti aman, dampak, rekomendasi,
  status, dan referensi OWASP.
- Status temuan bisa diubah: **Open / Fixed / Retest / False Positive**.

## 6. Retest & PDF

- Klik **Retest** setelah perbaikan. Sistem membuat scan baru dengan `parent_scan_id`.
- Temuan lama otomatis menjadi **Fixed** bila tidak muncul lagi, atau **Retest** bila masih ada.
- Batas retest: 3 kali per scan.
- **Download PDF** menghasilkan laporan berisi target, tanggal, jenis, score, temuan,
  bukti, rekomendasi, dan hasil retest. PDF disimpan di disk privat `local`.

## 7. Privasi

Laporan dan log **tidak pernah** menyimpan:

- password asli,
- token/API key,
- APP_KEY,
- email/nomor telepon asli,
- isi `.env`,
- isi database.

Semua nilai sensitif di-redact sebelum disimpan.

## 8. Batasan jujur

- Scanner tidak melakukan exploitasi aktif, brute force, atau uji DoS.
- Temuan bersifat **potensi** dan perlu konfirmasi manual bila diperlukan.
- Pemeriksaan Laravel internal hanya berlaku jika target adalah aplikasi ini sendiri.
- Website tidak serta-merta "aman" hanya karena score tinggi; scan tidak mencakup semua kasus manual.

## 9. Laporan untuk tugas

- PDF UAS: `/csa/report`
- PDF Penetration Test & Hasil Perbaikan: `/csa/penetration-report`
- File: `Penetration-Testing-Hasil-Perbaikan-Tabita-Modiste.pdf`
- Isi: target, score, metodologi 5 modul, temuan, bukti aman, OWASP, status perbaikan/retest,
  dan perkembangan skor. Semua nilai sensitif tetap di-redact.
