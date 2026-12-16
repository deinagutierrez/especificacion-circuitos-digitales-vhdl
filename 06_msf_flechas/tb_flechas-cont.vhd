LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_flechas_cont IS
END tb_flechas_cont;
 
ARCHITECTURE behavior OF tb_flechas_cont IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT msf_flechas
    PORT(
         izq : IN  std_logic;
         der : IN  std_logic;
         baliza : IN  std_logic;
         rst : IN  std_logic;
         clk : IN  std_logic;
         luces : OUT  std_logic_vector(7 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal izq : std_logic := '0';
   signal der : std_logic := '0';
   signal baliza : std_logic := '0';
   signal rst : std_logic := '0';
   signal clk : std_logic := '0';

 	--Outputs
   signal luces : std_logic_vector(7 downto 0);

   -- Clock period definitions
   constant clk_period : time := 20 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: msf_flechas PORT MAP (
          izq => izq,
          der => der,
          baliza => baliza,
          rst => rst,
          clk => clk,
          luces => luces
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
      -- hold reset state for 10 ns.
			-- RUN 600 ms xq cada 50ms cambia de estado
			-- rst = pull down
			rst <= '0';
			izq <= '0';
			der <= '0';
			baliza <= '0';
			wait for 1 ns;
			rst<= '1';
			
			izq <= '1';
			der <= '0';
			baliza <= '0';		
			wait for 200 ms;
			
			izq <= '0';
			der <= '1';
			baliza <= '0';		
			wait for 200 ms;


			izq <= '0';
			der <= '0';
			baliza <= '1';		
			wait for 200 ms;

      wait;
   end process;

END;
