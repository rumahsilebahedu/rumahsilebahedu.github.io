// Pemetaan nama file mata pelajaran ke nama ramah pengguna untuk statistik
var MAPEL_NAMES = {
  // Fase A
  'digitalkelas4pkn.html': 'Fase A - PKn',
  'digitalkelas4bahasaindonesia.html': 'Fase A - Bahasa Indonesia',
  'digitalkelas4matematika.html': 'Fase A - Matematika',
  'digitalkelas4senirupa.html': 'Fase A - Seni Rupa',
  'digitalkelas4ipas.html': 'Fase A - IPAS',
  'digitalisasifaseA-PAI.html': 'Fase A - Pendidikan Agama Islam',
  'digitalisasifaseA-Kristen.html': 'Fase A - Pendidikan Agama Kristen',
  'digitalisasifaseA-Katolik.html': 'Fase A - Pendidikan Agama Katolik',

  // Fase B
  'digitalkelas5pkn.html': 'Fase B - PKn',
  'digitalkelas5bahasaindonesia.html': 'Fase B - Bahasa Indonesia',
  'digitalkelas5ipas.html': 'Fase B - IPAS',
  'digitalkelas5matematika.html': 'Fase B - Matematika',
  'digitalkelas5mulok.html': 'Fase B - Muatan Lokal (Bahasa Jawa)',
  'digitalkelas5informatika.html': 'Fase B - Informatika / TIK',
  'digitalisasifaseB-PAI.html': 'Fase B - Pendidikan Agama Islam',
  'digitalisasifaseB-Kristen.html': 'Fase B - Pendidikan Agama Kristen',
  'digitalisasifaseB-Katolik.html': 'Fase B - Pendidikan Agama Katolik',

  // Fase C
  'digitalkelas6pkn.html': 'Fase C - PKn',
  'digitalkelas6bahasaindonesia.html': 'Fase C - Bahasa Indonesia',
  'digitalkelas6ipas.html': 'Fase C - IPAS',
  'digitalkelas6matematika.html': 'Fase C - Matematika',
  'digitalkelas6mulok.html': 'Fase C - Muatan Lokal (Bahasa Jawa)',
  'digitalkelas6informatika.html': 'Fase C - Informatika / TIK',
  'digitalisasiC-PAI.html': 'Fase C - Pendidikan Agama Islam',
  'digitalisasifaseC-Kristen.html': 'Fase C - Pendidikan Agama Kristen',
  'digitalisasifaseC-Katolik.html': 'Fase C - Pendidikan Agama Katolik',

  // Inklusi
  'digitalkelasilkusi-autisme-asd.html': 'Inklusi - Autisme (ASD)',
  'digitalkelasilkusi-adhd.html': 'Inklusi - ADHD',
  'digitalkelasilkusi-slow-learner.html': 'Inklusi - Slow Learner',
  'digitalkelasilkusi-kesulitan-belajar-ld.html': 'Inklusi - Kesulitan Belajar'
};

// Fungsi untuk menampilkan dan menyembunyikan loading overlay
function showLoading() {
  document.getElementById('loading-overlay').classList.remove('hidden');
  console.log('showLoading called');
}
function hideLoading() {
  document.getElementById('loading-overlay').classList.add('hidden');
  console.log('hideLoading called');
}
window.addEventListener('pageshow', function() { hideLoading(); });
window.addEventListener('popstate', function() { hideLoading(); });

