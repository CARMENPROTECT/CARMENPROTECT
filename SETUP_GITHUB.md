# CARMEN Protect — V2.1 GitHub Ready

Versi ini sudah diperbaiki agar tidak membutuhkan file `supabase.min.js` terpisah.
Halaman website memuat Supabase JS melalui CDN.

## File utama
- `index.html` — dashboard publik
- `report.html` — formulir laporan
- `admin.html` — dashboard admin
- `config.js` — tempat Project URL + Publishable key
- `schema.sql` — tabel + RLS Supabase
- `app.js`, `report.js`, `admin.js`, `style.css`

## Sebelum upload ke GitHub
1. Buka `config.js`.
2. Isi:
   `window.SUPABASE_URL = "https://PROJECT-REF.supabase.co";`
   `window.SUPABASE_ANON_KEY = "sb_publishable_...";`
3. Jangan masukkan Secret key/service_role key.

## Supabase
1. Jalankan seluruh isi `schema.sql` di SQL Editor.
2. Buat akun admin di Authentication → Users.
3. Set user metadata akun admin menjadi:
   `{"role":"admin"}`
   Jika dashboard Supabase kamu menyediakan kolom User Metadata/metadata saat mengedit user, masukkan JSON tersebut.
4. Login melalui `admin.html`.

## GitHub Pages
Upload ISI folder ini ke root repository (bukan ZIP di dalam repository).
Setelah itu:
Repository → Settings → Pages → Deploy from a branch → main → /(root) → Save.

Catatan keamanan:
- Gunakan hanya data minimum untuk moderasi.
- Jangan publikasikan nama asli, alamat, nomor telepon, atau data pribadi.
- Bukti laporan tidak otomatis berarti pelanggaran terbukti.
- Hanya laporan berstatus "Dilaporkan" atau "Terselesaikan" yang tampil di dashboard publik.
