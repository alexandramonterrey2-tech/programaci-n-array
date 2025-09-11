Funcion totalGeneral <- CalcularTotal(precios, cantidades, totales, n)
	Definir i Como Entero
    totalGeneral <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        totales[i] <- precios[i] * cantidades[i]
        totalGeneral <- totalGeneral + totales[i]
    FinPara
FinFuncioN
Funcion ivaGeneral <- CalcularIVA(totalGeneral, porcentaje)
	ivaGeneral <- totalGeneral * (porcentaje / 100)
FinFuncion
SubProceso GuardarProductos(precios, cantidades, n)
    Definir i Como Entero
    Escribir "¿Cuántos productos desea ingresar?"
    Leer n
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Producto ", i, ":"
        Escribir "   Ingrese precio unitario: "
        Leer precios[i]
        Escribir "   Ingrese cantidad: "
        Leer cantidades[i]
    FinPara
FinSubProceso
SubProceso ModificarProducto(precios, cantidades, n)
    Definir i Como Entero
    Escribir "Ingrese número de producto a modificar (1..", n, "): "
    Leer i
    Escribir "Nuevo precio unitario: "
    Leer precios[i]
    Escribir "Nueva cantidad: "
    Leer cantidades[i]
FinSubProceso

SubProceso MostrarProductos(precios, cantidades, n)
    Definir i Como Entero
    Escribir "Productos guardados:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Producto ", i, " -> Precio: ", precios[i], " | Cantidad: ", cantidades[i]
    FinPara
FinSubProceso
Proceso Ejercicio3_ARRAY
    Definir opcion, n Como Entero
    Dimension  precios[100], cantidades[100], totales[100] 
    Definir total, iva, porcentaje Como Real
    n <- 0
    Repetir
        Escribir "TOTAL / IVA"
        Escribir "1. Guardar productos"
        Escribir "2. Modificar producto"
        Escribir "3. Mostrar productos"
        Escribir "4. Calcular total con IVA"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
                GuardarProductos(precios, cantidades, n)
            2:
                ModificarProducto(precios, cantidades, n)
            3:
                MostrarProductos(precios, cantidades, n)
            4:
                total <- CalcularTotal(precios, cantidades, totales, n)
                Escribir "Ingrese el porcentaje de IVA (%): "
                Leer porcentaje
                iva <- CalcularIVA(total, porcentaje)
                Escribir "Total sin IVA: ", total
                Escribir "IVA (", porcentaje, "%): ", iva
                Escribir "Total con IVA: ", total + iva
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción no válida"
        FinSegun
    Hasta Que opcion = 5
FinProceso