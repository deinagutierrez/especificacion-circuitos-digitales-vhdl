
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_multiplicador IS
END tb_multiplicador;
 
ARCHITECTURE behavior OF tb_multiplicador IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT multiplicador
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         a : IN  std_logic_vector(7 downto 0);
         b : IN  std_logic_vector(7 downto 0);
         res : OUT  std_logic_vector(15 downto 0);
         ready : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal clk : std_logic := '0';
   signal rst : std_logic := '0';
   signal a : std_logic_vector(7 downto 0) := (others => '0');
   signal b : std_logic_vector(7 downto 0) := (others => '0');

 	--Outputs
   signal res : std_logic_vector(15 downto 0);
   signal ready : std_logic;

   -- Clock period definitions
   constant clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: multiplicador PORT MAP (
          clk => clk,
          rst => rst,
          a => a,
          b => b,
          res => res,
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
		rst <= '0';
		wait for 10 ns;
		rst <= '1';
		a <= "00000101";
		b <= "00000100";
		wait for 120 ns;
		rst <= '0';
		wait for 10 ns;
		rst <= '1';
		a <= "00000110";
		b <= "00001000";
		wait for 120 ns;
		rst <= '0';
		wait for 10 ns;
		rst <= '1';
		a <= "00001010";
		b <= "00000100";
		wait for 120 ns;

      wait;
   end process;

END;
