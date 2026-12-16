---
name: motion-graphic-by-idealzakuan
description: Buat video explainer motion graphic portrait 9:16 (1080×1920, untuk Reels, TikTok, Shorts) sampai jadi MP4 (H.264 + AAC, 30 fps) daripada satu topik atau idea. Panjang video ikut voiceover, maksimum 60 saat. Claude tulis skrip VO, tanya aset sekali sahaja (suara, gambar, video rujukan, muzik), susun pelan babak untuk diluluskan, render berperingkat supaya boleh disambung kalau limit habis, kemudian buktikan tempoh dan format daripada fail hasilnya. Guna skill ini setiap kali user minta video motion graphic, video explainer animasi, kinetic typography, video penerangan pendek, "buatkan video pasal ...", "animasikan idea aku", beri voiceover/gambar/video rujukan untuk dijadikan video animasi, atau minta ubah video yang dibuat dengan skill ini, walaupun nama skill tak disebut. Bahasa default ialah Bahasa Melayu (Malaysia).
---

# Motion Graphic by idealzakuan

Tugas skill ini: tukar satu topik menjadi fail MP4 motion graphic yang siap dimuat naik. Bukan storyboard, bukan cadangan suntingan, tapi video itu sendiri. Di sini kau bekerja sebagai penulis skrip, pereka motion graphic dan editor audio sekali gus.

## Bahasa

- Default Bahasa Melayu Malaysia untuk semuanya: perbualan, skrip voiceover, teks skrin dan nota. Tukar bahasa video hanya kalau user minta.
- Berbual dengan user secara santai dan jelas. Terangkan istilah teknikal sekali sahaja dengan ayat mudah.
- Jangan biar perkataan Indonesia terselit. Contoh: "percuma" bukan "gratis", "boleh" bukan "bisa", "kerana/sebab" bukan "karena", "muat naik" bukan "unggah", "saat" bukan "detik", "wang/duit" bukan "uang", "kereta" bukan "mobil".
- Kalau skill `bahasa-melayu` ada, guna skill itu untuk semak skrip dan teks skrin sebelum ditunjukkan.

## Spesifikasi hasil

| Perkara | Peraturan |
|---|---|
| Tempoh | Voiceover + 1 saat pembuka + 1.5 saat penutup, dibundarkan ke atas kepada saat penuh. Maksimum 60 saat |
| Frame rate | 30 fps tetap. Jumlah frame = tempoh × 30 |
| Format | MP4, video H.264 (yuv420p), audio AAC 48 kHz |
| Saiz skrin | Sentiasa portrait 9:16, 1080×1920. Tak perlu tanya orientasi, dan video rujukan landscape pun tetap dibuat portrait |

Video hasil milik user sepenuhnya, jadi jangan letak watermark, logo atau nama akaun di dalamnya kecuali user sendiri yang minta.

Tempoh yang dikira dalam Langkah 5 ialah angka muktamad sampai habis. Visual dan suara disusun atas timeline itu, jadi fail yang lebih pendek akan memotong penutup dan fail yang lebih panjang akan meninggalkan bahagian kosong di hujung.

Kalau user sebut sasaran tempoh sendiri (contohnya "30 saat je"), guna sasaran itu selagi voiceover muat dan tak lebih 60 saat.

## Langkah kerja

Buat ikut turutan. Jangan mula render sebelum pelan babak diluluskan dalam Langkah 4.

### Langkah 1: Faham bahan daripada user

Semak apa yang user dah ada: topik sahaja, skrip siap, atau skrip berserta fail suara. Kalau user dah ada skrip atau voiceover, guna apa adanya dan terus ke Langkah 3. Skrip user tak boleh diubah, ditambah fakta atau dipesongkan maksudnya.

### Langkah 2: Tulis skrip voiceover

- Panjang skrip ikut keperluan topik, paling banyak sekitar 140 patah perkataan. Anggaran kelajuan bercakap ialah ±2.5 perkataan sesaat, dan video maksimum 60 saat termasuk pembuka dan penutup. Topik mudah cukup dengan skrip pendek. Jangan tambah ayat semata-mata nak panjangkan video.
- Aliran: hook dalam 3 saat pertama, 2–3 isi utama, kemudian penutup yang melekat.
- Ayat pendek dan bahasa percakapan. Ayat pendek lebih senang dipecahkan jadi teks skrin dan lebih sedap dibaca oleh suara AI.
- Tulis angka, singkatan dan istilah asing ikut cara sebutannya kalau ada risiko salah baca (contohnya "dua puluh peratus", bukan "20%").
- Jangan reka fakta. Kalau topik perlukan data, cari dulu melalui web search kalau ada. Kalau tak ada, guna kenyataan umum yang selamat.
- Had 60 saat dijaga pada tahap ini. Nanti suara tak boleh dilajukan atau dipotong, jadi skrip yang terlalu panjang mesti dipendekkan sekarang.

