try {
    # 1. Collect ALL valid cards from all 4 inklusi files to ensure full content (not truncated)
    $inklusiFiles = @("digitalkelasilkusi-autisme-asd.html", "digitalkelasilkusi-adhd.html", "digitalkelasilkusi-slow-learner.html", "digitalkelasilkusi-kesulitan-belajar-ld.html")
    $cardsMap = @{}
    $cardPattern = '(?s)<div class="group flex flex-col[^>]*>.*?<div class="p-5 flex-grow">.*?</div>\s*</div>'

    foreach ($file in $inklusiFiles) {
        if (Test-Path $file) {
            $fContent = Get-Content -Raw $file
            $matches = [regex]::Matches($fContent, $cardPattern)
            foreach ($m in $matches) {
                $block = $m.Value
                if ($block -match '<h3[^>]*>([^<]+)</h3>') {
                    $title = $matches[1].Trim().ToUpper()
                    # Only add if it's longer than what we have (to avoid truncated versions)
                    if (!$cardsMap.ContainsKey($title) -or $block.Length -gt $cardsMap[$title].Length) {
                        $cardsMap[$title] = $block
                    }
                }
            }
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
            $k = $k.Trim().ToUpper()
            if ($cardsMap.ContainsKey($k)) {
                $html += "        " + $cardsMap[$k] + "`n"
            }
        }
        $html += "    </div>`n  </div>`n</details>`n"
        return $html
    }

    # 2. Process each file
    foreach ($file in $inklusiFiles) {
        if (!(Test-Path $file)) { continue }
        Write-Host "Processing $file ..."
        
        $content = Get-Content -Raw $file
        
        # Determine Top Part (Header)
        $topMatch = [regex]::Match($content, '(?s)^(.*?)<div class="p-6">')
        if ($topMatch.Success) {
            $newContent = $topMatch.Groups[1].Value + "`n    <div class=`"p-6`">"
        } else {
            # Fallback for broken structures
            $newContent = [regex]::Match($content, '(?s)^(.*?)<header.*?>.*?</header>').Value + "`n    <div class=`"p-6`">"
        }

        # Add Categories
        foreach ($cat in $categories) {
            $newContent += GetCatHtml $cat.Title $cat.Focus $cat.Keys
        }

        # Determine Footer Part
        $footerMatch = [regex]::Match($content, '(?s)(<!-- Overlay Loading Robot -->.*)$')
        if ($footerMatch.Success) {
            $newContent += "`n    </div>`n  " + $footerMatch.Groups[1].Value
        } else {
            # Fallback footer if missing
            $newContent += "`n    </div>`n  <!-- Footer fallback -->`n</body>`n</html>"
        }

        Set-Content -Path $file -Value $newContent -Encoding UTF8
    }

    Write-Host "SUCCESS: All inclusivity pages reorganized."
} catch {
    Write-Host "ERROR: $_"
}
