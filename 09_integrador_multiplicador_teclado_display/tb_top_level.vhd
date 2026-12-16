--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   16:45:26 10/16/2024
-- Design Name:   
-- Module Name:   /home/ise/ISEProyects_compartidos/Integrador_multi_tec_display/tb_top_level.vhd
-- Project Name:  Integrador_multi_tec_display
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: top_level
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY tb_top_level IS
END tb_top_level;
 
ARCHITECTURE behavior OF tb_top_level IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT top_level
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         col : IN  std_logic_vector(3 downto 0);
         fil : OUT  std_logic_vector(3 downto 0);
         select_d : OUT  std_logic_vector(3 downto 0);
         digito_d : OUT  std_logic_vector(7 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal clk : std_logic := '0';
   signal rst : std_logic := '0';
   signal col : std_logic_vector(3 downto 0) := (others => '0');

 	--Outputs
   signal fil : std_logic_vector(3 downto 0);
   signal select_d : std_logic_vector(3 downto 0);
   signal digito_d : std_logic_vector(7 downto 0);

   -- Clock period definitions
   constant clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: top_level PORT MAP (
          clk => clk,
          rst => rst,
          col => col,
          fil => fil,
          select_d => select_d,
          digito_d => digito_d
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
		wait for 2 ms;
		rst <= '1';
		
      wait until fil = "0100"; -- Ingresa B
		col<= "0001";
		wait for 100 ms;
		col<= "0000";
		wait for 20 ms;
		
		wait until fil = "1000"; -- Ingresa A
		col<= "0001";
		wait for 100 ms;
		col<= "0000";
		wait for 20 ms;
		
		wait until fil = "0010"; -- Ingresa un 8
		col<= "0100";
		wait for 100 ms;
		col<= "0000";
		wait for 20 ms;
		
		wait until fil = "1000"; -- Ingresa A
		col<= "0001";
		wait for 100 ms;
		col<= "0000";
		wait for 20 ms;
		
		wait until fil = "1000"; -- Ingresa un 2
		col<= "0100";
		wait for 100 ms;
		col<= "0000";
		wait for 20 ms;
		
		wait until fil = "0100"; -- Ingresa B borra
		col<= "0001";
		wait for 100 ms;
		col<= "0000";
		wait for 20 ms;
		
		wait until fil = "1000"; -- Ingresa A
		col<= "0001";
		wait for 100 ms;
		col<= "0000";
		wait for 20 ms;
		
		
		wait until fil = "1000"; -- Ingresa A
		col<= "0001";
		wait for 100 ms;
		col<= "0000";
		wait for 20 ms;
		
		wait until fil = "0001"; -- Ingresa un F
		col<= "0010";
		wait for 100 ms;
		col<= "0000";
		wait for 20 ms;
		
		wait until fil = "1000"; -- Ingresa A
		col<= "0001";
		wait for 100 ms;
		col<= "0000";
		wait for 20 ms;

		
		
      wait;
   end process;

END;
