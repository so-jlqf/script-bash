#!/bin/bash
# -----------------------------------------------------------------------------
# Autor: Dr. José Luis Quiroz Fabián
# Fecha: 25 de agosto de 2025
# Descripción:
#   Este script ejecuta un comando remoto a través de SSH utilizando una clave
#   privada específica. El resultado se guarda en un archivo local.
# -----------------------------------------------------------------------------

# Configuración básica
REMOTE_USER="so2025II"                               # Usuario remoto
REMOTE_HOST="pacifico.izt.uam.mx"                # Host remoto (nombre o IP)
SSH_KEY="~/.ssh/id_rsa_web"                     # Ruta a la clave privada
REMOTE_COMMAND="ls -l ~so2025II"                    # Comando a ejecutar en remoto
OUTPUT_FILE="resultado.txt"                      # Archivo de salida local

# Ejecutar comando remoto usando clave SSH
ssh -i "${SSH_KEY}" "${REMOTE_USER}@${REMOTE_HOST}" "${REMOTE_COMMAND}" > "${OUTPUT_FILE}"

# Verificar el resultado de la ejecución
if [ $? -eq 0 ]; then
    echo "Comando ejecutado exitosamente. Resultado guardado en ${OUTPUT_FILE}"
else
    echo "Error al ejecutar el comando en el servidor remoto."
fi