// Fungsi helper untuk redirect dengan loading dan pelacakan
function redirectWithLoading(url) {
  showLoading();
  console.log('redirectWithLoading called with URL:', url);

  var SCRIPT_URL = "https://script.google.com/macros/s/AKfycbxxSKi0WAqVK2345ad2zFzH0ZYjPkFwkiflsO2SsaNoYPaEoL4kwLpVQLS0DBmmUivG/exec";
  var mapelName = MAPEL_NAMES[url];

  if (mapelName) {
    var rawNama = localStorage.getItem("user_nama_depan") || "Anonim";
    var rawRole = localStorage.getItem("user_role") || "siswa";
    var rawKelas = localStorage.getItem("user_kelas") || "-";
    var rawKecamatan = localStorage.getItem("user_kecamatan") || "-";
    
    var cat = "Media Digital";
    var curPage = window.location.pathname.split("/").pop();
    if (curPage.includes("fasea")) cat = "Fase A";
    else if (curPage.includes("faseb")) cat = "Fase B";
    else if (curPage.includes("fasec")) cat = "Fase C";
    else if (curPage.includes("inklusi")) cat = "Inklusi";

    var data = {
      waktu: new Date().toLocaleString("id-ID", { dateStyle: "medium", timeStyle: "short" }),
      nama: rawNama,
      role: rawRole.toLowerCase() === "guru" ? "Guru" : "Siswa",
      kelas: rawKelas,
      fitur: cat,
      halaman: mapelName,
      kecamatan: rawKecamatan
    };

    fetch(SCRIPT_URL, {
      method: "POST",
      mode: "no-cors",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data)
    }).then(function() {
      window.location.href = url;
    }).catch(function() {
      window.location.href = url;
    });
  } else {
    window.location.href = url;
  }
}
function updateNotificationBadge() {
  const badge = document.getElementById('notification-badge');
  const notifications = JSON.parse(localStorage.getItem('notifications') || '[]');
  const unreadCount = notifications.filter(n => !n.read).length;
  if (unreadCount > 0) {
    badge.textContent = unreadCount > 9 ? '9+' : unreadCount;
    badge.classList.remove('hidden');
  } else {
    badge.classList.add('hidden');
  }
  console.log('updateNotificationBadge called, unread count:', unreadCount);
}
function openNotificationsModal() {
  const modal = document.getElementById('notifications-modal');
  const notificationsList = document.getElementById('notifications-list');
  let notifications = JSON.parse(localStorage.getItem('notifications') || '[]');
  
  if (notifications.length === 0) {
    notificationsList.innerHTML = '<p class="text-gray-500 text-center">Tidak ada notifikasi</p>';
  } else {
    notificationsList.innerHTML = notifications.map((notification, index) => `
      <div class="mb-3 p-3 bg-gray-50 rounded-lg ${notification.read ? 'opacity-60' : ''}">
        <h4 class="font-semibold text-gray-800">${notification.title}</h4>
        <p class="text-sm text-gray-600">${notification.message}</p>
        ${notification.url ? `<a href="${notification.url}" target="_blank" class="text-blue-500 text-sm hover:underline">Lihat Detail</a>` : ''}
        <div class="text-xs text-gray-400 mt-1">${new Date(notification.timestamp).toLocaleString()}</div>
      </div>
    `).join('');
  }
  // Tandai semua notifikasi sebagai sudah dibaca
  notifications = notifications.map(n => ({...n, read: true}));
  localStorage.setItem('notifications', JSON.stringify(notifications));
  updateNotificationBadge();
  modal.classList.remove('hidden');
  console.log('openNotificationsModal called');
}

function closeNotificationsModal() {
  const modal = document.getElementById('notifications-modal');
  modal.classList.add('hidden');
  console.log('closeNotificationsModal called');
}

// Fungsi untuk menambahkan notifikasi media digital baru
function addMediaDigitalNotification(title, subject, message, url) {
  const notifications = JSON.parse(localStorage.getItem('notifications') || '[]');
  const newNotification = {
    title: title,
    message: message,
    url: url,
    timestamp: new Date().toISOString(),
    read: false
  };
  // Cek apakah notifikasi sudah ada untuk menghindari duplikasi
  const isDuplicate = notifications.some(n => n.message === newNotification.message);
  if (!isDuplicate) {
    notifications.unshift(newNotification);
    localStorage.setItem('notifications', JSON.stringify(notifications));
    updateNotificationBadge(); // Update badge setelah menambah notifikasi
  }
  console.log('addMediaDigitalNotification called for:', title);
}

