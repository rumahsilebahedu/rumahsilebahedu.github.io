// Fungsi untuk menambahkan aktivitas ke riwayat
function addActivity(type, description, xp) {
    const activityHistory = JSON.parse(localStorage.getItem('activity_history')) || [];
    const now = new Date();
    const timestamp = now.toLocaleString('id-ID', { dateStyle: 'medium', timeStyle: 'short' });

    activityHistory.unshift({ timestamp, type, description, xp }); // Tambahkan ke awal array

    // Batasi riwayat hingga 10 item
    if (activityHistory.length > 10) {
        activityHistory.pop(); 
    }
    localStorage.setItem('activity_history', JSON.stringify(activityHistory));
    updateActivityHistory(); // Perbarui tampilan setelah menambah aktivitas
}

// Fungsi untuk memperbarui tampilan riwayat aktivitas
function updateActivityHistory() {
    const activityHistory = JSON.parse(localStorage.getItem('activity_history')) || [];
    const activityListElement = document.getElementById('activity-history');
    if (activityListElement) {
        activityListElement.innerHTML = ''; // Kosongkan daftar sebelum mengisi ulang
        if (activityHistory.length === 0) {
            activityListElement.innerHTML = '<p class="text-gray-600 text-center py-4">Belum ada aktivitas.</p>';
        } else {
            activityHistory.forEach(activity => {
                const activityItem = document.createElement('div');
                activityItem.className = 'bg-gray-50 p-3 rounded-lg shadow-sm';
                activityItem.innerHTML = `
                    <p class="text-sm font-semibold text-gray-800">${activity.description}</p>
                    <p class="text-xs text-gray-500 mt-1">${activity.timestamp} - XP: ${activity.xp}</p>
                `;
                activityListElement.appendChild(activityItem);
            });
        }
    }
}

// Sistem Notifikasi
const notifications = [
  {
    id: 1,
    type: 'new-feature',
    title: '🎨 Avatar Kartun Baru!',
    message: 'Sekarang kamu bisa memilih avatar kartun yang lucu dan colorful. Ada 12 pilihan avatar yang bisa kamu pilih!',
    time: '2 jam yang lalu',
    read: false,
    icon: '🎨'
  },
  {
    id: 2,
    type: 'update',
    title: '📱 Tampilan Responsive',
    message: 'Aplikasi sekarang lebih responsif dan nyaman digunakan di HP, tablet, dan laptop. Semua fitur terlihat sempurna!',
    time: '1 hari yang lalu',
    read: false,
    icon: '📱'
  },
  {
    id: 3,
    type: 'new-content',
    title: '📚 Materi Bahasa Indonesia',
    message: 'Materi baru telah ditambahkan: Puisi, Cerpen, Surat Resmi, Tata Bahasa, dan Kosakata. Yuk belajar!',
    time: '3 hari yang lalu',
    read: false,
    icon: '📚'
  },
  {
    id: 4,
    type: 'quiz',
    title: '🧠 Quiz Interaktif',
    message: 'Quiz baru untuk setiap materi! Dapatkan XP dan lihat skor kamu di profil. Belajar jadi lebih seru!',
    time: '1 minggu yang lalu',
    read: true,
    icon: '🧠'
  },
  {
    id: 5,
    type: 'profile',
    title: '👤 Edit Profil',
    message: 'Fitur edit profil baru! Kamu bisa mengubah avatar dan warna background sesuai selera.',
    time: '1 minggu yang lalu',
    read: true,
    icon: '👤'
  },
  {
    id: 6,
    type: 'activity',
    title: '📊 Riwayat Aktivitas',
    message: 'Sekarang aktivitas belajar kamu akan tercatat otomatis. Lihat progress belajar di halaman profil!',
    time: '2 minggu yang lalu',
    read: true,
    icon: '📊'
  }
];

// Fungsi untuk membuka modal notifikasi
function openNotificationsModal() {
  const modal = document.getElementById('notifications-modal');
  const notificationsList = document.getElementById('notifications-list');
  
  // Populate notifications
  notificationsList.innerHTML = '';
  notifications.forEach(notification => {
    const notificationDiv = document.createElement('div');
    notificationDiv.className = `p-4 rounded-xl border ${notification.read ? 'bg-gray-50 border-gray-200' : 'bg-blue-50 border-blue-200'}`;
    notificationDiv.innerHTML = `
      <div class="flex items-start gap-3">
        <div class="text-2xl">${notification.icon}</div>
        <div class="flex-1 min-w-0">
          <div class="flex items-center justify-between mb-1">
            <h3 class="font-semibold text-gray-900 ${notification.read ? '' : 'font-bold'}">${notification.title}</h3>
            ${!notification.read ? '<span class="w-2 h-2 bg-blue-500 rounded-full"></span>' : ''}
          </div>
          <p class="text-sm text-gray-600 mb-2">${notification.message}</p>
          <span class="text-xs text-gray-400">${notification.time}</span>
        </div>
      </div>
    `;
    notificationDiv.onclick = () => markAsRead(notification.id);
    notificationsList.appendChild(notificationDiv);
  });
  
  modal.classList.remove('hidden');
  updateNotificationBadge();
}

// Fungsi untuk menandai notifikasi sebagai dibaca
function markAsRead(notificationId) {
  const notification = notifications.find(n => n.id === notificationId);
  if (notification) {
    notification.read = true;
    updateNotificationBadge();
    // Refresh the modal content
    if (!document.getElementById('notifications-modal').classList.contains('hidden')) {
      openNotificationsModal();
    }
  }
}

// Fungsi untuk menandai semua notifikasi sebagai dibaca
function markAllAsRead() {
  notifications.forEach(notification => {
    notification.read = true;
  });
  updateNotificationBadge();
  closeNotificationsModal();
}

// Fungsi untuk menutup modal notifikasi
function closeNotificationsModal() {
  document.getElementById('notifications-modal').classList.add('hidden');
}

// Fungsi untuk update badge notifikasi
function updateNotificationBadge() {
  const unreadCount = notifications.filter(n => !n.read).length;
  const badge = document.getElementById('notification-badge');
  const badgeDashboard = document.getElementById('notification-badge-dashboard');
  
  if (unreadCount > 0) {
    if (badge) {
      badge.textContent = unreadCount;
      badge.classList.remove('hidden');
    }
    if (badgeDashboard) {
      badgeDashboard.textContent = unreadCount;
      badgeDashboard.classList.remove('hidden');
    }
  } else {
    if (badge) {
      badge.classList.add('hidden');
    }
    if (badgeDashboard) {
      badgeDashboard.classList.add('hidden');
    }
  }
} 