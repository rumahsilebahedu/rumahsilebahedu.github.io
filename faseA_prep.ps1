# 1. Delete digitalkelas4ipas.html
if (Test-Path "digitalkelas4ipas.html") { Remove-Item "digitalkelas4ipas.html" -Force }

# 2. Update pilih-mapel-kelas4.html
$pilih4 = Get-Content "pilih-mapel-kelas4.html" -Raw
$pilih4 = $pilih4 -replace "Pilih Mapel Kelas 4", "Fase A (Kelas 1 Dan Kelas 2)"
$pilih4 = $pilih4 -replace "lg:grid-cols-4", "lg:grid-cols-3"

# Remove the IPAS card block
# The IPAS card starts with <div class="card cursor-pointer group flex flex-col rounded-xl overflow-hidden shadow-[0_8px_30px_rgb(0,0,0,0.12)] bg-white border-2 border-transparent hover:border-[#e7edf3] transition-all" onclick="redirectWithLoading\('digitalkelas4ipas.html'\)">
# and ends with </div> </div>
$regexIpas = "(?s)<div\s+class=`"card cursor-pointer group flex flex-col rounded-xl overflow-hidden shadow-\[0_8px_30px_rgb\(0,0,0,0\.12\)\] bg-white border-2 border-transparent hover:border-\[#e7edf3\] transition-all`"\s+onclick=`"redirectWithLoading\('digitalkelas4ipas\.html'\)`"\s*>.*?<\/div>\s*<\/div>\s*<\/div>"
$pilih4 = $pilih4 -replace $regexIpas, ""
Set-Content "pilih-mapel-kelas4.html" $pilih4 -Encoding UTF8

# 3. Empty grids in subject files and replace title
$subjects = @("pkn", "bahasaindonesia", "matematika")
foreach ($sub in $subjects) {
    $file = "digitalkelas4${sub}.html"
    if (Test-Path $file) {
        $html = Get-Content $file -Raw
        $html = $html -replace " - Kelas 4", " - Fase A (Kelas 1 Dan Kelas 2)"
        
        $gridRegex = "(?s)(<div class=`"grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6`">)(.*?)(?=\s*<\/div>\s*<\/div>\s*<\/div>\s*<!-- Overlay Loading Robot -->)"
        
        $emptyState = "`n<!-- Kosong -->`n<div class=`"col-span-1 md:col-span-2 lg:col-span-3 text-center py-10 text-white`"><h2 class=`"text-2xl font-bold drop-shadow`">Belum Ada Aplikasi di Fase A</h2><p>Aplikasi khusus Fase A akan ditambahkan segera.</p></div>`n"
        
        if ($html -match $gridRegex) {
            $html = $html -replace $gridRegex, "`$1$emptyState"
            Set-Content $file $html -Encoding UTF8
        }
    }
}
Write-Host "Fase A preparation complete."
