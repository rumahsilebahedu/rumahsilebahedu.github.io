const fs = require('fs');

const allApps = [];
const urlsSeen = new Set();

// Baca file asli media-digital.js untuk menyimpan function di bawah array
const oldJsContent = fs.readFileSync('media-digital.js', 'utf-8');
const originalFunctions = oldJsContent.includes('// Gabungkan semua daftar media digital')
  ? oldJsContent.substring(oldJsContent.indexOf('// Gabungkan semua daftar media digital'))
  : '';

// Fungsi parsing HTML kartu (Fase A, B, C)
function parseHtmlKartu(content) {
  const apps = [];
  const items = content.split('<div class="kartu-item');
  for (let i = 1; i < items.length; i++) {
    const block = items[i];
    
    const nameM = block.match(/data-name="([^"]+)"/);
    const descM = block.match(/data-desc="([^"]+)"/);
    const urlM = block.match(/openMedia(?:DigitalAndLogActivity|WithLoading)\('([^']+)'/);
    const iconM = block.match(/<span class="material-symbols-outlined[^"]*">([^<]+)<\/span>/);
    const gradM = block.match(/bg-gradient-to-br (from-[a-z]+-\d+ to-[a-z]+-\d+)/);
    const titleM = block.match(/<h3[^>]*>([^<]+)<\/h3>/);
    const pM = block.match(/<p class="text-xs[^"]*">([^<]+)<\/p>/);

    if (nameM && urlM) {
      if (urlM[1] === '#') continue;
      
      const title = titleM ? titleM[1].trim() : nameM[1].trim();
      let desc = pM ? pM[1].trim() : (descM ? descM[1].trim() : 'Media Interaktif');
      const icon = iconM ? iconM[1].trim() : 'apps';
      const grad = gradM ? gradM[1].trim() : 'from-indigo-400 to-purple-500';
      
      let subject = 'Media Digital';
      const dl = desc.toLowerCase();
      if (dl.includes('pkn') || dl.includes('pancasila')) subject = 'PPKn';
      else if (dl.includes('bahasa') || dl.includes('literasi')) subject = 'Bahasa Indonesia';
      else if (dl.includes('ipas') || dl.includes('sains') || dl.includes('alam')) subject = 'IPAS';
      else if (dl.includes('matematika') || dl.includes('berhitung')) subject = 'Matematika';
      else if (dl.includes('informatika')) subject = 'Informatika';
      else if (dl.includes('mulok')) subject = 'Mulok';

      apps.push({
        title, subject, message: desc, url: urlM[1], icon, bgColor: grad, tag: 'Fase Reguler'
      });
    }
  }
  return apps;
}

// Fungsi parsing Inklusi
function parseInklusi(content, filename) {
  const apps = [];
  const regex = /{([^}]+)}/g;
  let match;
  while ((match = regex.exec(content)) !== null) {
    const objStr = match[1];
    
    function getVal(key) {
      const rm = new RegExp(`${key}:\\s*"([^"]+)"`).exec(objStr);
      if (rm) return rm[1];
      const rm2 = new RegExp(`${key}:\\s*'([^']+)'`).exec(objStr);
      if (rm2) return rm2[1];
      return '';
    }

    const name = getVal('name');
    const desc = getVal('desc');
    const url = getVal('url');
    const icon = getVal('icon');
    const grad = getVal('grad');
    let cat = getVal('cat');
    let sub = getVal('sub');

    if (name && url && url !== '#') {
      let tag = 'Inklusi';
      if (filename.includes('asd') || filename.includes('autisme')) tag = 'Inklusi (Autisme/ASD)';
      else if (filename.includes('adhd')) tag = 'Inklusi (ADHD)';
      else if (filename.includes('slow-learner')) tag = 'Inklusi (Slow Learner)';
      else if (filename.includes('kesulitan')) tag = 'Inklusi (Kesulitan Belajar)';

      apps.push({
        title: name,
        subject: sub || cat || 'Inklusi',
        message: desc,
        url,
        icon: icon || 'apps',
        bgColor: grad || 'from-purple-400 to-indigo-500',
        tag
      });
    }
  }
  return apps;
}

const files = fs.readdirSync('.').filter(f => f.startsWith('digitalkelas') && f.endsWith('.html'));

