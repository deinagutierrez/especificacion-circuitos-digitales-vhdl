LIBRARY ieee;

USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
 
ENTITY tb_7_seg IS
END tb_7_seg;
 
ARCHITECTURE behavior OF tb_7_seg IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT siete_seg
    PORT(
         bcd : IN  std_logic_vector(3 downto 0);
         catodo_comun : IN  std_logic;
         seg : OUT  std_logic_vector(6 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal bcd : std_logic_vector(3 downto 0) := (others => '0');
   signal catodo_comun : std_logic := '0';

 	--Outputs
   signal seg : std_logic_vector(6 downto 0);
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: siete_seg PORT MAP (
          bcd => bcd,
          catodo_comun => catodo_comun,
          seg => seg
        );


   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
		
		catodo_comun <= '1';
		bcd <= "0101";
		
      wait for 10 ns;	
		
		catodo_comun <= '0';
		wait for 10 ns;	


      wait;
   end process;

END;
