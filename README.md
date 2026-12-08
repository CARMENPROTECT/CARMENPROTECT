# Community Moderation Archive V2

## Stack
- GitHub Pages (frontend statis)
- Supabase (Postgres + Auth + Row Level Security)
- Vanilla HTML/CSS/JS

## Setup
1. Buat project Supabase.
2. Buka SQL Editor dan jalankan `schema.sql`.
3. Buat user admin di Authentication > Users.
4. Atur metadata user menjadi `{"role":"admin"}`. Jangan gunakan service_role key di browser.
5. Ambil Project URL dan anon/public key.
6. Isi `config.js`.
7. Upload semua file ke repository GitHub.
8. Aktifkan GitHub Pages dari branch utama.
9. Buka URL Pages yang diberikan GitHub.

## Catatan keamanan
- Publik hanya dapat membaca status Dilaporkan/Terselesaikan.
- Publik dapat mengirim laporan yang masuk sebagai Dalam Peninjauan.
- Hanya user dengan metadata role=admin yang boleh update/delete.
- Gunakan username tersamarkan dan bukti publik. Hindari data pribadi/sensitif.
- Untuk produksi, pertimbangkan verifikasi domain, CAPTCHA/rate limiting, audit log, backup, dan kebijakan penghapusan data.


## V2.1
GitHub Pages ready: Supabase JS is loaded from CDN; no `supabase.min.js` file is required.
See `SETUP_GITHUB.md` for setup steps.
