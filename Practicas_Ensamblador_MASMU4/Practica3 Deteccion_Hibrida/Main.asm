
; ==========================================================
; Instituto Tecnologico de Culiacan - TecNM
; Carrera: Ingenieria en Sistemas Computacionales
; Materia: Lenguajes de Interfaz
; Unidad: 4 - Programacion de dispositivos
; Practica 3: Consulta de unidades y deteccion de nueva unidad
; Alumno: Marco Antonio Rodriguez Diaz
; Numero de control: 23170308
; Docente: Dr. Jose Luis Medina Jimenez
; Fecha: 27/11/2026
; ==========================================================

INCLUDE Irvine32.inc ;Incluye las funciones de Irvine32

GetLogicalDrives PROTO ;Funcion de Windows para consultar las unidades
INCLUDELIB kernel32.lib ;Biblioteca de Windows que contiene la funcion

.data ;Aqui se declaran las variables y los mensajes

    titulo BYTE "PRACTICA 3 - DETECCION DE UNIDADES", 0 ;creamos un mensaje para el titulo
    mensajeInicial BYTE "Unidades disponibles al iniciar: ", 0 ;creamos un mensaje para las unidades iniciales
    mensajeEspera BYTE "Esperando una nueva unidad... (ESC para salir)", 0 ;creamos un mensaje para indicar que se espera una nueva unidad
    mensajeNueva BYTE "Nueva unidad detectada: ", 0 ;creamos un mensaje para indicar que se detecto una nueva unidad
    mensajeError BYTE "Error al consultar las unidades.", 0 ;creamos un mensaje para indicar un error al consultar las unidades
    textoUnidad BYTE "A:", 0 ;Se cambia la letra al mostrar cada unidad

    mascaraAnterior DWORD 0 ;Guarda las unidades de la consulta anterior
    mascaraActual DWORD 0 ;Guarda las unidades de la consulta actual
    mascaraNuevas DWORD 0 ;Guarda solamente las unidades nuevas

.code ;Aqui se escribe el codigo del programa

main PROC ;Inicio del procedimiento principal

    call Clrscr ;Limpiamos la consola

    mov edx, OFFSET titulo ;movemos la direccion del mensaje del titulo a EDX
    call WriteString ;Mostramos el titulo
    call Crlf ;utilizamos Crlf para hacer un salto de linea
    call Crlf ;utilizamos Crlf para hacer un salto de linea

    call GetLogicalDrives ;Windows devuelve las unidades en EAX
    test eax, eax ;Si regresa cero, ocurrio un error
    jz errorConsulta ;Si la bandera de cero esta activada, saltamos a la etiqueta de errorConsulta

    mov mascaraAnterior, eax ;Guardamos las unidades que ya existen

    mov edx, OFFSET mensajeInicial ;movemos la direccion del mensaje de unidades iniciales a EDX
    call WriteString ;Llamamos a la funcion WriteString para mostrar el mensaje de unidades iniciales

    mov eax, mascaraAnterior ;Movemos la mascara de unidades a EAX para mostrar las letras de las unidades
    call mostrarUnidades ;Mostramos las letras de las unidades iniciales
    call Crlf ;utilizamos Crlf para hacer un salto de linea

    mov edx, OFFSET mensajeEspera ;movemos la direccion del mensaje de espera a EDX
    call WriteString ;Llamamos a la funcion WriteString para mostrar el mensaje de espera
    call Crlf ;utilizamos Crlf para hacer un salto de linea

revisarUnidades: ;Etiqueta para volver a consultar las unidades

    mov eax, 1000 ;Esperamos un segundo antes de volver a consultar
    call Delay ;Llamamos a la funcion Delay para esperar

    call ReadKey ;Revisamos si el usuario presiono una tecla
    jz consultar ;Si no presiono ninguna, seguimos revisando
    cmp al, 27 ;27 es la tecla ESC
    je terminar ;Hacemos un salto a la etiqueta terminar para finalizar el programa

