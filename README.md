# UAS Pemrograman Berorientasi Objek — Sistem Pengelolaan Laundry (Bening Laundry)

Aplikasi desktop kasir dan manajemen pesanan laundry berbasis **Java Swing** dan **SQLite (JDBC)**, dibuat untuk memenuhi tugas Ujian Akhir Semester mata kuliah Pemrograman Berorientasi Objek (SYS61516).

---

## Identitas Kelompok

| No | Nama | NIM | Kelas |
|----|------|-----|-------|
| 1 | Fajar Raihan Hanafi | 2510631250031 | 3A |
| 2 | Muhamad Irfan Zainudin | 2510631250070 | 3A |

**Mata Kuliah:** Pemrograman Berorientasi Objek (SYS61516)
**Dosen Pengampu:** Taufik Ridwan, M.T.
**Program Studi:** S1 Sistem Informasi — Universitas Singaperbangsa Karawang

---

## Tema Proyek

**Sistem Pengelolaan Laundry Kiloan & Satuan** (pilihan tema nomor 6 pada ketentuan UAS).

Bening Laundry mencatat pesanan pelanggan, menghitung tarif dan total biaya secara otomatis, menyimpan data ke basis data SQLite, menampilkan daftar pesanan yang dapat dicari dan disaring, serta memberi perkiraan tanggal selesai yang melewati hari Minggu.

---

## Kebutuhan Sistem

| Komponen | Keterangan |
|----------|------------|
| Bahasa | Java — **JDK 17 atau lebih baru** (pengujian dilakukan pada JDK 25.0.2) |
| GUI | Java Swing (`javax.swing`), komponen kustom tanpa library tambahan |
| Basis data | **SQLite** — berkas `db_laundry.db` dibuat otomatis di folder aplikasi |
| Driver JDBC | SQLite JDBC `3.54.1.0` (`sqlite-jdbc-3.54.1.0.jar`) |
| IDE (opsional) | Visual Studio Code / IntelliJ IDEA |
| Pemodelan UML | PlantUML |
| Integrasi pesan (opsional) | n8n (webhook) + Evolution API untuk notifikasi WhatsApp |

---

## Struktur Repositori

```
UAS-PBO-Java-3A-Kelompok-3/
├── README.md                          Dokumentasi ini
├── config.properties.example          Contoh konfigurasi webhook WhatsApp
├── src/
│   └── LaundryApp.java                Seluruh kode sumber (28 kelas + 1 enum)
├── database/
│   └── laundry.sql                    Skema tabel + data awal (dummy data)
├── docs/
│   ├── Laporan-UAS-PBO.pdf            Laporan akhir lengkap
│   └── class-diagram.png              Class Diagram resolusi tinggi
└── release/
    ├── BeningLaundry.jar              Aplikasi siap jalan (runnable jar)
    └── sqlite-jdbc-3.54.1.0.jar       Driver JDBC SQLite
```

---

## Cara Menjalankan Program

### Cara cepat — langsung dari folder `release/`

1. Pastikan **JDK 17 atau lebih baru** sudah terpasang:
   ```
   java -version
   ```
2. Unduh repositori:
   ```
   git clone https://github.com/JackStore-Code/UAS-PBO-Java-3A-Kelompok-3.git
   cd UAS-PBO-Java-3A-Kelompok-3
   ```
3. Masuk ke folder `release` dan jalankan aplikasi:
   ```
   cd release
   java -jar BeningLaundry.jar
   ```
   > Bila muncul galat *driver SQLite tidak ditemukan*, jalankan dengan classpath eksplisit:
   > ```
   > java -cp "BeningLaundry.jar;sqlite-jdbc-3.54.1.0.jar" LaundryApp
   > ```

### Cara kompilasi dari sumber

```
javac -encoding UTF-8 -d build src/LaundryApp.java
java -cp "build;sqlite-jdbc-3.54.1.0.jar" LaundryApp
```

### Memulihkan data awal

Berkas `db_laundry.db` dibuat otomatis saat aplikasi pertama kali dijalankan. Untuk memuat data awal (dummy data) dari skrip SQL:

```
sqlite3 db_laundry.db < database/laundry.sql
```

### Mode pemeriksaan tanpa GUI

Memeriksa koneksi database, tarif, perhitungan total, dan format tanggal tanpa membuka jendela:

```
java -cp "release/BeningLaundry.jar;sqlite-jdbc-3.54.1.0.jar" LaundryApp --cek
```

Keluaran yang diharapkan berakhir dengan `HASIL: OK`.

### Mengaktifkan notifikasi WhatsApp (opsional)

Salin `config.properties.example` menjadi `config.properties`, lalu isi alamat webhook n8n:

```
webhook.wa=http://localhost:5678/webhook/laundry-struk
```

Bila server pengirim tidak aktif, aplikasi tetap berjalan normal dan hanya menampilkan pemberitahuan singkat.

---

## Penerapan 4 Pilar PBO

Program ini menerapkan 4 pilar utama Object-Oriented Programming secara terstruktur.

### 1. Abstraction (Abstraksi)
- Diterapkan pada kelas abstrak `abstract class LayananLaundry`, sebagai *blueprint* yang mewajibkan setiap jenis layanan menentukan tarifnya sendiri melalui method abstrak `tarifSatuan()` dan `estimasiHariDefault()`.
- Kelas utilitas `Tanggal`, `Tema`, dan `Gambar` memiliki konstruktor private sehingga tidak dapat diinstansiasi.

