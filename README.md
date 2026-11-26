# ValutaEdu

Aplikasi edukasi valuta asing (Flutter, single screen, data dummy).

## Fitur
- Banner "Tahukah Kamu?" berisi tips edukatif (bisa ganti tips)
- Konverter mini: pilih mata uang lewat kartu, masukkan jumlah, lihat hasil dalam Rupiah
- Pencarian (kode / nama / negara), filter wilayah, favorit + filter favorit
- State management: Provider
- Struktur: models / data / utils / providers / screens / widgets

> Semua nilai kurs adalah data dummy untuk pembelajaran, bukan kurs sebenarnya.

## Menjalankan
```
flutter create .
flutter pub get
flutter run
```
Bendera memakai Image.network (butuh internet), ada ikon cadangan jika gagal.
