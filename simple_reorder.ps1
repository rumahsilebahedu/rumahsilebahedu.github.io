try {
    $content = Get-Content -Raw "digitalkelasilkusi-autisme-asd.html"
    
    # Isolate top part: everything before the first category or grid
    # We look for the start of the content area after the header
    $topPartMatch = [regex]::Match($content, '(?s)^(.*?)<div class="p-6">')
    if ($topPartMatch.Success) {
        $topPart = $topPartMatch.Groups[1].Value + "`n    <div class=`"p-6`">"
    } else {
        throw "Could not find top part"
    }
    
    # Isolate footer: the loading overlay and everything after
    $footerMatch = [regex]::Match($content, '(?s)(<!-- Overlay Loading Robot -->.*)$')
    if ($footerMatch.Success) {
        $footerPart = "`n    </div>`n  " + $footerMatch.Groups[1].Value
    } else {
        throw "Could not find footer part"
    }
    
    # Extract ALL cards from the original content or previous broken content
    # We search for the pattern <div class="group flex flex-col ... </div>\s*</div>
    # Using a lazy match for the content between the start and the double closing div.
    $cardPattern = '(?s)<div class="group flex flex-col[^>]*>.*?<div class="p-5 flex-grow">.*?</div>\s*</div>'
    $cardMatches = [regex]::Matches($content, $cardPattern)
    
    $cardsMap = @{}
    foreach ($m in $cardMatches) {
        $block = $m.Value
        if ($block -match '<h3[^>]*>([^<]+)</h3>') {
            $title = $matches[1].Trim().ToUpper()
            $cardsMap[$title] = $block
            Write-Host "Captured card: $title"
        }
    }

    $categories = @(
        @{ Title = "1. Bahasa Indonesia (Literasi & Membaca)"; Focus = "Fokus: singkat, interaktif, audio-visual"; Keys = "BELAJAR ABJAD,BELAJAR ABJAD V4,BELAJAR HURUF DASAR,BELCA FONIK,MEMBACA PERMULAAN,BUKU DIGITAL INTERAKTIF,TTS ROBOT WAMPI,POETRY PANTUN NASIHAT" },
        @{ Title = "2. Matematika (Numerasi)"; Focus = "Fokus: konkret + game + visual"; Keys = "BELANG BERHITUNG,BERHITUNG DASAR (APEL),ANGKA PINTAR,ANGKA WARNA PROFRESI HEWAN" },
        @{ Title = "3. IPAS (Sains & Sosial)"; Focus = "Fokus: visual menarik + eksplorasi singkat"; Keys = "KERANGKA MANUSIA,MENGENAL 38 PROVINSI,JAGO KEBERSIHAN" },
        @{ Title = "4. PAI (Pendidikan Agama Islam)"; Focus = "Fokus: hafalan interaktif + penguatan memori"; Keys = "TUGAS MALAIKAT" },
        @{ Title = "5. Seni & Motorik"; Focus = "Fokus: aktivitas fisik / gerak"; Keys = "MENGGAMBAR MENULIS,WAMPI MENEBALI" },
        @{ Title = "6. Informatika / Logika"; Focus = "Fokus: tantangan singkat & step by step"; Keys = "CODING SEDERHANA V2" },
        @{ Title = "7. Kognitif & Konsentrasi (Non Mapel Pendukung)"; Focus = "Fokus: melatih perhatian"; Keys = "CERIAKU,MEMORI ANAK,HURUF WARNA" },
        @{ Title = "8. Calistung (Gabungan Mapel Inti)"; Focus = "Fokus: integrasi membaca - menulis - berhitung"; Keys = "WAMPI BERLIAN,BELAJAR MENULIS & MEMBACA" }
    )

    function GetCatHtml($title, $focus, $keysStr) {
        $keys = $keysStr -split ","
        $html = "`n<details class=`"mb-8 bg-white/80 backdrop-blur-md rounded-2xl shadow-sm border-l-4 border-purple-500 group`">`n"
        $html += "  <summary class=`"cursor-pointer list-none p-6 outline-none flex flex-col relative`">`n"
        $html += "    <div class=`"flex justify-between w-full items-center`">`n"
        $html += "      <h2 class=`"text-2xl font-extrabold text-gray-800`">$title</h2>`n"
        $html += "      <span class=`"material-symbols-outlined transform transition-transform group-open:rotate-180 text-gray-500 text-3xl`">expand_more</span>`n"
        $html += "    </div>`n"
        $html += "    <p class=`"text-md text-purple-600 font-semibold mt-2`">$focus</p>`n"
        $html += "  </summary>`n"
        $html += "  <div class=`"p-6 pt-0`">`n"
        $html += "    <div class=`"grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6`">`n"

        foreach ($k in $keys) {
            $k = $k.Trim()
            if ($cardsMap.ContainsKey($k)) {
                $html += "        " + $cardsMap[$k] + "`n"
            }
        }
        $html += "    </div>`n  </div>`n</details>`n"
        return $html
    }

    $finalHtml = $topPart
    foreach ($cat in $categories) {
        $finalHtml += GetCatHtml $cat.Title $cat.Focus $cat.Keys
    }
    $finalHtml += $footerPart

    Set-Content -Path "digitalkelasilkusi-autisme-asd.html" -Value $finalHtml -Encoding UTF8
    Write-Host "SUCCESS_FIXED_ACCORDION"
} catch {
    Write-Host "ERROR: $_"
}
