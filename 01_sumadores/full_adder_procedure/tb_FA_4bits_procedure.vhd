--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   03:35:25 08/15/2024
-- Design Name:   
-- Module Name:   /home/ise/ISEProyects_compartidos/FullAdde_procedure/tb_FA_4bits_procedure.vhd
-- Project Name:  FullAdde_procedure
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: FA_4bits_Procedure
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
 
ENTITY tb_FA_4bits_procedure IS
END tb_FA_4bits_procedure;
 
ARCHITECTURE behavior OF tb_FA_4bits_procedure IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT FA_4bits_Procedure
    PORT(
         a : IN  std_logic_vector(3 downto 0);
         b : IN  std_logic_vector(3 downto 0);
         Cin : IN  std_logic;
         Cout : OUT  std_logic;
         Sum : OUT  std_logic_vector(3 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal a : std_logic_vector(3 downto 0) := (others => '0');
   signal b : std_logic_vector(3 downto 0) := (others => '0');
   signal Cin : std_logic := '0';

 	--Outputs
   signal Cout : std_logic;
   signal Sum : std_logic_vector(3 downto 0);
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: FA_4bits_Procedure PORT MAP (
          a => a,
          b => b,
          Cin => Cin,
          Cout => Cout,
          Sum => Sum
        );

   -- Clock process definitions
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
		-- Caso 1
        Cin <= '0'; 
		  a <= "0001"; 
		  b <= "0001"; 
		  wait for 5 ns;
        assert (Sum = "0010" and Cout = '0')
        report "Error en Caso 1: Esperado Sum = 0010, Cout = 0"
        severity warning;

        -- Caso 2
        Cin <= '0'; a <= "0010"; b <= "0011"; 
		  wait for 5 ns;
        assert (Sum = "0101" and Cout = '0')
        report "Error en Caso 2: Esperado Sum = 0101, Cout = 0"
        severity warning;

        -- Caso 3
        Cin <= '0'; a <= "1111"; b <= "0001"; 
		  wait for 5 ns;
        assert (Sum = "0000" and Cout = '1')
        report "Error en Caso 3: Esperado Sum = 0000, Cout = 1"
        severity warning;

        -- Caso 4
        Cin <= '1'; a <= "1111"; b <= "0001"; 
		  wait for 5 ns;
        assert (Sum = "0001" and Cout = '1')
        report "Error en Caso 4: Esperado Sum = 0001, Cout = 1"
        severity warning;

        -- Caso 5
        Cin <= '0'; a <= "0101"; b <= "0101"; 
		  wait for 5 ns;
        assert (Sum = "1010" and Cout = '0')
        report "Error en Caso 5: Esperado Sum = 1010, Cout = 0"
        severity warning;

        -- Caso 6
        Cin <= '1'; a <= "0101"; b <= "0101"; 
		  wait for 5 ns;
        assert (Sum = "1011" and Cout = '0')
        report "Error en Caso 6: Esperado Sum = 1011, Cout = 0"
        severity warning;

        -- Caso 7
        Cin <= '1'; a <= "1110"; b <= "0001";
		  wait for 5 ns;
        assert (Sum = "0000" and Cout = '1')
        report "Error en Caso 7: Esperado Sum = 0000, Cout = 1"
        severity warning;

        -- Caso 8
        Cin <= '1'; a <= "0001"; b <= "0001"; 
		  wait for 5 ns;
        assert (Sum = "0011" and Cout = '0')
        report "Error en Caso 8: Esperado Sum = 0011, Cout = 0"
        severity warning;

        -- Caso 9
        Cin <= '1'; a <= "1111"; b <= "1111"; 
		  wait for 5 ns;
        assert (Sum = "1111" and Cout = '1')
        report "Error en Caso 9: Esperado Sum = 1111, Cout = 1"
        severity warning;

        -- Caso 10
        Cin <= '0'; a <= "1001"; b <= "0110"; 
		  wait for 5 ns;
        assert (Sum = "1111" and Cout = '0')
        report "Error en Caso 10: Esperado Sum = 1111, Cout = 0"
        severity warning;


      

      wait;
   end process;

END;
