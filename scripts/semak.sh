#!/usr/bin/env bash
# Semak fail MP4 yang dieksport: tempoh, frame, fps, codec, saiz, frame hitam/beku, senyap, volume.
# Guna:  semak.sh <video.mp4> <DUR> [LEBAR] [TINGGI]   (default 1080 1920)
set -uo pipefail
if [ $# -lt 2 ]; then echo "Guna: semak.sh <video.mp4> <DUR> [LEBAR] [TINGGI]" >&2; exit 1; fi
F="$1"; DUR="$2"; W="${3:-1080}"; H="${4:-1920}"; FRAMES=$((DUR*30)); MASALAH=0
[ -f "$F" ] || { echo "Fail $F tak ada. Eksport dulu." >&2; exit 1; }
p() { ffprobe -v error "$@" -of default=nw=1:nk=1 "$F"; }
padan() { if [ "$2" = "$3" ]; then echo "  ok   $1: $2"; else echo "  BEZA $1: $2 (sasaran $3)"; MASALAH=1; fi; }

echo "== Spesifikasi =="
C_DUR=$(p -show_entries format=duration)
C_DUR3=$(awk -v d="$C_DUR" 'BEGIN{printf "%.3f", d}')
padan "tempoh container" "$C_DUR3" "$(awk -v d="$DUR" 'BEGIN{printf "%.3f", d}')"
padan "frame terbaca" "$(p -count_frames -select_streams v:0 -show_entries stream=nb_read_frames)" "$FRAMES"
padan "r_frame_rate" "$(p -select_streams v:0 -show_entries stream=r_frame_rate)" "30/1"
padan "avg_frame_rate" "$(p -select_streams v:0 -show_entries stream=avg_frame_rate)" "30/1"
padan "codec video" "$(p -select_streams v:0 -show_entries stream=codec_name)" "h264"
padan "pix_fmt" "$(p -select_streams v:0 -show_entries stream=pix_fmt)" "yuv420p"
padan "saiz" "$(p -select_streams v:0 -show_entries stream=width)x$(p -select_streams v:0 -show_entries stream=height)" "${W}x${H}"
padan "codec audio" "$(p -select_streams a:0 -show_entries stream=codec_name)" "aac"
[ "${DUR}" -le 60 ] || { echo "  BEZA tempoh lebih 60 saat"; MASALAH=1; }

echo "== Frame hitam (kosong = selamat) =="
ffmpeg -hide_banner -i "$F" -vf blackdetect=d=0.1:pix_th=0.05 -an -f null - 2>&1 | grep -o 'black_start.*' || true
echo "== Frame beku > 1.5 saat (semak sama ada disengajakan) =="
ffmpeg -hide_banner -i "$F" -vf freezedetect=n=-60dB:d=1.5 -an -f null - 2>&1 | grep -oE 'freeze_(start|end): [0-9.]+' || true
echo "== Senyap > 0.5 saat (biasa di pembuka/penutup) =="
ffmpeg -hide_banner -i "$F" -af silencedetect=noise=-50dB:d=0.5 -vn -f null - 2>&1 | grep -oE 'silence_(start|end): [0-9.]+' || true
echo "== Volume =="
ffmpeg -hide_banner -i "$F" -af volumedetect -vn -f null - 2>&1 | grep -oE '(mean|max)_volume: [-0-9.]+ dB' || true

mkdir -p semak
ffmpeg -hide_banner -loglevel error -y -i "$F" -vf "fps=1/2,scale=640:-1" semak/%02d.png
ffmpeg -hide_banner -loglevel error -y -ss "$(awk -v d="$DUR" 'BEGIN{print d-0.1}')" -i "$F" -frames:v 1 -vf scale=640:-1 semak/terakhir.png
echo "== Gambar semakan disimpan dalam semak/ (setiap 2 saat + terakhir.png). Buka dan periksa. =="
[ "$MASALAH" -eq 0 ] && echo "SPESIFIKASI PADAN" || { echo "ADA YANG BEZA: betulkan dan eksport semula"; exit 4; }
