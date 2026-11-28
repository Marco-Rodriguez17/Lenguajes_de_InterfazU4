#include <stdio.h> /*incluimos la libreria estandar de entrada y salida*/

/*llamado del procedimiento sumar.asm*/

int _stdcall sumar(int primero, int segundo); /*Recibe los dos valores enteros a sumar*/

int main(void) /*funcion principal del programa*/
{
	int primero = 20; /*definimos el primer valor a sumar*/
	int segundo = 13; /*definimos el segundo valor a sumar*/

	int resultado = sumar(primero, segundo); /*llamamos al procedimiento sumar y almacenamos el resultado*/

	printf("Resultado: %d", resultado); /*mostramos el resultado en la consola*/

	return 0; /*termino correctamente el programa*/
};