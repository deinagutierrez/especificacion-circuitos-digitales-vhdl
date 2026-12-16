----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    02:52:18 08/15/2024 
-- Design Name: 
-- Module Name:    FullAdder_Procedure - Behavioral 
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;entity FA_4bits_Procedure is
entity FA_4bits_Procedure is
    generic(N: integer := 4);
    Port (
        a    : in  STD_LOGIC_VECTOR(N-1 downto 0);
        b    : in  STD_LOGIC_VECTOR(N-1 downto 0);
        Cin  : in  STD_LOGIC;
        Cout : out STD_LOGIC;
        Sum  : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
end FA_4bits_Procedure;

architecture Behavioral of FA_4bits_Procedure is
    -- Señales internas
    signal ADDs_carries : STD_LOGIC_VECTOR(N downto 0);
    
    -- Procedimiento
    procedure sumador_1bit (
        signal A, B, Cin : in  STD_LOGIC;
        signal S, Cout   : out STD_LOGIC
    ) is
    begin
        S <= (A xor B) xor Cin;
        Cout <= (A and B) or ((A xor B) and Cin);
    end procedure;

begin
    -- Inicialización del acarreo de entrada
    ADDs_carries(0) <= Cin;
    
    -- Generador para la suma de bits
    gen_sum: for i in 0 to N-1 generate
        sumador_1bit(A(i), B(i), ADDs_carries(i), Sum(i), ADDs_carries(i+1));
    end generate gen_sum;

    -- Salida del acarreo final
    Cout <= ADDs_carries(N);

end Behavioral;