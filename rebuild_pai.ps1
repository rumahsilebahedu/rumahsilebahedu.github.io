$template = Get-Content 'digitalkelas6pkn.html' -Raw -Encoding UTF8

function Rebuild-PAI($filename, $faseTitle, $bgColor, $cardsHTML) {
    # Match EXACT body and container strings in digitalkelas6pkn.html and replace them to ensure customized backgrounds
    $newContent = $template -replace 'bg-gradient-to-br from-teal-400 via-cyan-400 to-blue-500', $bgColor
    
    # Replace Header Title
    $newContent = $newContent -replace 'Media Digital PPKn - Fase C \(Kelas 5 Dan Kelas 6\)', "Media Digital PAI - $faseTitle"
    
    $parts = $newContent -split '(<div id="kartu-grid"[^>]*>)'
    if ($parts.Length -ge 3) {
        $beforeGrid = $parts[0] + $parts[1]
        $endParts = $parts[2] -split '</div>\s*</div>\s*<div id="loading-overlay"'
        $afterGrid = "      </div>`n    </div>`n  <div id=`"loading-overlay`"" + $endParts[1]
        
        $finalOutput = $beforeGrid + "`n" + $cardsHTML + "`n" + $afterGrid
        Set-Content $filename -Value $finalOutput -Encoding UTF8 -NoNewline
        Write-Host "Re-created $filename with precise styling"
    }
}

$cBase = "kartu-item group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-transparent hover:border-cyan-400 cursor-pointer"
$tBase = "text-lg font-bold leading-tight text-gray-800 mb-2"

$faseA_cards = @"
        <div class="$cBase" data-name="Aplikasi Agama Kelas 1 Semester 1 Bab 1, 2, 3" data-desc="agama islam pai kelas 1 semester 1 bab 1 2 3" onclick="openMediaWithLoading('https://agamakls1sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-pink-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-pink-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 1</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 1</h3>
            <p class="text-sm text-gray-600 mb-3">Smt 1 Bab 1-3</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 1 Semester 1 Bab 1, 2, dan 3.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Kelas 1 Semester 1 Bab 4, 5" data-desc="agama islam pai kelas 1 semester 1 bab 4 5" onclick="openMediaWithLoading('http://agamakls1sms1bab45.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-pink-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-pink-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 1</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 1</h3>
            <p class="text-sm text-gray-600 mb-3">Smt 1 Bab 4-5</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 1 Semester 1 Bab 4 dan 5.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Islam Kelas 1 Semester 2 Bab 6, 7, 8" data-desc="agama islam pai kelas 1 semester 2 bab 6 7 8" onclick="openMediaWithLoading('https://agamakls1sms2bab678.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-pink-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">mosque</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-pink-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 1</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 1</h3>
            <p class="text-sm text-gray-600 mb-3">Smt 2 Bab 6-8</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 1 Semester 2 Bab 6, 7, dan 8.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Islam Kelas 1 Semester 2 Bab 9, 10" data-desc="agama islam pai kelas 1 semester 2 bab 9 10" onclick="openMediaWithLoading('https://agamakls1sms2bab910.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-pink-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">auto_stories</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-pink-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 1</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 1</h3>
            <p class="text-sm text-gray-600 mb-3">Smt 2 Bab 9-10</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 1 Semester 2 Bab 9 dan 10.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Islam Kelas 2 Semester 1" data-desc="agama islam pai kelas 2 semester 1" onclick="openMediaWithLoading('http://agamakls2sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-cyan-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-cyan-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 2</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 2</h3>
            <p class="text-sm text-gray-600 mb-3">Semester 1</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 2 Semester 1.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Islam Kelas 2 Semester 2" data-desc="agama islam pai kelas 2 semester 2" onclick="openMediaWithLoading('http://agamakls2sms2.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-cyan-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-cyan-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 2</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 2</h3>
            <p class="text-sm text-gray-600 mb-3">Semester 2</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 2 Semester 2.</p>
          </div>
        </div>
"@

$faseB_cards = @"
        <div class="$cBase" data-name="Aplikasi Agama Kelas 3 Semester 1" data-desc="agama islam pai kelas 3 semester 1" onclick="openMediaWithLoading('https://agamakelas3sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-pink-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-pink-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 3</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 3</h3>
            <p class="text-sm text-gray-600 mb-3">Semester 1</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 3 Semester 1.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Kelas 3 Semester 2" data-desc="agama islam pai kelas 3 semester 2" onclick="openMediaWithLoading('http://agamakelas3sms2.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-pink-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-pink-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 3</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 3</h3>
            <p class="text-sm text-gray-600 mb-3">Semester 2</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 3 Semester 2.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Kelas 4 Semester 1" data-desc="agama islam pai kelas 4 semester 1" onclick="openMediaWithLoading('https://agamakelas4sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-cyan-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-cyan-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 4</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 4</h3>
            <p class="text-sm text-gray-600 mb-3">Semester 1</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 4 Semester 1.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Kelas 4 Semester 2" data-desc="agama islam pai kelas 4 semester 2" onclick="openMediaWithLoading('https://agamakelas4sms2.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-cyan-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-cyan-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 4</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 4</h3>
            <p class="text-sm text-gray-600 mb-3">Semester 2</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 4 Semester 2.</p>
          </div>
        </div>
"@

$faseC_cards = @"
        <div class="$cBase" data-name="Aplikasi Agama Kelas 5 Semester 1" data-desc="agama islam pai kelas 5 semester 1" onclick="openMediaWithLoading('https://agamakelas5sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-pink-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-pink-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 5</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 5</h3>
            <p class="text-sm text-gray-600 mb-3">Semester 1</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 5 Semester 1.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Kelas 5 Semester 2" data-desc="agama islam pai kelas 5 semester 2" onclick="openMediaWithLoading('https://agamakelas5sms2.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-pink-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-pink-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 5</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 5</h3>
            <p class="text-sm text-gray-600 mb-3">Semester 2</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 5 Semester 2.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Kelas 6 Semester 1" data-desc="agama islam pai kelas 6 semester 1" onclick="openMediaWithLoading('https://agamakelas6sms1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-cyan-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-cyan-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 6</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 6</h3>
            <p class="text-sm text-gray-600 mb-3">Semester 1</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 6 Semester 1.</p>
          </div>
        </div>
        <div class="$cBase" data-name="Aplikasi Agama Kelas 6 Semester 2" data-desc="agama islam pai kelas 6 semester 2" onclick="openMediaWithLoading('http://agamakelas6sms2.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-cyan-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-cyan-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Kelas 6</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="$tBase">AGAMA KELAS 6</h3>
            <p class="text-sm text-gray-600 mb-3">Semester 2</p>
            <p class="text-xs text-gray-500">Materi PAI Kelas 6 Semester 2.</p>
          </div>
        </div>
"@

# Note: We keep the exact teal aesthetic of digitalkelas6pkn.html because the user said "samakan tampilannya seperti di digitalkelas6pkn.html biar tampilannya rapi". That implies we DO NOT override the gradient to something else, we let it be whatever digitalkelas6pkn.html is!
# So $bgColor is "bg-gradient-to-br from-teal-400 via-cyan-400 to-blue-500"
$exactColor = 'bg-gradient-to-br from-teal-400 via-cyan-400 to-blue-500'

Rebuild-PAI "digitalisasifaseA-PAI.html" "Fase A (Kelas 1 Dan Kelas 2)" $exactColor $faseA_cards
Rebuild-PAI "digitalisasifaseB-PAI.html" "Fase B (Kelas 3 Dan Kelas 4)" $exactColor $faseB_cards
Rebuild-PAI "digitalisasiC-PAI.html" "Fase C (Kelas 5 Dan Kelas 6)" $exactColor $faseC_cards
