#!/bin/bash - 
#===============================================================================
#
#          FILE:  neteja.sh
# 
#         USAGE:  ./neteja.sh 
# 
#   DESCRIPTION:  
# 
#       OPTIONS:  ---
#  REQUIREMENTS:  ---
#          BUGS:  ---
#         NOTES:  ---
#        AUTHOR: Gonçal Sallan i Baso (gsb), zonadart@autistici.org
#       COMPANY: Zona d_Art
#       CREATED: 30/10/25 08:03:30 CET
#      REVISION:  ---
#===============================================================================

set -o nounset                              # Treat unset variables as an error


# Desinstalar paquetes no necesarios
sudo apt -y autoremove

# Obtener paquetes marcados para ser desinstalados aun presentes en el sistema
#paquetes=$(sudo dpkg --set-selections | deinstall)

# Eliminar los paquetes obtenidos como resultado del comando anterior
#awk '{print $s1}' <<< "$paquetes" | xargs sudo apt purge -y

# Limpiar archivos de configuración de paquetes paquetes desinstalados y eliminar la cache de APT
sudo apt autoclean
sudo apt-get clean

# Borrar los registros del diario de systemd anteriores a 5 días
sudo journalctl --vacuum-time=5d

# Borrar archivos temporales
sudo rm -rf ~/tmp/*

# Borrar archivos de la papelera de reciclaje
sudo rm -rf ~/.local/share/Trash/*

# Limpiar la cache de miniaturas
sudo du -sh ~/.cache/thumbnails

# Comprimir los archivos de la carpeta de descargas que tengan un tamaño superior a 10 MB
find ~/Baixades -type f -size +10M -exec gzip "{}" \;
