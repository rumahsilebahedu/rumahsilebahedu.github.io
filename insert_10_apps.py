import os
import re
import shutil

# --- Create PAI files natively from templates ---
for fase, template_file, dest_file, title_tag in [
    ("Fase A (Kelas 1 Dan Kelas 2)", "digitalkelas4pkn.html", "digitalkelas4pai.html", "Media Digital PAI - Fase A (Kelas 1 Dan Kelas 2)"),
    ("Fase B (Kelas 3 Dan Kelas 4)", "digitalkelas5pkn.html", "digitalkelas5pai.html", "Media Digital PAI - Fase B (Kelas 3 Dan Kelas 4)"),
]:
    with open(template_file, "r", encoding="utf-8") as f:
        content = f.read()
    
    # Simple replacement for titles
    content = re.sub(r'Media Digital PPKn - [^<]+', title_tag, content)
    
    # We clear out existing cards inside grid-cols-1 md:grid-cols-2 lg:grid-cols-3
    # Find the start of the grid Div
    grid_start = content.find('<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3')
    if grid_start != -1:
        # Find exactly where to put our new Tugas Malaikat card
        # Fast way: everything between <div class="grid grid-cols-1... mb-8"> and  </div>\n    </div>\n  </div>\n  <!-- Overlay Loading Robot -->
        # We will just replace it with an empty grid div and later our app injector will add to it.
        start_of_cards = content.find('>', grid_start) + 1
        # end of cards wrapper is before the outer div
        end_of_cards_regex = re.search(r'(           </div>\n         </div>\n       </div>\n     </div>\n   </div>\n \n   <!-- Overlay Loading Robot -->|\s*</div>\n\s*</div>\n\s*</div>\n\s*<!-- Overlay Loading Robot -->)', content)
        if end_of_cards_regex:
            end_match = end_of_cards_regex.start()
            # There's usually a </div> directly closing the grid right before the main container closing
            
            # simpler regex to clear contents of the grid:
            content = re.sub(r'(<div class="grid grid-cols-[^>]+>)(.*?)(\s*</div>\s*</div>\s*</div>\s*<!-- Overlay Loading Robot -->)', r'\1\n\3', content, flags=re.DOTALL)

    with open(dest_file, "w", encoding="utf-8") as f:
        f.write(content)
        
# --- App Cards Definition ---

