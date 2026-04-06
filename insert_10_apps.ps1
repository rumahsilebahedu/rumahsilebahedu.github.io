# Variables
$templateFaseA = "digitalkelas4pkn.html"
$destFaseA = "digitalkelas4pai.html"
$titleFaseA = "Media Digital PAI - Fase A (Kelas 1 Dan Kelas 2)"
$templateFaseB = "digitalkelas5pkn.html"
$destFaseB = "digitalkelas5pai.html"
$titleFaseB = "Media Digital PAI - Fase B (Kelas 3 Dan Kelas 4)"

# Function: process PAI template
function Process-PAITemplate {
    param($src, $dst, $title)
    if (Test-Path $src) {
        $content = Get-Content $src -Raw
        $content = $content -replace 'Media Digital PPKn - [^<]+', $title
        
        # Clear out existing grid items
        if ($content -match '(?s)(<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3[^>]*>)(.*?)(\s*</div>\s*</div>\s*</div>\s*<!-- Overlay Loading Robot -->)') {
            $newContent = $content -replace '(?s)(<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3[^>]*>)(.*?)(\s*</div>\s*</div>\s*</div>\s*<!-- Overlay Loading Robot -->)', "`$1`r`n`$3"
            Set-Content -Path $dst -Value $newContent -Encoding UTF8
            Write-Host "Created $dst successfully."
        } else {
            Write-Host "Regex match failed on $src for PAI clearing"
        }
    }
}

Process-PAITemplate $templateFaseA $destFaseA $titleFaseA
Process-PAITemplate $templateFaseB $destFaseB $titleFaseB