for (const f of files) {
  const content = fs.readFileSync(f, 'utf-8');
  let extracted = [];
  if (f.includes('ilkusi') || f.includes('inklusi')) {
    extracted = parseInklusi(content, f);
  } else {
    extracted = parseHtmlKartu(content);
  }

  for (const app of extracted) {
    if (!urlsSeen.has(app.url)) {
      urlsSeen.add(app.url);
      allApps.push(app);
    }
  }
}

let jsOut = "const allDigitalMediaList = [\n";
for (const app of allApps) {
  jsOut += "  {\n";
  jsOut += `    title: '${app.title.replace(/'/g, "\\'")}',\n`;
  jsOut += `    subject: '${app.subject.replace(/'/g, "\\'")}',\n`;
  jsOut += `    message: '${app.message.replace(/'/g, "\\'")}',\n`;
  jsOut += `    url: '${app.url}',\n`;
  jsOut += `    icon: '${app.icon}',\n`;
  jsOut += `    bgColor: '${app.bgColor}',\n`;
  jsOut += `    tag: '${app.tag}'\n`;
  jsOut += "  },\n";
}
jsOut += "];\n\n";

if (originalFunctions) {
  jsOut += originalFunctions;
} else {
    jsOut += `// Inisialisasi notifikasi media digital awal saat DOM dimuat
// Gabungkan semua daftar media digital (TIDAK PERLU KARENA SUDAH DIJADIKAN SATU)

// Fungsi pencarian media digital
function searchMediaDigital() {
  const searchInput = document.getElementById('search-media-digital');
  const searchTerm = searchInput.value.toLowerCase().trim();
  const mediaCards = document.querySelectorAll('#media-digital-grid > div');

  const searchWords = searchTerm.split(' ').filter(word => word.length > 0);

  mediaCards.forEach(card => {
    const title = card.querySelector('h3').textContent.toLowerCase();
    const description = card.querySelector('p').textContent.toLowerCase();
    const subject = card.querySelector('.absolute:not([class*="top-2 right-2"])').textContent.toLowerCase();

    const isMatch = searchWords.every(word =>
      title.includes(word) || description.includes(word) || subject.includes(word)
    );

    if (isMatch) card.style.display = 'block';
    else card.style.display = 'none';
  });
}

// Fungsi untuk merender semua kartu media digital
function renderAllDigitalMediaCards() {
  const container = document.getElementById('media-digital-grid');
  if (!container) return;
  container.innerHTML = ''; 

  allDigitalMediaList.forEach(media => {
    const card = document.createElement('div');
    card.className = \`relative rounded-xl overflow-hidden shadow-lg transform transition-all duration-300 hover:scale-[1.02] cursor-pointer bg-gradient-to-br \${media.bgColor}\`;
    card.onclick = () => { window.open(media.url, '_blank'); };

    card.innerHTML = \`
      <div class="p-4 sm:p-6 text-white min-h-[160px] flex flex-col justify-between">
        <div>
           <span class="material-symbols-outlined text-4xl mb-2">\${media.icon}</span>
           <h3 class="font-bold text-lg mb-1 leading-tight">\${media.title}</h3>
           <p class="text-sm opacity-90 line-clamp-2">\${media.message}</p>
        </div>
      </div>
      <div class="bg-black/20 px-4 py-2 flex items-center justify-between text-xs font-semibold text-white/90">
        <span class="truncate">\${media.subject}</span>
        \${media.tag ? \`<span class="bg-white/25 px-2 py-0.5 rounded-full">\${media.tag}</span>\` : ''}
      </div>
    \`;
    container.appendChild(card);
  });
}

document.addEventListener('DOMContentLoaded', () => {
  const searchInput = document.getElementById('search-media-digital');
  if (searchInput) searchInput.addEventListener('input', searchMediaDigital);
  renderAllDigitalMediaCards();
});
`;
}

// Remove old inclusion list push if present
jsOut = jsOut.replace('allDigitalMediaList.push(...inclusionMediaList, ...newMediaApps);', '');

fs.writeFileSync('media-digital.js', jsOut, 'utf-8');
console.log(`Synced ${allApps.length} applications to media-digital.js!`);
