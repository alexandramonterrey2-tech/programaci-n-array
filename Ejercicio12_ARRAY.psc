Funcion total <- CalcularTotal(calorias, n)
    Definir i Como Entero
    total <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        total <- total + calorias[i]
    FinPara
FinFuncion
SubProceso GuardarCalorias(calorias, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Ingrese calorías consumidas el día ", i, ": "
        Leer calorias[i]
    FinPara
FinSubProceso
SubProceso ModificarCalorias(calorias, n)
    Definir dia Como Entero
    Escribir "Ingrese el día a modificar (1..", n, "): "
    Leer dia
    Si dia >= 1 Y dia <= n Entonces
        Escribir "Nueva cantidad de calorías para el día ", dia, ": "
        Leer calorias[dia]
    SiNo
        Escribir "Día inválido."
    FinSi
FinSubProceso
SubProceso MostrarCalorias(calorias, n)
    Definir i Como Entero
    Escribir "Calorías registradas:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Día ", i, ": ", calorias[i], " calorías"
    FinPara
FinSubProceso
Proceso Ejercicio12_ARRAY
    Definir opcion, n Como Entero
    Dimension calorias[7]   
    Definir total Como Real
    n <- 7
    Repetir
        Escribir "MENÚ CALORÍAS"
        Escribir "1. Guardar calorías de la semana"
        Escribir "2. Modificar calorías de un día"
        Escribir "3. Mostrar calorías"
        Escribir "4. Calcular total de calorías de la semana"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
			caso: 1:
					GuardarCalorias(calorias, n)
				caso: 2:
						ModificarCalorias(calorias, n)
					caso: 3:
							MostrarCalorias(calorias, n)
						caso: 4:
								total <- CalcularTotal(calorias, n)
								Escribir "El total de calorías de la semana es: ", total
							caso: 5:
									Escribir "Saliendo del programa..."
								De Otro Modo:
									Escribir "Opción no válida."
							FinSegun
						Hasta Que opcion = 5
FinProceso