consultar: ;Etiqueta para consultar las unidades disponibles

    call GetLogicalDrives ;Consultamos las unidades disponibles otra vez
    test eax, eax ;Si regresa cero, ocurrio un error
    jz errorConsulta ;hacemos un salto si la bandera de cero esta activada, saltamos a la etiqueta de errorConsulta

    mov mascaraActual, eax ;Guardamos la consulta actual de unidades

    mov ecx, mascaraAnterior ;Cargamos las unidades anteriores
    not ecx ;Invertimos sus bits para localizar las ausentes antes
    and eax, ecx ;Conservamos solo las unidades que aparecieron ahora

    mov mascaraNuevas, eax ;Guardamos las unidades nuevas en la variable correspondiente
    test eax, eax ;hacemos una prueba para ver si hay unidades nuevas
    jz actualizar ;Si no hay unidades nuevas, continuamos esperando

    mov edx, OFFSET mensajeNueva ;movemos la direccion del mensaje de nueva unidad a EDX
    call WriteString ;Llamamos a la funcion WriteString para mostrar el mensaje de nueva unidad

    mov eax, mascaraNuevas ;Movemos la mascara de unidades nuevas a EAX para mostrar las letras de las unidades
    call mostrarUnidades ;Mostramos la letra de cada unidad nueva

actualizar: ;Etiqueta para actualizar la consulta de unidades

    mov eax, mascaraActual ;Movemos la mascara de unidades actuales a EAX
    mov mascaraAnterior, eax ;La consulta actual pasa a ser la anterior
    jmp revisarUnidades ;Volvemos a consultar las unidades

errorConsulta: ;Etiqueta para mostrar un mensaje de error al consultar las unidades

    mov edx, OFFSET mensajeError ;movemos la direccion del mensaje de error a EDX
    call WriteString ;Llamamos a la funcion WriteString para mostrar el mensaje de error
    call Crlf ;utilizamos Crlf para hacer un salto de linea
    jmp revisarUnidades ;Intentamos consultar de nuevo

terminar: ;Etiqueta para finalizar el programa

    exit ;Finalizamos el programa

main ENDP ;finaliza el procedimiento principal

mostrarUnidades PROC USES EBX ESI ;Se utiliza USES para conservar los registros que utilizamos

    mov ebx, eax ;Copiamos la mascara de unidades recibida en EAX
    mov esi, 0 ;Comenzamos con el bit 0, que corresponde a A:

siguienteUnidad: ;Etiqueta para la siguiente unidad

    test ebx, 1 ;Hacemos una prueba para ver si el bit 0 esta activo
    jz avanzar ;Realizamos un salto si el bit 0 no esta activo, para avanzar al siguiente bit

    mov eax, esi ;Movemos el numero de bit a EAX
    add al, 'A' ;Convertimos el numero de bit en una letra
    mov textoUnidad, al ;Guardamos la letra de la unidad en la variable textoUnidad

    mov edx, OFFSET textoUnidad ;movemos la direccion de la variable textoUnidad a EDX
    call WriteString ;Mostramos la letra de la unidad y dos puntos

    mov al, ' ' ;Cargamos un espacio en AL
    call WriteChar ;Separamos las unidades con un espacio

avanzar: ;Etiqueta para avanzar al siguiente bit

    shr ebx, 1 ;Movemos el siguiente bit a la primera posicion
    inc esi ;Incrementamos el contador de bits
    cmp esi, 26 ;Hay 26 letras posibles: de A hasta Z
    jb siguienteUnidad ;Si no hemos llegado a Z, seguimos mostrando unidades

    call Crlf ;utilizamos Crlf para hacer un salto de linea
    ret ;Regresamos al procedimiento que hizo la llamada

mostrarUnidades ENDP ;Finaliza el procedimiento mostrarUnidades

END main ;Termina el programa
