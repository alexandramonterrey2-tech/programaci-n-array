Funcion total <- CalcularTotal(consumos, n)
    Definir i Como Entero
    total <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        total <- total + consumos[i]
    FinPara
FinFuncion
SubProceso GuardarConsumos(consumos, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Ingrese el valor del servicio ", i, ": "
        Leer consumos[i]
    FinPara
FinSubProceso
SubProceso ModificarConsumo(consumos, n)
    Definir pos Como Entero
    Escribir "Ingrese el número de servicio a modificar (1..", n, "): "
    Leer pos
    Si pos >= 1 Y pos <= n Entonces
        Escribir "Nuevo valor del servicio ", pos, ": "
        Leer consumos[pos]
    SiNo
        Escribir "Servicio inválido."
    FinSi
FinSubProceso
SubProceso MostrarConsumos(consumos, n)
    Definir i Como Entero
    Escribir "Servicios registrados:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Servicio ", i, ": ", consumos[i]
    FinPara
FinSubProceso
Proceso Ejercicio16_ARRAY
    Definir opcion, n Como Entero
    Dimension consumos[5]
    Definir total Como Real
    n <- 0
    Repetir
        Escribir " MENÚ SERVICIOS "
        Escribir "1. Guardar servicios"
        Escribir "2. Modificar un servicio"
        Escribir "3. Mostrar servicios"
        Escribir "4. Calcular total a pagar"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
			Escribir "¿Cuántos servicios desea ingresar?"
			Leer n
			GuardarConsumos(consumos, n)
            2:
			ModificarConsumo(consumos, n)
            3:
			MostrarConsumos(consumos, n)
            4:
			total <- CalcularTotal(consumos, n)
			Escribir "El total a pagar por servicios es: ", total
            5:
			Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción no válida."
        FinSegun
    Hasta Que opcion = 5
FinProceso
