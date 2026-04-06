$content = Get-Content -Raw "digitalkelasilkusi-autisme-asd.html"
$headers = $content -split '<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-6">'
$topPart = $headers[0]

$footerSplit = $headers[1] -split '</div>\s*</div>\s*<!-- Overlay Loading Robot -->'
$cardsRaw = $footerSplit[0]
$footerPart = "</div>`n    </div>`n  <!-- Overlay Loading Robot -->" + $footerSplit[1]

# Extract all cards
$cards = @{}
# Regex to match each card block completely up to its closing </div></div>, handling nesting.
# A simpler way is to split by `<div class="group flex flex-col` since every card starts with it.
$cardBlocks = $cardsRaw -split '(?=<div class="group flex flex-col)'

foreach ($block in $cardBlocks) {
    if ([string]::IsNullOrWhiteSpace($block)) { continue }
    if ($block -match '<h3[^>]*>([^<]+)</h3>') {
        $title = $matches[1].Trim().ToUpper()
        $cards[$title] = $block
    }
}

$categories = @(
    @{
        Title = "1. Bahasa Indonesia (Literasi & Membaca)"
        Focus = "Fokus: singkat, interaktif, audio-visual"
        Keys = @("BELAJAR ABJAD", "BELAJAR ABJAD V4", "BELAJAR HURUF DASAR", "BELCA FONIK", "MEMBACA PERMULAAN", "BUKU DIGITAL INTERAKTIF", "TTS ROBOT WAMPI", "POETRY PANTUN NASIHAT")
    },
    @{
        Title = "2. Matematika (Numerasi)"
        Focus = "Fokus: konkret + game + visual"
        Keys = @("BELANG BERHITUNG", "BERHITUNG DASAR (APEL)", "ANGKA PINTAR", "ANGKA WARNA PROFRESI HEWAN")
    },
    @{
        Title = "3. IPAS (Sains & Sosial)"
        Focus = "Fokus: visual menarik + eksplorasi singkat"
        Keys = @("KERANGKA MANUSIA", "MENGENAL 38 PROVINSI", "JAGO KEBERSIHAN")
    },
    @{
        Title = "4. PAI (Pendidikan Agama Islam)"
        Focus = "Fokus: hafalan interaktif + penguatan memori"
        Keys = @("TUGAS MALAIKAT")
    },
    @{
        Title = "5. Seni & Motorik"
        Focus = "Fokus: aktivitas fisik / gerak"
        Keys = @("MENGGAMBAR MENULIS", "WAMPI MENEBALI")
    },
    @{
        Title = "6. Informatika / Logika"
        Focus = "Fokus: tantangan singkat & step by step"
        Keys = @("CODING SEDERHANA V2")
    },
    @{
        Title = "7. Kognitif & Konsentrasi (Non Mapel Pendukung)"
        Focus = "Fokus: melatih perhatian"
        Keys = @("CERIAKU", "MEMORI ANAK", "HURUF WARNA")
    },
    @{
        Title = "8. Calistung (Gabungan Mapel Inti)"
        Focus = "Fokus: integrasi membaca–menulis–berhitung"
        Keys = @("WAMPI BERLIAN", "BELAJAR MENULIS & MEMBACA")
    }
)

$newHtml = $topPart

foreach ($cat in $categories) {
    $newHtml += "`n      <div class=`"mb-8 bg-white/80 backdrop-blur-md rounded-2xl p-6 shadow-sm border-l-4 border-purple-500`">`n"
    $newHtml += "        <h2 class=`"text-2xl font-extrabold text-gray-800 mb-2`">$($cat.Title)</h2>`n"
    $newHtml += "        <p class=`"text-md text-purple-600 font-semibold mb-6`">$($cat.Focus)</p>`n"
    $newHtml += "        <div class=`"grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6`">`n"

    foreach ($key in $cat.Keys) {
        if ($cards.ContainsKey($key)) {
            $newHtml += $cards[$key]
        } else {
            Write-Warning "Card not found: $key"
        }
    }
    
    $newHtml += "        </div>`n"
    $newHtml += "      </div>`n"
}

$newHtml += $footerPart

Set-Content -Path "digitalkelasilkusi-autisme-asd.html" -Value $newHtml -Encoding UTF8
Write-Host "Done!"
