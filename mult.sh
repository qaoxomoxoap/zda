#!/bin/bash - 
#===============================================================================
#
#          FILE:  mult.sh
# 
#         USAGE:  ./mult.sh 
# 
#   DESCRIPTION:  Sub-rutina de multimèdia 
# 
#       OPTIONS:  ---
#  REQUIREMENTS:  ---
#          BUGS:  ---
#         NOTES:  ---
#        AUTHOR: Gonçal Sallan i Baso (gsb), zonadart@autistici.org
#       COMPANY: Zona d_Art
#       CREATED: 03/07/18 11:49:04 CEST
#      REVISION:  ---
#===============================================================================

set -o nounset                              # Treat unset variables as an error
set -eu

#while :
#do
echo
echo "M E N U :"
echo "========="
echo
echo "***** MULTIMÈDIA *****"
echo "a) yt-dlp - youtube-dl - Descàrrega de videos de Youtube"
echo "b) Pel·lícula per MPV"
echo "c) Generar música pel DACIA"
echo "d) Recerca musical"
echo "e) Convertir vídeo mkv a mp4"
echo "f) Extreure àudio de vídeo"
echo "g) Activar MINIDLNA servei"
echo "h) Desactivar MINIDLNA servei"
echo "i) Estat de MINIDLNA servei"

echo "**********"
echo
echo "q) Sortir"
echo
echo "**********"

read opcio

case $opcio in
############### Activar MINIDLNA servei
g)
sudo systemctl enable minidlna.service
sudo systemctl start minidlna.service
echo
bash $adr/sortida.sh
;;

############### Desactivar MINIDLNA servei
h)
sudo systemctl stop minidlna.service
sudo systemctl disable minidlna.service
echo
bash $adr/sortida.sh
;;

############### Estat de MINIDLNA servei
i)
sudo systemctl status minidlna.service
echo
bash $adr/sortida.sh
;;

############### Extreure àudio de vídeo
f)
ls -1 
echo -n "Introdueïx la pel·licula a extreure l'àudio ('q' per sortir): "
read peli
if [ "$peli" = "q" ]; then
  exit
fi
echo -n "Introdueïx el nom del tema ('q' per sortir): "
read tema
if [ "$peli" = "q" ]; then
  exit
fi
ffmpeg -i $peli -vn -acodec flac $tema.flac
echo
bash $adr/sortida.sh
;;

############### Convertir vídeo mkv a mp4
e)
ls -1 *.mkv
echo -n "Introdueïx la pel·licula a convertir ('q' per sortir): "
read peli
if [ "$peli" = "q" ]; then
  exit
fi
ffmpeg -i $peli -c copy $peli.mp4
echo
bash $adr/sortida.sh
;;

############### Recerca musical
d)
echo -n "Introdueix nom a cercar ('q' per sortir): "
read nom
if [ "$nom" = "q" ]; then
  exit
fi
echo -n "Introdueix si es CANÇÓ ('f') o GRUP ('d') ('q' per sortir): "
read det
if [ "$det" = "q" ]; then
  exit
fi
find /media/$USER/MUSIC*/ -type $det -iname "*$nom*" | more
echo
bash $adr/sortida.sh
;;

############### Generar música DACIA
c)
echo -n "Introdueïx nom del mp3 a generar ('q' per sortir): "
read disc
if [ "$disc" = "q" ]; then
  exit
fi
cat *.mp3 > $disc.mp3
mp3val $disc.mp3 -f -nb
echo
bash $adr/sortida.sh
;;

############### Pel·lícula per MPV
b)
ls -1 *
echo -n "Introdueïx la pel·licula a veure ('q' per sortir): "
read peli
if [ "$peli" = "q" ]; then
  exit
fi
mpv $peli
echo
bash $adr/sortida.sh
;;

###############  yt-dlp - youtube-dl
a)
echo -n "Introdueïx l'adreça del youtube ('q' per sortir): "
read video
if [ "$video" = "q" ]; then
  exit
fi
# youtube-dl $video
yt-dlp -f best $video
echo
echo "Vídeo descarregat correctament"
bash $adr/sortida.sh
;;

################################################# Sortir
q)
bash $adr/sortida.sh
;;
########### Opció invàlida
*)
echo Opció invàlida
###########################################################
esac
#done
