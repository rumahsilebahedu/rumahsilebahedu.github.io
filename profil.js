// Database pengguna dengan avatar kartun
const userDatabase = {
  'Rizky Pratama': {
    avatar: 'https://api.dicebear.com/7.x/adventurer/svg?seed=Felix&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
    kelas: '5',
    nomerAbsen: '1234567890'
  },
  'Ahmad Fadillah': {
    avatar: 'https://api.dicebear.com/7.x/adventurer/svg?seed=Max&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
    kelas: '4',
    nomerAbsen: '2345678901'
  },
  'Siti Nurhaliza': {
    avatar: 'https://api.dicebear.com/7.x/adventurer/svg?seed=Lily&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
    kelas: '6',
    nomerAbsen: '3456789012'
  },
  'Muhammad Rizki': {
    avatar: 'https://api.dicebear.com/7.x/adventurer/svg?seed=Jasper&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
    kelas: '5',
    nomerAbsen: '4567890123'
  },
  'Dewi Sartika': {
    avatar: 'https://api.dicebear.com/7.x/adventurer/svg?seed=Cleo&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
    kelas: '4',
    nomerAbsen: '5678901234'
  },
  'Budi Santoso': {
    avatar: 'https://api.dicebear.com/7.x/adventurer/svg?seed=Buddy&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
    kelas: '6',
    nomerAbsen: '6789012345'
  },
  'Nina Safitri': {
    avatar: 'https://api.dicebear.com/7.x/adventurer/svg?seed=Angel&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
    kelas: '5',
    nomerAbsen: '7890123456'
  },
  'Aditya Pratama': {
    avatar: 'https://api.dicebear.com/7.x/adventurer/svg?seed=Midnight&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
    kelas: '4',
    nomerAbsen: '8901234567'
  },
  'Putri Wulandari': {
    avatar: 'https://api.dicebear.com/7.x/adventurer/svg?seed=Princess&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
    kelas: '6',
    nomerAbsen: '9012345678'
  },
  'Doni Kusuma': {
    avatar: 'https://api.dicebear.com/7.x/adventurer/svg?seed=Shadow&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
    kelas: '5',
    nomerAbsen: '0123456789'
  }
};

// Fungsi untuk memperbarui profil pengguna
function updateUserProfile() {
  const namaDepan = localStorage.getItem('user_nama_depan') || '';
  const namaBelakang = localStorage.getItem('user_nama_belakang') || '';
  const namaLengkap = (namaDepan + ' ' + namaBelakang).trim();
  
  // Cari data pengguna dari database
  const userData = userDatabase[namaLengkap];
  
  // Load custom settings
  const customAvatar = localStorage.getItem('user_custom_avatar');
  const customColor = localStorage.getItem('user_custom_color');
  
  if (userData) {
    // Update avatar (prioritaskan custom avatar)
    const avatarElement = document.getElementById('user-avatar');
    if (avatarElement) {
      const avatarUrl = customAvatar || userData.avatar;
      avatarElement.style.backgroundImage = `url("${avatarUrl}")`;
    }
    
    // Update nama
    const nameElement = document.getElementById('user-name');
    if (nameElement) {
      nameElement.textContent = namaLengkap;
    }
    
    // Update kelas
    const classElement = document.getElementById('user-class');
    if (classElement) {
      classElement.textContent = `Kelas ${userData.kelas}`;
    }
    
    // Update nomer absen
    const absensiElement = document.getElementById('user-absensi');
    if (absensiElement) {
      absensiElement.textContent = `Nomer Absen: ${userData.nomerAbsen}`;
    }
  } else {
    // Jika nama tidak ditemukan, gunakan data dari localStorage
    const kelas = localStorage.getItem('user_kelas') || '5';
    const nomerAbsen = localStorage.getItem('user_nomer_absen') || '1234567890';
    
    // Gunakan avatar default atau custom
    const avatarElement = document.getElementById('user-avatar');
    if (avatarElement) {
      const avatarUrl = customAvatar || 'https://api.dicebear.com/7.x/adventurer/svg?seed=Felix&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf';
      avatarElement.style.backgroundImage = `url("${avatarUrl}")`;
    }
    
    // Update nama
    const nameElement = document.getElementById('user-name');
    if (nameElement) {
      nameElement.textContent = namaLengkap || 'Pengguna';
    }
    
    // Update kelas
    const classElement = document.getElementById('user-class');
    if (classElement) {
      classElement.textContent = `Kelas ${kelas}`;
    }
    
    // Update nomer absen
    const absensiElement = document.getElementById('user-absensi');
    if (absensiElement) {
      absensiElement.textContent = `Nomer Absen: ${nomerAbsen}`;
    }
  }
  
  // Update background color jika ada custom color
  if (customColor) {
    const profileCard = document.getElementById('profile-card');
    if (profileCard) {
      profileCard.className = profileCard.className.replace(/bg-gradient-to-br from-\w+-\d+ to-\w+-\d+/, `bg-gradient-to-br ${customColor}`);
    }
  }
}

// Avatar options untuk edit profil (Gambar Kartun)
const avatarOptions = [
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Felix&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Lily&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Midnight&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Shadow&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Max&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Buddy&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Jasper&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Pepper&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Simba&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Cleo&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Angel&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf',
  'https://api.dicebear.com/7.x/adventurer/svg?seed=Princess&backgroundColor=b6e3f4,c0aede,d1d4f9,ffd5dc,ffdfbf'
];

