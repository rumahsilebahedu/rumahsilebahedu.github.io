# Panduan Integrasi Google Spreadsheet & Apps Script Rumah Robot Wampi

Berikut adalah kode **Google Apps Script** yang langsung dapat membuat header kolom secara otomatis dan merekam secara otomatis seluruh data dari layar Login Guru maupun Siswa.

---

## Langkah 1: Buat dan Pasang Script di Google Sheets

1. Buka Google Drive Anda, buat file **Google Sheets** baru (misal beri nama "Data Login Rumah Robot").
2. Di menu atas pilih **Ekstensi** lalu pilih **Apps Script**.
3. Hapus semua kode `function myFunction() {}` yang ada di layar.
4. *Copy-paste* semua kode di bawah ini ke dalamnya:

```javascript
// === KODE APPS SCRIPT RUMAH ROBOT WAMPI ===

function doPost(e) {
  var sheet = SpreadsheetApp.getActiveSpreadsheet().getActiveSheet();
  
  // Jika spreadsheet masih kosong sama sekali (Baris Terakhir = 0)
  // Script otomatis memformat dan membuatkan Header tabel
  if (sheet.getLastRow() === 0) {
    var headers = [
      "Hari Tanggal", 
      "Login Sebagai", 
      "Nama Lengkap", 
      "Asal Sekolah", 
      "Kecamatan", 
      "Guru Kelas / Kelas", 
      "Hobi"
    ];
    sheet.appendRow(headers);
    
    // Memberikan style tebal (bold) otomatis pada header
    sheet.getRange("A1:G1").setFontWeight("bold").setBackground("#f3f4f6");
    sheet.setFrozenRows(1); // Bekukan baris pertama
  }

  // Menangani data yang dikirim dengan metode x-www-form-urlencoded dari web html
  var wibDate = Utilities.formatDate(new Date(), "GMT+7", "dd/MM/yyyy HH:mm:ss");
  
  var data = e.parameter;
  var peran = data["peran"] || "-";
  var namaLengkap = data["namaLengkap"] || "-";
  var asalSekolah = data["asalSekolah"] || "-";
  var kecamatan = data["kecamatan"] || "-";
  var kelas = data["kelas"] || "-";
  
  // Kolom hobi bisa dari data atau dikosongkan jika dari login guru
  var hobi = data["hobi"] || "-"; 

  // Masukkan (append) baris baru pada spredsheet sesuai kolom
  sheet.appendRow([wibDate, peran, namaLengkap, asalSekolah, kecamatan, kelas, hobi]);

  // Balasan sukses sebagai tanda selesai diproses
  return ContentService.createTextOutput("Success").setMimeType(ContentService.MimeType.TEXT);
}

// Untuk memastikan tampilan link saat dibuka di browser saja
function doGet(e) {
  return ContentService.createTextOutput("Script Rumah Robot Integrasi aktif!");
}
```

---

## Langkah 2: Deploy & Dapatkan URL Endpoint

Setelah di-paste, Anda butuh mendapatkan alamat link.
1. Klik ikon **Simpan** (gambar disket disk) di bagian atas editor.
2. Di pojok kanan atas layar, klik tulisan/tombol biru **Terapkan (Deploy)**.
3. Pilih **Deployment Baru (New deployment)**.
4. Klik ikon roda gigi ⚙️ di sebelah kiri tulisan "Pilih jenis", pastiin Anda mencentang **Aplikasi Web (Web app)**.
5. Isikan kolom pada konfigurasi dengan persis ini:
   - Deskripsi: *Versi 1*
   - Aplikasi web dieksekusi sebagai: **Kirimkan sebagai Saya** / Me
   - Yang memiliki akses: **SIAPA SAJA (Anyone)** (← *Sangat penting agar pendaftaran tidak eror izin*).
6. Klik **Terapkan (Deploy)**.
7. Di layar konfirmasi otorisasi, klik **Authorize Access / Izinkan Akses** > Pilih **Akun Google Anda** > Klik **Advanced/Lanjutan** (teks kecil bawah) > Klik **Buka Apps Script (Tidak aman)** > Pilih **Izinkan**.
8. Sukses! Akan muncul layar bertuliskan URL Aplikasi Web (`https://script.google.com/macros/s/...`). 
**SALIN (COPY) URL PANJANG TERSEBUT**!

---

## Langkah 3: Update Kode Login di Website (HTML)

Saya (AI) telah memasukkan susunan logikanya di file `login-guru.html` dan `login-siswa.html`.  Anda HANYA perlu menempelkan *(Paste)* URL yang baru Anda dapat di masing-masing file tersebut.

Cara menempelkannya:
Buka file `login-guru.html` dan `login-siswa.html` melalui aplikasi code editor Anda.
Anda akan menemukan tulisan berikut di dekat kolom tombol Submit javascript bagian bawah:

```javascript
/* >>> MASUKKAN URL GOOGLE APPS SCRIPT DI BAWAH INI <<< */
const SCRIPT_URL = "URL_APPS_SCRIPT_GOOGLE_ANDA";
```

Ubah menjadi contoh seperti ini (paste tanpa menghapus kutip `"`):
```javascript
const SCRIPT_URL = "https://script.google.com/macros/s/AKfycbxyz.../exec";
```
Simpan! Selesai, dan web Anda sekarang sudah resmi terhubung otomatis ke Spreadsheet tersebut!
