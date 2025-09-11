Funcion promedio <- CalcularPromedio(notas, A, B)
	Definir i, R Como Entero
    Definir suma Como Real
    suma <- 0
    Para i<-1 Hasta A Con Paso 1 Hacer
        Para R<-1 Hasta c Con Paso 1 Hacer
            suma <- suma + notas[i,R]
        FinPara
    FinPara
    promedio <- suma / (A * B)
FinFuncion
SubProceso GuardarNotas(notas,A,B)
    Definir i, R Como Entero
    Para i<-1 Hasta A Con Paso 1 Hacer
        Escribir "Materia ", i, ":"
        Para j<-1 Hasta c Con Paso 1 Hacer
            Escribir "Ingrese nota ", R, ": "
            Leer notas[i,R]
        FinPara
    FinPara
FinSubProceso
SubProceso ModificarNota(notas,A,B)
    Definir i, R Como Entero
    Escribir "Ingrese materia (1",A, "): "
    Leer i
    Escribir "Ingrese número de nota (1",B, "): "
    Leer R
    Escribir "Nuevo valor: "
    Leer notas[i,R]
FinSubProceso

SubProceso MostrarNotas(notas,A,B)
    Definir i, R Como Entero
    Para i<-1 Hasta A Con Paso 1 Hacer
        Escribir "Materia ", i, ":"
        Para j<-1 Hasta c Con Paso 1 Hacer
            Escribir "   Nota ", R, ": ", notas[i,R]
        FinPara
    FinPara
FinSubProceso
Proceso Ejercicio2_ARRAY
    Definir opcion Como Entero
    Dimension  notas[3,3] 
    Definir A, B Como Entero
    Definir resultado Como Real
    A <- 3
    B <- 3
    Repetir
        Escribir "PROMEDIO DE NOTAS"
        Escribir "1. Guardar notas"
        Escribir "2. Modificar nota"
        Escribir "3. Mostrar notas"
        Escribir "4. Calcular promedio general"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
                Guardarnotas(notas,A,B)
            2:
                Modificarnota(notas,A,B)
            3:
                Mostrarnotas(notas,A,B)
            4:
                resultado <- CalcularPromedio(notas,A,B)
                Escribir "El promedio general es: ", resultado
            5:
                Escribir "Saliendo del programa."
            De Otro Modo:
                Escribir "Opción no válida"
        FinSegun
    Hasta Que opcion = 5
	FinProceso