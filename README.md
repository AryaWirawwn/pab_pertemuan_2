# pab_pertemuan_2_todolist

Project Flutter sederhana untuk praktikum PAB yang mengimplementasikan aplikasi **To Do List** dengan fitur tambah dan hapus tugas menggunakan `StatefulWidget`.

---

## Deskripsi Aplikasi

Aplikasi ini merupakan latihan manajemen state pada Flutter menggunakan `setState()`. Pengguna dapat menambahkan daftar tugas melalui `TextField` dan menghapusnya melalui tombol delete.

Saat dijalankan, aplikasi akan menampilkan:

- AppBar dengan judul **To Do List**
- TextField untuk memasukkan nama task
- Tombol **Tambah** untuk menyimpan task ke dalam daftar
- Daftar task yang ditampilkan dalam bentuk `Card`
- Icon delete untuk menghapus task tertentu

Fokus utama project ini adalah memahami:

- Cara kerja `StatefulWidget`
- Penggunaan `TextEditingController`
- Pengelolaan data dalam `List`
- Update tampilan menggunakan `setState()`

---

## Widget yang Digunakan

Project ini mendemonstrasikan penggunaan:

- `MaterialApp`
- `Scaffold`
- `AppBar`
- `TextField`
- `TextEditingController`
- `ElevatedButton`
- `SizedBox`
- `Padding`
- `Column`
- `Expanded`
- `ListView.builder`
- `Card`
- `ListTile`
- `IconButton`
- `setState()`

---

## Struktur Logika Program

- `taskController` → Mengambil dan mengontrol input dari TextField
- `tasks` → List untuk menyimpan daftar task
- `tambahTask()` → Menambahkan task ke dalam list jika tidak kosong
- `hapusTask(index)` → Menghapus task berdasarkan index
- `setState()` → Memperbarui UI setiap terjadi perubahan data

---

## Cara Menjalankan Project

1. Clone repository ini:
   ```bash
   git clone <url-repository>
   ```
2. Masuk ke folder project:
   ```bash
   cd pab_pertemuan_2_todolist
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Jalankan aplikasi:
   ```bash
   flutter run
   ```

---
