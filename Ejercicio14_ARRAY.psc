Funcion subtotal <- CalcularSubtotal(unidades, precio)
    subtotal <- unidades * precio
FinFuncion
Funcion totalGeneral <- CalcularTotal(subtotales, n)
    Definir i Como Entero
    totalGeneral <- 0
    Para i<-1 Hasta n Con Paso 1 Hacer
        totalGeneral <- totalGeneral + subtotales[i]
    FinPara
FinFuncion
SubProceso GuardarProductos(unidades, precios, n)
    Definir i Como Entero
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Producto ", i, ":"
        Escribir "  Ingrese unidades vendidas: "
        Leer unidades[i]
        Escribir "  Ingrese precio unitario: "
        Leer precios[i]
    FinPara
FinSubProceso
SubProceso ModificarProducto(unidades, precios, n)
    Definir pos Como Entero
    Escribir "Ingrese el número de producto a modificar (1..", n, "): "
    Leer pos
    Si pos >= 1 Y pos <= n Entonces
        Escribir "  Nuevas unidades vendidas: "
        Leer unidades[pos]
        Escribir "  Nuevo precio unitario: "
        Leer precios[pos]
    SiNo
        Escribir "Producto inválido."
    FinSi
FinSubProceso
SubProceso MostrarProductos(unidades, precios, n)
    Definir i Como Entero
    Escribir "Productos registrados:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        Escribir "Producto ", i, " -> Unidades: ", unidades[i], " | Precio unit.: ", precios[i]
    FinPara
FinSubProceso
SubProceso CalcularYMostrarTotales(unidades, precios, subtotales, n)
    Definir i Como Entero
    Definir total Como Real
    total <- 0
    Escribir "Subtotales por producto:"
    Para i<-1 Hasta n Con Paso 1 Hacer
        subtotales[i] <- CalcularSubtotal(unidades[i], precios[i])
        Escribir "Producto ", i, " -> Unidades: ", unidades[i], " | Precio: ", precios[i], " | Subtotal: ", subtotales[i]
        total <- total + subtotales[i]
    FinPara
    Escribir "Total a pagar por los ", n, " productos: ", total
FinSubProceso
Proceso Ejercicio14_ARRAY
    Definir opcion, n, guardado Como Entero
    Dimension unidades[3], precios[3], subtotales[3]
    n <- 3
    guardado <- 0   
	
    Repetir
        Escribir "MENÚ"
        Escribir "1. Guardar datos de los 3 productos"
        Escribir "2. Modificar datos de un producto"
        Escribir "3. Mostrar productos"
        Escribir "4. Calcular subtotales y total a pagar"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
			caso: 1:
				GuardarProductos(unidades, precios, n)
				guardado <- 1
			caso: 2:
				Si guardado = 1 Entonces
				ModificarProducto(unidades, precios, n)
				SiNo
				Escribir "Primero debe guardar los datos (opción 1)."
				FinSi
			caso: 3:
				Si guardado = 1 Entonces
				MostrarProductos(unidades, precios, n)
				SiNo
				Escribir "No hay datos guardados. Use la opción 1."
				FinSi
			caso:  4:
				Si guardado = 1 Entonces
				CalcularYMostrarTotales(unidades, precios, subtotales, n)
				SiNo
				Escribir "No hay datos para calcular. Primero guarde los productos."
				FinSi
			caso:  5:
				Escribir "Saliendo del programa ..."
				De Otro Modo:
				Escribir "Opción no válida."
				FinSegun
				Hasta Que opcion = 5
FinProceso