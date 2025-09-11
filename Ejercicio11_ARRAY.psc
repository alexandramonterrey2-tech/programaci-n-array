Funcion imc <- CalcularIMC(peso, altura)
    imc <- peso / (altura * altura)
FinFuncion
SubProceso GuardarDatos(pesos, alturas, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Persona ", i, ":"
        Escribir "   Ingrese peso (kg): "
        Leer pesos[i]
        Escribir "   Ingrese altura (m): "
        Leer alturas[i]
    FinPara
FinSubProceso
SubProceso ModificarDato(pesos, alturas, n)
    Definir pos Como Entero
    Escribir "Ingrese el número de persona a modificar (1..", n, "): "
    Leer pos
    Si pos >= 1 Y pos <= n Entonces
        Escribir "Nuevo peso (kg): "
        Leer pesos[pos]
        Escribir "Nueva altura (m): "
        Leer alturas[pos]
    SiNo
        Escribir "Persona inválida."
    FinSi
FinSubProceso
SubProceso MostrarDatos(pesos, alturas, n)
    Definir i Como Entero
    Escribir "Datos registrados:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Persona ", i, " -> Peso: ", pesos[i], " kg | Altura: ", alturas[i], " m"
    FinPara
FinSubProceso
SubProceso CalcularYMostrarIMC(pesos, alturas, n)
    Definir i Como Entero
    Definir valor Como Real
    Para i<-1 Hasta n Con Paso 1 Hacer
        valor <- CalcularIMC(pesos[i], alturas[i])
        Escribir "Persona ", i, " -> IMC: ", valor
    FinPara
FinSubProceso
Proceso Ejercicio11_ARRAY
    Definir opcion, n Como Entero
    Dimension pesos[2], alturas[2]
    n <- 2 
    Repetir
        Escribir "IMC"
        Escribir "1. Guardar datos de las personas"
        Escribir "2. Modificar datos de una persona"
        Escribir "3. Mostrar datos"
        Escribir "4. Calcular y mostrar IMC"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            caso: 1:
					GuardarDatos(pesos, alturas, n)
			caso: 2:
					ModificarDato(pesos, alturas, n)
			caso: 3:
					MostrarDatos(pesos, alturas, n)
			caso: 4:
					CalcularYMostrarIMC(pesos, alturas, n)
			caso:5:
					Escribir "Saliendo del programa..."
			De Otro Modo:
			Escribir "Opción no válida."
			FinSegun
			Hasta Que opcion = 5
FinProceso