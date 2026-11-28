
; ==========================================================
; Instituto Tecnologico de Culiacan - TecNM
; Carrera: Ingenieria en Sistemas Computacionales
; Materia: Lenguajes de Interfaz
; Unidad: 4 - Programacion de dispositivos
; Practica 2: Programacion hibrida entre C y ensamblador
; Alumno: Marco Antonio Rodriguez Diaz
; Numero de control: 23170308
; Docente: Dr. Jose Luis Medina Jimenez
; Fecha: 27/11/2026
; ==========================================================

INCLUDE Irvine32.inc ;Incluye la libreria de Irvine32 para poder utilizar sus funciones

option casemap:none ;Utlizamos esta opcion para que reconozca mayusculas y minusculas en los nombres de las variables y procedimientos

.data
.code

;PUBLIC permite utilizar este procedimiento desde otro modulo
sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD ;Utilizamos SDWORD para indicar que los argumentos son de 4 bytes (32 bits)

    mov eax, primero ;Movemos el primer valor a EAX
    add eax, segundo ;Sumamos el segundo valor a EAX

    ret ;Regresa al programa en C y limpia los argumentos de la pila usando STDCALL

sumar ENDP ;Finalizamos el procedimiento sumar

END ;Significa el final del archivo de codigo fuente
