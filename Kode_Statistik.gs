// ============================================================
// KODE_STATISTIK.GS — Rumah SiLebah EDU Activity Tracker
// ============================================================
// CARA DEPLOY (Pilih Salah Satu):
// 
// METODE A (SANGAT DIREKOMENDASIKAN - CONTAINER BOUND):
// 1. Buka Google Sheets baru atau lama Anda.
// 2. Klik menu "Ekstensi" (Extensions) di atas → pilih "Apps Script".
// 3. Hapus semua kode bawaan, lalu paste seluruh kode di bawah ini.
// 4. SPREADSHEET_ID di bawah biarkan kosong (tetap "").
// 
// METODE B (STANDALONE SCRIPT):
// 1. Buka script.google.com → klik "New Project".
// 2. Paste seluruh kode di bawah ini.
// 3. Buat Google Sheets baru di Google Drive Anda, lalu copy ID Spreadsheet-nya
//    (ID berada di URL bar: https://docs.google.com/spreadsheets/d/[ID_DI_SINI]/edit).
// 4. Masukkan ID tersebut pada variabel SPREADSHEET_ID di bawah ini.
// ============================================================

var SPREADSHEET_ID = ""; // Kosongkan jika menggunakan METODE A
var SHEET_NAME = "AktivitasRumahSiLebah";
var ADMIN_SECRET = "silebahedu2026"; // Kunci rahasia untuk GET data

function getSpreadsheet() {
  if (SPREADSHEET_ID && SPREADSHEET_ID.trim() !== "") {
    return SpreadsheetApp.openById(SPREADSHEET_ID);
  }
  var ss = SpreadsheetApp.getActiveSpreadsheet();
  if (!ss) {
    throw new Error("Spreadsheet tidak ditemukan! Jika Anda membuat script langsung dari script.google.com (Metode B), silakan isi variabel SPREADSHEET_ID dengan ID Google Sheets Anda.");
  }
  return ss;
}

