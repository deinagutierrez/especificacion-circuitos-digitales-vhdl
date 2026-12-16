library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity csa is
generic (N : integer := 9); -- o 4 para probar diseno org
    Port ( a : in  STD_LOGIC_VECTOR (N-1 downto 0);
           b : in  STD_LOGIC_VECTOR (N-1 downto 0);
           c : in  STD_LOGIC_VECTOR (N-1 downto 0);
           u : out  STD_LOGIC_VECTOR (N-1 downto 0);
           v : out  STD_LOGIC_VECTOR (N-1 downto 0));
end csa;

architecture Behavioral of csa is

	Procedure fullAdder (signal a,b,c : in std_logic; signal S,Cout: out std_logic) is
		begin
		S <= A xor B xor C;
		Cout<= (A and B) or ((A xor B) and c);

	end procedure;
	
	signal sumas, carrys : std_logic_vector(N-1 downto 0):= (others => '0');
	
	--signal res  : STD_LOGIC_VECTOR (N downto 0);
begin
	
	gen_CSA:for i in 0 to N-1 generate -- o a'range o N-1 downto 0
		fullAdder (a(i),b(i),c(i),sumas(i),carrys(i));		
	end generate;
	
	-- res = 2u+v
	--res <= (carrys & '0') + ('0'&sumas); -- shift a izq para los carrys
	
	v <= sumas;
	u <= carrys;

end Behavioral;

