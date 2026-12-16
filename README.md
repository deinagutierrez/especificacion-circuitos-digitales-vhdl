# Especificación de Circuitos Digitales — VHDL

Ejercicios realizados durante el cursado de la materia *Especificación de Circuitos Digitales* (UNSL), en lenguaje VHDL.
Cada carpeta contiene el diseño y su testbench (`tb_*`), y, cuando corresponde, el archivo de restricciones `.ucf` para la placa.

| Carpeta | Contenido |
|---|---|
| `01_sumadores/` | Full adder, sumador de N bits (`generic`), sumador de 4 bits con `procedure` y sumador/restador |
| `02_multiplicador/` | Multiplicador secuencial de 8 bits (suma y desplazamiento, con FSM y contador) |
| `03_multiplicador_radix4_csa/` | Multiplicador radix-4 con sumador CSA (carry-save adder) y módulo `log2` |
| `04_generador_onda/` | Generador de onda con modo de ciclo de trabajo |
| `05_mux_contador/` | Multiplexor + contador |
| `06_msf_flechas/` | Máquina de estados de señalización de flechas con contador |
| `07_teclado/` | Controlador de teclado matricial 4x4 con antirrebote |
| `08_display_7seg/` | Decodificador a siete segmentos y manejo de display multiplexado |
| `09_integrador_multiplicador_teclado_display/` | Integrador: teclado → administrador → multiplicador → display (`top_level`) |
| `10_uart_tx/` | Transmisor UART (trabajo final) |

## Notas
- Los proyectos se desarrollaron con Xilinx ISE (ISim). Los archivos `.ucf` corresponden a esa toolchain.
- Hay una única versión (la final) de cada ejercicio; durante la cursada se fueron mejorando las implementaciones.
