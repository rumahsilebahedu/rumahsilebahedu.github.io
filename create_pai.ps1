$template = Get-Content 'digitalkelas6pkn.html' -Raw -Encoding UTF8

function Create-PAIFile($filename, $faseTitle, $bgColor, $cardsHTML) {
    # Replace the body gradient
    $newContent = $template -replace 'bg-gradient-to-br from-red-400 via-rose-400 to-pink-500', $bgColor
    
    # Replace the header Title
    $newContent = $newContent -replace 'Media Digital PKn - Fase C \(Kelas 5 Dan Kelas 6\)', "Media Digital PAI - $faseTitle"
    
    # Extract everything before the grid and everything after the grid
    # Grid starts at `<div id="kartu-grid"` ... wait, the template has `<div id="kartu-grid" class="...">`
    $gridStart = $newContent.IndexOf('<div id="kartu-grid"')
    
    # find the next '>'
    $gridContentStart = $newContent.IndexOf('>', $gridStart) + 1
    
    $gridEnd = $newContent.IndexOf('</div>', $gridContentStart) # wait, there are many divs.
    # Better approach:
    # Use split by `      <div id="kartu-grid"[^>]*>`
    
    $parts = $newContent -split '(<div id="kartu-grid"[^>]*>)'
    if ($parts.Length -ge 3) {
        $beforeGrid = $parts[0] + $parts[1]
        
        # we need to find where the grid ends. In the template, it ends just before `</div>` + `<div id="loading-overlay"`
        $endParts = $parts[2] -split '</div>\s*</div>\s*<div id="loading-overlay"'
        $afterGrid = "      </div>`n    </div>`n  <div id=`"loading-overlay`"" + $endParts[1]
        
        $finalOutput = $beforeGrid + "`n" + $cardsHTML + "`n" + $afterGrid
        Set-Content $filename -Value $finalOutput -Encoding UTF8 -NoNewline
        Write-Host "Created $filename"
    } else {
        Write-Host "Failed to parse template for $filename"
    }
}

$faseA_cards = @"
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Kelas 1 Semester 1 Bab 1, 2, 3" data-desc="agama islam pai kelas 1 semester 1 bab 1 2 3" onclick="openMediaWithLoading('https://agamakls1sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-emerald-400 to-green-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-green-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 1</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 1</h3><p class="text-sm text-gray-600 mb-3">Smt 1 Bab 1-3</p><p class="text-xs text-gray-500">Materi PAI Kelas 1 Semester 1 Bab 1, 2, dan 3.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Kelas 1 Semester 1 Bab 4, 5" data-desc="agama islam pai kelas 1 semester 1 bab 4 5" onclick="openMediaWithLoading('http://agamakls1sms1bab45.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-green-400 to-teal-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-teal-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 1</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 1</h3><p class="text-sm text-gray-600 mb-3">Smt 1 Bab 4-5</p><p class="text-xs text-gray-500">Materi PAI Kelas 1 Semester 1 Bab 4 dan 5.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Islam Kelas 1 Semester 2 Bab 6, 7, 8" data-desc="agama islam pai kelas 1 semester 2 bab pos" onclick="openMediaWithLoading('https://agamakls1sms2bab678.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-teal-400 to-cyan-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">mosque</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-cyan-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 1</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 1</h3><p class="text-sm text-gray-600 mb-3">Smt 2 Bab 6-8</p><p class="text-xs text-gray-500">Materi PAI Kelas 1 Semester 2 Bab 6, 7, dan 8.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Islam Kelas 1 Semester 2 Bab 9, 10" data-desc="agama islam pai kelas 1 semester 2" onclick="openMediaWithLoading('https://agamakls1sms2bab910.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-cyan-400 to-blue-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">auto_stories</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-blue-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 1</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 1</h3><p class="text-sm text-gray-600 mb-3">Smt 2 Bab 9-10</p><p class="text-xs text-gray-500">Materi PAI Kelas 1 Semester 2 Bab 9 dan 10.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Islam Kelas 2 Semester 1" data-desc="agama islam pai kelas 2 semester 1" onclick="openMediaWithLoading('http://agamakls2sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-indigo-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-indigo-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 2</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 2</h3><p class="text-sm text-gray-600 mb-3">Semester 1</p><p class="text-xs text-gray-500">Materi PAI Kelas 2 Semester 1.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Islam Kelas 2 Semester 2" data-desc="agama islam pai kelas 2 semester 2" onclick="openMediaWithLoading('http://agamakls2sms2.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-indigo-400 to-purple-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-purple-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 2</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 2</h3><p class="text-sm text-gray-600 mb-3">Semester 2</p><p class="text-xs text-gray-500">Materi PAI Kelas 2 Semester 2.</p></div>
        </div>
"@

$faseB_cards = @"
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Kelas 3 Semester 1" data-desc="agama islam pai kelas 3 semester 1" onclick="openMediaWithLoading('https://agamakelas3sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-emerald-400 to-green-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-green-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 3</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 3</h3><p class="text-sm text-gray-600 mb-3">Semester 1</p><p class="text-xs text-gray-500">Materi PAI Kelas 3 Semester 1.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Kelas 3 Semester 2" data-desc="agama islam pai kelas 3 semester 2" onclick="openMediaWithLoading('http://agamakelas3sms2.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-green-400 to-teal-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-teal-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 3</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 3</h3><p class="text-sm text-gray-600 mb-3">Semester 2</p><p class="text-xs text-gray-500">Materi PAI Kelas 3 Semester 2.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Kelas 4 Semester 1" data-desc="agama islam pai kelas 4 semester 1" onclick="openMediaWithLoading('https://agamakelas4sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-teal-400 to-cyan-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-cyan-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 4</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 4</h3><p class="text-sm text-gray-600 mb-3">Semester 1</p><p class="text-xs text-gray-500">Materi PAI Kelas 4 Semester 1.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Kelas 4 Semester 2" data-desc="agama islam pai kelas 4 semester 2" onclick="openMediaWithLoading('https://agamakelas4sms2.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-cyan-400 to-blue-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-blue-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 4</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 4</h3><p class="text-sm text-gray-600 mb-3">Semester 2</p><p class="text-xs text-gray-500">Materi PAI Kelas 4 Semester 2.</p></div>
        </div>
"@

$faseC_cards = @"
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Kelas 5 Semester 1" data-desc="agama islam pai kelas 5 semester 1" onclick="openMediaWithLoading('https://agamakelas5sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-indigo-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-indigo-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 5</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 5</h3><p class="text-sm text-gray-600 mb-3">Semester 1</p><p class="text-xs text-gray-500">Materi PAI Kelas 5 Semester 1.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Kelas 5 Semester 2" data-desc="agama islam pai kelas 5 semester 2" onclick="openMediaWithLoading('https://agamakelas5sms2.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-indigo-400 to-purple-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-purple-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 5</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 5</h3><p class="text-sm text-gray-600 mb-3">Semester 2</p><p class="text-xs text-gray-500">Materi PAI Kelas 5 Semester 2.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Kelas 6 Semester 1" data-desc="agama islam pai kelas 6 semester 1" onclick="openMediaWithLoading('https://agamakelas6sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-purple-400 to-fuchsia-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-fuchsia-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 6</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 6</h3><p class="text-sm text-gray-600 mb-3">Semester 1</p><p class="text-xs text-gray-500">Materi PAI Kelas 6 Semester 1.</p></div>
        </div>
        <div class="kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:-translate-y-2 transform duration-300 border-2 border-transparent hover:border-emerald-400 cursor-pointer" data-name="Aplikasi Agama Kelas 6 Semester 2" data-desc="agama islam pai kelas 6 semester 2" onclick="openMediaWithLoading('http://agamakelas6sms2.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-fuchsia-400 to-pink-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-pink-600 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 6</div>
          </div>
          <div class="p-5 flex-grow"><h3 class="text-lg font-bold text-gray-800 mb-2">AGAMA KELAS 6</h3><p class="text-sm text-gray-600 mb-3">Semester 2</p><p class="text-xs text-gray-500">Materi PAI Kelas 6 Semester 2.</p></div>
        </div>
"@

Create-PAIFile "digitalisasifaseA-PAI.html" "Fase A (Kelas 1 Dan Kelas 2)" "bg-gradient-to-br from-emerald-400 via-green-400 to-teal-500" $faseA_cards
Create-PAIFile "digitalisasifaseB-PAI.html" "Fase B (Kelas 3 Dan Kelas 4)" "bg-gradient-to-br from-emerald-400 via-green-400 to-teal-500" $faseB_cards
Create-PAIFile "digitalisasiC-PAI.html" "Fase C (Kelas 5 Dan Kelas 6)" "bg-gradient-to-br from-emerald-400 via-green-400 to-teal-500" $faseC_cards

# Update pilih mapel links
$faseA_menu = Get-Content 'pilih-mapel-fasea.html' -Raw -Encoding UTF8
$faseA_menu = $faseA_menu -replace "digitalkelas4pai.html", "digitalisasifaseA-PAI.html"
Set-Content 'pilih-mapel-fasea.html' -Value $faseA_menu -Encoding UTF8 -NoNewline

$faseB_menu = Get-Content 'pilih-mapel-faseb.html' -Raw -Encoding UTF8
$faseB_menu = $faseB_menu -replace "digitalkelas5pai.html", "digitalisasifaseB-PAI.html"
Set-Content 'pilih-mapel-faseb.html' -Value $faseB_menu -Encoding UTF8 -NoNewline

$faseC_menu = Get-Content 'pilih-mapel-fasec.html' -Raw -Encoding UTF8
$faseC_menu = $faseC_menu -replace "digitalkelas6pai.html", "digitalisasiC-PAI.html"
Set-Content 'pilih-mapel-fasec.html' -Value $faseC_menu -Encoding UTF8 -NoNewline

# UPDATE sync_apps_v2.ps1 to include digitalisasi*.html
$sync = Get-Content 'sync_apps_v2.ps1' -Raw -Encoding UTF8
$sync = $sync -replace 'Get-ChildItem -Filter "digitalkelas\*\.html"', 'Get-ChildItem -Filter "*.html" | Where-Object { $_.Name -match "^digitalkelas" -or $_.Name -match "^digitalisasi" }'
Set-Content 'sync_apps_v2.ps1' -Value $sync -Encoding UTF8 -NoNewline

Write-Host "All done! Ready to run sync_apps_v2"
