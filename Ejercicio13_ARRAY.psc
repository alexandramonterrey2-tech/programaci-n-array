Funcion velocidad <- CalcularVelocidad(distancia, tiempo)    
    velocidad <- distancia / tiempo
FinFuncion
SubProceso GuardarDatos(distancias, tiempos, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Carro ", i, ":"
        Escribir "   Ingrese distancia recorrida (km): "
        Leer distancias[i]
        Escribir "   Ingrese tiempo (horas): "
        Leer tiempos[i]
    FinPara
FinSubProceso
SubProceso ModificarDato(distancias, tiempos, n)
    Definir pos Como Entero
    Escribir "Ingrese el número de carro a modificar (1..", n, "): "
    Leer pos
    Si pos >= 1 Y pos <= n Entonces
        Escribir "Nueva distancia (km): "
        Leer distancias[pos]
        Escribir "Nuevo tiempo (horas): "
        Leer tiempos[pos]
    SiNo
        Escribir "Carro inválido."
    FinSi
FinSubProceso
SubProceso MostrarDatos(distancias, tiempos, n)
    Definir i Como Entero
    Escribir "Datos registrados:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Carro ", i, " -> Distancia: ", distancias[i], " km | Tiempo: ", tiempos[i], " h"
    FinPara
FinSubProceso
SubProceso CalcularYMostrarVelocidades(distancias, tiempos, n)
    Definir i Como Entero
    Definir v, suma Como Real
    suma <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        v <- CalcularVelocidad(distancias[i], tiempos[i])
        suma <- suma + v
        Escribir "Carro ", i, " -> Velocidad: ", v, " km/h"
    FinPara
    Escribir "Promedio de velocidades: ", suma / n, " km/h"
FinSubProceso
Proceso Ejercicio13_ARRAY
    Definir opcion, n Como Entero
    Dimension distancias[2], tiempos[2]
    n <- 2   
    Repetir
        Escribir "-----PROMEDIO DE VELOCIDAD-----"
        Escribir "1. Guardar datos de los carros"
        Escribir "2. Modificar datos de un carro"
        Escribir "3. Mostrar datos"
        Escribir "4. Calcular velocidades y promedio"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
			caso: 1:
				GuardarDatos(distancias, tiempos, n)
			caso: 2:
				ModificarDato(distancias, tiempos, n)
			caso:  3:
				MostrarDatos(distancias, tiempos, n)
			caso:  4:
				CalcularYMostrarVelocidades(distancias, tiempos, n)
			caso:  5:
				Escribir "Saliendo del programa..."
			De Otro Modo:
				Escribir "Opción no válida."
			FinSegun
			Hasta Que opcion = 5
FinProceso