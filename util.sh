#!/bin/bash - 
#===============================================================================
#
#          FILE:  util.sh
# 
#         USAGE:  ./util.sh 
# 
#   DESCRIPTION:  Sub-rutina de utilitats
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
echo "***** UTILITATS *****"
echo "a) Mostrar almanaq"
echo "b) Muntar imatge encriptada dades"
echo "c) Desmuntar imatge encriptada dades"
echo "d) Optimitzar pdf"
echo "e) Calcular número pi"
echo "f) Generar còdig QR"
echo "g) Enviar fitxer al mòbil (QR)"
echo "h) Localitzar fitxer o directori"
echo "i) Desactivar la webcam"
echo "j) Activar la webcam"
echo "k) Generar banner ASCII"
echo "l) Generar missatge VACA"
echo "m) Convertir pdf a text - espanyol"
echo "n) Convertir pdf a text - català"
echo "o) Veure metadades d'un fitxer"
echo "p) Anticoagulants a Joplin"

echo "**********"
echo
echo "q) Sortir"
echo
echo "**********"

read opcio

case $opcio in

############### Anticoagulants a Joplin
p)
cp /home/zonadart/MEGA/MEGAsync/zonadart/documents/CatSalut/gonçal/plà_medicació/anticoagulants.pdf  /home/zonadart/.config/joplin-desktop/resources/anticoagulants.pdf
echo "Copia d'Anticoagulants realitzada"
bash $adr/sortida.sh
;;

############### Veure metadades d'un fitxer
o)
ls -l
echo 
echo -n "Introdueïx nom del fitxer a veure metadades ('q' per sortir): "
read metadades
if [ "$metadades" = "q" ]; then
  exit
fi
echo
exiftool $metadades
echo
echo "Metadades del fitxer mostrades correctament"
bash $adr/sortida.sh
;;

############### Convertir pdf a text (català)
n)
ls -l *.pdf
echo -n "Introdueïx nom del pdf a convertir - català ('q' per sortir): "
read fitxer
if [ "$fitxer" = "q" ]; then
  exit
fi
ocrmypdf -l cat $fitxer llibre_ocr.pdf
echo
echo "Fitxer pdf textualitzat correctament"
bash $adr/sortida.sh
;;

############### Convertir pdf a text (espanyol)
m)
ls -l *.pdf
echo -n "Introdueïx nom del pdf a convertir - espanyol ('q' per sortir): "
read fitxer
if [ "$fitxer" = "q" ]; then
  exit
fi
ocrmypdf -l spa $fitxer libro_ocr.pdf
echo
echo "Fitxer pdf textualitzat correctament"
bash $adr/sortida.sh
;;

############### Generar missatge VACA
l)
echo -n "Introdueïx paraula/frase a generar ('q' per sortir): "
read phrv
if [ "$phrv" = "q" ]; then
  exit
fi
cowsay $phrv
echo
bash $adr/sortida.sh
;;

############### Generar banner ASCII
k)
echo -n "Introdueïx paraula/frase a generar ('q' per sortir): "
read phrs
if [ "$phrs" = "q" ]; then
  exit
fi
figlet $phrs
echo
bash $adr/sortida.sh
;;
############### Activar la webcam
j)
sudo modprobe -av uvcvideo
echo
bash $adr/sortida.sh
;;

############### Desactivar la webcam
i)
sudo modprobe -rv uvcvideo
echo
bash $adr/sortida.sh
;;

############### Localitzar fitxer o directori
h)
echo -n "Introdueïx nom de fitxer ('q' per sortir): "
read fitxer
if [ "$fitxer" = "q" ]; then
  exit
fi
plocate $fitxer
echo
bash $adr/sortida.sh
;;

############### Enviar fitxer a mòbil
g)
ls -l 
echo -n "Introdueïx nom del fitxer a enviar ('q' per sortir): "
read fitxer
if [ "$fitxer" = "q" ]; then
  exit
fi
qrcp $fitxer
echo
bash $adr/sortida.sh
;;

############### Generar codi QR
f)
echo -n "Introdueix missatge a generar QR ('q' per sortir): "
read qr
if [ "$qr" = "q" ]; then
  exit
fi
curl qrenco.de/$qr
echo
echo "Missatge QR generat"
bash $adr/sortida.sh
;;

############### Pi
e)
echo -n "Introdueïx número de decimals ('q' per sortir): "
read num
if [ "$num" = "q" ]; then
    exit
  fi
time echo "scale=$num; a(1)*4" | bc -l
bash $adr/sortida.sh
;;

############### Desmuntar cryptical
c)
#7z a -mhe=on -p /home/zonadart/crypt/dades.7z /home/zonadart/crypt/dades
#chown zonadart:zonadart /home/zonadart/crypt/dades.7z
#rm /home/zonadart/Nextcloud/Documents/dades.7z
#mv /home/zonadart/crypt/dades.7z /home/zonadart/Nextcloud/Documents/.
sudo cryptmount -u tutankamon
bash $adr/sortida.sh
;;

############### Muntar cryptical. Paquet crypmount
b)
sudo cryptmount -m tutankamon
echo -n "$HOME/tutankamon"
bash $adr/sortida.sh
;;

############### Optimitzar pdf
d)
ls -l *.pdf
echo -n "Introdueïx nom del pdf a optimitzar ('q' per sortir): "
read fitxer
if [ "$fitxer" = "q" ]; then
  exit
fi
gs -sDEVICE=pdfwrite -dCompatibilityLevel=1.5 -dPDFSETTINGS=/ebook -dNOPAUSE -dQUIET -dBATCH -sOutputFile=optimizado.pdf $fitxer
rm $fitxer
mv optimizado.pdf $fitxer
chmod 755 $fitxer
echo
echo "Fitxer pdf optimitzat correctament"
bash $adr/sortida.sh
;;
 
############### ALMANAQ
a)
ncal -3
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
