LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_ctr_teclado IS
END tb_ctr_teclado;
 
ARCHITECTURE behavior OF tb_ctr_teclado IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT ctrl_teclado
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         col : IN  std_logic_vector(3 downto 0);
         fil : OUT  std_logic_vector(3 downto 0);
         tecla : OUT  std_logic_vector(3 downto 0);
			ready : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal clk : std_logic := '0';
   signal rst : std_logic := '0';
   signal col : std_logic_vector(3 downto 0) := (others => '0');

 	--Outputs
   signal fil : std_logic_vector(3 downto 0);
   signal tecla : std_logic_vector(3 downto 0);
	signal ready : std_logic;

   -- Clock period definitions
   constant clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: ctrl_teclado PORT MAP (
          clk => clk,
          rst => rst,
          col => col,
          fil => fil,
          tecla => tecla,
			 ready => ready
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
		
		-- ESTA MODIFICADO EL TIEMPO DE LOS CONTADORES PARA EL TB!!!
		
      rst <= '0';
		wait for 10 ns;
		rst <='1'; 
		col<= "0000";
		wait until fil = "0010";
		col<= "0100";	-- Ingresa el 8
		wait for 150 ns;
		
		col<= "0000";
		wait until fil = "0001";
		col<= "0010";	-- Ingresa el 8
		wait for 100 ns;

      wait;
   end process; 

END;
