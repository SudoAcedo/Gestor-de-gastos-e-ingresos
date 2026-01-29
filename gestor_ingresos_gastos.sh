#!/bin/bash

archivoSaldo="saldo.txt"
archivoMovimientos="movimientos.txt"

if [ ! -f "$archivoSaldo" ]; then echo "0" > "$archivoSaldo"; fi

saldo=$(cat "$archivoSaldo")

ROJO='\033[0;31m'
VERDE='\033[0;32m'
AZUL='\033[0;34m'
NEUTRO='\033[0m'

while true; do 

    echo "================================="
    echo "Gestor de gastos e ingresos"
    echo "================================="
    echo "1. Añadir ingreso"
    echo "2. Añadir gasto"
    echo "3. Ver saldo y movimientos"
    echo "4. Borrar historial"
    echo "5. salir"
    echo "================================="

    read -p "Elige una opcion: " opcion

    case $opcion in

        1) 

            echo -e "${AZUL}========Nuevo Registro========${NEUTRO}"
            read -p "Introduce la cantidad (numeros enteros): " cantidad
            read -p "Introduce el concepto (ej: cine, comida...): " concepto
            

            if [[ ! $cantidad =~ ^[0-9]+$ ]]; then
                echo -e "${ROJO}❌ ERROR: Porfavor introduce solo numeros enteros ❌${NEUTRO}"
                continue
            else
                echo "Ingreso: $cantidad, $concepto" >> $archivoMovimientos
                saldo=$(( saldo + cantidad ))
                echo -e "${VERDE}💵 ¡El ingreso se ha añadido con exito! 💵${NEUTRO}"
            fi
        ;;

        2)

            echo -e "${ROJO}========Nuevo Registro========${NEUTRO}"
            read -p "Introduce la cantidad (numeros enteros): " cantidad
            read -p "Introduce el concepto (ej: cine, comida...): " concepto
            
            
            if [[ ! $cantidad =~ ^[0-9]+$ ]]; then
                echo -e "${ROJO}❌ ERROR: Porfavor introduce solo numeros enteros ❌${NEUTRO}"
                continue
            else
                
                echo "Gasto: $cantidad, $concepto" >> $archivoMovimientos
                saldo=$(( saldo - cantidad ))
                echo -e "${ROJO}😁 El gasto se ha añadido con exito 😁${NEUTRO}"
            fi
        ;;

        3)

            echo "$saldo" > "$archivoSaldo"

            echo -e "${VERDE}========== Registro de movimientos y saldo ==========${NEUTRO}"

            if [ -s "$archivoMovimientos" ]; then
                        cat "$archivoMovimientos"
                    else
                        echo "(No hay movimientos registrados)"
            fi
            echo "---------------------"
            echo -e "SALDO ACTUAL: ${AZUL}$saldo${NEUTRO}"
            echo "===================================================="
        ;;

        4)
            > "$archivoMovimientos"
            echo "0" >> "$archivoSaldo"
            saldo=0
            echo -e "${VERDE}El historial y saldo han sido reseteados.${NEUTRO}"
        ;;

        5)            
            echo "$saldo" > "$archivoSaldo"
            echo "💵😁¡Espero que estes cumpliendo tus metas financieras! 😁💵"
            exit 0
        ;;

        *)
        echo "Opcion no valida, introduzca una opcion valida porfavor"
        ;;
    esac
done