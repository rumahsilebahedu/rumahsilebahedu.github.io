import os
import re

card_belajar_membaca_v1 = """
        <!-- Belajar Membaca v1 -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-blue-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarmembacav1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-blue-400 to-indigo-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">menu_book</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-indigo-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Literasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELAJAR MEMBACA V1</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Mempelajari literasi dasar dan suku kata secara iteratif.</p>
          </div>
        </div>"""

card_abjad_seru_v1 = """
        <!-- Belajar Abjad Seru v1 -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-yellow-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarabjadv1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-yellow-400 to-orange-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">sort_by_alpha</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-orange-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Abjad</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELAJAR ABJAD SERU V1</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Pengenalan huruf dasar dengan konsep seru dan interaktif.</p>
          </div>
        </div>"""

card_abjad_seru_v2 = """
        <!-- Belajar Abjad Seru v2 -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-orange-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarabjadv1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-orange-400 to-red-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">text_format</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-red-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Abjad</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELAJAR ABJAD SERU V2</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Lanjutan pengenalan huruf dasar dengan konsep interaktif tingkat lanjut.</p>
          </div>
        </div>"""

card_berhitung_dasar = """
        <!-- Berhitung Dasar (Apel) -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-red-300 cursor-pointer" onclick="openMediaWithLoading('https://berhitungdasar.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-red-400 to-pink-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">calculate</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-pink-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Numerasi</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BERHITUNG DASAR (APEL)</h3>
            <p class="text-sm text-gray-600 mb-3">Matematika Dasar</p>
            <p class="text-xs text-gray-500">Numerasi visual konkret dengan objek apel yang membantu proses visualisasi.</p>
          </div>
        </div>"""

card_belajar_huruf_dasar = """
        <!-- Belajar Huruf Dasar -->
        <div class="group flex flex-col overflow-hidden rounded-xl bg-white/60 shadow-lg backdrop-blur-lg transition-all hover:shadow-2xl hover:-translate-y-2 transform duration-300 ease-in-out border-2 border-white hover:border-green-300 cursor-pointer" onclick="openMediaWithLoading('https://belajarhurufv1.github.io/index.html')">
          <div class="relative aspect-video">
            <div class="h-full w-full bg-gradient-to-br from-green-400 to-emerald-500 flex items-center justify-center">
              <span class="material-symbols-outlined text-6xl text-white">record_voice_over</span>
            </div>
            <div class="absolute top-2 right-2 inline-block bg-emerald-500 rounded-full px-3 py-1 text-xs font-semibold text-white">Multisensori</div>
          </div>
          <div class="p-5 flex-grow">
            <h3 class="text-lg font-bold leading-tight text-gray-800 mb-2">BELAJAR HURUF DASAR</h3>
            <p class="text-sm text-gray-600 mb-3">Bahasa Indonesia</p>
            <p class="text-xs text-gray-500">Literasi multisensori dengan simulasi audio visual untuk pengenalan huruf.</p>
          </div>
        </div>"""

mapping = {
    "digitalkelasilkusi-autisme-asd.html": [card_berhitung_dasar, card_belajar_huruf_dasar],
    "digitalkelasilkusi-adhd.html": [card_abjad_seru_v1, card_abjad_seru_v2, card_belajar_huruf_dasar],
    "digitalkelasilkusi-kesulitan-belajar-ld.html": [card_belajar_membaca_v1, card_berhitung_dasar, card_belajar_huruf_dasar],
    "digitalkelasilkusi-slow-learner.html": [card_belajar_membaca_v1, card_abjad_seru_v1, card_abjad_seru_v2, card_berhitung_dasar]
}

pattern = re.compile(r"(           </div>\n         </div>\n       </div>\n     </div>\n   </div>\n \n   <!-- Overlay Loading Robot -->|\s*</div>\n\s*</div>\n\s*</div>\n\s*<!-- Overlay Loading Robot -->)")

for filename, cards in mapping.items():
    if not os.path.exists(filename):
        continue
    with open(filename, 'r', encoding='utf-8') as f:
        content = f.read()

    # Gabungkan kartu jadi satu string dengan baris baru di antaranya
    insertion = "\n" + "\n".join(cards) + "\n"
    
    # We replace the closing tags + Overlay Robot with Cards + Closing tags + Overlay Robot
    # Let's target simply "      </div>\n    </div>\n  </div>\n\n  <!-- Overlay Loading Robot -->" 
    # Or more robustly, find the <!-- Overlay Loading Robot --> and insert before the 3 closing divs
    search_str = "      </div>\n    </div>\n  </div>\n\n  <!-- Overlay Loading Robot -->"
    if search_str in content:
        content = content.replace(search_str, insertion + search_str)
        with open(filename, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f"Updated {filename} successfully.")
    else:
        # Fallback search exactly
        alt_str = "      </div>\n    </div>\n  </div>\n  <!-- Overlay Loading Robot -->"
        if alt_str in content:
            content = content.replace(alt_str, insertion + alt_str)
            with open(filename, 'w', encoding='utf-8') as f:
                f.write(content)
            print(f"Updated {filename} successfully with alt string.")
        else:
            print(f"FAILED TO MATCH inside {filename}. Please inspect manually.")
