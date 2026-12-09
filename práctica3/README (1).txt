
====================================================================
1. DESCRIPCIÓN DEL PROBLEMA
====================================================================
Un laboratorio ha secuenciado ADN con tecnología Illumina y ha obtenido
cinco archivos FASTA diferentes (muestra_01.fasta ... muestra_05.fasta), uno por
cada muestra biológica. Antes de analizar los datos, el equipo necesita
saber cuántas secuencias de ADN contiene cada archivo. Hasta ahora este
recuento se hace a mano, por lo que se necesita que se diseñe un algoritmo que lo
automatice y genere un informe con los resultados.

En un archivo FASTA cada secuencia empieza con una línea de cabecera que
comienza por el símbolo ">". Por tanto, el número de secuencias de un
archivo es igual al número de líneas que empiezan por ">".


====================================================================
2. OBJETIVO DEL ALGORITMO
====================================================================
1. Entrada: todos los archivos con extensión .fasta del
                      directorio de trabajo.
2. Procesamiento: recorrer cada archivo y contar cuántas líneas
                      empiezan por ">".
3. Salida: archivo resumen_secuencias.txt con una línea por
                      archivo, con el formato
                      "Nombre del archivo: Número de secuencias",
                      y un mensaje en pantalla al terminar.

====================================================================
3. ALGORITMO
====================================================================
1. Identificar todos los archivos .fasta del directorio de trabajo.
2. Crear un archivo de resultados denominado resumen_secuencias.txt.
3. Recorrer uno a uno todos los archivos FASTA encontrados mediante un
   bucle for.
4. Contar el número de secuencias de ADN de cada archivo (número de
   líneas que empiezan por ">").
5. Escribir en resumen_secuencias.txt el nombre del archivo y resultado.
6. Al terminar el bucle, mostrar un mensaje indicando que el análisis
   ha finalizado.

====================================================================
4. PSEUDOCÓDIGO
====================================================================

INICIO

    # Paso 1: identificar los archivos de entrada
    archivos_fasta - LISTAR archivos con extensión ".fasta" del directorio

    # Paso 2: crear el archivo de resultados (vacío)
    archivo_resumen - "resumen_secuencias.txt"
    CREAR archivo_resumen vacío

    # Paso 3: recorrer todos los archivos FASTA, uno a uno
    PARA cada archivo EN archivos_fasta HACER

        # Paso 4: contar las secuencias (líneas que empiezan por ">")
        num_secuencias - CONTAR líneas de archivo que empiezan por ">"

        # Paso 5: registrar el resultado en el resumen
        AÑADIR "archivo: num_secuencias" AL FINAL DE archivo_resumen

    FIN PARA

    # Paso 6: avisar de que el análisis ha terminado
    MOSTRAR "Análisis finalizado. Resultados guardados en resumen_secuencias.txt"

FIN
