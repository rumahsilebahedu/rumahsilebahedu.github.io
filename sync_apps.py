import os
import re
import json

def parse_html_kartu(content):
    apps = []
    # match <div class="kartu-item"... data-name="X" data-desc="Y" onclick="openMediaWithLoading('Z')">
    # get <h3> as title if possible
    # We will just extract title from data-name, or if you can find h3 inside, grab it.
    
    kartu_pattern = re.compile(
        r'<div[^>]*class="[^"]*kartu-item[^"]*"[^>]*data-name="([^"]+)"[^>]*data-desc="([^"]+)"[^>]*onclick="[^>]*?openMediaWithLoading\(\'(https?://[^\']+)\'\)[^>]*>(.*?)</div>\s*<!--',
        re.DOTALL
    )
    # The regex above is tricky because nested divs.
    # Alternative: simple regex matching data-name, data-desc, onclick
    item_blocks = re.split(r'<div[^>]*class="[^"]*kartu-item', content)
    for block in item_blocks[1:]:
        name_m = re.search(r'data-name="([^"]+)"', block)
        desc_m = re.search(r'data-desc="([^"]+)"', block)
        url_m = re.search(r'openMedia(?:DigitalAndLogActivity|WithLoading)\(\'([^\']+)\'', block)
        icon_m = re.search(r'<span class="material-symbols-outlined[^"]*">([^<]+)</span>', block)
        grad_m = re.search(r'bg-gradient-to-br (from-[a-z]+-\d+ to-[a-z]+-\d+)', block)
        title_m = re.search(r'<h3[^>]*>([^<]+)</h3>', block)
        p_m = re.search(r'<p class="text-xs[^"]*">([^<]+)</p>', block)

        if name_m and url_m:
            url = url_m.group(1)
            if url == "#": continue

            title = title_m.group(1).strip() if title_m else name_m.group(1).strip()
            desc = p_m.group(1).strip() if p_m else (desc_m.group(1).strip() if desc_m else "Media Pembelajaran Interaktif")
            icon = icon_m.group(1).strip() if icon_m else "apps"
            grad = grad_m.group(1).strip() if grad_m else "from-blue-400 to-indigo-500"
            tag = "Fase Reguler"
            
            # mapel detection
            desc_lower = desc.lower()
            subject = "Media Digital"
            if "pkn" in desc_lower or "pancasila" in desc_lower: subject = "PPKn"
            elif "bahasa" in desc_lower or "literasi" in desc_lower: subject = "Bahasa Indonesia"
            elif "ipas" in desc_lower or "sains" in desc_lower or "alam" in desc_lower: subject = "IPAS"
            elif "matematika" in desc_lower or "berhitung" in desc_lower: subject = "Matematika"
            elif "informatika" in desc_lower: subject = "Informatika"

            apps.append({
                "title": title,
                "subject": subject,
                "message": desc,
                "url": url,
                "icon": icon,
                "bgColor": grad,
                "tag": tag
            })
    return apps

def parse_js_subjects(content, file_name):
    apps = []
    # match { name: "...", cat: "...", sub: "...", desc: "...", url: "...", icon: "...", grad: "..." }
    # inside apps: [...] array
    subject_pattern = re.compile(r'apps\s*:\s*\[([\s\S]*?)\]\s*}', re.MULTILINE)
    for match in subject_pattern.finditer(content):
        apps_block = match.group(1)
        # find objects
        obj_matches = re.finditer(r'{([^}]+)}', apps_block)
        for obj in obj_matches:
            obj_str = obj.group(1)
            
            def get_val(key):
                m = re.search(rf'{key}:\s*"([^"]+)"', obj_str)
                if not m:
                    m = re.search(rf"{key}:\s*'([^']+)'", obj_str)
                return m.group(1) if m else ""

            name = get_val("name")
            desc = get_val("desc")
            url = get_val("url")
            icon = get_val("icon")
            grad = get_val("grad")
            cat = get_val("cat")
            sub = get_val("sub")

            if not name or not url or url == "#": continue

            tag = "Inklusi"
            if "asd" in file_name.lower() or "autisme" in file_name.lower(): tag = "Inklusi (ASD)"
            elif "adhd" in file_name.lower(): tag = "Inklusi (ADHD)"
            elif "slow-learner" in file_name.lower(): tag = "Inklusi (Slow Learner)"
            elif "kesulitan" in file_name.lower(): tag = "Inklusi (Kesulitan Belajar)"

            apps.append({
                "title": name,
                "subject": sub or cat,
                "message": desc,
                "url": url,
                "icon": icon or "apps",
                "bgColor": grad or "from-purple-400 to-indigo-500",
                "tag": tag
            })
    return apps

all_apps = []
urls_seen = set()

# Parse files
files = [f for f in os.listdir(".") if f.startswith("digitalkelas") and f.endswith(".html")]
for f in files:
    with open(f, "r", encoding="utf-8") as file:
        content = file.read()
        
    if "ilkusi" in f or "inklusi" in f:
        apps = parse_js_subjects(content, f)
    else:
        apps = parse_html_kartu(content)
        
    for app in apps:
        if app["url"] not in urls_seen:
            urls_seen.add(app["url"])
            if app["url"].startswith("http"):
                all_apps.append(app)

# Write to media-digital.js
js_out = "const allDigitalMediaList = [\n"
for app in all_apps:
    js_out += "  {\n"
    js_out += f"    title: '{app['title'].replace(chr(39), chr(92)+chr(39))}',\n"
    js_out += f"    subject: '{app['subject'].replace(chr(39), chr(92)+chr(39))}',\n"
    js_out += f"    message: '{app['message'].replace(chr(39), chr(92)+chr(39))}',\n"
    js_out += f"    url: '{app['url']}',\n"
    js_out += f"    icon: '{app['icon']}',\n"
    js_out += f"    bgColor: '{app['bgColor']}',\n"
    js_out += f"    tag: '{app['tag']}'\n"
    js_out += "  },\n"
js_out += "];\n\n"
js_out += "// Data di atas ditarik otomatis dari seluruh file HTML kelas & inklusi.\n"

with open("media-digital.js", "w", encoding="utf-8") as f:
    f.write(js_out)

print(f"Successfully synced {len(all_apps)} applications to media-digital.js")
