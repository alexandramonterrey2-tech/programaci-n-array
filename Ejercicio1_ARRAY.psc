Funcion suma <- CalcularSuma(lista,num)
    Definir i Como Entero
    Definir suma Como Real
    suma <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        suma <- suma + lista[i]
    FinPara
FinFuncion
SubProceso GuardarDatos(lista,num)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Ingrese número ", i, ": "
        Leer lista[i]
    FinPara
FinSubProceso
SubProceso ModificarDato(lista,num)
    Definir pos Como Entero
    Escribir "Ingrese la posición a modificar (1!", num, "): "
    Leer pos
    Escribir "Nuevo valor: "
    Leer lista[pos]
FinSubProceso
SubProceso MostrarDatos(lista,num)
    Definir i Como Entero
    Escribir "Datos guardados:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir lista[i]
    FinPara
FinSubProceso
Proceso Ejercicio1_ARRAY
    Definir opcion, n Como Entero
    Dimension  lista[5] 
    Definir resultado Como Real
    n <- 5
    Repetir
        Escribir "--SUMAR 5 NÚMEROS--"
        Escribir "1. Guardar datos"
        Escribir "2. Modificar dato"
        Escribir "3. Mostrar datos"
        Escribir "4. Calcular suma"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
                GuardarDatos(lista,num)
            2:
                ModificarDato(lista,num)
            3:
                MostrarDatos(lista,num)
            4:
                resultado <- CalcularSuma(lista,num)
                Escribir "La suma de los números es: ", resultado
            5:
                Escribir "Saliendo del programa"
            De Otro Modo:
                Escribir "Opción no válida"
        FinSegun
    Hasta Que opcion = 5
FinProceso