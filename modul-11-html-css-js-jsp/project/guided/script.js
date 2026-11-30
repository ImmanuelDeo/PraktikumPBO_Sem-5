let belumDiisi;
let nama = "Budi";
nama = 1;

const data = ["satu", 2, true];
const matriks = [[1, 2], ["satu", "dua"]];

data.push("d");
data.pop();

const mobil = {
    "warna-badan": "merah",
    "nomor-polisi": "BK1234AB"
};

const jadwal = {
    platform: 34,
    telahBerangkat: false,
    asal: {
        kodeKota: "MDN",
        namaKota: "Medan",
        waktu: "2013-12-29 14:00"
    },
    tujuan: {
        kodeKota: "JKT",
        namaKota: "Jakarta",
        waktu: "2013-12-29 17:30"
    }
};

mobil["warna-badan"] = "pink";

const ringkasan = [
    "belumDiisi      = " + belumDiisi,
    "nama            = " + nama,
    "data            = " + JSON.stringify(data),
    "matriks         = " + JSON.stringify(matriks),
    "data[2]         = " + data[2],
    "matriks[1][0]   = " + matriks[1][0],
    "data[10]        = " + data[10],
    "data.length     = " + data.length,
    "mobil           = " + JSON.stringify(mobil),
    "jadwal.platform = " + jadwal.platform,
    "jadwal.asal.namaKota   = " + jadwal.asal.namaKota,
    "jadwal.tujuan.namaKota = " + jadwal.tujuan.namaKota
].join("\n");

console.log(ringkasan);

const panel = document.createElement("pre");
panel.id = "output-js";
panel.textContent = "Output script.js\n\n" + ringkasan;
document.getElementById("panel-output").appendChild(panel);