function doPost(e) {
  try {
    var ss = getSpreadsheet();
    var sheet = ss.getSheetByName(SHEET_NAME);

    // Buat sheet baru jika belum ada
    if (!sheet) {
      sheet = ss.insertSheet(SHEET_NAME);
      sheet.appendRow(["Waktu", "Nama", "Role", "Kelas/Anak", "Fitur", "Halaman", "Kecamatan"]);
      sheet.getRange(1, 1, 1, 7).setFontWeight("bold").setBackground("#ffde59").setFontColor("#1a1d24");
      sheet.setColumnWidth(1, 200);
      sheet.setColumnWidth(2, 180);
      sheet.setColumnWidth(5, 150);
      sheet.setColumnWidth(7, 150);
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
    var kecamatan = data.kecamatan || "-";

    sheet.appendRow([waktu, nama, role, kelas, fitur, halaman, kecamatan]);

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
    var ss = getSpreadsheet();
    var sheet = ss.getSheetByName(SHEET_NAME);
    
    if (!sheet) {
      return ContentService.createTextOutput(JSON.stringify({ 
        status: "success", 
        isAggregated: true, 
        summary: { totalAccess: 0, topFitur: "-", uniqueUsers: 0, siswaAccess: 0 }, 
        fiturCounts: {}, 
        roleCounts: {}, 
        kecamatanCounts: {}, 
        mapelStats: {}, 
        recentData: [] 
      })).setMimeType(ContentService.MimeType.JSON);
    }

    var rows = sheet.getDataRange().getValues();
    
    // Jika data sangat sedikit (hanya header atau kosong)
    if (rows.length <= 1) {
      return ContentService.createTextOutput(JSON.stringify({ 
        status: "success", 
        isAggregated: true, 
        summary: { totalAccess: 0, topFitur: "-", uniqueUsers: 0, siswaAccess: 0 }, 
        fiturCounts: {}, 
        roleCounts: {}, 
        kecamatanCounts: {}, 
        mapelStats: {}, 
        recentData: [] 
      })).setMimeType(ContentService.MimeType.JSON);
    }

    // Inisialisasi variabel agregasi
    var totalAccess = rows.length - 1;
    var uniqueNames = {};
    var siswaAccess = 0;
    var fiturCounts = {};
    var roleCounts = { "siswa": 0, "guru": 0 };
    var kecamatanCounts = {};
    
    var categories = {
      'Fase A': {}, 'Fase B': {}, 'Fase C': {}, 'Inklusi': {}, 'AI': {}, 'MP IFP': {}, 'TES GB': {}
    };
    var mapelCategoriesList = ['Fase A', 'Fase B', 'Fase C', 'Inklusi', 'AI', 'MP IFP', 'TES GB'];

    // Proses data secara efisien dalam satu loop
    for (var i = 1; i < rows.length; i++) {
      var row = rows[i];
      var waktu = row[0];
      var nama = String(row[1] || "Anonim").trim();
      var role = String(row[2] || "-").trim();
      var kelas = String(row[3] || "-").trim();
      var fit = String(row[4] || "-").trim();
      var halaman = String(row[5] || "-").trim();
      var kecamatan = String(row[6] || "-").trim();
      
      // Lewati baris yang benar-benar kosong
      if (nama === "" && role === "-" && fit === "-") {
        totalAccess--;
        continue;
      }
      
      // 1. Unique users
      uniqueNames[nama] = true;
      
      // 2. Role count
      var roleLower = role.toLowerCase();
      if (roleLower === 'siswa') {
        siswaAccess++;
        roleCounts.siswa++;
      } else if (roleLower === 'guru') {
        roleCounts.guru++;
      }
      
      // 3. Fitur count
      fiturCounts[fit] = (fiturCounts[fit] || 0) + 1;
      
      // 4. Kecamatan count
      if (kecamatan !== "-" && kecamatan !== "") {
        var kecNorm = kecamatan.charAt(0).toUpperCase() + kecamatan.slice(1).toLowerCase();
        kecamatanCounts[kecNorm] = (kecamatanCounts[kecNorm] || 0) + 1;
      }
      
      // 5. Mapel Stats & Leaderboard
      var userKey = nama + "||" + role + "||" + kecamatan;
      
      // Helper function inside loop scope
      var addClickAgg = function(cat, item) {
        if (!categories[cat][item]) {
          categories[cat][item] = { count: 0, users: {} };
        }
        categories[cat][item].count++;
        if (!categories[cat][item].users[userKey]) {
          categories[cat][item].users[userKey] = {
            nama: nama,
            role: role,
            kecamatan: kecamatan,
            count: 0
          };
        }
        categories[cat][item].users[userKey].count++;
      };

      if (fit === 'MP IFP') {
        addClickAgg('MP IFP', 'Media Pembelajaran IFP');
      } else if (fit === 'TES GB') {
        addClickAgg('TES GB', 'Test Gaya Belajar');
      } else {
        for (var cIdx = 0; cIdx < mapelCategoriesList.length; cIdx++) {
          var cat = mapelCategoriesList[cIdx];
          var prefix = cat + " - ";
          if (halaman.indexOf(prefix) === 0) {
            var mapelName = halaman.substring(prefix.length);
            addClickAgg(cat, mapelName);
            break;
          }
        }
      }
    }

    // Hitung Fitur Terpopuler
    var topFitur = "-";
    var maxFiturVal = -1;
    for (var f in fiturCounts) {
      if (fiturCounts[f] > maxFiturVal) {
        maxFiturVal = fiturCounts[f];
        topFitur = f;
      }
    }

    var uniqueUsersCount = Object.keys(uniqueNames).length;

    // Ambil 1000 data terakhir untuk riwayat aktivitas (recentData)
    var recentData = [];
    var limit = Math.min(1001, rows.length); // ambil baris-baris akhir
    for (var j = rows.length - 1; j >= rows.length - limit + 1; j--) {
      if (j <= 0) break;
      var rRow = rows[j];
      var rNama = String(rRow[1] || "").trim();
      var rRole = String(rRow[2] || "").trim();
      var rFitur = String(rRow[4] || "").trim();
      
      // Lewati jika baris kosong
      if (rNama === "" && rRole === "" && rFitur === "") {
        continue;
      }

      recentData.push({
        waktu: rRow[0],
        nama: rRow[1] || "Anonim",
        role: rRow[2] || "-",
        kelas: rRow[3] || "-",
        fitur: rRow[4] || "-",
        halaman: rRow[5] || "-",
        kecamatan: rRow[6] || "-"
      });
    }

    var result = {
      status: "success",
      isAggregated: true,
      summary: {
        totalAccess: totalAccess,
        topFitur: topFitur,
        uniqueUsers: uniqueUsersCount,
        siswaAccess: siswaAccess
      },
      fiturCounts: fiturCounts,
      roleCounts: roleCounts,
      kecamatanCounts: kecamatanCounts,
      mapelStats: categories,
      recentData: recentData
    };

    return ContentService.createTextOutput(JSON.stringify(result))
                         .setMimeType(ContentService.MimeType.JSON);

  } catch (error) {
    return ContentService.createTextOutput(JSON.stringify({ status: "error", message: error.toString() }))
                         .setMimeType(ContentService.MimeType.JSON);
  }
}
