#!/bin/bash
# Proyecto: Buscador Web y Monitoreo de Contenido
# Alumno: Jhan

paginas="paginas.txt"
resultados="resultados.txt"

# Crear archivos si no existen
if [ ! -e "$paginas" ]; then
  echo "" > "$paginas"
fi

if [ ! -e "$resultados" ]; then
  echo "" > "$resultados"
fi

opcion=0

# Repetir hasta que el usuario elija salir
while [ "$opcion" != 6 ]
do
  echo
  echo "==============================="
  echo "   BUSCADOR WEB BÁSICO"
  echo "==============================="
  echo "1) Agregar Página"
  echo "2) Mostrar Páginas"
  echo "3) Buscar Palabra y Analizar"
  echo "4) Mostrar Resultados"
  echo "5) Limpieza y Respaldo"
  echo "6) Salir"
  echo "==============================="
  read -p "Elija una opción: " opcion


  case $opcion in
  # --------------------------
  # Opción 1: Agregar Página
  # --------------------------
  1)
    echo "Ingrese la URL (ejemplo: https://elpais.com.uy):"
    read url
    if [ -z "$url" ]; then
      echo "URL vacía, no se agregó."
    else
      echo "$url" >> "$paginas"
      echo "Página agregada correctamente."
    fi
    ;;

  # --------------------------
  # Opción 2: Mostrar Páginas
  # --------------------------
  2)
    if [ ! -s "$paginas" ]; then
      echo "No hay páginas guardadas."
    else
      echo "Listado de páginas:"
      cat -n "$paginas"
    fi
    ;;

  # -----------------------------------------
  # Opción 3: Buscar Palabra y Analizar
  # -----------------------------------------
  3)
    if [ ! -s "$paginas" ]; then
      echo "No hay páginas en el archivo. Agregue primero."
    else
      echo "Ingrese la palabra que desea buscar:"
      read palabra
      if [ -z "$palabra" ]; then
        echo "Palabra vacía. No se puede continuar."
      else
        echo "Buscando '$palabra' en las páginas..."
        while read url
        do
          if [ -z "$url" ]; then
            continue
          fi
          echo "Procesando: $url"
          cantidad=$(curl -s "$url" | grep -oi "$palabra" | wc -l)
          echo "$palabra - $url - $cantidad" >> "$resultados"
          echo "  → Encontrado $cantidad veces en $url"
        done < "$paginas"
        echo "Búsqueda completada. Resultados guardados en $resultados"
      fi
    fi
   ;;

  # -----------------------------------------
  # Opción 4: Mostrar Resultados
  # -----------------------------------------
  4)
    if [ ! -s "$resultados" ]; then
      echo "No hay resultados guardados todavía."
    else
      echo "Ingrese la palabra que desea ver:"
      read palabra
      if [ -z "$palabra" ]; then
        echo "Palabra vacía."
      else
        echo "Resultados para '$palabra':"
        grep -i "$palabra" "$resultados"
      fi
    fi
    ;;

  # -----------------------------------------
  # Opción 5: Limpieza y Respaldo
  # -----------------------------------------
  5)
    fecha=$(date +%Y-%m-%d)
    cp "$paginas" "paginas_$fecha.txt"
    cp "$resultados" "resultados_$fecha.txt"
    echo "" > "$paginas"
    echo "" > "$resultados"
    echo "Archivos respaldados con fecha $fecha y vaciados correctamente."
    ;;

  # -----------------------------------------
  # Opción 6: Salir
  # -----------------------------------------
  6)
    echo "Saliendo del programa..."
    ;;

  # -----------------------------------------
  # Opción inválida
  # -----------------------------------------
  *)
    echo "Opción incorrecta, intente de nuevo."
    ;;
  esac
done
