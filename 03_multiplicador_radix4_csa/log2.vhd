
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity log2 is
Port(	numero : in integer;
		result : out integer
		);
end log2;

architecture Behavioral of log2 is
	
	function log2_func (nro : integer) return integer is
		variable nro_shift : integer := 0;
		variable valor : integer:=nro;
		begin
			
			while valor > 0 loop
				valor := valor/2;
				nro_shift := nro_shift + 1;
			end loop;
			return nro_shift;
	end function;
	

begin

	result <= log2_func(numero);

end Behavioral;