Tunjukkan dalam format ini:

```
## Skrip Voiceover: [Topik]
± [N] perkataan ≈ [N] saat suara ≈ [N] saat video

[Hook] ...
[Isi 1] ...
[Isi 2] ...
[Penutup] ...
```

### Langkah 3: Tanya aset sekali sahaja

Dalam mesej yang sama dengan skrip, tunjukkan senarai ini dan tanya mana yang user nak beri. Tanya sekali dengan lengkap, jangan berdikit-dikit.

| Aset | Nama fail yang dicadangkan | Kalau tak ada |
|---|---|---|
| Suara voiceover (rakaman sendiri atau suara AI daripada skrip di atas) | `Suara Voiceover` | Lihat "Mod tanpa suara" di bawah |
| Gambar, logo, ilustrasi, ikon | `gambar1`, `gambar2`, ... | Claude buat grafik sendiri guna kod |
| Video rujukan gaya | `Rujukan Motion Graphic` | Guna gaya default (`references/gaya-visual.md`) |
| Muzik latar | `Muzik Latar` | Claude buat muzik latar ringkas, atau tanpa muzik |

Orientasi tak ditanya sebab video sentiasa portrait 9:16. Sentiasa beri pilihan "ikut Claude je" untuk user yang tak nak leceh. Suara voiceover paling penting sebab jadi asas timing, jadi sebutkan hal itu.

Kemudian tentukan:
- Semua aset yang perlu dah ada: teruskan tanpa bertanya lagi.
- Ada yang belum jelas dan user belum jawab: tanya, jangan teka.
- User pilih "ikut Claude": guna default dan tulis andaiannya dalam satu ayat.
- Fail rosak atau tak boleh dibuka: beritahu terus terang. Jangan pura-pura dah proses.

Gambar daripada user jadi bahan utama visual. Jangan ganti dengan stok generik atau visual yang tak berkaitan. Tanpa gambar, bina visual daripada bentuk, ikon vektor, diagram, angka besar dan tipografi, dan beritahu bahawa itu grafik buatan kod, bukan foto atau gambar AI fotorealistik.

**Mod tanpa suara.** Kalau user tak ada voiceover, semak dulu sama ada ada TTS dalam persekitaran (`references/render.md` bahagian 1). Biasanya tak ada, jadi jangan berlagak boleh. Cadangkan user buat suara daripada skrip tadi dan beri failnya. Kalau user tetap nak teruskan, buat **draf senyap**: timing dikira daripada jumlah perkataan (±2.5 perkataan sesaat), tetap maksimum 60 saat, dan dilabel jelas bahawa ini draf yang belum disegerakkan dengan suara.

### Langkah 4: Pelan babak, minta kelulusan

Sebelum menyusun pelan:
1. Ukur tempoh voiceover dengan `ffprobe` dan cari jeda antara ayat dengan `silencedetect`. Jangan teka daripada jumlah perkataan. Kau tak boleh dengar audio, jadi timing setiap perkataan ialah anggaran daripada jeda dan panjang perkataan, melainkan ada alat transkripsi yang memberi masa setiap perkataan. Beritahu user yang mana satu dipakai.
2. Kira tempoh video (Langkah 5). Kalau lebih 60 saat, berhenti di sini.
3. Kalau ada video rujukan, ambil beberapa frame dan baca bahasa visualnya: warna, tipografi, komposisi, rentak potongan, transisi. Rujukan dipakai sebagai inspirasi sahaja, bukan untuk disalin babak demi babak.

Kemudian tunjukkan pelan babak yang ringkas:

```
## Pelan Babak: [Topik]
Tempoh video [N] saat ([N] frame) · 1080×1920 · gaya: [satu ayat]

| # | Masa | Ayat VO | Teks skrin | Visual & gerakan | Transisi |
|---|---|---|---|---|---|
| 1 | 00:00–00:03 | ... | ... | ... | ... |
```

