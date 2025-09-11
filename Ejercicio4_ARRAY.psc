Funcion total <- CalcularTotal(precios, cantidades, subtotales, n)
    Definir i Como Entero
    total <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        subtotales[i] <- precios[i] * cantidades[i]
        total <- total + subtotales[i]
    FinPara
FinFuncion
Funcion descuento <- CalcularDescuento(total, porcentaje)
    descuento <- total * (porcentaje / 100)
FinFuncion
SubProceso GuardarProductos(precios, cantidades, n)
	Definir i Como Entero
    Escribir "¿ Cuántos productos desea ingresar?"
    Leer n
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Producto ", i, ":"
        Escribir "   Ingrese  precio unitario: "
        Leer precios[i]
        Escribir "   Ingrese cantidad: "
        Leer cantidades[i]
    FinPara
FinSubProceso
SubProceso ModificarProducto(precios, cantidades, n)
    Definir i Como Entero
    Escribir " Ingrese número de producto a modificar (1..", n, "): "
    Leer i
    Escribir " precio unitario nuevo : "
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
Proceso Ejercicio4_ARRAY
    Definir opcion, n Como Entero
    Dimension  precios[100], cantidades[100], subtotales[100] 
    Definir total, porcentaje, descuento, precioFinal Como Real
    n <- 0
    Repetir
        Escribir "----DESCUENTO----"
        Escribir "1. Guardar productos"
        Escribir "2. Modificar producto"
        Escribir "3. Mostrar productos"
        Escribir "4. Calcular total con descuento"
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
                total <- CalcularTotal(precios, cantidades, subtotales, n)
                Escribir "Ingrese el porcentaje de descuento (%): "
                Leer porcentaje
                descuento <- CalcularDescuento(total, porcentaje)
                precioFinal <- total - descuento
                Escribir "Total sin descuento: ", total
                Escribir "Descuento aplicado (", porcentaje, "%): ", descuento
                Escribir "Precio final: ", precioFinal
            5:
                Escribir "Saliendo del programa..."
				
			De Otro Modo:
                Escribir "Opción no válida"
        FinSegun
    Hasta Que opcion = 5
FinProceso
