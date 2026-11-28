# Lenguajes de Interfaz - Unidad 4

**Alumno:** Marco Antonio Rodríguez Díaz  
**Materia:** Lenguajes de Interfaz  
**Unidad 4:** Programación de dispositivos  
**Docente:** Dr. José Luis Medina Jiménez

## Práctica 1 - Posicionamiento del cursor y cambio de colores

En esta práctica utilizamos la biblioteca Irvine32 para cambiar los colores de la consola y mover el cursor a diferentes posiciones.

Se utilizan principalmente:

- `SetTextColor` para cambiar los colores del texto y del fondo.
- `Gotoxy` para mover el cursor.
- `WriteString` para mostrar mensajes.
- `ReadChar` para avanzar al presionar una tecla.

El programa muestra el texto `ABCD` y después escribe `XY` en una posición específica para reemplazar dos caracteres.

**Archivo:** `main.asm`

## Práctica 2 - Programación híbrida entre C y ensamblador

En esta práctica combinamos dos lenguajes en un mismo programa.

El archivo `main.c` contiene el programa principal y llama al procedimiento `sumar`, desarrollado en ensamblador. Este recibe dos números, los suma y devuelve el resultado en el registro `EAX`.

**Archivos:** `main.c` y `sumar.asm`

## Práctica 3 - Consulta de unidades y detección de una nueva unidad

Esta práctica consiste en consultar las unidades de almacenamiento disponibles y detectar cuando aparece una nueva.

Utilizamos la función de Windows `GetLogicalDrives` para consultar las unidades y operaciones de bits para comparar los resultados.

El programa:

- Muestra las unidades disponibles al iniciar.
- Consulta nuevamente las unidades cada segundo.
- Identifica cuándo aparece una nueva letra de unidad.
- Permite salir presionando `ESC`.

**Archivo:** `main.asm`

## Herramientas utilizadas

- Visual Studio Community
- MASM x86 (32 bits)
- Biblioteca Irvine32
- Lenguaje C para la práctica 2
- Windows

## Organización del repositorio

```text
Unidad4_Lenguajes_Interfaz/
├── Practica1_Colores_Cursor/
│   └── main.asm
├── Practica2_Programacion_Hibrida/
│   ├── main.c
│   └── sumar.asm
├── Practica3_Deteccion_Unidades/
│   └── main.asm
└── README.md
```

## Ejecución

Para ejecutar las prácticas se necesita un proyecto de Visual Studio configurado para MASM x86 e Irvine32.

En la segunda práctica también se debe agregar el archivo `main.c` al mismo proyecto que `sumar.asm`.

Una vez configurado el proyecto, se puede compilar y ejecutar con `Ctrl + F5`.

## Objetivo

Practicar el manejo de la consola, la combinación de C con ensamblador y la consulta de unidades de almacenamiento, aplicando los temas vistos durante la Unidad 4.
