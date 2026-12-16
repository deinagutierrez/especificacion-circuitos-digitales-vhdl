
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
 
ENTITY tb_sumador_restador IS
END tb_sumador_restador;
 
ARCHITECTURE behavior OF tb_sumador_restador IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT sumador_restador
    PORT(
         a : IN  std_logic_vector(3 downto 0);
         b : IN  std_logic_vector(3 downto 0);
         CtrlSR : IN  std_logic;
         Cout : OUT  std_logic;
         Res : OUT  std_logic_vector(3 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal a : std_logic_vector(3 downto 0) := (others => '0');
   signal b : std_logic_vector(3 downto 0) := (others => '0');
   signal CtrlSR : std_logic := '0';

 	--Outputs
   signal Cout : std_logic;
   signal Res : std_logic_vector(3 downto 0);
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: sumador_restador PORT MAP (
          a => a,
          b => b,
          CtrlSR => CtrlSR,
          Cout => Cout,
          Res => Res
        );


   -- Stimulus process
   stim_proc: process
   begin		
	
		--run 60ns
		-- casos restas => signal CtrlSR = 1
		CtrlSR <= '1';
		a <= "0001";
		b <= "0001";
		wait for 1 ns;
		assert (res = "0000" and Cout = '1') report "Resta 1" severity warning;
		wait for 9 ns;
		
		a <= "1010";
		b <= "0101";
		wait for 1 ns;
      assert (res = "0101" and cout = '1') report "Resta 2" severity warning;
		wait for 9 ns;		
		
		a <= "1100";
		b <= "0111";
		wait for 1 ns;
		assert (res = "0101" and Cout = '1') report "Resta 3" severity warning;
      wait for 9 ns;
		
		
		-- Casos sumas => signal CtrlSR = 0
		CtrlSR <= '0';
		
		a <= "0101";
		b <= "0001";
		wait for 1 ns;
		assert (res = "0110" and Cout = '0') report "suma 1" severity warning;
      wait for 9 ns;
		
		a <= "0011";
		b <= "1001";
		wait for 1 ns;
		assert (res = "1100" and Cout = '0') report "suma 2" severity warning;
      wait for 9 ns;
		
		a <= "0101";
		b <= "0011";
		wait for 1 ns;
		assert (res = "1000" and Cout = '0') report "suma 3" severity warning;
      wait for 9 ns;
		


      -- insert stimulus here 

      wait;
   end process;

END;
