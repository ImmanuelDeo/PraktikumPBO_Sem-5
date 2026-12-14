# Minggu 13 — Modul 13 (JDBC Part 2)

Latihan terbimbing melanjutkan project Modul 12 (tambah update dan delete), ditambah tugas mandiri berupa CRUD tabel `eksperimen`.

## Isi folder

```text
minggu-13/
├── Modul13_103132430001_ImmanuelRadityaDeo.pdf   # laporan yang dikumpulkan
├── code/
│   ├── guided/      # modul13.war  — daftar, tambah, update, delete barang
│   └── unguided/    # modul13u.war — CRUD + statistik tabel eksperimen
└── docs/img/        # screenshot hasil eksekusi yang dipakai di laporan
```

## Menjalankan kode

Butuh JDK 17+, Maven, Tomcat 9, dan MySQL:

```bash
cd code/guided   && mvn -B package    # target/modul13.war
cd code/unguided && mvn -B package    # target/modul13u.war
```

Salin kedua WAR ke `$CATALINA_HOME/webapps/`, jalankan Tomcat, lalu sesuaikan koneksi MySQL di masing-masing `src/main/java/classes/JDBC.java`.

Tabel yang dipakai: `test.barang (id_barang, nama)` dan `test.eksperimen (id, nama_model, algoritma, akurasi)`.

- Guided: `http://localhost:8080/modul13/daftarbarang.jsp` (kolom Aksi berisi Update dan Delete).
- Unguided: `http://localhost:8080/modul13u/daftareksperimen.jsp` (akurasi divalidasi 0–100 di server).
