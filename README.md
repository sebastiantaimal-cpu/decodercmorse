# Decodificador de Código Morse en VHDL

Este proyecto implementa la parte iv del lab 7

## Modulos principales

* **`decordercmorse.vhd`** (**Principal**): Es el componente principal de la jerarquia. Integra y conecta todos los submodulos del sistema 
* **`testbench.vhd`** (**Testbench**): Archivo encargado de simular el y verificar el funcionamiento de la FSM 

## 🛠️ Archivos de Soporte (Estructura Modular)
* `fsmcmorse.vhd`: Maquina de estados finitos que controla la secuencia de decodificacion
* `contadordelongitud.vhd`: Modulo encargado de medir la duración de los pulsos
* `divisordefrecuencia05.vhd`: Generador de señal de reloj lenta a partir de la frecuencia principal de 50MHz
* `logicadeselecciondeletras.vhd`: Logica combinacional para mapear las secuencias a caracteres
* `registrodecorrimiento.vhd`: Registro para almacenar y desplazar los bits recibidos
