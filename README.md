# Rona Studio

Toko fashion statis dengan Astro, katalog pencarian/filter, detail produk, keranjang demo, dan panel inventaris browser.

## Development

- Node.js 22 atau lebih baru
- `npm ci`
- `npm run dev`
- `npm run build`
- `npm run preview`

GitHub Actions membangun Astro dan menerbitkan `dist/` ke GitHub Pages saat ada push ke `main`. Di Settings → Pages, pilih **GitHub Actions** sebagai build and deployment source.

## Admin demo

Admin memakai sandi awal `rona123`. Perubahan katalog hanya disimpan di localStorage browser. Login frontend ini bukan autentikasi aman. Untuk sistem produksi, sambungkan admin ke backend autentikasi dan database.

## Database Supabase (read-only storefront)

1. Buat project Supabase dan jalankan `supabase/schema.sql` di SQL Editor.
2. Isi `public/db-config.js` dengan project URL dan **anon/publishable key**. Jangan gunakan `service_role` key.
3. Build/deploy ulang. Etalase akan membaca katalog dari tabel `products`; bila konfigurasi kosong, situs memakai data lokal demo.

Saat ini koneksi database hanya untuk membaca katalog. Penulisan stok/harga dari admin belum diaktifkan, karena anon key browser tidak aman untuk hak tulis admin. Untuk mengaktifkan perubahan admin dengan aman dibutuhkan autentikasi Supabase dan kebijakan RLS berbasis pengguna, atau API server tepercaya. Jangan aktifkan policy INSERT/UPDATE publik.
