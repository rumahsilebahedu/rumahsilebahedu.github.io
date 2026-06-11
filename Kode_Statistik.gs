// ============================================================
// KODE_STATISTIK.GS — Rumah SiLebah EDU Activity Tracker
// ============================================================
// CARA DEPLOY:
// 1. Buka script.google.com → buat project baru
// 2. Paste seluruh kode ini
// 3. Klik Deploy > New deployment > Web App
// 4. Execute as: Me | Who has access: Anyone
// 5. Copy URL deployment → tempel di statistik.html pada variabel SCRIPT_URL
// ============================================================

var SHEET_NAME = "AktivitasRumahSiLebah";
var ADMIN_SECRET = "silebahedu2026"; // Kunci rahasia untuk GET data

function doPost(e) {
  try {
    var ss = SpreadsheetApp.getActiveSpreadsheet();
    var sheet = ss.getSheetByName(SHEET_NAME);

    // Buat sheet baru jika belum ada
    if (!sheet) {
      sheet = ss.insertSheet(SHEET_NAME);
      sheet.appendRow(["Waktu", "Nama", "Role", "Kelas/Anak", "Fitur", "Halaman"]);
      sheet.getRange(1, 1, 1, 6).setFontWeight("bold").setBackground("#ffde59").setFontColor("#1a1d24");
      sheet.setColumnWidth(1, 200);
      sheet.setColumnWidth(2, 180);
      sheet.setColumnWidth(5, 150);
    }

    // Parse data JSON dari body request
    var data = {};
    if (e.postData && e.postData.contents) {
      data = JSON.parse(e.postData.contents);
    }

    var waktu     = data.waktu     || new Date().toLocaleString("id-ID");
    var nama      = data.nama      || "Anonim";
    var role      = data.role      || "-";
    var kelas     = data.kelas     || "-";
    var fitur     = data.fitur     || "-";
    var halaman   = data.halaman   || "-";

    sheet.appendRow([waktu, nama, role, kelas, fitur, halaman]);

    return ContentService.createTextOutput(JSON.stringify({ status: "success", message: "Data logged" }))
                         .setMimeType(ContentService.MimeType.JSON);
  } catch (error) {
    return ContentService.createTextOutput(JSON.stringify({ status: "error", message: error.toString() }))
                         .setMimeType(ContentService.MimeType.JSON);
  }
}

function doGet(e) {
  var secret = e.parameter.secret;
  
  // Validasi secret key demi keamanan
  if (secret !== ADMIN_SECRET) {
    return ContentService.createTextOutput(JSON.stringify({ status: "error", message: "Unauthorized access" }))
                         .setMimeType(ContentService.MimeType.JSON);
  }

  try {
    var ss = SpreadsheetApp.getActiveSpreadsheet();
    var sheet = ss.getSheetByName(SHEET_NAME);
    
    if (!sheet) {
      return ContentService.createTextOutput(JSON.stringify({ status: "success", data: [] }))
                           .setMimeType(ContentService.MimeType.JSON);
    }

    var rows = sheet.getDataRange().getValues();
    var data = [];
    
    // index 0 adalah header, data dimulai dari baris index 1
    for (var i = 1; i < rows.length; i++) {
      data.push({
        waktu: rows[i][0],
        nama: rows[i][1],
        role: rows[i][2],
        kelas: rows[i][3],
        fitur: rows[i][4],
        halaman: rows[i][5]
      });
    }

    return ContentService.createTextOutput(JSON.stringify({ status: "success", data: data }))
                         .setMimeType(ContentService.MimeType.JSON);
  } catch (error) {
    return ContentService.createTextOutput(JSON.stringify({ status: "error", message: error.toString() }))
                         .setMimeType(ContentService.MimeType.JSON);
  }
}
