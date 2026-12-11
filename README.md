# FROST DATABASE

Aplikasi web responsif untuk pencatatan keuangan dan usaha. Frontend menggunakan Supabase JS; database dan login menggunakan Supabase Auth + PostgreSQL dengan Row Level Security (RLS).

## Fitur pada paket awal
- Login dan pendaftaran akun email/password
- Dashboard pemasukan, pengeluaran, selisih, stok dan kontak
- CRUD transaksi pemasukan/pengeluaran
- CRUD inventaris barang
- CRUD kontak pelanggan/pemasok
- Pencarian dan ekspor CSV
- Isolasi data per pemilik akun melalui RLS

## Mengaktifkan database online
1. Buat project di https://supabase.com/ dan simpan password database dengan aman.
2. Buka SQL Editor pada project, lalu jalankan seluruh isi `schema.sql`.
3. Buka Project Settings -> API. Salin Project URL dan anon/public key.
4. Buka `index.html`, cari `SUPABASE_URL` dan `SUPABASE_ANON_KEY`, lalu ganti nilai placeholder dengan milik project Anda.
   - Gunakan hanya anon/public key di frontend.
   - JANGAN pernah menaruh `service_role` key di HTML, JavaScript, atau browser.
5. Deploy folder ini ke hosting web statis yang mendukung HTTPS (misalnya Netlify, Vercel, atau Cloudflare Pages). Upload `index.html`; file SQL dan README hanya dokumentasi.
6. Buka URL hosting, pilih "Buat akun baru", daftar dengan email pribadi, lalu login.
7. Untuk akses pribadi, jangan bagikan URL/akun. Di Supabase Auth, atur kebijakan pendaftaran sesuai kebutuhan (misalnya nonaktifkan sign-up publik setelah akun pribadi berhasil dibuat). Uji login dan RLS sebelum memasukkan data penting.

## Penting
- Paket ini adalah source aplikasi siap konfigurasi, BUKAN situs yang sudah di-hosting atau database yang sudah dibuat.
- Agar benar-benar online, Anda perlu membuat project Supabase dan akun hosting serta memasukkan URL/key project. Langkah tersebut memerlukan persetujuan dan tindakan dari pemilik akun.
- Aktifkan konfirmasi email, gunakan password kuat, dan siapkan backup database berkala.
- RLS memastikan pengguna hanya dapat membaca/mengubah baris miliknya sendiri. Jangan menghapus policy RLS.
