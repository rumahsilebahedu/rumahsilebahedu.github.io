$files = @(
    "digitalkelasilkusi-autisme-asd.html",
    "digitalkelasilkusi-adhd.html",
    "digitalkelasilkusi-slow-learner.html",
    "digitalkelasilkusi-kesulitan-belajar-ld.html",
    "digitalkelas5informatika.html",
    "digitalkelas6informatika.html",
    "digitalkelas5ipas.html",
    "digitalkelas6ipas.html"
)

$apps = @{
    "coding" = @"
        <!-- Coding Sederhana v2 -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-cyan-300 cursor-pointer" onclick="openMediaWithLoading('https://codingsederhanav2.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-cyan-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">terminal</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-cyan-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Logika</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">CODING SEDERHANA V2</h3>
            <p class="text-sm text-gray-600 mb-3">Informatika / Logika</p>
            <p class="text-xs text-gray-500">Melatih logika terstruktur dengan coding interaktif tingkat dasar.</p>
          </div>
        </div>
"@

    "berhitung" = @"
        <!-- Berhitung Apel (1-20) -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-red-300 cursor-pointer" onclick="openMediaWithLoading('https://berhitung1-10.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-orange-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">calculate</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-orange-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Numerasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BERHITUNG APEL (1-20)</h3>
            <p class="text-sm text-gray-600 mb-3">Matematika Dasar</p>
            <p class="text-xs text-gray-500">Belajar berhitung 1-20 dengan visual apel untuk memudahkan visualisasi.</p>
          </div>
        </div>
"@

    "abjad" = @"
        <!-- Belajar Abjad -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-yellow-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarabjad.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-yellow-400 to-orange-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">sort_by_alpha</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-orange-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Literasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELAJAR ABJAD</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Pengenalan huruf abjad secara multisensori dengan bantuan visual dan audio.</p>
          </div>
        </div>
"@

    "angkawarna" = @"
        <!-- Angka Warna Profesi Hewan -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-green-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarwarnahewan.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-green-400 to-emerald-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">pets</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-emerald-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kosakata</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">ANGKA WARNA PROFRESI HEWAN</h3>
            <p class="text-sm text-gray-600 mb-3">IPAS Dasar</p>
            <p class="text-xs text-gray-500">Menganal dan mengkategorikan angka, warna, profesi, dan hewan dasar.</p>
          </div>
        </div>
"@

    "asean" = @"
        <!-- Negara ASEAN -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-indigo-300 cursor-pointer" onclick="openMediaWithLoading('https://negaraasean.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-indigo-400 to-purple-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">public</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-purple-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Geografi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">NEGARA ASEAN</h3>
            <p class="text-sm text-gray-600 mb-3">IPS / Geografi</p>
            <p class="text-xs text-gray-500">Belajar interaktif dan mengenal bendera negara-negara ASEAN.</p>
          </div>
        </div>
"@

    "vokal" = @"
        <!-- Huruf Vokal A I U E O -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-pink-300 cursor-pointer" onclick="openMediaWithLoading('https://hurufvokal.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-pink-400 to-rose-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">spellcheck</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-rose-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Literasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">HURUF VOKAL A I U E O</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa / Membaca</p>
            <p class="text-xs text-gray-500">Mempelajari dan mengenali huruf vokal dasar untuk membaca awal.</p>
          </div>
        </div>
"@

    "bedahuruf" = @"
        <!-- Membedakan Huruf -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-purple-300 cursor-pointer" onclick="openMediaWithLoading('https://membedakanhuruf.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-purple-400 to-fuchsia-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">compare_arrows</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-fuchsia-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Identifikasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">MEMBEDAKAN HURUF</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Mengidentifikasi dan membedakan huruf yang mirip seperti b/d, p/q.</p>
          </div>
        </div>
"@

    "sukukata" = @"
        <!-- Belajar Suku Kata -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-teal-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarsukukata.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-cyan-400 to-teal-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">segment</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-teal-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Membaca</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELAJAR SUKU KATA</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Membantu anak belajar membaca memenggal suku kata secara merata.</p>
          </div>
        </div>
"@
}

$mapping = @{
    "digitalkelasilkusi-autisme-asd.html" = @("coding", "abjad", "angkawarna")
    "digitalkelasilkusi-adhd.html" = @("coding", "berhitung", "abjad", "asean")
    "digitalkelasilkusi-slow-learner.html" = @("berhitung", "angkawarna", "asean", "vokal", "sukukata")
    "digitalkelasilkusi-kesulitan-belajar-ld.html" = @("berhitung", "abjad", "vokal", "bedahuruf", "sukukata")
    "digitalkelas5informatika.html" = @("coding")
    "digitalkelas6informatika.html" = @("coding")
    "digitalkelas5ipas.html" = @("asean")
    "digitalkelas6ipas.html" = @("asean")
}

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Path $file -Raw -Encoding UTF8
        $appsToInsert = ""
        foreach ($appKey in $mapping[$file]) {
            $appsToInsert += "`n" + $apps[$appKey] + "`n"
        }
        
        $regex = "(?s)(.*?)(      </div>\s*</div>\s*</div>\s*<!-- Overlay Loading Robot -->.*)"
        if ($content -match $regex) {
            $newContent = $matches[1] + $appsToInsert + $matches[2]
            Set-Content -Path $file -Value $newContent -Encoding UTF8
            Write-Host "Updated $file successfully."
        } else {
            Write-Host "Regex did not match in file $file."
        }
    } else {
        Write-Host "File $file not found!"
    }
}
