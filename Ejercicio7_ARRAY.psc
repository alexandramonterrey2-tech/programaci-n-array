Funcion total <- CalcularTotalVentas(ventas, n)
    Definir i Como Entero
    total <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        total <- total + ventas[i]
    FinPara
FinFuncion
SubProceso GuardarVentas(ventas, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Ingrese ventas del día ", i, ": "
        Leer ventas[i]
    FinPara
FinSubProceso
SubProceso ModificarVenta(ventas, n)
    Definir dia Como Entero
    Escribir "Ingrese el día a modificar (1..", n, "): "
    Leer dia
    Si dia >= 1 Y dia <= n Entonces
        Escribir "Nueva venta para el día ", dia, ": "
        Leer ventas[dia]
    SiNo
        Escribir "Día inválido."
    FinSi
FinSubProceso
SubProceso MostrarVentas(ventas, n)
    Definir i Como Entero
    Escribir "Ventas diarias registradas:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Día ", i, ": ", ventas[i]
    FinPara
FinSubProceso
Proceso Ejercicio7_ARRAY
    Definir opcion, n Como Entero
    Dimension ventas[7]  
    Definir total Como Real
    n <- 7
    Repetir
        Escribir "===VENTAS SEMANALES==="
        Escribir "1. Guardar ventas de la semana"
        Escribir "2. Modificar venta de un día"
        Escribir "3. Mostrar ventas"
        Escribir "4. Calcular total de ventas"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
                GuardarVentas(ventas, n)
            2:
                ModificarVenta(ventas, n)
            3:
                MostrarVentas(ventas, n)
            4:
                total <- CalcularTotalVentas(ventas, n)
                Escribir "El total de ventas de la semana es: ", total
            5:
                Escribir "Saliendo..."
            De Otro Modo:
                Escribir "Opción no válida."
        FinSegun
    Hasta Que opcion = 5
FinProceso