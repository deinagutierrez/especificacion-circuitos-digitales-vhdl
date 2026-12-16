LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_display IS
END tb_display;
 
ARCHITECTURE behavior OF tb_display IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT display
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         nro1 : IN  std_logic_vector(3 downto 0);
         nro2 : IN  std_logic_vector(3 downto 0);
         nro3 : IN  std_logic_vector(3 downto 0);
         nro4 : IN  std_logic_vector(3 downto 0);
         selector : OUT  std_logic_vector(3 downto 0);
         digito : OUT  std_logic_vector(7 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal clk : std_logic := '0';
   signal rst : std_logic := '0';
   signal nro1 : std_logic_vector(3 downto 0) := (others => '0');
   signal nro2 : std_logic_vector(3 downto 0) := (others => '0');
   signal nro3 : std_logic_vector(3 downto 0) := (others => '0');
   signal nro4 : std_logic_vector(3 downto 0) := (others => '0');

 	--Outputs
   signal selector : std_logic_vector(3 downto 0);
   signal digito : std_logic_vector(7 downto 0);

   -- Clock period definitions
   constant clk_period : time := 20 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: display PORT MAP (
          clk => clk,
          rst => rst,
          nro1 => nro1,
          nro2 => nro2,
          nro3 => nro3,
          nro4 => nro4,
          selector => selector,
          digito => digito
        );

   -- Clock process definitions
   clk_process :process
   begin
		clk <= '0';
		wait for clk_period/2;
		clk <= '1';
		wait for clk_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
      rst <= '0';
		wait for 10 ns;
		rst <= '1';
		nro1 <= "0100";
		nro2 <= "0001";
		nro3 <= "0010";
		nro4 <= "0011";
		wait for 20 ns;
		--wait for 8 ms;
		
		nro1 <= "0100";
		nro2 <= "0101";
		nro3 <= "0110";
		nro4 <= "0111";
		--wait for 8 ms;
		wait for 20 ns;
		
		nro1 <= "1000";
		nro2 <= "1001";
		nro3 <= "1010";
		nro4 <= "1011";
		---wait for 8 ms;
		wait for 20 ns;
		
		
		nro1 <= "1100";
		nro2 <= "1101";
		nro3 <= "1110";
		nro4 <= "1111";
		--wait for 8 ms;
		wait for 20 ns;

      -- insert stimulus here 

      wait;
   end process;

END;
