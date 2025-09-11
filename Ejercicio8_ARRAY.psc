Funcion neta <- CalcularGanancia(ingresos, gastos, n)
    Definir i Como Entero
    Definir totalIngresos, totalGastos Como Real
    totalIngresos <- 0
    totalGastos <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        totalIngresos <- totalIngresos + ingresos[i]
        totalGastos <- totalGastos + gastos[i]
    FinPara
    neta <- totalIngresos - totalGastos
FinFuncion
SubProceso GuardarDatos(ingresos, gastos, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Registro ", i, ":"
        Escribir "   Ingrese ingreso: "
        Leer ingresos[i]
        Escribir "   Ingrese gasto: "
        Leer gastos[i]
    FinPara
FinSubProceso
SubProceso ModificarDato(ingresos, gastos, n)
    Definir pos Como Entero
    Escribir "Ingrese número de registro a modificar (1..", n, "): "
    Leer pos
    Si pos >= 1 Y pos <= n Entonces
        Escribir "Nuevo ingreso: "
        Leer ingresos[pos]
        Escribir "Nuevo gasto: "
        Leer gastos[pos]
    SiNo
        Escribir "Registro inválido."
    FinSi
FinSubProceso
SubProceso MostrarDatos(ingresos, gastos, n)
    Definir i Como Entero
    Escribir "Ingresos y gastos registrados:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Registro ", i, " -> Ingreso: ", ingresos[i], " | Gasto: ", gastos[i]
    FinPara
FinSubProceso
Proceso Ejercicio8_ARRAY
    Definir opcion, n Como Entero
    Dimension ingresos[10], gastos[10]
    Definir neto Como Real
    n <- 0
    Repetir
        Escribir "-----GANANCIA NETA-----"
        Escribir "1. Guardar ingresos y gastos"
        Escribir "2. Modificar registro"
        Escribir "3. Mostrar registros"
        Escribir "4. Calcular ganancia neta"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
                Escribir "¿Cuántos registros desea ingresar?"
                Leer n
                GuardarDatos(ingresos, gastos, n)
            2:
                ModificarDato(ingresos, gastos, n)
            3:
                MostrarDatos(ingresos, gastos, n)
            4:
                neto <- CalcularGanancia(ingresos, gastos, n)
                Escribir "La ganancia neta es: ", neto
            5:
                Escribir "Saliendo..."
            De Otro Modo:
                Escribir "Opción no válida."
        FinSegun
    Hasta Que opcion = 5
FinProceso