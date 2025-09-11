Funcion total <- CalcularTiempoTotal(tiempos, n)
    Definir i Como Entero
    total <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        total <- total + tiempos[i]
    FinPara
FinFuncion
SubProceso GuardarTiempos(tiempos, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Ingrese tiempo parcial del tramo ", i, " (en horas): "
        Leer tiempos[i]
    FinPara
FinSubProceso
SubProceso ModificarTiempo(tiempos, n)
    Definir pos Como Entero
    Escribir "Ingrese el tramo a modificar (1..", n, "): "
    Leer pos
    Si pos >= 1 Y pos <= n Entonces
        Escribir "Nuevo tiempo (en horas): "
        Leer tiempos[pos]
    SiNo
        Escribir "Tramo inválido."
    FinSi
FinSubProceso
SubProceso MostrarTiempos(tiempos, n)
    Definir i Como Entero
    Escribir "Tiempos parciales registrados:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Tramo ", i, ": ", tiempos[i], " horas"
    FinPara
FinSubProceso
Proceso Ejercicio15_ARRAY
    Definir opcion, n Como Entero
    Dimension tiempos[100]
    Definir total Como Real
    n <- 0
    Repetir
        Escribir "TIEMPO DE VIAJE"
        Escribir "1. Guardar tiempos parciales"
        Escribir "2. Modificar tiempo de un tramo"
        Escribir "3. Mostrar tiempos"
        Escribir "4. Calcular tiempo total de viaje"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
			Escribir "¿Cuántos tramos desea ingresar?"
			Leer n
			GuardarTiempos(tiempos, n)
            2:
			ModificarTiempo(tiempos, n)
            3:
			MostrarTiempos(tiempos, n)
            4:
			total <- CalcularTiempoTotal(tiempos, n)
			Escribir "El tiempo total de viaje es: ", total, " horas"
            5:
			Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción no válida."
        FinSegun
    Hasta Que opcion = 5
FinProceso