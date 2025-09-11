Funcion total <- CalcularCosto(horas, tarifas, n)
    Definir i Como Entero
    total <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        total <- total + (horas[i] * tarifas[i])
    FinPara
FinFuncion
SubProceso GuardarDatos(horas, tarifas, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Registro ", i, ":"
        Escribir "   Ingrese horas trabajadas: "
        Leer horas[i]
        Escribir "   Ingrese tarifa por hora: "
        Leer tarifas[i]
    FinPara
FinSubProceso
SubProceso ModificarDato(horas, tarifas, n)
    Definir pos Como Entero
    Escribir "Ingrese el número de registro a modificar (1..", n, "): "
    Leer pos
    Si pos >= 1 Y pos <= n Entonces
        Escribir "Nuevas horas trabajadas: "
        Leer horas[pos]
        Escribir "Nueva tarifa por hora: "
        Leer tarifas[pos]
    SiNo
        Escribir "Registro inválido."
    FinSi
FinSubProceso
SubProceso MostrarDatos(horas, tarifas, n)
    Definir i Como Entero
    Escribir "Registros de trabajo:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Registro ", i, " -> Horas: ", horas[i], " | Tarifa: ", tarifas[i]
    FinPara
FinSubProceso
Proceso Ejercicio10_ARRAY
    Definir opcion, n Como Entero
    Dimension horas[10], tarifas[10]
    Definir total Como Real
    n <- 0
    Repetir
        Escribir "COSTO HORAS TRABAJADAS"
        Escribir "1. Guardar registros"
        Escribir "2. Modificar registro"
        Escribir "3. Mostrar registros"
        Escribir "4. Calcular costo total"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
			caso: 1:
				Escribir "¿Cuántos registros desea ingresar?"
				Leer n
				GuardarDatos(horas, tarifas, n)
			caso:2:
				ModificarDato(horas, tarifas, n)
			caso:3:
				MostrarDatos(horas, tarifas, n)
			caso: 4:
					total <- CalcularCosto(horas, tarifas, n)
					Escribir "El costo total es: ", total
			caso:5:
					Escribir "Saliendo del programa..."
			De Otro Modo:
					Escribir "Opción no válida."
			FinSegun
			Hasta Que opcion = 5
FinProceso