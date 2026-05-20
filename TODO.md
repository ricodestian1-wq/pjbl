# TODO - Frontend WisataKu

## Step 1 - Audit singkat
- [x] Baca semua file halaman di folder `lib/` untuk memetakan UI & navigasi.

## Step 2 - Fix kritis (kompilasi)
- [x] Hapus duplikasi `QuizPage` yang berada di `lib/quis_result.dart` (agar `QuizResultPage` saja).


## Step 3 - Konsistensi front end (refactor gaya saja)
- [ ] Buat/siapkan UI kit (tema warna, AppBar style, Card style, button style) sebagai referensi konsisten.
- [ ] Samakan style AppBar & card pada page: home, explore, quiz, profile, favorites, history, achievement, settings, help, about, category.
- [ ] Samakan radius/shadow/spacing pada komponen card seperti FavoriteCard, HistoryCard, FeedCard.

## Step 4 - Asset & error handling
- [ ] Pastikan path asset image yang dipakai valid (mis. `assets/images/bromo.png` vs bromo*.jpg/bromodetail.jpg).
- [ ] Tambahkan `errorBuilder` atau fallback untuk image yang berpotensi tidak ditemukan.

## Step 5 - Uji
- [ ] Jalankan `flutter analyze`.
- [ ] Jalankan `flutter run` dan verifikasi navigasi utama.

