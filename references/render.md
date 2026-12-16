# Render dan Pengesahan

Baca sebelum membina dan merender. Semua arahan di sini contoh: tukar nama fail ikut aset user, dan jangan jalankan arahan yang bergantung pada alat yang belum disemak ada.

Skrip bantuan ada dalam folder `scripts/` skill ini. Salin ke folder kerja dulu supaya senang dipanggil:

```bash
cp -r <folder-skill>/scripts ./mg && chmod +x mg/*.sh
```

Skrip `.sh` perlukan bash. Di Windows, jalankan melalui Git Bash. Kalau `python3` tak ada, guna `python` atau Python dalam `.venv` projek.

## Isi
1. Semak persekitaran
2. Pilih cara render
3. Ukur suara dan baca rujukan
4. Render berperingkat yang boleh disambung
5. Eksport dan adunan audio
6. Pengesahan
7. Muzik latar buatan sendiri
8. Perangkap biasa

## 1. Semak persekitaran

```bash
ffmpeg -version | head -1; ffprobe -version | head -1
python3 -c "import PIL, numpy; print('PIL + numpy ok')"
node -v
fc-list | head -20                # font yang ada (Windows: lihat C:/Windows/Fonts dan folder fonts/ projek)
which espeak-ng pico2wave          # TTS offline, biasanya tak ada
```

Rangkaian dalam sandbox Claude biasanya terhad. `pip` dan `npm` selalunya jalan, tapi Google Fonts dan muat turun dari laman lain kerap disekat. Untuk font tambahan cuba pakej npm `@fontsource/<nama-font>` (mengandungi fail .woff/.ttf), atau guna font yang dah ada dalam sistem.

## 2. Pilih cara render

Prinsipnya: setiap frame dilukis daripada masa sahaja, `t = nombor_frame / 30`, kemudian digabungkan dengan ffmpeg. Dengan cara ini jumlah frame pasti sama dengan tempoh × 30, dan render boleh disambung dari mana-mana frame.

| Cara | Sesuai untuk | Syarat |
|---|---|---|
| Python (Pillow + numpy) | Teks, bentuk, gambar user, mask, parallax. Paling pasti jalan | PIL, numpy |
| HTML/CSS/JS + browser headless, screenshot setiap frame | Tipografi rumit, SVG, blur dan bayang CSS | Browser headless boleh dijalankan |
| Remotion | Komposisi berasaskan React | Node + browser headless |
| ffmpeg filter / MoviePy | Komposisi ringkas | ffmpeg |

Guna yang betul-betul jalan dalam persekitaran ini. Kalau satu cara gagal, tukar ke cara lain tanpa menurunkan kualiti secara senyap. Kalau semua gagal, ikut "Jujur tentang hasil" dalam SKILL.md.

## 3. Ukur suara dan baca rujukan

Tempoh video, jumlah frame dan titik mula fade muzik:

```bash
mg/tempoh.sh "Suara Voiceover.mp3"          # cetak VO_DUR, DUR, FRAMES, FADE_ST
mg/tempoh.sh "Suara Voiceover.mp3" 30       # dengan sasaran tempoh user 30 saat
```

Skrip berhenti dengan mesej jelas kalau hasilnya lebih 60 saat atau sasaran user terlalu pendek untuk suaranya. Kalau itu berlaku, berhenti dan tanya user (Langkah 5 SKILL.md).

Jeda antara ayat (naikkan ambang `noise`, contohnya -30dB, kalau rakamannya bising):

```bash
ffmpeg -i "Suara Voiceover.mp3" -af silencedetect=noise=-35dB:d=0.25 -f null - 2>&1 | grep silence_
```

Timing setiap perkataan: kalau ada alat transkripsi atau forced alignment yang betul-betul boleh dijalankan (contohnya faster-whisper), guna itu. Kalau tak, bahagikan masa ikut jeda daripada `silencedetect`, kemudian sebarkan perkataan dalam setiap frasa ikut jumlah suku katanya. Ingat, suara mula pada saat ke-1 video, jadi semua masa daripada fail suara ditambah 1 saat.

Video rujukan:

```bash
ffprobe -v error -show_entries stream=width,height,r_frame_rate,duration -of default=nw=1 "Rujukan Motion Graphic.mp4"
mkdir -p ref && ffmpeg -i "Rujukan Motion Graphic.mp4" -vf "fps=2,scale=480:-1" ref/%03d.png
```

Lihat frame-nya (boleh disusun jadi satu helaian) untuk membaca palet, tipografi, komposisi dan rentak. Video hasil sentiasa portrait 1080×1920. Kalau rujukannya landscape, ambil gayanya sahaja dan susun semula komposisinya untuk skrin tegak: teks lebih besar, elemen disusun menegak, dan bahagian penting di tengah skrin.

## 4. Render berperingkat yang boleh disambung

Limit boleh habis di tengah render. Supaya kerja tak hilang, susun projek begini:

```
projek/
├── timeline.json   # senarai babak: mula, tamat, teks, aset, gerakan (daripada pelan babak)
├── render.py       # fungsi render(t) dan gelung frame
├── aset/           # fail user
└── frames/         # 00000.png, 00001.png, ...
```

Peraturan `render.py`:
- Satu fungsi `render(t)` melukis seluruh frame daripada masa sahaja. Tak ada state tersembunyi, dan nombor rawak guna seed tetap, supaya frame yang dirender semula hasilnya sama tepat.
- Sediakan fungsi easing (ease-out, ease-in-out, overshoot) dan guna dalam semua animasi.
- Motion blur boleh dibuat dengan mengambil purata beberapa sub-frame pada masa yang berdekatan.
- Terima argumen julat frame, dan **langkau frame yang failnya dah ada**. Simpan setiap frame sebaik siap dilukis.

