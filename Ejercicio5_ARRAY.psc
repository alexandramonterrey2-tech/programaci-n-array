Funcion area <- Calculararea (base, altura)
    area <- base * altura
FinFuncion
SubProceso GuardarRectangulos(bases, alturas, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Rectángulo ", i, ":"
        Escribir "   Ingrese base: "
        Leer bases[i]
        Escribir "Ingrese altura: "
        Leer alturas[i]
    FinPara
FinSubProceso
SubProceso ModificarRectangulo(bases, alturas, n)
    Definir i Como Entero
    Escribir "Ingrese número de rectángulo a modificar (1..", n, "): "
    Leer i
    Escribir "Nueva base: "
    Leer bases[i]
    Escribir "Nueva altura: "
    Leer alturas[i]
FinSubProceso
SubProceso MostrarRectangulos(bases, alturas, n)
    Definir i Como Entero
    Escribir "Rectángulos guardados:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Rectángulo ", i, " -> Base: ", bases[i], " | Altura: ", alturas[i]
    FinPara
FinSubProceso
SubProceso CalcularAreasRectangulos(bases, alturas, n)
    Definir i Como Entero
    Escribir "Áreas calculadas:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Rectángulo ", i, " -> Área: ", CalcularArea(bases[i], alturas[i])
    FinPara
FinSubProceso
Proceso Ejercicio5_ARRAY
    Definir opcion, n Como Entero
    Dimension bases[100], alturas[100]
    n <- 0
    Repetir
        Escribir "======ÁREA DE RECTÁNGULOS======"
        Escribir "1. Guardar rectángulos"
        Escribir "2. Modificar rectángulo"
        Escribir "3. Mostrar rectángulos"
        Escribir "4. Calcular áreas"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
                Escribir "¡¿Cuántos rectángulos desea ingresar?!"
                Leer n
                GuardarRectangulos(bases, alturas, n)
            2:
                ModificarRectangulo(bases, alturas, n)
            3:
                MostrarRectangulos(bases, alturas, n)
            4:
                CalcularAreasRectangulos(bases, alturas, n)
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción no válida"
        FinSegun
    Hasta Que opcion = 5
FinProceso