cards_html = {
    "membacamenulis": """
        <!-- Membaca Menulis & Permainan -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-blue-300 cursor-pointer" onclick="openMediaWithLoading('https://membacamenulis.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-indigo-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">videogame_asset</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-indigo-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Gamifikasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">MEMBACA MENULIS & PERMAINAN</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Mempelajari cara membaca dan menulis dasar dengan sentuhan gamifikasi interaktif.</p>
          </div>
        </div>""",
    
    "tugasmalaikat": """
        <!-- Tugas Malaikat -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-emerald-300 cursor-pointer" onclick="openMediaWithLoading('https://tugasmalaikat.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-emerald-400 to-green-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">auto_awesome</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-green-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Hafalan</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">TUGAS MALAIKAT</h3>
            <p class="text-sm text-gray-600 mb-3">PAI (Agama Islam)</p>
            <p class="text-xs text-gray-500">Mendukung memori hafalan tugas-tugas malaikat secara terstruktur dan kategoris.</p>
          </div>
        </div>""",
        
    "vokalsukukata": """
        <!-- Vokal Suku Kata -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-pink-300 cursor-pointer" onclick="openMediaWithLoading('https://vokalsukukata.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-pink-400 to-rose-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">record_voice_over</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-rose-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Literasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">VOKAL SUKU KATA</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Pelatihan dasar pengenalan literasi dasar dan pemenggalan suku kata bahasa.</p>
          </div>
        </div>""",
        
    "belajarvokalv1": """
        <!-- Belajar Vokal v1 -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-purple-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarvokalv1.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-purple-400 to-fuchsia-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">keyboard_voice</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-fuchsia-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Vokal</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELAJAR VOKAL V1</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Aplikasi interaktif pengenalan huruf vokal pada tahap baca mula.</p>
          </div>
        </div>""",
        
    "belajarabjadv3": """
        <!-- Belajar Abjad Seru v3 -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-yellow-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarabjadv3.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-amber-400 to-orange-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">text_format</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-orange-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Abjad</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELAJAR ABJAD SERU V3</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Kelanjutan pengenalan huruf secara dinamis untuk mencegah kebosanan membaca.</p>
          </div>
        </div>""",
        
    "hurufdankata": """
        <!-- Huruf dan Kata -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-cyan-300 cursor-pointer" onclick="openMediaWithLoading('https://hurufdankata.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-cyan-400 to-blue-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">format_shapes</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-blue-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Membaca</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">HURUF DAN KATA</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Membantu proses membaca permulaan dari penggabungan huruf ke kata.</p>
          </div>
        </div>""",
        
    "namakerangka": """
        <!-- Nama Kerangka Manusia -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-red-300 cursor-pointer" onclick="openMediaWithLoading('https://namakerangkav1.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-rose-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">accessibility_new</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-rose-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Biologi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">NAMA KERANGKA MANUSIA</h3>
            <p class="text-sm text-gray-600 mb-3">IPAS (Ilmu Pengetahuan)</p>
            <p class="text-xs text-gray-500">Visualisasi struktur dan anatomi kerangka manusia secara detail.</p>
          </div>
        </div>""",
        
    "berhitungdasarv2": """
        <!-- Berhitung Dasar v2 -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-teal-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarberhitungdasarv2.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-teal-400 to-emerald-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">functions</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-emerald-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Matematika</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BERHITUNG DASAR V2</h3>
            <p class="text-sm text-gray-600 mb-3">Matematika</p>
            <p class="text-xs text-gray-500">Mempelajari konsep penjumlahan dan pengurangan dasar untuk visualisasi hitung.</p>
          </div>
        </div>""",
        
    "pecahansederhana": """
        <!-- Pecahan Sederhana -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-orange-300 cursor-pointer" onclick="openMediaWithLoading('https://bilanganpecahansederhana.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-orange-400 to-amber-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">pie_chart</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-amber-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Matematika</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">PECAHAN SEDERHANA</h3>
            <p class="text-sm text-gray-600 mb-3">Matematika</p>
            <p class="text-xs text-gray-500">Visualisasi konsep pecahan matematika dasar bagi peserta didik.</p>
          </div>
        </div>""",
        
    "mengenalprovinsi": """
        <!-- Mengenal 38 Provinsi -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-indigo-300 cursor-pointer" onclick="openMediaWithLoading('https://mengenalprovinsi.github.io')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-indigo-400 to-blue-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">public</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-blue-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Geografi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">MENGENAL 38 PROVINSI</h3>
            <p class="text-sm text-gray-600 mb-3">IPAS (Geografi)</p>
            <p class="text-xs text-gray-500">Belajar peta dan geografi dari 38 Provinsi via audio visual yang mendukung atensi.</p>
          </div>
        </div>"""
}

# --- Mapping Targets ---
mapping_files = {
    # Inklusi (4 files)
    "digitalkelasilkusi-autisme-asd.html": [
        "tugasmalaikat", "namakerangka", "mengenalprovinsi"
    ],
    "digitalkelasilkusi-adhd.html": [
        "membacamenulis", "belajarabjadv3", "mengenalprovinsi"
    ],
    "digitalkelasilkusi-kesulitan-belajar-ld.html": [
        "membacamenulis", "vokalsukukata", "belajarvokalv1", "belajarabjadv3", "hurufdankata", "berhitungdasarv2", "pecahansederhana"
    ],
    "digitalkelasilkusi-slow-learner.html": [
        "membacamenulis", "tugasmalaikat", "vokalsukukata", "belajarvokalv1", "hurufdankata", "namakerangka", "berhitungdasarv2", "pecahansederhana", "mengenalprovinsi"
    ],
    
    # Reguler Fase A (Kelas 4 directory representation)
    "digitalkelas4bahasaindonesia.html": [
        "membacamenulis", "vokalsukukata", "belajarvokalv1", "belajarabjadv3", "hurufdankata"
    ],
    "digitalkelas4matematika.html": [
        "berhitungdasarv2"
    ],
    "digitalkelas4pai.html": [
        "tugasmalaikat"
    ],
    
    # Reguler Fase B (Kelas 5 directory representation)
    "digitalkelas5matematika.html": [
        "berhitungdasarv2", "pecahansederhana"
    ],
    "digitalkelas5ipas.html": [
        "namakerangka", "mengenalprovinsi"
    ],
    "digitalkelas5pai.html": [
        "tugasmalaikat"
    ],
    
    # Reguler Fase C (Kelas 6)
    "digitalkelas6matematika.html": [
        "pecahansederhana"
    ],
    "digitalkelas6ipas.html": [
        "namakerangka", "mengenalprovinsi"
    ]
}