// Color options untuk background profil
const colorOptions = [
  { name: 'Purple', gradient: 'from-purple-600 to-blue-600' },
  { name: 'Blue', gradient: 'from-blue-600 to-cyan-600' },
  { name: 'Green', gradient: 'from-green-600 to-emerald-600' },
  { name: 'Pink', gradient: 'from-pink-600 to-rose-600' },
  { name: 'Orange', gradient: 'from-orange-600 to-red-600' },
  { name: 'Teal', gradient: 'from-teal-600 to-blue-600' },
  { name: 'Yellow', gradient: 'from-yellow-600 to-orange-600' },
  { name: 'Red', gradient: 'from-red-600 to-pink-600' },
  { name: 'Indigo', gradient: 'from-indigo-600 to-purple-600' },
  { name: 'Emerald', gradient: 'from-emerald-600 to-teal-600' },
  { name: 'Rose', gradient: 'from-rose-600 to-pink-600' },
  { name: 'Cyan', gradient: 'from-cyan-600 to-blue-600' }
];

// Variables untuk edit profil
let selectedAvatar = '';
let selectedColor = '';

// Fungsi untuk membuka modal edit profil
function openEditProfileModal() {
  const modal = document.getElementById('edit-profile-modal');
  const avatarGrid = document.getElementById('avatar-grid');
  const colorGrid = document.getElementById('color-grid');
  
  // Populate avatar options
  avatarGrid.innerHTML = '';
  avatarOptions.forEach((avatar, index) => {
    const avatarDiv = document.createElement('div');
    avatarDiv.className = 'relative cursor-pointer rounded-full overflow-hidden border-2 border-gray-200 hover:border-blue-500 transition-colors aspect-square';
    avatarDiv.innerHTML = `
      <img src="${avatar}" alt="Avatar ${index + 1}" class="w-full h-full object-cover">
    `;
    avatarDiv.onclick = () => selectAvatar(avatar, avatarDiv);
    avatarGrid.appendChild(avatarDiv);
  });
  
  // Populate color options
  colorGrid.innerHTML = '';
  colorOptions.forEach((color, index) => {
    const colorDiv = document.createElement('div');
    colorDiv.className = `w-8 h-8 sm:w-10 sm:h-10 lg:w-12 lg:h-12 rounded-full cursor-pointer border-2 border-gray-200 hover:border-blue-500 transition-colors bg-gradient-to-br ${color.gradient} aspect-square`;
    colorDiv.onclick = () => selectColor(color.gradient, colorDiv);
    colorGrid.appendChild(colorDiv);
  });
  
  // Set current selections
  const currentAvatar = document.getElementById('user-avatar').style.backgroundImage.replace(/url\(['"]?(.*?)['"]?\)/i, '$1');
  const currentColor = document.getElementById('profile-card').className.match(/from-(\w+)-(\d+) to-(\w+)-(\d+)/);
  
  if (currentColor) {
    selectedColor = `from-${currentColor[1]}-${currentColor[2]} to-${currentColor[3]}-${currentColor[4]}`;
  }
  
  modal.classList.remove('hidden');
}

// Fungsi untuk memilih avatar
function selectAvatar(avatar, element) {
  // Remove previous selection
  document.querySelectorAll('#avatar-grid > div').forEach(div => {
    div.classList.remove('border-blue-500');
    div.classList.add('border-gray-200');
  });
  
  // Add selection to current element
  element.classList.remove('border-gray-200');
  element.classList.add('border-blue-500');
  
  selectedAvatar = avatar;
}

// Fungsi untuk memilih warna
function selectColor(gradient, element) {
  // Remove previous selection
  document.querySelectorAll('#color-grid > div').forEach(div => {
    div.classList.remove('border-blue-500');
    div.classList.add('border-gray-200');
  });
  
  // Add selection to current element
  element.classList.remove('border-gray-200');
  element.classList.add('border-blue-500');
  
  selectedColor = gradient;
}

// Fungsi untuk menyimpan perubahan profil
function saveProfileChanges() {
  if (selectedAvatar) {
    document.getElementById('user-avatar').style.backgroundImage = `url("${selectedAvatar}")`;
    localStorage.setItem('user_custom_avatar', selectedAvatar);
  }
  
  if (selectedColor) {
    const profileCard = document.getElementById('profile-card');
    profileCard.className = profileCard.className.replace(/bg-gradient-to-br from-\w+-\d+ to-\w+-\d+/, `bg-gradient-to-br ${selectedColor}`);
    localStorage.setItem('user_custom_color', selectedColor);
  }
  
  closeEditProfileModal();
}

// Fungsi untuk menutup modal
function closeEditProfileModal() {
  document.getElementById('edit-profile-modal').classList.add('hidden');
}

// Event listeners untuk edit profil
document.addEventListener('DOMContentLoaded', () => {
    // Pastikan elemen ada sebelum menambahkan event listener
    const btnEditProfile = document.getElementById('btn-edit-profile');
    if (btnEditProfile) {
        btnEditProfile.addEventListener('click', openEditProfileModal);
    }

    const closeEditModal = document.getElementById('close-edit-modal');
    if (closeEditModal) {
        closeEditModal.addEventListener('click', closeEditProfileModal);
    }

    const cancelEdit = document.getElementById('cancel-edit');
    if (cancelEdit) {
        cancelEdit.addEventListener('click', closeEditProfileModal);
    }

    const saveProfile = document.getElementById('save-profile');
    if (saveProfile) {
        saveProfile.addEventListener('click', saveProfileChanges);
    }

    const btnLogout = document.getElementById('btn-logout');
    if (btnLogout) {
        btnLogout.addEventListener('click', () => {
            localStorage.clear(); // Hapus semua data di localStorage
            window.location.href = 'login.html'; // Redirect ke halaman login
        });
    }

    // Panggil fungsi update saat DOMContentLoaded untuk memastikan profil dimuat
    updateUserProfile();
}); 