### 2. Inheritance (Pewarisan)
```java
class LaundryKiloan extends LayananLaundry
class LaundrySatuan extends LayananLaundry
```
Pewarisan juga dipakai pada hirarki komponen tampilan: `Kartu` menjadi kelas induk bagi `KartuStatistik`, `PanelHeader`, `DialogHapus`, `Toast`, dan `TabelPesanan`.

### 3. Polymorphism (Polimorfisme)
- **Method Overriding:** `LaundryKiloan` dan `LaundrySatuan` mengimplementasikan `tarifSatuan()` dengan aturan berbeda.
- **Dynamic Binding:** objek layanan dipanggil secara polimorfis melalui tipe referensi induk `LayananLaundry` pada method `buatLayanan()` dan `hitungTotal()`.

### 4. Encapsulation (Enkapsulasi)
- Seluruh atribut kelas model bersifat `private` dan diakses melalui getter/setter.
- Setter memvalidasi nilai: `setJumlah()` menolak nilai negatif, sehingga objek tidak pernah berada pada keadaan tidak valid.

---

## Fitur Aplikasi

* **Pencatatan Pesanan:** input nama pelanggan, nomor telepon, jenis layanan (Kiloan / Satuan), pilihan item, dan berat/jumlah.
* **Perhitungan Otomatis:** menghitung tarif satuan dan total estimasi harga secara *real-time*.
* **Format ID Rapi:** ID pesanan otomatis berformat formal (`LND-001`, `LND-002`, dst.).
* **Update Status Langsung di Tabel:** status pesanan (*Belum Diproses*, *Proses*, *Selesai*) dapat diubah dengan satu klik dan langsung tersimpan ke database SQLite.
* **Pencarian dan Filter:** penyaringan berdasarkan nama/kode pesanan dan status, berjalan saat mengetik.
* **Estimasi Tanggal Selesai:** otomatis melewati hari Minggu (bukan hari kerja).
* **Hapus & Reset Form:** menghapus data pesanan dengan dialog konfirmasi dan membersihkan form input.
* **Notifikasi WhatsApp (opsional):** pesan otomatis saat status berubah menjadi *Selesai*, serta pengiriman struk PDF.

### Tampilan Antarmuka
* **Header Gradien:** banner biru-teal dengan judul aplikasi dan dekorasi gelembung sabun.
* **Kartu Statistik (Dashboard):** 4 kartu yang ter-update otomatis dari database: *Total Pesanan*, *Sedang Proses*, *Selesai*, dan *Pendapatan (Selesai)*.
* **Tombol Modern:** tombol bersudut membulat dengan efek *hover* dan *klik*. Tombol `Enter` pada formulir berfungsi sebagai "Tambah Pesanan".
* **Tabel Zebra:** baris data berselang-seling putih/abu-abu muda, header tabel berwarna teal gelap.
* **Lencana Status Berwarna:** kolom status tampil sebagai *badge* pil berwarna (kuning = *Belum Diproses*, biru = *Proses*, hijau = *Selesai*).

---

## Integrasi Basis Data (CRUD)

| Operasi | Implementasi |
|---------|--------------|
| **Create** | Formulir GUI → `PreparedStatement` `INSERT INTO pesanan` |
| **Read** | `SELECT * FROM pesanan ORDER BY id DESC` → ditampilkan di `JTable` melalui `ModelPesanan`, disertai pencarian dan filter status |
| **Update** | Klik baris tabel → data dimuat ke formulir → `UPDATE pesanan SET ... WHERE id = ?` |
| **Delete** | Tombol Hapus → dialog konfirmasi → `DELETE FROM pesanan WHERE id = ?` |

Seluruh perintah SQL menggunakan `PreparedStatement`, bukan penggabungan string, untuk mencegah SQL injection.

---

## Dokumentasi

* Laporan akhir lengkap: [`docs/Laporan-UAS-PBO.pdf`](docs/Laporan-UAS-PBO.pdf)
* Class Diagram resolusi tinggi: [`docs/class-diagram.png`](docs/class-diagram.png)
* Skema basis data + dummy data: [`database/laundry.sql`](database/laundry.sql)

---

## Integrasi WhatsApp (Opsional)

Aplikasi bisa mengirim pesan ke pelanggan lewat nomor WhatsApp toko yang terpisah dari nomor pribadi. Dua pemicu:

1. **Notifikasi selesai** — otomatis saat status pesanan diubah menjadi *Selesai*. Pelanggan menerima teks: cucian sudah selesai dan siap diambil.
2. **Kirim Struk** — tombol yang muncul saat satu pesanan dipilih. Pelanggan menerima invoice PDF bernama `Invoice Laundry - <Nama Pelanggan>.pdf`.

Nomor pelanggan diisi dengan format `08xx`; sistem mengubahnya ke `628xx` secara otomatis. Nomor yang tidak valid tidak akan dikirim.

Nomor pengirim tidak pernah membalas chat masuk, sehingga tidak mengganggu dan aman dari pembatasan WhatsApp.

---

## Anggota & Pembagian Tugas

| Nama | Tugas |
|------|-------|
| Fajar Raihan Hanafi | Perancangan class diagram dan struktur kelas, implementasi empat pilar PBO, konfigurasi koneksi JDBC, integrasi webhook, pengujian, penyusunan laporan |
| Muhamad Irfan Zainudin | Perancangan antarmuka GUI, implementasi komponen Swing kustom, pengolahan data uji, dokumentasi repositori, pengujian |
