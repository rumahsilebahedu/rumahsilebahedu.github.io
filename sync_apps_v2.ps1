$files = Get-ChildItem *.html | Where-Object { $_.Name -match "^digitalkelas" -or $_.Name -match "^digitalisasi" } | Select-Object -ExpandProperty Name
$allApps = @()
$urlsSeen = @{}

foreach ($f in $files) {
    if ($f -match "ilkusi|inklusi") {
        # INKLUSI FILES: using the JS objects pattern
        $content = Get-Content $f -Raw -Encoding UTF8
        $regex = '\{([^}]+)\}'
        $matches = [regex]::Matches($content, $regex)
        
        foreach ($m in $matches) {
            $objStr = $m.Groups[1].Value
            $nameM = [regex]::Match($objStr, 'name:\s*["'']([^"?'']+)["'']')
            $urlM = [regex]::Match($objStr, 'url:\s*["'']([^"?'']+)["'']')
            
            if ($nameM.Success -and $urlM.Success -and $urlM.Groups[1].Value -ne "#") {
                $descM = [regex]::Match($objStr, 'desc:\s*["'']([^"?'']+)["'']')
                $iconM = [regex]::Match($objStr, 'icon:\s*["'']([^"?'']+)["'']')
                $gradM = [regex]::Match($objStr, 'grad:\s*["'']([^"?'']+)["'']')
                $catM = [regex]::Match($objStr, 'cat:\s*["'']([^"?'']+)["'']')
                $subM = [regex]::Match($objStr, 'sub:\s*["'']([^"?'']+)["'']')

                $name = $nameM.Groups[1].Value
                $desc = if ($descM.Success) { $descM.Groups[1].Value } else { "" }
                $url = $urlM.Groups[1].Value
                $icon = if ($iconM.Success) { $iconM.Groups[1].Value } else { "apps" }
                $grad = if ($gradM.Success) { $gradM.Groups[1].Value } else { "from-purple-400 to-indigo-500" }
                $cat = if ($catM.Success) { $catM.Groups[1].Value } else { "" }
                $sub = if ($subM.Success) { $subM.Groups[1].Value } else { "" }

                $tag = "Inklusi"
                if ($f -match "asd|autisme") { $tag = "Inklusi (Autisme/ASD)" }
                elseif ($f -match "adhd") { $tag = "Inklusi (ADHD)" }
                elseif ($f -match "slow-learner") { $tag = "Inklusi (Slow Learner)" }
                elseif ($f -match "kesulitan") { $tag = "Inklusi (Kesulitan Belajar)" }

                $subject = if ($sub) { $sub } elseif ($cat) { $cat } else { "Inklusi" }

                if (-not $urlsSeen.ContainsKey($url)) {
                    $urlsSeen[$url] = $true
                    $allApps += [PSCustomObject]@{
                        title = $name.Trim()
                        subject = $subject.Trim()
                        message = $desc.Trim()
                        url = $url
                        icon = $icon.Trim()
                        bgColor = $grad.Trim()
                        tag = $tag
                    }
                }
            }
        }
    } else {
        # REGULAR PHASE FILES (Kelas 1 - Kelas 6)
        $content = Get-Content $f -Raw -Encoding UTF8
        # Find all openMedia calls
        $matches = [regex]::Matches($content, 'openMedia(?:DigitalAndLogActivity|WithLoading)\(''([^'']+)''\)([\s\S]*?)</div>\s*</div>')
        # If the direct match fails because of div nesting, try matching up to the h3 and paragraph.
        # Actually it's safer to just split by "openMediaWithLoading('" or "openMediaDigitalAndLogActivity('"
        $parts = $content -split 'openMedia(?:DigitalAndLogActivity|WithLoading)\(''(https?://[^'']+)''\)'
        
        # Array parts will be: [0]=before URL, [1]=URL1, [2]=after URL1 until next openMedia, [3]=URL2, [4]=after URL2...
        for ($i = 1; $i -lt $parts.Length; $i += 2) {
            $url = $parts[$i]
            $block = $parts[$i+1] # The HTML content inside the card right after the onclick

            if ($url -eq "#") { continue }
            
            # Now extract details from $block
            $titleM = [regex]::Match($block, '<h3[^>]*>([^<]+)</h3>')
            $iconM = [regex]::Match($block, '<span class="material-symbols-outlined[^"]*">([^<]+)</span>')
            $gradM = [regex]::Match($block, 'bg-gradient-to-br (from-[a-z]+-\d+ to-[a-z]+-\d+)')
            
            # There might be multiple <p>, let's try to get all <p>
            $p_matches = [regex]::Matches($block, '<p[^>]*>([^<]+)</p>')
            $subtitle = ""
            $desc = "Media Pembelajaran"
            
            if ($p_matches.Count -ge 2) {
                # Usually first p is subtitle, second is description
                $subtitle = $p_matches[0].Groups[1].Value.Trim()
                $desc = $p_matches[1].Groups[1].Value.Trim()
            } elseif ($p_matches.Count -ge 1) {
                $desc = $p_matches[0].Groups[1].Value.Trim()
            }

            if ($titleM.Success) {
                $name = $titleM.Groups[1].Value.Trim()
                $icon = if ($iconM.Success) { $iconM.Groups[1].Value.Trim() } else { "apps" }
                $grad = if ($gradM.Success) { $gradM.Groups[1].Value.Trim() } else { "from-indigo-400 to-purple-500" }
                
                $dl = $desc.ToLower()
                $subl = $subtitle.ToLower()
                $namel = $name.ToLower()
                $combined = $dl + " " + $subl + " " + $namel

                $subject = "Media Digital"
                if ($combined -match "pkn|pancasila") { $subject = "PPKn" }
                elseif ($combined -match "bahasa|literasi") { $subject = "Bahasa Indonesia" }
                elseif ($combined -match "ipas|sains|alam") { $subject = "IPAS" }
                elseif ($combined -match "matematika|berhitung") { $subject = "Matematika" }
                elseif ($combined -match "informatika") { $subject = "Informatika" }
                elseif ($combined -match "mulok") { $subject = "Mulok" }
                elseif ($combined -match "seni rupa") { $subject = "Seni Rupa" }
                elseif ($combined -match "pai") { $subject = "PAI" }

                # Determine explicit phase/class
                $tag = "Fase Reguler"
                if ($f -match "kelas1|kelas2|faseA") { $tag = "Fase A" }
                elseif ($f -match "kelas4|faseB") { $tag = "Fase B" }
                elseif ($f -match "kelas5") { $tag = "Fase C (Kelas 5)" }
                elseif ($f -match "kelas6") { $tag = "Fase C (Kelas 6)" }
                elseif ($f -match "faseC|C-PAI") { $tag = "Fase C" }

                if (-not $urlsSeen.ContainsKey($url)) {
                    $urlsSeen[$url] = $true
                    $allApps += [PSCustomObject]@{
                        title = $name
                        subject = $subject
                        message = $desc
                        url = $url
                        icon = $icon
                        bgColor = $grad
                        tag = $tag
                    }
                }
            }
        }
    }
}

$jsOut = "const allDigitalMediaList = [`n"
foreach ($app in $allApps) {
    if ($app.title) {
        $t = $app.title.Replace("'", "\'")
        $s = $app.subject.Replace("'", "\'")
        $m = $app.message.Replace("'", "\'")
        $jsOut += "  {`n"
        $jsOut += "    title: '$t',`n"
        $jsOut += "    subject: '$s',`n"
        $jsOut += "    message: '$m',`n"
        $jsOut += "    url: '$($app.url)',`n"
        $jsOut += "    icon: '$($app.icon)',`n"
        $jsOut += "    bgColor: '$($app.bgColor)',`n"
        $jsOut += "    tag: '$($app.tag)'`n"
        $jsOut += "  },`n"
    }
}
$jsOut += "];`n`n"

$original = Get-Content 'media-digital.js' -Raw -Encoding UTF8
$functionsBlock = $original.Substring($original.IndexOf('function openMediaDigitalAndLogActivity'))
$finalContent = $jsOut + $functionsBlock

Set-Content 'media-digital.js' -Value $finalContent -Encoding UTF8 -NoNewline
Write-Host "Scraped $($allApps.Length) apps successfully!"
