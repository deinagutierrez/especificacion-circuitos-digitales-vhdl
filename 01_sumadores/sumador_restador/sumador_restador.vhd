----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    01:51:12 08/15/2024 
-- Design Name: 
-- Module Name:    sumador_restador - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity sumador_restador is
	generic(N: integer := 4);
    Port ( a,b : in  STD_LOGIC_VECTOR(N-1 downto 0);
           CtrlSR : in  STD_LOGIC; -- control suma resta
           Cout : out  STD_LOGIC;
           Res : out  STD_LOGIC_VECTOR(N-1 downto 0));
end sumador_restador;

architecture Behavioral of sumador_restador is

	signal suma : std_logic_vector(N+1 downto 0);
	--signal b_aux : std_logic_vector(N-1 downto 0);

begin

	suma <= (CtrlSR & a & '1') + (CtrlSR&( b  xor (N-1 downto 0=> CtrlSR))& CtrlSR);
	res <= suma(N downto 1);
	Cout<= suma(N+1);

	-- Suma es una signal que usamos para guardar la suma y el Cout.
	-- suma = Cout & vector(N) & Cin | posiciones:[5 4321 0] con N=4
	-- Al vector A se le concatena un 1 al final para hacer el Cin
	-- A: CtrlSR xxxx 1
	-- Al vector B se le extiende el signo y se aplica el C2 al hacer el xor con CtrlSR
	-- B: CtrlSR xxxx CtrlSR
	-- Aclaracion:
	-- Como se trabaja con Complemento a 2 => se hace el xor a b con un vector de unos
	-- luego al sumar 1+CtrlSR = 1+1= 10, entonces, es ese 1 que se suma al Complemento a 1
	-- que se hizo al realizar el xor de b con el vector de unos.

	--Ideas previas :
	--calculo el complemento de b
	--b_aux <= not b + 1 when CtrlSR= '0' else b;
	
	-- extiendo el signo de a y hago la suma
	-- suma <= a(N-1) & a + b_aux;

	-- suma <= a(0) & a & CtrlSR + ((b(0) & b) xor ((0 to 4) => CtrlSR) & '1');

	-- suma <= a + b when CtrlSR = '0' else a + ( "1111" + b); 
	-- CtrlSR = 0 => suma sino suma el complemento de b
	-- cout <= suma(0);
	-- res <= suma(1 to 4);	

end Behavioral;

