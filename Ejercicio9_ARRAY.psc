Funcion edad <- CalcularEdad(diaN, mesN, anualN, diaA, mesA, anualA)
    edad <- anioA - anioN
    Si (mesA < mesN) O (mesA = mesN Y diaA < diaN) Entonces
        edad <- edad - 1
    FinSi
FinFuncion
SubProceso GuardarFechas(diaN, mesN, anualN, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Persona ", i, ":"
        Escribir "   Ingrese día de nacimiento: "
        Leer diaN[i]
        Escribir "   Ingrese mes de nacimiento: "
        Leer mesN[i]
        Escribir "   Ingrese año de nacimiento: "
        Leer anualN[i]
    FinPara
FinSubProceso
SubProceso ModificarFecha(diaN, mesN, anualN, n)
    Definir pos Como Entero
    Escribir "Ingrese número de persona a modificar (1..", n, "): "
    Leer pos
    Si pos >= 1 Y pos <= n Entonces
        Escribir "Nueva fecha para la persona ", pos, ":"
        Escribir "   Día: "
        Leer diaN[pos]
        Escribir "   Mes: "
        Leer mesN[pos]
        Escribir "   Año: "
        Leer anualN[pos]
    SiNo
        Escribir "Posición inválida."
    FinSi
FinSubProceso
SubProceso MostrarFechas(diaN, mesN, anualN, n)
    Definir i Como Entero
    Escribir "Fechas de nacimiento registradas:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Persona ", i, " -> ", diaN[i], "/", mesN[i], "/", anualN[i]
    FinPara
FinSubProceso
SubProceso CalcularYMostrarEdades(diaN, mesN, anualN, n)
    Definir i, diaA, mesA, anioA, e Como Entero
    Escribir "Ingrese la fecha actual:"
    Escribir "  Día: "
    Leer diaA
    Escribir "  Mes: "
    Leer mesA
    Escribir "  Año: "
    Leer anualA
    Escribir "Edades (en años completos):"
    Para i<-1 Hasta n Con Paso 1 Hacer
        e <- CalcularEdad(diaN[i], mesN[i], anualN[i], diaA, mesA, anualA)
        Si e < 0 Entonces
            Escribir "Persona ", i, " -> Fecha de nacimiento mayor que la fecha actual (error)."
        SiNo
            Escribir "Persona ", i, " -> ", e, " años"
        FinSi
    FinPara
FinSubProceso
Proceso Ejercicio9_ARRAY
    Definir opcion, n, guardado Como Entero
    Dimension diaN[3], mesN[3], anioN[3]
    n <- 3                    
    guardado <- 0           
    Repetir
        Escribir "----- MENÚ: CALCULAR EDADES (3 PERSONAS) -----"
        Escribir "1. Guardar fechas de nacimiento (3 personas)"
        Escribir "2. Modificar fecha de una persona"
        Escribir "3. Mostrar fechas guardadas"
        Escribir "4. Calcular edades (pedir fecha actual)"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
                GuardarFechas(dia, mes, anual, n)
                guardado <- 1
            2:
                Si guardado = 1 Entonces
                    ModificarFecha(dia, mes, anual, n)
                SiNo
                    Escribir "No hay fechas guardadas. Primero seleccione la opción 1."
                FinSi
            3:
                Si guardado = 1 Entonces
                    MostrarFechas(dia, mes, anual, n)
                SiNo
                    Escribir "No hay fechas guardadas. Primero seleccione la opción 1."
                FinSi
            4:
                Si guardado = 1 Entonces
                    CalcularYMostrarEdades(dia, mes, anual, n)
                SiNo
                    Escribir "No hay fechas guardadas. Primero seleccione la opción 1."
                FinSi
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción no válida."
        FinSegun
    Hasta Que opcion = 5
FinProceso