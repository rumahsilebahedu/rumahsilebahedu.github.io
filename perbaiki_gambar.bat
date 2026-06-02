@echo off
echo ====================================================
echo      PERBAIKI GAMBAR ROBOT AGAMA - RUMAH SILEBAH EDU
echo ====================================================
echo.
echo Sedang memproses dan menyalin gambar robot...
echo.

:: Pastikan folder assets ada
if not exist assets mkdir assets

:: Salin gambar Kristen
copy /Y "C:\Users\hp\.gemini\antigravity\brain\f34f3e77-3e13-41be-857f-cfba4b2457f3\robot_agama_kristen_fasea_1780391266830.png" "assets\robot_agama_kristen_faseA.png" >nul
if errorlevel 1 (
    echo [ERROR] Gagal menyalin gambar Kristen. Pastikan file sumber tersedia.
) else (
    echo [OK] Gambar Pendidikan Agama Kristen berhasil disalin!
)

:: Salin gambar Katolik
copy /Y "C:\Users\hp\.gemini\antigravity\brain\f34f3e77-3e13-41be-857f-cfba4b2457f3\robot_agama_katolik_fasea_1780391279594.png" "assets\robot_agama_katolik_faseA.png" >nul
if errorlevel 1 (
    echo [ERROR] Gagal menyalin gambar Katolik. Pastikan file sumber tersedia.
) else (
    echo [OK] Gambar Pendidikan Agama Katolik berhasil disalin!
)

echo.
echo ====================================================
echo Selesai! Silakan refresh halaman pilih-mapel-fasea.html
echo ====================================================
echo.
pause