# Inject the defined HTML blocks into each file gracefully
for t_file, card_keys in mapping_files.items():
    if not os.path.exists(t_file):
        print(f"[WARN] Skip {t_file} not found.")
        continue
    
    with open(t_file, "r", encoding="utf-8") as f:
        content = f.read()

    html_insertions = []
    for k in card_keys:
        html_insertions.append(cards_html[k])
    
    block_insert = "\n".join(html_insertions) + "\n"
    
    # Safely find exactly where the Grid closes or before Overlay Robot
    # The grid ends exactly before main body divs close.
    # We will use Regex to replace the closing section.
    
    replaced = False
    
    pattern1 = re.compile(r'(      </div>\s*</div>\s*</div>\s*<!-- Overlay Loading Robot -->)', re.DOTALL)
    if pattern1.search(content):
        content = pattern1.sub(block_insert + r'\1', content)
        replaced = True
    else:
        pattern2 = re.compile(r'(      </div>\s*</div>\s*</div>\s*<script>)', re.DOTALL)
        if pattern2.search(content):
            content = pattern2.sub(block_insert + r'\1', content)
            replaced = True

    if replaced:
        with open(t_file, "w", encoding="utf-8") as f:
            f.write(content)
        print(f"[OK] Injected successfully into {t_file}")
    else:
        print(f"[ERR] Could not locate insertion point in {t_file}!")

# Now add PAI grid cards to pilih-mapel-kelas4.html and pilih-mapel-kelas5.html
for map_file, target_pai_html in [
    ("pilih-mapel-kelas4.html", "digitalkelas4pai.html"),
    ("pilih-mapel-kelas5.html", "digitalkelas5pai.html")
]:
    with open(map_file, "r", encoding="utf-8") as f:
        content = f.read()
    
    pai_card = f"""              <div
                class="card cursor-pointer group flex flex-col rounded-xl overflow-hidden shadow-[0_8px_30px_rgb(0,0,0,0.12)] bg-white border-2 border-transparent hover:border-[#e7edf3] transition-all"
                onclick="redirectWithLoading('{target_pai_html}')"
              >
                <div class="h-48 w-full overflow-hidden relative">
                    <img src="assets/robot_pkn_faseA.png" class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-110" alt="Pendidikan Agama Islam (PAI)" />
                    <div class="absolute inset-0 bg-black/10 transition-opacity duration-300 group-hover:bg-transparent"></div>
                </div>
                <div class="p-4 flex-1 flex items-center justify-center bg-white">
                    <p class="text-[#0e141b] text-base md:text-lg font-bold leading-tight text-center group-hover:text-blue-600 transition-colors">Pendidikan Agama Islam</p>
                </div>
              </div>\n"""
              
    # find where to insert: Right before `<div id="notifications-modal"` or `    </div>\n  </div>\n  <div id="notifications"`
    insert_pt = content.find('    </div>\n  </div>\n  <div id="notifications-modal"')
    if insert_pt != -1:
        if "Pendidikan Agama Islam" not in content:
            content = content[:insert_pt] + pai_card + content[insert_pt:]
            with open(map_file, "w", encoding="utf-8") as f:
                f.write(content)
            print(f"[OK] Added PAI mapel card to {map_file}")
    else:
        # try another split
        splitted = content.rsplit('    </div>\n  </div>\n', 1)
        if len(splitted) == 2 and "Pendidikan Agama Islam" not in content:
            content = splitted[0] + pai_card + '    </div>\n  </div>\n' + splitted[1]
            with open(map_file, "w", encoding="utf-8") as f:
                f.write(content)
            print(f"[OK] Added PAI mapel card to {map_file} via split.")