# Cards Dictionary Mapping
$cards = @{
    "membacamenulis" = @"
        <!-- Membaca Menulis & Permainan -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-blue-300 cursor-pointer" onclick="openMediaWithLoading('https://membacamenulis.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-indigo-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">videogame_asset</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-indigo-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Gamifikasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">MEMBACA MENULIS & PERMAINAN</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Mempelajari cara membaca dan menulis dasar dengan sentuhan gamifikasi interaktif.</p>
          </div>
        </div>
"@
    "tugasmalaikat" = @"
        <!-- Tugas Malaikat -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-emerald-300 cursor-pointer" onclick="openMediaWithLoading('https://tugasmalaikat.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-emerald-400 to-green-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">auto_awesome</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-green-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Hafalan</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">TUGAS MALAIKAT</h3>
            <p class="text-sm text-gray-600 mb-3">Pendidikan Agama Islam</p>
            <p class="text-xs text-gray-500">Mendukung memori hafalan tugas-tugas malaikat secara terstruktur dan kategoris.</p>
          </div>
        </div>
"@
    "vokalsukukata" = @"
        <!-- Vokal Suku Kata -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-pink-300 cursor-pointer" onclick="openMediaWithLoading('https://vokalsukukata.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-pink-400 to-rose-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">record_voice_over</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-rose-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Literasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">VOKAL SUKU KATA</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Pelatihan dasar literasi dan pemenggalan suku kata bahasa secara interaktif.</p>
          </div>
        </div>
"@
    "belajarvokalv1" = @"
        <!-- Belajar Vokal v1 -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-purple-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarvokalv1.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-purple-400 to-fuchsia-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">keyboard_voice</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-fuchsia-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Vokal</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELAJAR VOKAL V1</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Aplikasi stimulasi audio visual dan pengenalan huruf vokal pada tahap baca mula.</p>
          </div>
        </div>
"@
    "belajarabjadv3" = @"
        <!-- Belajar Abjad Seru v3 -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-yellow-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarabjadv3.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-amber-400 to-orange-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">text_format</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-orange-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Abjad</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELAJAR ABJAD SERU V3</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Lanjutan pengenalan huruf secara dinamis untuk mencegah kebosanan membaca.</p>
          </div>
        </div>
"@
    "hurufdankata" = @"
        <!-- Huruf dan Kata -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-cyan-300 cursor-pointer" onclick="openMediaWithLoading('https://hurufdankata.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-cyan-400 to-blue-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">format_shapes</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-blue-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Membaca</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">HURUF DAN KATA</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Membantu proses kelancaran membaca permulaan dari penggabungan huruf ke kata utuh.</p>
          </div>
        </div>
"@
    "namakerangka" = @"
        <!-- Nama Kerangka Manusia -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-red-300 cursor-pointer" onclick="openMediaWithLoading('https://namakerangkav1.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-rose-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">accessibility_new</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-rose-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Biologi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">KERANGKA MANUSIA</h3>
            <p class="text-sm text-gray-600 mb-3">IPAS (Ilmu Pengetahuan)</p>
            <p class="text-xs text-gray-500">Visualisasi struktur dan anatomi kerangka menusia secara detail dan informatif.</p>
          </div>
        </div>
"@
    "berhitungdasarv2" = @"
        <!-- Berhitung Dasar v2 -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-teal-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarberhitungdasarv2.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-teal-400 to-emerald-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">functions</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-emerald-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Matematika</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BERHITUNG DASAR V2</h3>
            <p class="text-sm text-gray-600 mb-3">Matematika</p>
            <p class="text-xs text-gray-500">Mempelajari konsep penjumlahan dan pengurangan untuk kelancaran perhitungan.</p>
          </div>
        </div>
"@
    "pecahansederhana" = @"
        <!-- Pecahan Sederhana -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-orange-300 cursor-pointer" onclick="openMediaWithLoading('https://bilanganpecahansederhana.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-orange-400 to-amber-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">pie_chart</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-amber-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Matematika</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">PECAHAN SEDERHANA</h3>
            <p class="text-sm text-gray-600 mb-3">Matematika</p>
            <p class="text-xs text-gray-500">Visualisasi konsep pecahan matematika dasar secara spesifik melalui gambar rasio.</p>
          </div>
        </div>
"@
    "mengenalprovinsi" = @"
        <!-- Mengenal 38 Provinsi -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-indigo-300 cursor-pointer" onclick="openMediaWithLoading('https://mengenalprovinsi.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-indigo-400 to-blue-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">public</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-blue-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Geografi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">MENGENAL 38 PROVINSI</h3>
            <p class="text-sm text-gray-600 mb-3">IPAS (Geografi Terapan)</p>
            <p class="text-xs text-gray-500">Belajar peta geografi nusantara dari 38 Provinsi dengan panduan audio visual.</p>
          </div>
        </div>
"@
}

$mapping = @{
    "digitalkelasilkusi-autisme-asd.html" = @("tugasmalaikat", "namakerangka", "mengenalprovinsi")
    "digitalkelasilkusi-adhd.html" = @("membacamenulis", "belajarabjadv3", "mengenalprovinsi")
    "digitalkelasilkusi-kesulitan-belajar-ld.html" = @("membacamenulis", "vokalsukukata", "belajarvokalv1", "belajarabjadv3", "hurufdankata", "berhitungdasarv2", "pecahansederhana")
    "digitalkelasilkusi-slow-learner.html" = @("membacamenulis", "tugasmalaikat", "vokalsukukata", "belajarvokalv1", "hurufdankata", "namakerangka", "berhitungdasarv2", "pecahansederhana", "mengenalprovinsi")
    "digitalkelas4bahasaindonesia.html" = @("membacamenulis", "vokalsukukata", "belajarvokalv1", "belajarabjadv3", "hurufdankata")
    "digitalkelas4matematika.html" = @("berhitungdasarv2")
    "digitalkelas4pai.html" = @("tugasmalaikat")
    "digitalkelas5matematika.html" = @("berhitungdasarv2", "pecahansederhana")
    "digitalkelas5ipas.html" = @("namakerangka", "mengenalprovinsi")
    "digitalkelas5pai.html" = @("tugasmalaikat")
    "digitalkelas6matematika.html" = @("pecahansederhana")
    "digitalkelas6ipas.html" = @("namakerangka", "mengenalprovinsi")
}

foreach ($t_file in $mapping.Keys) {
    if (Test-Path $t_file) {
        $content = Get-Content $t_file -Raw
        $keyList = $mapping[$t_file]
        $htmlInsert = "`r`n"
        foreach ($k in $keyList) {
            $htmlInsert += $cards[$k] + "`r`n"
        }
        
        $regex1 = '(?s)(.*?)(      </div>\s*</div>\s*</div>\s*<!-- Overlay Loading Robot -->.*)'
        $regex2 = '(?s)(.*?)(      </div>\s*</div>\s*</div>\s*<script>.*)'
        
        if ($content -match $regex1) {
            $newContent = $matches[1] + $htmlInsert + $matches[2]
            Set-Content -Path $t_file -Value $newContent -Encoding UTF8
            Write-Host "Injected cards into $t_file via regex1"
        } elseif ($content -match $regex2) {
            $newContent = $matches[1] + $htmlInsert + $matches[2]
            Set-Content -Path $t_file -Value $newContent -Encoding UTF8
            Write-Host "Injected cards into $t_file via regex2"
        } else {
            Write-Host "Failed to find insert location in $t_file"
        }
    } else {
        Write-Host "File not found: $t_file"
    }
}

# Add mapel links
$paiCard4 = @"
              <div
                class="card cursor-pointer group flex flex-col rounded-xl overflow-hidden shadow-[0_8px_30px_rgb(0,0,0,0.12)] bg-white border-2 border-transparent hover:border-[#e7edf3] transition-all"
                onclick="redirectWithLoading('digitalkelas4pai.html')"
              >
                <div class="h-48 w-full overflow-hidden relative">
                    <img src="assets/robot_pkn_faseA.png" class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-110" alt="Pendidikan Agama Islam (PAI)" />
                    <div class="absolute inset-0 bg-black/10 transition-opacity duration-300 group-hover:bg-transparent"></div>
                </div>
                <div class="p-4 flex-1 flex items-center justify-center bg-white">
                    <p class="text-[#0e141b] text-base md:text-lg font-bold leading-tight text-center group-hover:text-blue-600 transition-colors">Pendidikan Agama Islam</p>
                </div>
              </div>

"@

$paiCard5 = @"
              <div
                class="card cursor-pointer group flex flex-col rounded-xl overflow-hidden shadow-[0_8px_30px_rgb(0,0,0,0.12)] bg-white border-2 border-transparent hover:border-[#e7edf3] transition-all"
                onclick="redirectWithLoading('digitalkelas5pai.html')"
              >
                <div class="h-48 w-full overflow-hidden relative">
                    <img src="assets/robot_pkn_faseB.png" class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-110" alt="Pendidikan Agama Islam (PAI)" />
                    <div class="absolute inset-0 bg-black/10 transition-opacity duration-300 group-hover:bg-transparent"></div>
                </div>
                <div class="p-4 flex-1 flex items-center justify-center bg-white">
                    <p class="text-[#0e141b] text-base md:text-lg font-bold leading-tight text-center group-hover:text-blue-600 transition-colors">Pendidikan Agama Islam</p>
                </div>
              </div>

"@

function Inject-PaiCard {
    param($mfile, $mcard)
    if (Test-Path $mfile) {
        $content = Get-Content $mfile -Raw
        if ($content -notmatch "Pendidikan Agama Islam") {
             if ($content -match '(?s)(.*?)(    </div>\s*</div>\s*<div id="notifications-modal".*)') {
                 $newContent = $matches[1] + $mcard + $matches[2]
                 Set-Content -Path $mfile -Value $newContent -Encoding UTF8
                 Write-Host "Injected mapel card into $mfile"
             }
        }
    }
}

Inject-PaiCard "pilih-mapel-kelas4.html" $paiCard4
Inject-PaiCard "pilih-mapel-kelas5.html" $paiCard5

