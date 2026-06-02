import shutil
import os

src1 = r'C:\Users\hp\.gemini\antigravity\brain\f34f3e77-3e13-41be-857f-cfba4b2457f3\robot_agama_kristen_fasea_1780391266830.png'
dst1 = r'd:\KUMPULAN APLIKASI BARU V. 1\APLIKASI RUMAH SILEBAH EDU\assets\robot_agama_kristen_faseA.png'

src2 = r'C:\Users\hp\.gemini\antigravity\brain\f34f3e77-3e13-41be-857f-cfba4b2457f3\robot_agama_katolik_fasea_1780391279594.png'
dst2 = r'd:\KUMPULAN APLIKASI BARU V. 1\APLIKASI RUMAH SILEBAH EDU\assets\robot_agama_katolik_faseA.png'

shutil.copy2(src1, dst1)
print(f"Berhasil: {os.path.basename(dst1)}")

shutil.copy2(src2, dst2)
print(f"Berhasil: {os.path.basename(dst2)}")

print("Selesai!")
