LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_log2 IS
END tb_log2;
 
ARCHITECTURE behavior OF tb_log2 IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT log2
    PORT(
         numero : IN  integer;
         result : OUT  integer
        );
    END COMPONENT;
    

   --Inputs
   signal numero : integer := 0;

 	--Outputs
   signal result : integer;
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 

BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: log2 PORT MAP (
          numero => numero,
          result => result
        );

   -- Clock process definitions
   

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
      numero <= 8;
		wait for 20 ns;
		numero <= 16;
		wait for 20 ns;
		numero <= 20;
		wait for 20 ns;
		numero <= 254;
		wait for 20 ns;

      -- insert stimulus here 

      wait;
   end process;

END;
