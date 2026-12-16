----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    21:38:47 08/14/2024 
-- Design Name: 
-- Module Name:    fullAdderNBit - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity NBitsAdder is
	generic(N : integer:= 4); --numero de bits
	Port(
			a : in  STD_LOGIC_VECTOR(N-1 downto 0);
			b : in  STD_LOGIC_VECTOR(N-1 downto 0);
			Cin : in  STD_LOGIC;
			Cout : out  STD_LOGIC;
			sum : out  STD_LOGIC_VECTOR(N-1 downto 0)
			);
end NBitsAdder;
architecture BehavioralNbits of NBitsAdder is
	-- Internal Signals -> los carries
	signal carrys : STD_LOGIC_VECTOR(N downto 0);
	
	component fullAdder
		Port(
			a : in  STD_LOGIC;
			b : in  STD_LOGIC;
			Cin : in  STD_LOGIC;
			Cout : out  STD_LOGIC;
			sum : out  STD_LOGIC
			);
	end component;	

begin
	-- Caso borde 1: acarreo inicial
	carrys(0) <= Cin;
	
	-- instanciacion de N FA
	gen_fullAdder: for i in 0 to N-1 generate
		FA: fullAdder
			Port map(
					a => a(i),
					b => b(i),
					Cin => carrys(i),
					Cout => carrys(i+1),
					sum => sum(i)
			);
		end generate;
		
	-- Caso borde 2: acarreo final
	Cout <= carrys(N);

end BehavioralNbits;
