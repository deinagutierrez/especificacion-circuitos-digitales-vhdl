LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_csa IS
END tb_csa;
 
ARCHITECTURE behavior OF tb_csa IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT csa
    PORT(
         a : IN  std_logic_vector(3 downto 0);
         b : IN  std_logic_vector(3 downto 0);
         c : IN  std_logic_vector(3 downto 0);
         u : OUT  std_logic_vector(3 downto 0);
         v : OUT  std_logic_vector(3 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal a : std_logic_vector(3 downto 0) := (others => '0');
   signal b : std_logic_vector(3 downto 0) := (others => '0');
   signal c : std_logic_vector(3 downto 0) := (others => '0');

 	--Outputs
   signal u : std_logic_vector(3 downto 0);
   signal v : std_logic_vector(3 downto 0);
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: csa PORT MAP (
          a => a,
          b => b,
          c => c,
          u => u,
          v => v
        );
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
      a <= "0111";
		b <= "0011";
		c <= "0101";
		wait for 15 ns;

      wait;
   end process;

END;
