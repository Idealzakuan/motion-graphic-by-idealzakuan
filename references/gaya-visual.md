# Gaya Visual

Baca sebelum membina babak. Ini arah default, bukan acuan tetap. Sesuaikan dengan aset user dan topiknya.

## Isi
1. Guna video rujukan
2. Gaya default
3. Teks yang bergerak (kinetic typography)
4. Menghidupkan aset
5. Transisi
6. Segerak dengan suara
7. Muzik dan adunan audio

## 1. Guna video rujukan

Yang diambil daripada rujukan ialah *sebab* video itu sedap ditonton: palet warna, hierarki huruf, cara teks dan gambar bertindih, rentak potongan, jenis transisi, bayang dan kedalaman, serta cara gerakan mengikut suara.

Yang tak diambil: babak yang sama, komposisi yang sama, kedudukan teks yang sama, atau turutan animasi frame demi frame. Sasarannya video asli yang terasa sekemas atau lebih kemas daripada rujukannya.

## 2. Gaya default (tanpa rujukan)

Editorial moden yang bersih, minimalis dan berani, disusun untuk skrin tegak 1080×1920:

- Jaga bahagian penting dalam kawasan selamat: lebih kurang 120 px dari atas, 300 px dari bawah, dan 60 px dari sisi kiri dan kanan. Bahagian bawah dan kanan skrin biasanya ditutup kapsyen serta butang aplikasi.
- Latar putih, kelabu muda, atau satu warna kosong yang kontras dengan aset.
- Huruf hitam tebal dengan tingkat saiz yang tegas.
- Satu warna aksen terang (contohnya kuning) yang sepadan dengan aset. Aksen boleh bertukar antara babak asalkan masih satu keluarga warna.
- Teks besar, komposisi tak simetri, ruang kosong yang disengajakan, lapisan yang bertindih.
- Gambar cut-out, ilustrasi dan ikon menyatu dengan susun atur, bukan ditampal di sebelah teks.
- Bayang, kedalaman, masking, motion blur dan perubahan skala dipakai secukupnya.

Elakkan rasa slideshow: gambar diam di sebelah teks yang muncul guna fade atau slide yang sama berulang kali. Setiap babak ada satu idea visual sendiri, tapi seluruh video tetap terasa satu keluarga.

Tanpa gambar daripada user, visual dibina daripada bentuk geometri, ikon vektor, diagram, angka besar, garisan dan tipografi. Oleh sebab semuanya grafik kod, kekuatannya mesti ada pada komposisi dan gerakan.

## 3. Teks yang bergerak

Teks ikut bercerita, bukan jadi sari kata semata-mata.

Teknik yang boleh dipilih ikut isi: teks muncul tepat bila perkataannya disebut, reveal melalui mask, perkataan atau huruf muncul bergilir, skala dengan sedikit lantunan (overshoot), jarak huruf yang merenggang, teks keluar dari belakang objek, potongan dan lapisan yang kreatif, penekanan melalui tebal, warna atau saiz.

Panduan:
- Guna font moden yang tebal dan senang dibaca, dilukis melalui kod. Jangan guna teks hasil jana gambar sebab hurufnya boleh rosak atau jadi perkataan palsu.
- Ejaan dan maksud mesti tepat seperti skrip.
- Pecahkan jadi frasa pendek. Jangan tunjuk satu perenggan sekali gus, cukup tonjolkan kata kuncinya.
- Bezakan dengan jelas: tajuk, kata kunci, teks sokongan, label kecil.
- Elakkan huruf besar rawak, font yang susah dibaca dan hiasan berlebihan.
- Ukur lebar teks dengan fungsi pengukur font sebelum meletaknya. Perkataan Melayu berimbuhan selalunya panjang dan senang terpotong di tepi skrin.

## 4. Menghidupkan aset

Aset penting jangan dibiarkan diam, kecuali memang ada jeda yang disengajakan.

Teknik: scale in/out, gerakan terarah dan putaran halus, parallax berlapis, reveal dengan mask, zoom kamera perlahan, cropping kreatif, gerakan terapung, motion blur, bayang lembut, dan hubungan gerakan antara aset dan teks.

Guna easing (mula perlahan kemudian laju, perlahan di hujung, sedikit lantunan, ancang-ancang, kemudian berhenti dengan mantap), bukan kelajuan sekata. Pelbagaikan teknik setiap babak.

Aset user boleh dipotong, diubah saiz, dialih, dimask dan ditindih selagi butiran pentingnya kelihatan. Jangan potong objek utama, jangan regangkan gambar, jangan biar elemen berlanggar.

Kalau alat buang latar tak ada, guna masking manual atau bingkai yang tetap menarik, dan jangan janjikan cut-out yang tak boleh dibuat.

## 5. Transisi

Pilihan: match cut, whip, wipe searah, reveal melalui mask, bentuk yang berubah, transisi skala, transisi yang digerakkan teks, parallax berlapis, motion blur, dan elemen yang berpindah dari satu babak ke babak seterusnya.

Ini menu, bukan senarai wajib. Pilih yang sesuai dengan isi, dan seboleh-bolehnya sambungkan elemen antara babak supaya alirannya tak terasa putus.

Elakkan glitch berlebihan, putaran tanpa sebab dan kilatan tanpa alasan. Transisi juga tak boleh menutup penerangan. Semua transisi mesti muat dalam tempoh yang dah dikira, jadi transisi tak boleh memanjangkan video.

## 6. Segerak dengan suara

Suara ialah asas timing. Untuk setiap frasa penting:
- tunjukkan teksnya bila perkataan itu disebut,
- munculkan aset bila berkaitan,
- tekankan kata kunci melalui skala, warna, tebal, kedudukan atau gerakan,
- beri jeda visual pendek kalau penonton perlu masa untuk faham,
- samakan kelajuan animasi dengan rentak percakapan.

Gerakan mesti terasa menjawab suara. Efek tak boleh mengalih perhatian daripada maklumatnya.

## 7. Muzik dan adunan audio

- Suara narator paling jelas. Perlahankan muzik bila narator bercakap (ducking), terutama pada bahagian penting.
- Beberapa transisi atau aksen boleh jatuh pada rentak muzik kalau memang kena dengan penceritaan.
- Kesan bunyi secukupnya dan tak bersaing dengan narator.
- Jangan lajukan suara atau potong perkataan demi tempoh. Rentak dan jeda asal dikekalkan.
- Muzik turun perlahan di hujung. Audio tamat tepat pada saat terakhir, tanpa lebihan dan tanpa terputus mengejut.
- Elakkan clipping, herotan, lonjakan volume dan senyap yang tak dirancang.

Kalau user tak ada muzik, buat muzik latar ringkas (`scripts/muzik_latar.py`) dan beritahu terus terang bahawa itu muzik sintetik ringkas. Pilihan lain: tanpa muzik, dan cadangkan user tambah muzik bebas royalti sendiri.