```python
import sys, os
start, end = int(sys.argv[1]), int(sys.argv[2])   # end tak termasuk
os.makedirs("frames", exist_ok=True)
for i in range(start, end):
    path = f"frames/{i:05d}.png"
    if os.path.exists(path):
        continue
    render(i / 30).save(path)
print("siap sampai frame", end - 1)
```

Render sebahagian demi sebahagian, lebih kurang 150–300 frame setiap panggilan, bukan semua sekali:

```bash
python3 render.py 0 300
python3 render.py 300 600
# ... sampai FRAMES
```

Kalau user taip "sambung dari titik terakhir" selepas limit habis:

```bash
ls frames | wc -l                  # berapa frame dah ada
ls frames | sort | tail -1         # frame terakhir
```

Padam frame terakhir (mungkin rosak sebab terputus semasa disimpan), kemudian sambung gelung dari situ. Kalau fail projek hilang, beritahu user dan bina semula daripada timeline dalam chat, jangan pura-pura menyambung.

Frame terakhir (`FRAMES − 1`) mesti tetap berisi visual penutup yang jelas, bukan skrin kosong.

## 5. Eksport dan adunan audio

```bash
mg/eksport.sh frames "Suara Voiceover.mp3" "Muzik Latar.mp3" video.mp4 <DUR>
mg/eksport.sh frames "Suara Voiceover.mp3" - video.mp4 <DUR>        # tanpa muzik
mg/eksport.sh frames - "Muzik Latar.mp3" draf-senyap.mp4 <DUR>      # draf tanpa suara, muzik sahaja
mg/eksport.sh frames - - draf-senyap.mp4 <DUR>                      # draf senyap sepenuhnya (trek audio kosong)
```

Apa yang skrip buat:
- suara dianjak supaya mula pada saat ke-1 (`adelay`), diberi senyap sampai hujung, kemudian dipotong tepat pada `DUR`;
- muzik diulang kalau terlalu pendek, dipotong sepanjang video, volumenya diturunkan, di-duck bila narator bercakap, dan fade-out 2.5 saat di hujung;
- `amix` guna `normalize=0` kalau ffmpeg menyokongnya. Kalau tak, skrip menggantinya dengan `volume=2` selepas mix;
- video H.264 CRF 18, yuv420p, 30 fps, tepat `DUR × 30` frame, audio AAC 192 kbps 48 kHz, `+faststart`.

Kalau user beri video mentah (bukan jujukan gambar) sebagai bahan, tetap paksa `-r 30` dan jumlah frame yang tepat.

## 6. Pengesahan

```bash
mg/semak.sh video.mp4 <DUR>          # saiz yang disemak: 1080×1920
```

Skrip mencetak tempoh container, jumlah frame yang betul-betul terbaca, fps, codec, saiz skrin, dan menanda yang tersasar. Kemudian ia mengesan frame hitam, frame beku, senyap dan aras volume, serta mengambil satu frame setiap 2 saat ke folder `semak/` dan frame terakhir.

Cara membaca:
- Bukti tempoh ialah tempoh container dan jumlah frame video. Stream audio AAC boleh lebih panjang beberapa milisaat sebab padding encoder, dan itu biasa.
- Frame beku pendek yang disengajakan itu normal. Yang patut dicurigai ialah yang lama atau muncul di tempat yang tak dirancang.
- `max_volume` menghampiri 0 dB bermaksud berisiko clipping.
- Buka gambar dalam `semak/` dan lihat sendiri: teks boleh dibaca, ejaan betul, aset tak terpotong, tak ada elemen berlanggar.

Laporkan angka sebenar kepada user. Kalau tersasar, betulkan dan eksport semula, jangan dibundarkan dalam laporan.

## 7. Muzik latar buatan sendiri

Hanya kalau user tak ada muzik:

```bash
python3 mg/muzik_latar.py muzik.wav <DUR> --bpm 110 --suasana ceria    # pilihan suasana: ceria, tenang, serius
```

Hasilnya pad kord ringkas dengan denyut perlahan, WAV 48 kHz, dah ada fade-in dan fade-out. Masukkan ke `eksport.sh` sebagai fail muzik. Beritahu user bahawa ini muzik sintetik ringkas, dan cadangkan muzik bebas royalti kalau nak hasil yang lebih kaya.

## 8. Perangkap biasa

- **Frame rate berubah-ubah (VFR)**: paksa `-r 30`. Semak `r_frame_rate` dan `avg_frame_rate` kedua-duanya `30/1`.
- **Beza satu frame**: jumlah PNG dalam `frames/` tak sama dengan `FRAMES`. Kira dulu sebelum eksport (`eksport.sh` menyemaknya).
- **Audio dan video tak sama panjang**: dah diuruskan oleh `apad` + `atrim` + `-t` dalam skrip.
- **Font tak dijumpai**: semak `fc-list` atau ambil melalui npm. Jangan senyap-senyap guna font default yang hodoh.
- **Teks terpotong di tepi**: ukur lebar teks dengan font yang dipakai, jangan teka.
- **Fail terlalu besar**: naikkan CRF ke 20–22, jangan turunkan resolusi.
- **Frame rosak selepas limit**: padam frame terakhir sebelum menyambung (bahagian 4).
