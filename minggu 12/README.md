# Minggu 12 — Modul 11 dan Modul 12

Satu laporan untuk dua modul, sesuai instruksi asisten praktikum: HTML/CSS/JavaScript (Modul 11) dilanjutkan JSP, Servlet, dan JDBC (Modul 12).

## Isi folder

```text
minggu 12/
├── docs/
│   ├── Modul11-12_103132430001_ImmanuelRadityaDeo.pdf   # laporan yang dikumpulkan
│   └── img/                                             # screenshot bukti eksekusi
└── project/
    ├── modul-11/       # HTML, CSS, JavaScript
    │   ├── guided/     # index.html, script.js, img/bromo.jpg
    │   ├── unguided/   # index.html, style.css
    │   └── pom.xml
    └── modul-12/       # Maven webapp: JSP, Servlet, JDBC
        ├── pom.xml
        └── src/main/{java,webapp}
```

## Menjalankan kode

**Modul 11** — buka `project/modul-11/guided/index.html` dan `project/modul-11/unguided/index.html` langsung di browser.

**Modul 12** — butuh JDK 17+, Maven, Tomcat 9, dan MySQL:

```bash
cd project/modul-12
mvn -B package                      # menghasilkan target/modul12.war
cp target/modul12.war $CATALINA_HOME/webapps/
$CATALINA_HOME/bin/startup.sh       # Windows: bin\startup.bat
```

Sesuaikan URL, user, dan password MySQL pada `src/main/java/classes/JDBC.java` sebelum build. Tabel yang dipakai: `test.barang (id_barang, nama)`.

Halaman uji: `http://localhost:8080/modul12/latihanjsp.jsp`, `/index.jsp`, `/jdbc.jsp`, `/daftarbarang.jsp`, `/tambahbarang.jsp`.
