#!/bin/bash
# -----------------------------------------------------------------------------
# Autor: Dr. José Luis Quiroz Fabián
# Fecha: 25 de agosto de 2025
# Descripción:
#   Este script muestra cómo usar un bucle while en Bash para contar del 1 al 6.
#   Cada número es impreso en pantalla. Es un ejemplo básico de estructura de
#   control de flujo.
# -----------------------------------------------------------------------------

# Inicialización del contador
n=1

# Bucle while: se repite mientras n sea menor o igual a 6
while [ $n -le 6 ]; do
    echo "$n"        # Muestra el valor actual de n
    let n++          # Incrementa n en 1 (también se puede usar n=$((n+1)))
done

