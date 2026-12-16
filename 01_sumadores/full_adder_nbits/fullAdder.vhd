library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fullAdder is
    Port ( a : in  STD_LOGIC;
           b : in  STD_LOGIC;
           Cin : in  STD_LOGIC;
           Cout : out  STD_LOGIC;
           sum : out  STD_LOGIC);
end fullAdder;

architecture Behavioral of fullAdder is
begin
	sum <= (a XOR b) XOR Cin;
	Cout <= (A AND B) OR ((A XOR B) AND Cin);
-- Cout <= (A AND B) OR (B AND Cin) OR (A AND Cin); --alternativa

end Behavioral;


