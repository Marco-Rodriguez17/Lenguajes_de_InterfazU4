
; ==========================================================
; Instituto Tecnologico de Culiacan - TecNM
; Carrera: Ingenieria en Sistemas Computacionales
; Materia: Lenguajes de Interfaz
; Unidad: 4 - Programacion de dispositivos
; Practica 1: Posicionamiento del cursor y cambio de colores
; Alumno: Marco Antonio Rodriguez Diaz
; Numero de control: 23170308
; Docente: Dr. Jose Luis Medina Jimenez
; Horario: 10:00 a 11:00 am
; Fecha: 27/11/2026
; ==========================================================

INCLUDE Irvine32.inc ;incluye la libreria de Irvine32.inc

.data ;Aqui se declaran las variables y los datos que se van a utilizar

    aviso BYTE "Presiona una tecla para avanzar.", 0 ;Creamos un mensaje de aviso para el usuario
    textoInicial BYTE "ABCD", 0 ;Creamos un mensaje de texto inicial para el usuario
    reemplazo BYTE "XY", 0 ;Creamos un mensaje de texto de reemplazo para el usuario

.code ;Aqui se escribe el codigo del programa

main PROC ;Inicio del procedimiento principal

    ;manipulacion de color de consola y texto
    mov eax, yellow + (blue * 16) ;Amarillo para el texto y azul para el fondo
    call SetTextColor ;Llamamos a la funcion SetTextColor para cambiar el color del texto y el fondo de la consola
    call Clrscr ;Llamamos a la funcion Clrscr para limpiar la pantalla de la consola

    mov edx, OFFSET aviso ;Cargamos la direccion del mensaje de aviso en EDX
    call WriteString ;Llamamos a la funcion WriteString para mostrar el mensaje de aviso en la consola
    call ReadChar ;Llamamos a la funcion ReadChar para esperar a que el usuario presione una tecla

    mov dl, 60 ;desplazamiento de columnas
    mov dh, 2 ;desplazamiento de filas
    call Gotoxy ;Llamamos a la funcion Gotoxy para mover el cursor a la posicion especificada

    mov edx, OFFSET textoInicial ;Cargamos la direccion del mensaje de texto inicial en EDX
    call WriteString ;Llamamos a la funcion WriteString para mostrar el mensaje de texto inicial en la consola
    call ReadChar ;Llamamos a la funcion ReadChar para esperar a que el usuario presione una tecla

    mov dl, 61 ;desplazamiento de columnas
    mov dh, 2 ;desplazamiento de filas
    call Gotoxy ;Llamamos a la funcion Gotoxy para mover el cursor a la posicion especificada

    mov eax, black + (cyan * 16) ;Movemos el color de fondo a cyan y el color del texto a negro
    call SetTextColor ;Llamamos a la funcion SetTextColor para cambiar el color del texto y el fondo de la consola
    call ReadChar ;Llamamos a la funcion ReadChar para esperar a que el usuario presione una tecla

    mov edx, OFFSET reemplazo ;Cargamos la direccion del mensaje de reemplazo en EDX
    call WriteString ;Llamamos a la funcion WriteString para mostrar el mensaje de reemplazo en la consola
    call ReadChar ;Llamamos a la funcion ReadChar para esperar a que el usuario presione una tecla

    mov eax, yellow + (blue * 16) ;Movemos el color de fondo a azul y el color del texto a amarillo
    call SetTextColor ;Llamamos a la funcion SetTextColor para cambiar el color del texto y el fondo de la consola

    exit ;Finalizamos el programa

main ENDP ;Termina el procedimiento principal

END main ;Termina el programa
