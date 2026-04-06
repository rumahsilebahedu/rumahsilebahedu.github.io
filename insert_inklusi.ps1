$files = @(
    "digitalkelasilkusi-kesulitan-belajar-ld.html",
    "digitalkelasilkusi-slow-learner.html"
)

$appsHtml = @"

        <!-- Belang Berhitung -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-green-300 cursor-pointer" onclick="openMediaWithLoading('https://belangberhitung.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-green-400 to-emerald-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">calculate</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-emerald-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Numerasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELANG BERHITUNG</h3>
            <p class="text-sm text-gray-600 mb-3">Matematika Dasar</p>
            <p class="text-xs text-gray-500">Aplikasi interaktif belajar berhitung dan pengenalan angka dasar.</p>
          </div>
        </div>

        <!-- Ceriaku -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-yellow-300 cursor-pointer" onclick="openMediaWithLoading('https://ceriaku.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-yellow-400 to-orange-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">sentiment_satisfied_alt</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-orange-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Konsentrasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">CERIAKU</h3>
            <p class="text-sm text-gray-600 mb-3">Kognitif</p>
            <p class="text-xs text-gray-500">Permainan interaktif untuk melatih konsentrasi dan fokus anak.</p>
          </div>
        </div>

        <!-- Jago Kebersihan -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-cyan-300 cursor-pointer" onclick="openMediaWithLoading('https://jagokebersihan.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-cyan-400 to-blue-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">cleaning_services</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-blue-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Bina Diri</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">JAGO KEBERSIHAN</h3>
            <p class="text-sm text-gray-600 mb-3">IPAS</p>
            <p class="text-xs text-gray-500">Membantu mengajarkan kebersihan diri dan lingkungan melalui metode interaktif.</p>
          </div>
        </div>

        <!-- Memori Anak -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-purple-300 cursor-pointer" onclick="openMediaWithLoading('https://memorianak.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-purple-400 to-fuchsia-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">psychology</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-fuchsia-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kognitif</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">MEMORI ANAK</h3>
            <p class="text-sm text-gray-600 mb-3">Tematik Dasar</p>
            <p class="text-xs text-gray-500">Melatih daya ingat kognitif anak dengan permainan memori yang menarik.</p>
          </div>
        </div>

        <!-- TTS Robot Wampi -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-indigo-300 cursor-pointer" onclick="openMediaWithLoading('https://ttsrobotwampi.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-indigo-400 to-blue-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">grid_on</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-blue-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Bahasa</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">TTS ROBOT WAMPI</h3>
            <p class="text-sm text-gray-600 mb-3">Akomodasi Belajar</p>
            <p class="text-xs text-gray-500">Belajar bahasa lewat teka-teki silang interaktif.</p>
          </div>
        </div>

        <!-- Wampi Berlian -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-pink-300 cursor-pointer" onclick="openMediaWithLoading('https://wampiberlian.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-pink-400 to-rose-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">diamond</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-rose-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Calistung</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">WAMPI BERLIAN</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Melatih membaca, menulis, dan berhitung.</p>
          </div>
        </div>

        <!-- Wampi Menebali -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-teal-300 cursor-pointer" onclick="openMediaWithLoading('https://wampimenebali.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-teal-400 to-emerald-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">draw</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-emerald-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Pra Menulis</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">WAMPI MENEBALI</h3>
            <p class="text-sm text-gray-600 mb-3">Motorik Halus</p>
            <p class="text-xs text-gray-500">Melatih motorik halus anak lewat kegiatan menebali huruf dan angka.</p>
          </div>
        </div>

        <!-- Wampi ULD -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-red-300 cursor-pointer" onclick="openMediaWithLoading('https://wampiuld.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-rose-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-rose-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Membaca</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">WAMPI ULD</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Meningkatkan kemampuan membaca dengan bacaan inklusif.</p>
          </div>
        </div>

        <!-- Wampi Urutkan Angka -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-orange-300 cursor-pointer" onclick="openMediaWithLoading('https://wampiurutkangka.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-orange-400 to-amber-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">format_list_numbered</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-amber-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kognitif</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">ANGKA PINTAR</h3>
            <p class="text-sm text-gray-600 mb-3">Matematika Dasar</p>
            <p class="text-xs text-gray-500">Melatih kognitif anak dengan mengurutkan angka.</p>
          </div>
        </div>

        <!-- Wampi Gaya Belajar -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-neutral-300 cursor-pointer" onclick="openMediaWithLoading('https://wampigayabelajar.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-neutral-400 to-stone-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">psychology_alt</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-stone-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Bimbingan</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">GAYA BELAJAR</h3>
            <p class="text-sm text-gray-600 mb-3">Konseling</p>
            <p class="text-xs text-gray-500">Asesmen gaya belajar anak untuk rekomendasi pembelajaran terbaik.</p>
          </div>
        </div>
"@

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw -Encoding UTF8 $file
        # Find the last closing tag of the grid
        # The inclusion pages typically have an ID or a structure like:
        # </div>
        # </div>
        # </div>
        # <!-- Overlay Loading Robot -->
        # We replace the last </div> before the overlay.
        $regex = "(?s)(.*?)(      </div>\r?\n    </div>\r?\n  </div>\r?\n  <!-- Overlay Loading Robot -->.*)"
        if ($content -match $regex) {
            $newContent = $matches[1] + $appsHtml + $matches[2]
            Set-Content -Path $file -Value $newContent -Encoding UTF8
            Write-Host "Updated $file"
        } else {
            Write-Host "Regex didn't match $file"
        }
    } else {
        Write-Host "File $file not found!"
    }
}
