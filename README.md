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
