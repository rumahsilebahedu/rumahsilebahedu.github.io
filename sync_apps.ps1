$files = Get-ChildItem -Filter "digitalkelas*.html" | Select-Object -ExpandProperty Name
$allApps = @()
$urlsSeen = @{}

foreach ($f in $files) {
    $content = Get-Content $f -Raw -Encoding UTF8

    if ($f -match "ilkusi|inklusi") {
        # Parse inklusi
        $regex = '\{([^}]+)\}'
        $matches = [regex]::Matches($content, $regex)
        
        foreach ($m in $matches) {
            $objStr = $m.Groups[1].Value
            
            $nameM = [regex]::Match($objStr, 'name:\s*["'']([^"?'']+)["'']')
            $descM = [regex]::Match($objStr, 'desc:\s*["'']([^"?'']+)["'']')
            $urlM = [regex]::Match($objStr, 'url:\s*["'']([^"?'']+)["'']')
            $iconM = [regex]::Match($objStr, 'icon:\s*["'']([^"?'']+)["'']')
            $gradM = [regex]::Match($objStr, 'grad:\s*["'']([^"?'']+)["'']')
            $catM = [regex]::Match($objStr, 'cat:\s*["'']([^"?'']+)["'']')
            $subM = [regex]::Match($objStr, 'sub:\s*["'']([^"?'']+)["'']')

            if ($nameM.Success -and $urlM.Success -and $urlM.Groups[1].Value -ne "#") {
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
    } else {
        # Parse Html Kartu
        $items = $content -split '<div[^>]*class="[^"]*kartu-item[^"]*"[^>]*>'
        foreach ($i in 1..($items.Length - 1)) {
            $block = $items[$i]
            
            # Since we split by the opening tag, data-name is lost if we don't capture before split, 
            # let's just do regex matching on the whole content block.
        }
        
        # Better approach: match the whole tag
        $pattern = '<div[^>]*class="[^"]*kartu-item[^"]*"[^>]*data-name="([^"]+)"[^>]*data-desc="([^"]+)"[^>]*onclick="[^>]*?openMedia(?:DigitalAndLogActivity|WithLoading)\(''([^'']+)''\)[^>]*>([\s\S]*?)</div>\s*<!--'
        # PowerShell regex matching multiline can be tricky, simpler approach:
        
        $k_matches = [regex]::Matches($content, '<div[^>]*class="[^"]*kartu-item[\s\S]*?</div>\s*</div>')
        foreach ($km in $k_matches) {
            $block = $km.Value
            
            $nameM = [regex]::Match($block, 'data-name="([^"]+)"')
            $descM = [regex]::Match($block, 'data-desc="([^"]+)"')
            $urlM = [regex]::Match($block, 'openMedia(?:DigitalAndLogActivity|WithLoading)\(''([^'']+)''\)')
            $iconM = [regex]::Match($block, '<span class="material-symbols-outlined[^"]*">([^<]+)</span>')
            $gradM = [regex]::Match($block, 'bg-gradient-to-br (from-[a-z]+-\d+ to-[a-z]+-\d+)')
            $titleM = [regex]::Match($block, '<h3[^>]*>([^<]+)</h3>')
            $pM = [regex]::Match($block, '<p class="text-xs[^"]*">([^<]+)</p>')

            if ($nameM.Success -and $urlM.Success) {
                $url = $urlM.Groups[1].Value
                if ($url -ne "#") {
                    $name = if ($titleM.Success) { $titleM.Groups[1].Value.Trim() } else { $nameM.Groups[1].Value.Trim() }
                    $desc = if ($pM.Success) { $pM.Groups[1].Value.Trim() } elseif ($descM.Success) { $descM.Groups[1].Value.Trim() } else { "Media" }
                    $icon = if ($iconM.Success) { $iconM.Groups[1].Value.Trim() } else { "apps" }
                    $grad = if ($gradM.Success) { $gradM.Groups[1].Value.Trim() } else { "from-indigo-400 to-purple-500" }
                    
                    $dl = $desc.ToLower()
                    $subject = "Media Digital"
                    if ($dl -match "pkn|pancasila") { $subject = "PPKn" }
                    elseif ($dl -match "bahasa|literasi") { $subject = "Bahasa Indonesia" }
                    elseif ($dl -match "ipas|sains|alam") { $subject = "IPAS" }
                    elseif ($dl -match "matematika|berhitung") { $subject = "Matematika" }
                    elseif ($dl -match "informatika") { $subject = "Informatika" }
                    elseif ($dl -match "mulok") { $subject = "Mulok" }

                    if (-not $urlsSeen.ContainsKey($url)) {
                        $urlsSeen[$url] = $true
                        $allApps += [PSCustomObject]@{
                            title = $name
                            subject = $subject
                            message = $desc
                            url = $url
                            icon = $icon
                            bgColor = $grad
                            tag = "Fase Reguler"
                        }
                    }
                }
            }
        }
    }
}

$jsOut = "const allDigitalMediaList = [`n"
foreach ($app in $allApps) {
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
$jsOut += "];`n`n"
$jsOut += "// Inisialisasi tidak diperlukan lagi, auto sinkron penuh.`n"
Set-Content "media-digital-clean.js" -Value $jsOut -Encoding UTF8
Write-Host "Scraped $($allApps.Length) apps."
