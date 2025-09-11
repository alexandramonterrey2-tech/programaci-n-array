Funcion costo <- CalcularCosto(paginas, precio)
    costo <- paginas * precio
FinFuncion
SubProceso GuardarTrabajos(paginas, precios, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Trabajo ", i, ":"
        Escribir "   Ingrese número de páginas: "
        Leer paginas[i]
        Escribir "   Ingrese precio por página: "
        Leer precios[i]
    FinPara
FinSubProceso
SubProceso ModificarTrabajo(paginas, precios, n)
    Definir pos Como Entero
    Escribir "Ingrese el número de trabajo a modificar (1..", n, "): "
    Leer pos
    Si pos >= 1 Y pos <= n Entonces
        Escribir "Nuevo número de páginas: "
        Leer paginas[pos]
        Escribir "Nuevo precio por página: "
        Leer precios[pos]
    SiNo
        Escribir "Trabajo inválido."
    FinSi
FinSubProceso
SubProceso MostrarTrabajos(paginas, precios, n)
    Definir i Como Entero
    Escribir "Trabajos de impresión registrados:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Trabajo ", i, " -> Páginas: ", paginas[i], " | Precio/página: ", precios[i]
    FinPara
FinSubProceso
SubProceso CalcularYMostrarCostos(paginas, precios, n)
    Definir i Como Entero
    Definir costo, total Como Real
    total <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        costo <- CalcularCosto(paginas[i], precios[i])
        total <- total + costo
        Escribir "Trabajo ", i, " -> Costo: ", costo
    FinPara
    Escribir "Costo total de todos los trabajos: ", total
FinSubProceso
Proceso Ejercicio17_ARRAY
    Definir opcion, n Como Entero
    Dimension paginas[5], precios[5]
    n <- 0
    Repetir
        Escribir "COSTO DE IMPRESIÓN"
        Escribir "1. Guardar trabajos de impresión"
        Escribir "2. Modificar un trabajo"
        Escribir "3. Mostrar trabajos"
        Escribir "4. Calcular costo total de impresión"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
                Escribir "¿Cuántos trabajos de impresión desea ingresar?"
                Leer n
                GuardarTrabajos(paginas, precios, n)
            2:
                ModificarTrabajo(paginas, precios, n)
            3:
                MostrarTrabajos(paginas, precios, n)
            4:
                CalcularYMostrarCostos(paginas, precios, n)
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción no válida."
        FinSegun
    Hasta Que opcion = 5
FinProceso