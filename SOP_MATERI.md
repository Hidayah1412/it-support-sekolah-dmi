# SOP MATERI IT SUPPORT SEKOLAH (ACUAN KONTEN GAME)

## 1. Algoritma Sequential (Runtunan)
- **Konsep Utama:** Instruksi dikerjakan berurutan baris demi baris dari awal hingga akhir tanpa ada yang dilewati atau diulang.
- **Karakteristik:**
  1. Eksekusi Tunggal (tiap baris jalan 1 kali).
  2. Kebergantungan Alur (hasil langkah berikutnya bergantung pada langkah sebelumnya).
  3. Sensitivitas Urutan (salah urutan menyebabkan Logical Error).
- **Simbol Flowchart:** Terminator (Mulai/Selesai), Jajar Genjang (Input/Output), Persegi Panjang (Proses).

## 2. Algoritma Bubble Sort
- **Konsep Utama:** Mengurutkan data acak secara menaik (ascending) atau menurun (descending) dengan analogi gelembung naik ke permukaan.
- **Dua Langkah Inti:**
  1. Pembandingan (Comparison): Membandingkan dua elemen bersebelahan (indeks i dan i+1).
  2. Pertukaran (Swap): Pada ascending, jika elemen kiri > elemen kanan, posisi ditukar.
- **Berhenti:** Jika dalam 1 putaran penuh (Pass) tidak ada lagi pertukaran.

## 3. Sistem Operasi Berbasis Teks (DOS)
- **Klasifikasi Perintah:**
  - Internal Command (menyatu di `command.com`): `DIR`, `MD`, `CD`, `RD`, `COPY`, `REN`, `DEL`, `TYPE`, `PROMPT`, `CLS`.
  - External Command (butuh file `.EXE`/`.COM`/`.BAT`): `TREE`, `DELTREE`, `FORMAT`, `CHKDSK`.
- **Wildcard:** `*` mewakili banyak karakter bebas; `?` mewakili tepat 1 karakter pada posisi tertentu.
- **Parameter PROMPT:** `$p` (path direktori aktif), `$g` (tanda `>`), `$_` (pindah baris/enter).
- **Batch File:** Dibuat lewat terminal dengan `COPY CON namafile.BAT`, diakhiri `Ctrl+Z` / `F6`.