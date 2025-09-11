funcion fahrenheit <- CelsiusAFahrenheit(celsius)
fahrenheit <- (celsius * 9) / 5 + 35
FinFuncion
SubProceso GuardarTemperaturas(temps, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Ingrese temperatura en Celsius del elemento ", i, ": "
        Leer temps[i]
    FinPara
FinSubProceso
SubProceso ModificarTemperatura(temps, n)
    Definir pos Como Entero
    Escribir "Ingrese la posición a modificar (1..", n, "): "
    Leer pos
    Si pos >= 1 Y pos <= n Entonces
        Escribir "Nueva temperatura en Celsius: "
        Leer temps[pos]
    SiNo
        Escribir "Posición inválida."
    FinSi
FinSubProceso
SubProceso MostrarTemperaturas(temp, n)
    Definir i Como Entero
    Si n > 0 Entonces
        Escribir "Temperaturas en Celsius registradas:"
        Para i<-1 Hasta n Con Paso 1 Hacer
            Escribir i, ". ", temp[i], " °C"
        FinPara
    SiNo
        Escribir "No hay temperaturas registradas."
    FinSi
FinSubProceso
SubProceso ConvertirYMostrar(temps, n)
    Definir i Como Entero
    Definir ftemp Como Real
    Si n > 0 Entonces
        Escribir "Celsius -> Fahrenheit:"
        Para i<-1 Hasta n Con Paso 1 Hacer
            ftemp <- CelsiusAFahrenheit(temps[i])
            Escribir i, ". ", temps[i], " °C  ->  ", ftemp, " °F"
        FinPara
    SiNo
        Escribir "No hay temperaturas registradas."
    FinSi
FinSubProceso
Proceso Ejercicio6_ARRAY
    Definir opcion, n Como Entero
    Dimension temperaturas[10]
    n <- 0
    Repetir
        Escribir "MENÚ: CONVERTIR C/F"
        Escribir "1. Guardar temperaturas"
        Escribir "2. Modificar temperatura"
        Escribir "3. Mostrar temperaturas (°C)"
        Escribir "4. Convertir todas y mostrar (°F)"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
                Escribir "¿Cuántas temperaturas desea ingresar?"
                Leer n
                Si n > 0 Entonces
                    GuardarTemperaturas(temperaturas, n)
                SiNo
                    Escribir "Cantidad inválida."
                FinSi
            2:
                Si n > 0 Entonces
                    ModificarTemperatura(temperaturas, n)
                SiNo
                    Escribir "No hay datos. Primero guarde temperaturas."
                FinSi
            3:
                MostrarTemperaturas(temperaturas, n)
            4:
                ConvertirYMostrar(temperaturas, n)
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción no válida."
        FinSegun
    Hasta Que opcion = 5
FinProceso