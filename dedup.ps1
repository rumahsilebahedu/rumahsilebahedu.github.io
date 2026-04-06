$files = @("digitalkelas6bahasaindonesia.html", "digitalkelas6matematika.html", "digitalkelas6ipas.html", "digitalkelas6pkn.html")

foreach ($file in $files) {
    if (-Not (Test-Path $file)) { continue }

    $html = Get-Content $file -Raw
    
    # Extract the grid content
    # The grid starts with <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
    # and ends precisely before </div> </div> </div> <!-- Overlay
    
    $regex = "(?s)(<div class=`"grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6`">)(.*?)(?=\s*<\/div>\s*<\/div>\s*<\/div>\s*<!-- Overlay Loading)"
    
    if ($html -match $regex) {
        $gridHeader = $Matches[1]
        $gridBody = $Matches[2]
        
        # Split the grid body into individual cards. 
        # Cards start with <!-- [TITLE] -->
        $cards = $gridBody -split "(?=\s*<!-- )" | Where-Object { $_.Trim() -ne "" }
        
        $seenUrls = @{}
        $uniqueCards = @()
        
        foreach ($card in $cards) {
            # Extract the URL from onclick="openMediaWithLoading('URL')"
            if ($card -match "openMediaWithLoading\('([^']+)'\)") {
                $url = $Matches[1]
                if (-not $seenUrls.ContainsKey($url)) {
                    $seenUrls[$url] = $true
                    $uniqueCards += $card
                }
            } else {
                # If it doesn't have a URL, just append to keep it safe
                $uniqueCards += $card
            }
        }
        
        # Join the unique cards
        $newGridBody = $uniqueCards -join ""
        
        # Replace in original html
        $newHtml = $html -replace $regex, "$gridHeader$newGridBody"
        
        Set-Content $file $newHtml -Encoding UTF8
        Write-Host "Deduplicated cards in $file"
    } else {
        Write-Host "Regex did not match grid in $file"
    }
}
