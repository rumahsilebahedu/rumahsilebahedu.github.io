$senirupa_card = @"
              <div
                class="card cursor-pointer group flex flex-col rounded-xl overflow-hidden shadow-[0_8px_30px_rgb(0,0,0,0.12)] bg-white border-2 border-transparent hover:border-[#e7edf3] transition-all"
                onclick="redirectWithLoading('digitalkelas4senirupa.html')"
              >
                <div class="h-48 w-full overflow-hidden relative">
                    <img src="assets/mapel_senirupa.png" class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-110" alt="Seni Rupa" />
                    <div class="absolute inset-0 bg-black/10 transition-opacity duration-300 group-hover:bg-transparent"></div>
                </div>
                <div class="p-4 flex-1 flex items-center justify-center bg-white">
                    <p class="text-[#0e141b] text-base md:text-lg font-bold leading-tight text-center group-hover:text-blue-600 transition-colors">Seni Rupa</p>
                </div>
              </div>
    </div>
"@

$content4 = Get-Content -Path "pilih-mapel-kelas4.html" -Raw -Encoding UTF8
$content4 = $content4 -replace '    </div>\s*</div>\s*<div id="notifications-modal"', "$senirupa_card`n  </div>`n  <div id=`"notifications-modal`""
Set-Content -Path "pilih-mapel-kelas4.html" -Value $content4 -Encoding UTF8


$informatika5_card = @"
              <div
                class="card cursor-pointer group flex flex-col rounded-xl overflow-hidden shadow-[0_8px_30px_rgb(0,0,0,0.12)] bg-white border-2 border-transparent hover:border-[#e7edf3] transition-all"
                onclick="redirectWithLoading('digitalkelas5informatika.html')"
              >
                <div class="h-48 w-full overflow-hidden relative">
                    <img src="assets/mapel_informatika.png" class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-110" alt="Informatika" />
                    <div class="absolute inset-0 bg-black/10 transition-opacity duration-300 group-hover:bg-transparent"></div>
                </div>
                <div class="p-4 flex-1 flex items-center justify-center bg-white">
                    <p class="text-[#0e141b] text-base md:text-lg font-bold leading-tight text-center group-hover:text-blue-600 transition-colors">Informatika / TIK</p>
                </div>
              </div>
    </div>
"@

$content5 = Get-Content -Path "pilih-mapel-kelas5.html" -Raw -Encoding UTF8
$content5 = $content5 -replace '    </div>\s*</div>\s*<div id="notifications-modal"', "$informatika5_card`n  </div>`n  <div id=`"notifications-modal`""
Set-Content -Path "pilih-mapel-kelas5.html" -Value $content5 -Encoding UTF8


$informatika6_card = @"
              <div
                class="card cursor-pointer group flex flex-col rounded-xl overflow-hidden shadow-[0_8px_30px_rgb(0,0,0,0.12)] bg-white border-2 border-transparent hover:border-[#e7edf3] transition-all"
                onclick="redirectWithLoading('digitalkelas6informatika.html')"
              >
                <div class="h-48 w-full overflow-hidden relative">
                    <img src="assets/mapel_informatika.png" class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-110" alt="Informatika" />
                    <div class="absolute inset-0 bg-black/10 transition-opacity duration-300 group-hover:bg-transparent"></div>
                </div>
                <div class="p-4 flex-1 flex items-center justify-center bg-white">
                    <p class="text-[#0e141b] text-base md:text-lg font-bold leading-tight text-center group-hover:text-blue-600 transition-colors">Informatika / TIK</p>
                </div>
              </div>
    </div>
"@

$content6 = Get-Content -Path "pilih-mapel-kelas6.html" -Raw -Encoding UTF8
$content6 = $content6 -replace '    </div>\s*</div>\s*<div id="notifications-modal"', "$informatika6_card`n  </div>`n  <div id=`"notifications-modal`""
Set-Content -Path "pilih-mapel-kelas6.html" -Value $content6 -Encoding UTF8


# Insert Apps into digitalkelas
$urutkan_angka = @"
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-blue-300 cursor-pointer" onclick="openMediaWithLoading('https://wampiurutkangka.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-indigo-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">format_list_numbered</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-indigo-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Numerasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">WAMPI URUTKAN ANGKA</h3>
            <p class="text-sm text-gray-600 mb-3">Matematika / Logika</p>
            <p class="text-xs text-gray-500">Membantu anak memahami urutan angka dan nilai tempat dari terkecil ke terbesar.</p>
          </div>
        </div>
"@

$ceria = @"
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-red-300 cursor-pointer" onclick="openMediaWithLoading('https://wampiceria.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-rose-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">monitor_heart</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-rose-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Anatomi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">WAMPI CERIA</h3>
            <p class="text-sm text-gray-600 mb-3">IPAS / Organ</p>
            <p class="text-xs text-gray-500">Media pembelajaran anatomi dan sistem pencernaan manusia ceria.</p>
          </div>
        </div>
"@

$menulis_huruf = @"
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-teal-300 cursor-pointer" onclick="openMediaWithLoading('https://menulishurufkalimat.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-teal-400 to-emerald-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">draw</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-emerald-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Calistung</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">MENULIS HURUF KALIMAT</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa / Literasi</p>
            <p class="text-xs text-gray-500">Tingkatkan kemampuan merangkai huruf dan menulis kalimat sederhana.</p>
          </div>
        </div>
"@

$bangun_datar = @"
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-pink-300 cursor-pointer" onclick="openMediaWithLoading('https://wampibangundatar.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-pink-400 to-purple-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">category</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-purple-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Geometri</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">WAMPI BANGUN DATAR</h3>
            <p class="text-sm text-gray-600 mb-3">Matematika / Spasial</p>
            <p class="text-xs text-gray-500">Ketahui sifat dan mengelompokkan berbagai bentuk bangun datar geometri.</p>
          </div>
        </div>
"@

$pencernaan = @"
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-orange-300 cursor-pointer" onclick="openMediaWithLoading('https://wampipencernaan.netlify.app')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-orange-400 to-amber-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">body_system</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-amber-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Biologi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">WAMPI PENCERNAAN</h3>
            <p class="text-sm text-gray-600 mb-3">IPAS / Organ Tubuh</p>
            <p class="text-xs text-gray-500">Mempelajari fungsi setiap organ dalam sistem pencernaan secara visual.</p>
          </div>
        </div>
"@

function AddApp ($file, $appHtml) {
    if (Test-Path $file) {
        $c = Get-Content -Path $file -Raw -Encoding UTF8
        # Append before the closing div of the grid
        $c = $c -replace '      </div>\s*</div>\s*</div>', "`n$appHtml`n      </div>`n    </div>`n  </div>"
        Set-Content -Path $file -Value $c -Encoding UTF8
    }
}

AddApp "digitalkelas4matematika.html" $urutkan_angka
AddApp "digitalkelas4matematika.html" $bangun_datar
AddApp "digitalkelas5matematika.html" $bangun_datar
AddApp "digitalkelas5ipas.html" $ceria
AddApp "digitalkelas5ipas.html" $pencernaan
AddApp "digitalkelas6ipas.html" $ceria
AddApp "digitalkelas6ipas.html" $pencernaan
AddApp "digitalkelas4bahasaindonesia.html" $menulis_huruf

# Inklusi (We will put them in specific ones)
AddApp "digitalkelasilkusi-slow-learner.html" $urutkan_angka
AddApp "digitalkelasilkusi-slow-learner.html" $menulis_huruf
AddApp "digitalkelasilkusi-kesulitan-belajar-ld.html" $bangun_datar

