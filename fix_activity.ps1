$htmlFiles = Get-ChildItem -Path . -Filter *.html

$searchString = @'
    function openMediaWithLoading(url) {
      showLoading();
      
      try {
        const card = document.querySelector([onclick*="${url}"]);
        let appName = 'Media Pembelajaran';
        let subjectAndPhase = document.title;
        
        if (card) {
          const titleEl = card.querySelector('h3');
          if (titleEl) appName = titleEl.innerText;
        }
        
        const h1El = document.querySelector('h1');
        if (h1El) subjectAndPhase = h1El.innerText.replace('Media Digital ', '');
        
        const activityDesc = Membuka Media:  ();
        
        const activityHistory = JSON.parse(localStorage.getItem('activity_history')) || [];
        const now = new Date();
        const timestamp = now.toLocaleString('id-ID', { dateStyle: 'medium', timeStyle: 'short' });
        
        activityHistory.unshift({ timestamp: timestamp, type: 'media_digital', description: activityDesc, xp: 5 });
        if (activityHistory.length > 10) activityHistory.pop();
        localStorage.setItem('activity_history', JSON.stringify(activityHistory));
      } catch (e) {
        console.error('Error logging activity:', e);
      }

      setTimeout(() => {
'@

# The correct block
$replacementString = @'
    function openMediaWithLoading(url) {
      showLoading();
      
      try {
        const card = document.querySelector(`[onclick*="${url}"]`);
        let appName = 'Media Pembelajaran';
        let subjectAndPhase = document.title;
        
        if (card) {
          const titleEl = card.querySelector('h3');
          if (titleEl) appName = titleEl.innerText;
        }
        
        const h1El = document.querySelector('h1');
        if (h1El) subjectAndPhase = h1El.innerText.replace('Media Digital ', '');
        
        const activityDesc = `Membuka Media: ${appName} (${subjectAndPhase})`;
        
        const activityHistory = JSON.parse(localStorage.getItem('activity_history')) || [];
        const now = new Date();
        const timestamp = now.toLocaleString('id-ID', { dateStyle: 'medium', timeStyle: 'short' });
        
        activityHistory.unshift({ timestamp: timestamp, type: 'media_digital', description: activityDesc, xp: 5 });
        if (activityHistory.length > 10) activityHistory.pop();
        localStorage.setItem('activity_history', JSON.stringify(activityHistory));
      } catch (e) {
        console.error('Error logging activity:', e);
      }

      setTimeout(() => {
'@

foreach ($file in $htmlFiles) {
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    if ($content.Contains($searchString)) {
        $content = $content.Replace($searchString, $replacementString)
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
        Write-Host "Fixed activity log in: $($file.Name)"
    }
}
