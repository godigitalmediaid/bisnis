# Rona Studio

Etalase fashion responsif dan panel inventaris sederhana dalam bahasa Indonesia.

## Menjalankan

Buka `index.html` di browser atau layani folder ini dengan static web server. Tidak membutuhkan build maupun dependensi.

## Fitur

- Etalase produk dengan filter kategori dan tas belanja demo
- Panel admin untuk menambah, mengubah harga, stok, kategori, dan gambar produk
- Ringkasan jumlah produk, unit stok, dan stok yang menipis
- Data demo dan perubahan admin tersimpan di `localStorage` browser

## Catatan

Panel admin ini belum memakai autentikasi atau basis data server. Data hanya tersimpan di browser yang sama, jadi gunakan sebagai prototipe. Untuk toko produksi perlu backend, autentikasi admin, penyimpanan bersama, serta integrasi pembayaran dan pesanan.


## Halaman produk dan admin

- Klik nama produk untuk membuka detail, jumlah, stok, ongkir, dan aksi keranjang.
- Admin demo memakai sandi awal `rona123` dan sesi browser berakhir saat tab ditutup.
- Untuk mengganti sandi pada browser saat ini, buka Developer Console dan jalankan `localStorage.setItem('rona-admin-password','sandi-baru')`, lalu muat ulang halaman. Sandi awal dapat dipulihkan dengan `localStorage.removeItem('rona-admin-password')`.
- Login ini hanya penghalang antarmuka. Karena situs statis, data dan sandi berada di browser dan tidak aman untuk melindungi data bisnis. Jangan gunakan sandi penting atau data sensitif.
