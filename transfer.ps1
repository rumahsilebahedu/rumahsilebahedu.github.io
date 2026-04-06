$subjects = @("bahasaindonesia", "matematika", "ipas", "pkn")

foreach ($sub in $subjects) {
    $file4 = "digitalkelas4${sub}.html"
    $file5 = "digitalkelas5${sub}.html"

    if (-Not (Test-Path $file4) -or -Not (Test-Path $file5)) { continue }

    $html4 = Get-Content $file4 -Raw
    $html5 = Get-Content $file5 -Raw
    
    # We want to match the entire grid block in both files.
    # From <div class="grid..." to exactly before <!-- Overlay Loading Robot -->
    # Because the grid div is the last big div before the overlay.
    
    $regex = "(?s)(<div class=`"grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6`">)(.*?)(?=\s*<\/div>\s*<\/div>\s*<\/div>\s*<!-- Overlay Loading)"
    
    if ($html4 -match $regex) {
        $gridHeader4 = $Matches[1]
        $gridBody4 = $Matches[2]
        
        # Replace the entire grid in html5 with the one from html4
        $newHtml5 = $html5 -replace $regex, "$gridHeader4$gridBody4"
        
        # Also replace titles and headers to "Fase B (Kelas 3 Dan Kelas 4)"
        $newHtml5 = $newHtml5 -replace ' - Kelas 5', ' - Fase B (Kelas 3 Dan Kelas 4)'
        
        Set-Content $file5 $newHtml5 -Encoding UTF8
        Write-Host "Replaced cards and updated titles in $file5"
    } else {
        Write-Host "Failed to extract grid from $file4"
    }
}
