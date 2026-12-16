LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_gen_onda IS
END tb_gen_onda;
 
ARCHITECTURE behavior OF tb_gen_onda IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT gen_onda
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         start : IN  std_logic;
         frec : IN  std_logic_vector(1 downto 0);
         modo : IN  std_logic_vector(1 downto 0);
         onda : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal clk : std_logic := '0';
   signal rst : std_logic := '0';
   signal start : std_logic := '0';
   signal frec : std_logic_vector(1 downto 0) := (others => '0');
   signal modo : std_logic_vector(1 downto 0) := (others => '0');

 	--Outputs
   signal onda : std_logic;

   -- Clock period definitions
   constant clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: gen_onda PORT MAP (
          clk => clk,
          rst => rst,
          start => start,
          frec => frec,
          modo => modo,
          onda => onda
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
		start <= '0';
		wait for 10 ns;
		rst <= '1';
		start <= '1';
		modo<= "01";
		frec<="10";
		
		wait for 1000 ns; 

      wait;
   end process;

END;
