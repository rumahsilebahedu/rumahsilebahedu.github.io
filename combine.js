const fs = require('fs');
const path = require('path');

function appendCards(subject) {
    const file5 = `digitalkelas5${subject}.html`;
    const file6 = `digitalkelas6${subject}.html`;

    const html5 = fs.readFileSync(file5, 'utf8');
    let html6 = fs.readFileSync(file6, 'utf8');

    // Extract cards from file5
    const match5 = html5.match(/<div class="grid[^>]*>([\s\S]*?)<\/div>\s*<\/div>\s*<\/div>\s*<!-- Overlay Loading/);
    if (!match5) {
        console.log(`Failed to extract grid content from ${file5}`);
        return;
    }
    const cards5 = match5[1].trim();

    // Append to file6
    const divider = `\n        <div class="col-span-1 md:col-span-2 lg:col-span-3 mt-4 border-t-2 border-white/50 pt-4">\n          <h2 class="text-2xl font-bold text-white drop-shadow-md">Aplikasi Tambahan (Dari Fase B - Kelas 5)</h2>\n        </div>\n\n        `;
    
    // Find the end of the grid in file6
    const replaceRegex = /(<\/div>\s*)<\/div>\s*<\/div>\s*<!-- Overlay Loading/g;
    
    // To do this safely, we will just find the index of the closing wrapper.
    const match6 = html6.match(/<div class="grid[^>]*>([\s\S]*?)<\/div>\s*<\/div>\s*<\/div>\s*<!-- Overlay Loading/);
    if (!match6) {
        console.log(`Failed to extract grid content from ${file6}`);
        return;
    }
    
    const blockToReplace = `</div>\n    </div>\n  </div>\n  <!-- Overlay Loading`;
    const newBlock = `</div>\n        ${divider}${cards5}\n      </div>\n    </div>\n  </div>\n  <!-- Overlay Loading`;

    html6 = html6.replace(/<\/div>\s*<\/div>\s*<\/div>\s*<!-- Overlay Loading Robot -->/, `  ${divider}${cards5}\n      </div>\n    </div>\n  </div>\n  <!-- Overlay Loading Robot -->`);
    
    fs.writeFileSync(file6, html6);
    console.log(`Successfully appended cards to ${file6}`);
}

appendCards('ipas');
appendCards('pkn');
