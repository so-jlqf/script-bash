#!/bin/bash
# -----------------------------------------------------------------------------
# Autor: Dr. José Luis Quiroz Fabián
# Fecha: 25 de agosto de 2025
# Descripción:
#   Este script verifica si un directorio especificado existe. Si no existe,
#   lo crea, accede a él y descarga una imagen desde una URL utilizando curl.
#   Informa al usuario si la descarga fue exitosa o fallida.
# -----------------------------------------------------------------------------

# Verificación de argumento: se requiere el nombre del directorio
if [ "$1" = "" ]; then
  echo "Debe indicar el nombre del directorio a utilizar."
  exit 1
fi

# Validación de existencia del directorio
if [ -e "$1" ]; then
    echo "Ok: existe el directorio"
else
    mkdir "$1"
    echo "Creando el directorio: $1"
fi

# Acceso al directorio
echo "Accediendo al directorio..."
cd "$1" || { echo "No se pudo acceder al directorio $1"; exit 1; }

# URL de la imagen a descargar (sin https:// para mostrar la validación con curl)
path="cdn.mindmajix.com/blog/images/what-is-linux-120619.png"

# Descarga del archivo usando wget
wget -q "$path"

# Verificación del estado de la descarga
if [ $? -ne 0 ]; then
   echo "Archivo no descargado... Error"
else
   echo "Archivo descargado correctamente."
fi
