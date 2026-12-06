# SMDS – Sistem Manajemen Disiplin Siswa

Aplikasi web statis (satu `index.html`) dengan database **Supabase**, di-deploy lewat **GitHub + Vercel**.
Semua pengguna yang membuka link Vercel memakai **data yang sama** dan data tetap ada kapan pun diinput.

Isi folder: `index.html` (aplikasi), `config.js` (URL dan key Supabase), `supabase.sql` (tabel + izin akses), `vercel.json`.

## 1. Siapkan Supabase
1. Buat akun dan proyek baru di https://supabase.com (gratis).
2. Buka **SQL Editor → New query**, tempel seluruh isi `supabase.sql`, lalu **Run**.
3. Buka **Authentication → Users → Add user → Create new user**. Isi email dan password admin, lalu centang **Auto Confirm User**. Akun inilah yang dipakai di *Login Admin*. Password minimal 6 karakter.
4. Buka **Project Settings → API**, salin **Project URL** dan **anon / publishable key**.

## 2. Isi config.js
Buka `config.js`, ganti `URL_SUPABASE_ANDA` dan `ANON_KEY_ANDA` dengan nilai dari langkah 1.4.

## 3. Unggah ke GitHub
1. Buat repository baru di https://github.com (boleh private).
2. Unggah semua file di folder ini (**Add file → Upload files**), lalu **Commit changes**.

## 4. Deploy di Vercel
1. Masuk ke https://vercel.com dengan akun GitHub, pilih **Add New → Project**, lalu impor repository tadi.
2. Biarkan pengaturan bawaan (Framework: Other, tanpa Build Command) lalu klik **Deploy**.
3. Bagikan link `https://nama-proyek.vercel.app`. Setiap `git push` ke GitHub otomatis memperbarui situs.

## 5. Pemakaian pertama
- **Login Admin:** email dan password dari langkah 1.3. Admin membuka **Data Guru** dan mengisi NIP tiap guru.
- **Login Guru:** NIP yang sudah didaftarkan admin.
- Menu **Pengaturan** (khusus admin): status koneksi, sinkron manual, **unduh cadangan JSON**, **pulihkan dari file**, dan ekspor CSV.

### Memindahkan data dari versi percobaan (halaman artifact)
Buka versi lama → Laporan → Cadangan data → salin teksnya, simpan sebagai file `cadangan.json`.
Di aplikasi baru: **Pengaturan → Pulihkan dari file** → pilih `cadangan.json`.

## Cara kerja data
- Setiap catatan disimpan sebagai satu baris di tabel `records`, sehingga dua guru yang menginput bersamaan tidak saling menimpa kecuali mengubah catatan yang sama.
- Perubahan dikirim ke Supabase beberapa saat setelah diketik, dan layar menyegarkan data dari pengguna lain tiap 20 detik. Status ada di pojok kanan atas header.
- Tanpa isi `config.js`, aplikasi berjalan dalam **Mode Lokal** (data hanya di browser, login admin memakai password `admin123`). Mode ini hanya untuk uji coba.

## Catatan keamanan
- Guru masuk memakai NIP tanpa password, sehingga izin tulis untuk role `anon` harus terbuka (lihat `supabase.sql`). Siapa pun yang mengetahui URL dan key Supabase secara teknis dapat membaca atau mengubah data lewat API. Jangan bagikan `config.js` di luar sekolah dan simpan repository sebagai **private**.
- Untuk keamanan lebih kuat, langkah berikutnya adalah akun guru lewat Supabase Auth dengan izin per peran.
- Lakukan **unduh cadangan** secara berkala dari menu Pengaturan.
