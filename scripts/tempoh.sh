#!/usr/bin/env bash
# Kira tempoh video, jumlah frame dan titik mula fade muzik daripada fail suara.
# Guna:  tempoh.sh <fail-suara> [sasaran-saat]
# Hasil dalam bentuk KEY=VALUE, boleh terus dipakai:  eval "$(tempoh.sh vo.mp3)"
set -euo pipefail
if [ $# -lt 1 ]; then echo "Guna: tempoh.sh <fail-suara> [sasaran-saat]" >&2; exit 1; fi
VO="$1"; TARGET="${2:-}"
VO_DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$VO")
# suara + 1 saat pembuka + 1.5 saat penutup, dibundarkan ke atas
MIN=$(awk -v v="$VO_DUR" 'BEGIN{t=v+2.5; d=int(t); if (d<t) d++; print d}')
if [ -n "$TARGET" ]; then
  case "$TARGET" in ''|*[!0-9]*) echo "Sasaran mesti nombor bulat dalam saat, contohnya 30" >&2; exit 1;; esac
  if [ "$TARGET" -lt "$MIN" ]; then
    echo "SASARAN TERLALU PENDEK: suara $VO_DUR saat perlukan video sekurang-kurangnya $MIN saat. Tanya user." >&2; exit 2
  fi
  DUR=$TARGET
else
  DUR=$MIN
fi
if [ "$DUR" -gt 60 ]; then
  echo "LEBIH 60 SAAT: video jadi $DUR saat. Jangan render, tanya user." >&2; exit 3
fi
echo "VO_DUR=$VO_DUR"
echo "DUR=$DUR"
echo "FRAMES=$((DUR*30))"
echo "FADE_ST=$(awk -v d="$DUR" 'BEGIN{print d-2.5}')"
