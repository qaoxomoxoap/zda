#!/bin/bash - 
#===============================================================================
#
#          FILE:  serv.sh
# 
#         USAGE:  ./serv.sh 
# 
#   DESCRIPTION:  Sub-rutina de servidors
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
set -e
set -u

#while :
#do
echo
echo "M E N U :"
echo "========="
echo
echo "***** SERVIDORS *****"
echo "a) Arrancar servidor FTP"
echo "b) Estat del servidor FTP"
echo "c) Parar servidor FTP"
echo "d) Arrancar servidor HTTPS"
echo "e) Estat del servidor HTTPS"
echo "f) Parar servidor HTTPS"
#echo "g) Arrancar servidor MINIDLNA"
#echo "h) Estat del servidor MINIDLNA"
#echo "i) Parar servidor MINIDLNA"
echo "g) Arrancar servidor RYGEL"
echo "h) Estat del servidor RYGEL"
echo "i) Parar servidor RYGEL"
echo "j) wagtail"
# echo "k) Start warp-svc.service"
# echo "l) Stop warp-svc.service"
# echo "m) Status warp-svc.service"
echo "k) Activar WARP"
echo "l) Desactivar WARP"
echo "**********"
echo
echo "q) Sortir"
echo
echo "**********"

read opcio

case $opcio in

############### Desactivar WARP
l)
# sudo wg-quick down wgcf
nmcli connection down wgcf
bash $adr/sortida.sh
;;

############### Activar WARP
k)
# sudo wg-quick up wgcf
nmcli connection up wgcf
bash $adr/sortida.sh
;;

############### Status warp-svc.service
# m)
# systemctl status warp-svc.service
# sh $adr/sortida.sh
# ;;

############### Stop warp-svc.service
# l)
# sudo systemctl stop warp-svc.service
# sh $adr/sortida.sh
# ;;

############### Start warp-svc.service
# k)
# sudo systemctl start warp-svc.service
# sh $adr/sortida.sh
# ;;

################################################# Arrancar servidor MINIDLNA
g)
#sudo systemctl start minidlna.service
#echo
#echo "Servidor MINIDLNA arrancat correctament"
systemctl enable --user --now rygel.service
echo
echo "Servidor RYGEL arrancat correctament"
bash $adr/sortida.sh
;;
############### Estat del servidor MINIDLNA
h)
#sudo systemctl status minidlna.service
systemctl status --user rygel.service
echo
bash $adr/sortida.sh
;;
############### Parar servidor MINIDLNA
i)
#sudo systemctl stop minidlna.service
#echo
#echo "Servidor MINIDLNA aturat correctament"
systemctl stop --user rygel.service
echo
echo "Servidor RYGEL aturat correctament"
bash $adr/sortida.sh
;;
################################################# Wagtail
j)
# su
sudo su - zonadart
source ~/wagtailvenv/bin/activate
cd newproject
python manage.py runserver 0.0.0.0:8000
bash $adr/sortida.sh
;;
################################################# Arrancar servidor HTTPS
d)
sudo systemctl start php8.3-fpm
sudo systemctl start apache2
echo
echo "Servidor HTTPS arrancat correctament"
bash $adr/sortida.sh
;;
############### Estat del servidor HTTPS
e)
sudo systemctl status apache2
sudo systemctl status php8.3-fpm
bash $adr/sortida.sh
;;
############### Parar servidor HTTPS
f)
sudo systemctl stop apache2
sudo systemctl stop php8.3-fpm
echo
echo "Servidor HTTPS aturat correctament"
bash $adr/sortida.sh
;;
############### Arrancar servidor FTP
a)
sudo systemctl start proftpd.service
echo
echo "Servidor FTP arrancat correctament"
bash $adr/sortida.sh
;;

############### Estat del servidor FTP
b)
sudo systemctl status proftpd.service
bash $adr/sortida.sh
;;
############### Parar servidor FTP
c)
sudo systemctl stop proftpd.service
echo
echo "Servidor FTP aturat correctament"
bash $adr/sortida.sh
;;

###########################################################
q)
bash $adr/sortida.sh
;;
########### Opció invàlida
*)
echo Opció invàlida
###########################################################
esac
#done
