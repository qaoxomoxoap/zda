#!/bin/bash - 
#===============================================================================
#
#          FILE:  compt.sh
# 
#         USAGE:  ./compt.sh 
# 
#   DESCRIPTION:  Sub-rutina de comptabilitat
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

# Variables
USER=zonadart
DATABASE=gnucash_db
PASS=c4fa6fe9
#


#while :
#do
echo
echo "M E N U :"
echo "========="
echo
echo "***** COMPTABILITAT *****"
echo "a) Realitzar còpia de seguretat de GNUCash"
echo "b) Restaurar còpia de seguretat de GNUCash"
echo "**********"
echo
echo "q) Sortir"
echo
echo "**********"

read opcio

case $opcio in

############### Gestionar copia de seguretat GNUCash
a)
echo

mv $HOME/MEGA/MEGAsync/zonadart/documents/sec/backups/GNUCash/gnucash_db.sql $HOME/MEGA/MEGAsync/zonadart/documents/sec/backups/GNUCash/gnucash_db.sql.OLD

mysqldump --user=$USER --password="${PASS}" $DATABASE > $HOME/MEGA/MEGAsync/zonadart/documents/sec/backups/GNUCash/gnucash_db.sql
# cp -a $HOME/MEGA/MEGAsync/zonadart/documents/sec/backups/GNUCash/gnucash_db.sql $HOME/MEGA/MEGAsync/zonadart/documents/sec/backups/GNUCash/gnucash_db.sql.OLD
echo "Copia de Seguretat Realitzada"
echo
bash $adr/sortida.sh
;;

############### Restaurar copia de seguretat GNUCash
b)
echo

mariadb -h localhost --user=$USER --password="${PASS}" -Nse 'show tables' $DATABASE | while read table; do mariadb --user=$USER --password="${PASS}" -e "drop table $table" $DATABASE; done

mariadb --user=$USER --password="${PASS}" $DATABASE < $HOME/MEGA/MEGAsync/zonadart/documents/sec/backups/GNUCash/gnucash_db.sql

echo "Copia de Seguretat Restaurada"
echo
bash $adr/sortida.sh

;;

################################################# Sortir
q)
sh $adr/sortida.sh
;;
########### Opció invàlida
*)
echo Opció invàlida
###########################################################
esac