// Tambahkan notifikasi media digital yang baru ditambahkan
const digitalMediaList = [
  {
    title: 'IPAS AI',
    subject: 'MAPEL AI',
    message: 'Media digital "IPAS AI" Kelas 3-6 berbasis AI telah ditambahkan.',
    url: 'https://silebahipas.netlify.app/'
  },
  {
    title: 'PPKN AI',
    subject: 'MAPEL AI',
    message: 'Media digital "PPKN AI" Kelas 1-6 berbasis AI telah ditambahkan.',
    url: 'https://silebahppkn.netlify.app/'
  },
  {
    title: 'Bahasa Indonesia AI',
    subject: 'MAPEL AI',
    message: 'Media digital "Bahasa Indonesia AI" Kelas 1-6 berbasis AI telah ditambahkan.',
    url: 'https://silebahbhsindo.netlify.app/'
  },
  {
    title: 'Pendidikan Agama Kristen',
    subject: 'MAPEL UMUM',
    message: 'Media digital "Pendidikan Agama Kristen" Kelas 1-6 untuk Fase A, B, dan C telah ditambahkan.',
    url: 'https://silebahkristen.netlify.app/'
  },
  {
    title: 'Pendidikan Agama Katolik',
    subject: 'MAPEL UMUM',
    message: 'Media digital "Pendidikan Agama Katolik" Kelas 1-6 untuk Fase A, B, dan C telah ditambahkan.',
    url: 'https://silebahkatolik.netlify.app/'
  },
  {
    title: 'Belajar Membaca Bersama',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Membaca Bersama" untuk KELAS INKLUSI SLOW LEARNER telah ditambahkan.',
    url: 'https://belajarmembaca123.my.canva.site/'
  },
  {
    title: 'Belajar Abjad Menarik',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Abjad Menarik" untuk KELAS INKLUSI SLOW LEARNER DAN ADHD telah ditambahkan.',
    url: 'https://belajar-abjad-menarik.my.canva.site/'
  },
  {
    title: 'Buah Cerita Indonesia',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Buah Cerita Indonesia" untuk KELAS INKLUSI ADHD dan SLOW LEARNER telah ditambahkan.',
    url: 'https://buah-cerita-indoe.lovable.app'
  },
  {
    title: 'Color ABC Buddy',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Color ABC Buddy" untuk KELAS INKLUSI ADHD telah ditambahkan.',
    url: 'https://color-abc-buddy.lovable.app'
  },
  {
    title: 'Ayo Belajar Berhitung',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Ayo Belajar Berhitung" untuk KELAS INKLUSI SLOW LEARNER telah ditambahkan.',
    url: 'https://claude.ai/public/artifacts/013e79a3-a5ba-4568-b54e-0f5e85b4bab6'
  },
  {
    title: 'Ayo Berhitung 1 - 10',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Ayo Berhitung 1 - 10" untuk KELAS INKLUSI AUTIS telah ditambahkan.',
    url: 'https://berhitung1-10.my.canva.site/aplikasi-pembelajaran-matematika-menghitung-buah-apel-warna-warni-untuk-anak-inklusi'
  },
  {
    title: 'Belajar Huruf Abdjad',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Huruf Abdjad" untuk KELAS INKLUSI AUTIS telah ditambahkan.',
    url: 'https://belajar-huruf-abjad.my.canva.site/'
  },
  {
    title: 'BELAJAR HURUF INTERAKTIF',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "BELAJAR HURUF INTERAKTIF" untuk KELAS INKLUSI SLOW LEARNER telah ditambahkan.',
    url: 'https://belajarhurufinteraktif.my.canva.site/'
  },
  {
    title: 'Hitung Ceria Anakku',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Hitung Ceria Anakku" untuk KELAS INKLUSI KESULITAN BELAJAR telah ditambahkan.',
    url: 'https://hitung-ceria-anakku.lovable.app'
  },
  {
    title: 'Mengenal Huruf',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Mengenal Huruf" untuk KELAS INKLUSI KESULITAN BELAJAR telah ditambahkan.',
    url: 'https://profilgurupembelajaran-mengenalhuruf.my.canva.site/'
  },
  {
    title: 'Pengenalan Abdjad Dengan Gambar',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Pengenalan Abdjad Dengan Gambar" untuk KELAS INKLUSI KESULITAN BELAJAR telah ditambahkan.',
    url: 'https://hasil-kekulusansdnmunggut03.my.canva.site/aplikasi-interaktif-pengenalan-abjad-dengan-gambar-menarik'
  },
  {
    title: 'Belajar Huruf Dan Warna',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Huruf Dan Warna" untuk KELAS INKLUSI KESULITAN BELAJAR telah ditambahkan.',
    url: 'https://belajar-huruf-dan-warna.my.canva.site/'
  },
  {
    title: 'Belajar Simbol Pancasila',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Simbol Pancasila" untuk KELAS INKLUSI ADHD telah ditambahkan.',
    url: 'https://belajar-simbol-pancasila.my.canva.site/aplikasi-interaktif-mengenal-garis-dalam-seni-rupa'
  },
  {
    title: 'Aplikasi Membaca Interaktif',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Aplikasi Membaca Interaktif" untuk KELAS INKLUSI KESULITAN BELAJAR telah ditambahkan.',
    url: 'https://mediapembelajaraninteraktifabk84.my.canva.site/aplikasi-pembelajaran-interaktif-untuk-anak-inklusi'
  },
  {
    title: 'EJA CERIA ANAK',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "EJA CERIA ANAK" untuk KELAS INKLUSI SLOW LEARNER telah ditambahkan.',
    url: 'https://eja-ceria-anak.lovable.app'
  },
  {
    title: 'Penjumlahan Dan Pengurangan',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Penjumlahan Dan Pengurangan" untuk KELAS INKLUSI ADHD telah ditambahkan.',
    url: 'https://belajarpenambahanpengurangankelas1.my.canva.site/aplikasi-pembelajaran-interaktif-untuk-anak-inklusi'
  },
  {
    title: 'Belajar Membaca Menulis',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Membaca Menulis" untuk KELAS INKLUSI SLOW LEARNER telah ditambahkan.',
    url: 'https://belajarmembacamenulis.my.canva.site/'
  },
  {
    title: 'Color ABC Buddy',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Color ABC Buddy" untuk KELAS INKLUSI ADHD telah ditambahkan.',
    url: 'https://preview--color-abc-buddy.lovable.app/'
  },
  {
    title: 'Mencocokan Warna Dan Mengelompokkan Warna Dengan Jumlahnya.',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Mencocokan Warna Dan Mengelompokkan Warna Dengan Jumlahnya." untuk KELAS INKLUSI AUTIS telah ditambahkan.',
    url: 'https://mengenalsuara.my.canva.site/aplikasi-matematika-mencocokkan-jumlah-dan-mengelompokkan-warna'
  },
  {
    title: 'Belajar Fotosintesis',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Fotosintesis" untuk KELAS INKLUSI ADHD telah ditambahkan.',
    url: 'https://belajar-fotosintesis-ceria.lovable.app'
  },
  {
    title: 'Senyum Aksara Ceria',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Senyum Aksara Ceria" untuk KELAS INKLUSI SLOW LEARNER telah ditambahkan.',
    url: 'https://senyum-aksara-ceria.lovable.app/'
  },
  {
    title: 'Nama Malaikat Dan Tugas',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Nama Malaikat Dan Tugas" untuk DISABILITAS INTELEKTUAL, SLOW LEARNER telah ditambahkan.',
    url: 'https://lombakirstkipkn.my.canva.site/aplikasi-pembelajaran-anak-inklusi-nama-nama-malaikat-dan-tugasnya'
  },
  {
    title: 'Belajar Membaca Bersama',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Membaca Bersama" untuk KELAS INKLUSI SLOW LEARNER telah ditambahkan.',
    url: 'https://belajarmembacabersama.my.canva.site/'
  },
  {
    title: 'Belajar Huruf Fokal',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Huruf Fokal" untuk KELAS INKLUSI SLOW LEARNER telah ditambahkan.',
    url: 'https://belajarmembaca123.my.canva.site/aplikasi-media-pembelajaran-interaktif-huruf-vokal-untuk-anak-inklusi'
  },
  {
    title: 'APLIKASI INTERAKTIF MEMBACA',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "APLIKASI INTERAKTIF MEMBACA" untuk KELAS INKLUSI SLOW LEARNER telah ditambahkan.',
    url: 'https://belajar-abjad-menarik.my.canva.site/aplikasi-interaktif-untuk-anak-disleksia'
  },
  {
    title: 'Bahasa Isyarat',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Bahasa Isyarat" untuk TUNA RUNGU-WICARA telah ditambahkan.',
    url: 'https://belajarbahasaisyarat.my.canva.site/'
  },
  {
    title: 'Merangkai Kata',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Merangkai Kata" untuk SLOW LEARNER telah ditambahkan.',
    url: 'https://bentukbangundatar.my.canva.site/aplikasi-merangkai-kata-untuk-anak-inklusi-kelas-2-sd'
  },
  {
    title: 'MENYUSUN KOSA KATA',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "MENYUSUN KOSA KATA" untuk SLOW LEARNER telah ditambahkan.',
    url: 'https://autie-words-fun.lovable.app/'
  },
  {
    title: 'Negara ASEAN',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Negara ASEAN" untuk KELAS INKLUSI AUTIS telah ditambahkan.',
    url: 'https://belajar-tulang-manusia.my.canva.site/negara-negara-asean'
  },
  {
    title: 'Dunia Kata dan Huruf',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Dunia Kata dan Huruf" untuk SLOW LEARNER telah ditambahkan.',
    url: 'https://dunia-kata-dan-huruf.my.canva.site/aplikasi-pembelajaran-interaktif-untuk-anak-inklusi-kelas-1'
  },
  {
    title: 'Rangka Manusia',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Rangka Manusia" untuk SLOW LEARNER telah ditambahkan.',
    url: 'https://rangkamanusia123445.my.canva.site/dagvxfr-hxm'
  },
  {
    title: 'Belajar Huruf Vokal 123',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Huruf Vokal 123" untuk KELAS INKLUSI AUTIS telah ditambahkan.',
    url: 'https://belajar-huruf-vokal-1234.my.canva.site/'
  },
  {
    title: 'ANAK HEBAT 123',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "ANAK HEBAT 123" untuk ADHD HIPERAKTIF telah ditambahkan.',
    url: 'https://anakhebat123.my.canva.site/'
  },
  {
    title: 'Belajar Membedakan Huruf',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Membedakan Huruf" untuk KELAS INKLUSI AUTIS telah ditambahkan.',
    url: 'https://belajar-membedakan-huruf.my.canva.site/'
  },
  {
    title: 'Belajar Pecahan Seru',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Pecahan Seru" untuk SLOW LEARNER telah ditambahkan.',
    url: 'https://belajar-matematika-seru.my.canva.site/aplikasi-pembelajaran-bilangan-pecahan-untuk-slow-learner'
  },
  {
    title: 'Belajar Suku Kata',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Suku Kata" untuk KELAS INKLUSI AUTIS telah ditambahkan.',
    url: 'https://belajar-suku-kata.my.canva.site/'
  },
  {
    title: 'Belajar Matematika',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Matematika" untuk SLOW LEARNER telah ditambahkan.',
    url: 'https://latihan-membaca.my.canva.site/dagvxrqzcm8'
  },
  {
    title: 'Mengenal Propinsi di Pulau Jawa',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Mengenal Propinsi di Pulau Jawa" untuk SLOW LEARNER telah ditambahkan.',
    url: 'https://propinsijawa.my.canva.site/aplikasi-mengenal-provinsi-di-pulau-jawa-untuk-kelas-5-sd'
  },
  {
    title: 'Belajar Menyenangkan',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Menyenangkan" untuk SLOW LEARNER telah ditambahkan.',
    url: 'https://happy-minds-match.lovable.app'
  },
  {
    title: 'Belajar Perkalian',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Perkalian" untuk SLOW LEARNER telah ditambahkan.',
    url: 'https://belajar-perkalian-seru.my.canva.site/belajar-perkalian-tingkat-rendah-kelas-3'
  },
  {
    title: 'Mencocokan Gambar',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Mencocokan Gambar" untuk KELAS INKLUSI ADHD telah ditambahkan.',
    url: 'https://sound-snap-learn.lovable.app'
  },
  {
    title: 'Huruf Hijaiyah',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Huruf Hijaiyah" untuk KELAS INKLUSI ADHD telah ditambahkan.',
    url: 'https://aplikasi-huruf-hijaiyyah-untuk-inklusi.my.canva.site/'
  },
  {
    title: 'Belajar Membaca v1',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Membaca v1" untuk KELAS INKLUSI KESULITAN BELAJAR DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://belajarmembacav1.github.io/index.html'
  },
  {
    title: 'Belajar Abjad Seru v1',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Abjad Seru v1" untuk KELAS INKLUSI ADHD DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://belajarabjadv1.github.io/index.html'
  },
  {
    title: 'Belajar Abjad Seru v2',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Abjad Seru v2" untuk KELAS INKLUSI ADHD DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://belajarabjadv1.github.io/index.html'
  },
  {
    title: 'Berhitung Dasar (Apel)',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Berhitung Dasar (Apel)" untuk KELAS INKLUSI KESULITAN BELAJAR, AUTIS DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://berhitungdasar.github.io/index.html'
  },
  {
    title: 'Membaca Menulis & Permainan',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Membaca Menulis & Permainan" untuk KELAS INKLUSI ADHD DAN KESULITAN BELAJAR telah ditambahkan.',
    url: 'https://membacamenulis.github.io'
  },
  {
    title: 'Tugas Malaikat',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Tugas Malaikat" untuk KELAS INKLUSI AUTISME DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://tugasmalaikat.github.io'
  },
  {
    title: 'Vokal Suku Kata',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Vokal Suku Kata" untuk KELAS INKLUSI KESULITAN BELAJAR DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://vokalsukukata.github.io'
  },
  {
    title: 'Belajar Vokal v1',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Vokal v1" untuk KELAS INKLUSI KESULITAN BELAJAR DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://belajarvokalv1.github.io'
  },
  {
    title: 'Belajar Abjad Seru v3',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Belajar Abjad Seru v3" untuk KELAS INKLUSI ADHD DAN KESULITAN BELAJAR telah ditambahkan.',
    url: 'https://belajarabjadv3.github.io'
  },
  {
    title: 'Huruf dan Kata',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Huruf dan Kata" untuk KELAS INKLUSI KESULITAN BELAJAR DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://hurufdankata.github.io'
  },
  {
    title: 'Nama Kerangka Manusia',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Nama Kerangka Manusia" untuk KELAS INKLUSI AUTISME DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://namakerangkav1.github.io'
  },
  {
    title: 'Berhitung Dasar v2',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Berhitung Dasar v2" untuk KELAS INKLUSI KESULITAN BELAJAR DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://belajarberhitungdasarv2.github.io'
  },
  {
    title: 'Pecahan Sederhana',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Pecahan Sederhana" untuk KELAS INKLUSI KESULITAN BELAJAR DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://bilanganpecahansederhana.github.io'
  },
  {
    title: 'Mengenal 38 Provinsi',
    subject: 'KELAS INKLUSI',
    message: 'Media digital "Mengenal 38 Provinsi" untuk KELAS INKLUSI AUTISME, ADHD, DAN SLOW LEARNER telah ditambahkan.',
    url: 'https://mengenalprovinsi.github.io'
  }
];

digitalMediaList.forEach(media => {
  addMediaDigitalNotification(media.title, media.subject, media.message, media.url);
});

document.addEventListener('DOMContentLoaded', function() {
  console.log('inklusi-script.js loaded and DOMContentLoaded fired');
  updateNotificationBadge();
  var btnNotif = document.getElementById('btn-notifications');
  if (btnNotif) {
    btnNotif.onclick = openNotificationsModal;
  }
});
document.getElementById('notifications-modal').addEventListener('click', function(e) {
  if (e.target === this) {
    closeNotificationsModal();
  }
}); 
