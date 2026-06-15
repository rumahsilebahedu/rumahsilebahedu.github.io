(function() {
  var SCRIPT_URL = "https://script.google.com/macros/s/AKfycbxxSKi0WAqVK2345ad2zFzH0ZYjPkFwkiflsO2SsaNoYPaEoL4kwLpVQLS0DBmmUivG/exec";

  // Patch openMediaWithLoading if it exists
  if (typeof window.openMediaWithLoading === 'function') {
    window.openMediaWithLoading = function(url) {
      if (typeof showLoading === 'function') showLoading();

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

        // PENGIRIMAN DATA KE SERVER STATISTIK
        var rawNama = localStorage.getItem("user_nama_depan") || "Anonim";
        var rawRole = localStorage.getItem("user_role") || "siswa";
        var rawKelas = localStorage.getItem("user_kelas") || "-";
        var rawKecamatan = localStorage.getItem("user_kecamatan") || "-";
        
        var fit = "Media Digital";
        if (subjectAndPhase.includes("Fase A")) fit = "Fase A";
        else if (subjectAndPhase.includes("Fase B")) fit = "Fase B";
        else if (subjectAndPhase.includes("Fase C")) fit = "Fase C";
        else if (subjectAndPhase.includes("Inklusi")) fit = "Inklusi";
        else if (subjectAndPhase.includes("AI")) fit = "AI";

        var cleanSubj = subjectAndPhase.split(" - ")[0].trim();
        var halamanLabel = fit + " - " + cleanSubj + " - " + appName;

        var trackingData = {
          waktu: timestamp,
          nama: rawNama,
          role: rawRole.toLowerCase() === "guru" ? "Guru" : "Siswa",
          kelas: rawKelas,
          fitur: fit,
          halaman: halamanLabel,
          kecamatan: rawKecamatan
        };

        fetch(SCRIPT_URL, {
          method: "POST",
          mode: "no-cors",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify(trackingData)
        }).catch(function(err) { console.warn("Tracking failed:", err); });

      } catch (e) {
        console.error('Error logging activity:', e);
      }

      setTimeout(() => {
        window.open(url, '_blank');
        if (typeof hideLoading === 'function') hideLoading();
      }, 800);
    };
  }

  // Patch openApp if it exists (for PAI/Kristen/Katolik)
  if (typeof window.openApp === 'function') {
    window.openApp = function(url, title) {
      if (typeof showLoading === 'function') showLoading();

      try {
        let subjectAndPhase = document.title;
        const h1El = document.querySelector('h1');
        if (h1El) subjectAndPhase = h1El.innerText.replace('Media Digital ', '');

        const activityDesc = `Membuka Media: ${title} (${subjectAndPhase})`;
        const activityHistory = JSON.parse(localStorage.getItem('activity_history')) || [];
        const now = new Date();
        const timestamp = now.toLocaleString('id-ID', { dateStyle: 'medium', timeStyle: 'short' });
        
        activityHistory.unshift({ timestamp: timestamp, type: 'media_digital', description: activityDesc, xp: 5 });
        if (activityHistory.length > 10) activityHistory.pop();
        localStorage.setItem('activity_history', JSON.stringify(activityHistory));

        // PENGIRIMAN DATA KE SERVER STATISTIK
        var rawNama = localStorage.getItem("user_nama_depan") || "Anonim";
        var rawRole = localStorage.getItem("user_role") || "siswa";
        var rawKelas = localStorage.getItem("user_kelas") || "-";
        var rawKecamatan = localStorage.getItem("user_kecamatan") || "-";
        
        var fit = "Media Digital";
        if (subjectAndPhase.includes("Fase A")) fit = "Fase A";
        else if (subjectAndPhase.includes("Fase B")) fit = "Fase B";
        else if (subjectAndPhase.includes("Fase C")) fit = "Fase C";
        else if (subjectAndPhase.includes("Inklusi")) fit = "Inklusi";
        else if (subjectAndPhase.includes("AI")) fit = "AI";

        var cleanSubj = subjectAndPhase.split(" - ")[0].trim();
        var halamanLabel = fit + " - " + cleanSubj + " - " + title;

        var trackingData = {
          waktu: timestamp,
          nama: rawNama,
          role: rawRole.toLowerCase() === "guru" ? "Guru" : "Siswa",
          kelas: rawKelas,
          fitur: fit,
          halaman: halamanLabel,
          kecamatan: rawKecamatan
        };

        fetch(SCRIPT_URL, {
          method: "POST",
          mode: "no-cors",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify(trackingData)
        }).catch(function(err) { console.warn("Tracking failed:", err); });

      } catch (e) {
        console.error('Error logging activity:', e);
      }

      setTimeout(() => {
        window.open(url, '_blank');
        if (typeof hideLoading === 'function') hideLoading();
      }, 800);
    };
  }
})();