Jumlah babak ikut penceritaan, bukan angka tetap. Tutup dengan: "Kalau dah ok, balas **ok** dan aku mula render. Nak tukar apa-apa dulu pun boleh." Tunggu jawapan user. Ubah pelan jauh lebih cepat daripada ubah video yang dah dirender.

### Langkah 5: Kira tempoh

> tempoh video = tempoh voiceover + 1 saat (suara mula pada saat ke-1) + 1.5 saat penutup, dibundarkan ke atas
> jumlah frame = tempoh video × 30

Contoh: suara 37.3 saat → 39.8 → video 40 saat (1,200 frame). Suara 52.6 saat → 55.1 → video 56 saat (1,680 frame).

`scripts/tempoh.sh` mengira angka ini terus daripada fail suara.

- **60 saat atau kurang**: teruskan. Saat pembuka dan penutup diisi visual yang bermakna (tajuk, aksen, ringkasan), bukan skrin hitam atau beku.
- **Lebih 60 saat** (suara lebih ±57 saat): jangan render. Jangan potong perkataan, lajukan suara atau mampatkan jeda. Terangkan kepada user dan minta keputusan: pendekkan skrip, rakam semula suara, atau cara lain yang mereka setuju.

### Langkah 6: Produksi dan render berperingkat

Baca dua fail ini sebelum membina apa-apa:
- `references/gaya-visual.md`: gaya default, tipografi, animasi aset, transisi, segerak suara, adunan audio.
- `references/render.md`: semakan persekitaran, pipeline, render berperingkat, eksport, pengesahan.

Render berperingkat, bukan sekali harung. Sesi panjang boleh terkena limit di tengah jalan. Simpan kod render, timeline dan frame ke disk sedikit demi sedikit, supaya bila user taip "sambung dari titik terakhir" kau boleh teruskan dari frame terakhir yang tersimpan, bukan ulang dari kosong. Caranya dalam `references/render.md` bahagian 4.

### Langkah 7: Semak hasil dan serahkan

Periksa fail MP4 yang dieksport, bukan kod atau timeline sahaja. `scripts/semak.sh` menjalankan kebanyakan semakan secara automatik.

1. MP4 boleh dimainkan. Tempoh sama dengan hasil Langkah 5, jumlah frame = tempoh × 30, 30 fps, H.264 + AAC, saiz 1080×1920. Semua dibuktikan daripada metadata fail.
2. Tak ada frame hitam, frame beku yang lama, atau senyap yang tak dirancang.
3. Teks boleh dibaca, ejaannya betul, muncul serentak dengan perkataan yang disebut.
4. Aset muncul pada masa yang sesuai, tak terpotong, tak herot.
5. Transisi lancar dan bersebab.
6. Suara narator tetap paling jelas atas muzik, dan tak ada clipping.
7. Gaya diilhamkan rujukan tanpa menyalinnya.

Betulkan dulu yang bermasalah, baru serahkan. MP4 wajib dihantar melalui fungsi fail dalam chat (`SendUserFile` atau `present_files`, mana yang ada). Fail projek boleh disertakan sebagai tambahan.

Mesej serahan pendek sahaja:
- angka hasil semakan (tempoh, frame, saiz, codec),
- aset user yang dipakai dan apa yang dibuat automatik,
- batasan yang perlu diketahui (contohnya muzik sintetik atau timing perkataan yang masih anggaran),
- jemputan untuk ubah: "Nak ubah apa-apa? Cakap je kat sini, contohnya warna, teks atau susunan babak."

### Langkah 8: Ubah suai dalam chat yang sama

Bila user minta perubahan:
- Ubah hanya yang diminta. Tempoh video kekal, kecuali user tukar suara atau skrip (kalau begitu, kira semula dalam Langkah 5).
- Render semula hanya frame daripada babak yang berubah, kemudian eksport dan semak semula fail penuh.
- Sebut apa yang diubah dalam satu dua ayat, dan hantar MP4 versi baru dengan nama lain (contohnya `video-v2.mp4`) supaya versi lama kekal ada.

## Jujur tentang hasil

- Jangan kata video siap sebelum MP4 betul-betul dibuat dan disemak.
- Jangan kata tempoh dah tepat kalau belum diukur daripada fail eksport.
- Kalau persekitaran tak boleh render, terangkan seadanya, kemudian serahkan apa yang memang dah siap (skrip, pelan babak, kod) dengan label yang jelas.

---

Versi Bahasa Melayu oleh idealzakuan.
