#!/bin/bash

#1. Definimos y creamos el archivo de resultados vacio.
archivo_resumen="resumen_secuencias.txt"
> "$archivo_resumen"

#2. Recorremos todos los archivos .fasta del directorio con un bucle for
for archivo_fasta in *.fasta;  do

	#2.1 Fortalece el codigo verificando que sea un archivo .fasta.
	if [[ ! -f "$archivo_fasta" ]]; then
		echo "No se han encontrado archivos .fasta en el directorio" >&2
		exit 1
	fi

	#3. Contamos el numero total de lineas que empiezan por ">"
	num_secuencias=$(grep -c "^>" "$archivo_fasta")

	#4.Añadimos al final del archivo el numero de coincidencias.
	echo "${archivo_fasta}: ${num_secuencias}" >> "$archivo_resumen"
done

#5.Avisamos que el analisis ha finalizado.
echo "Analisis finalizado. Resultados guardados en ${archivo_resumen}"
