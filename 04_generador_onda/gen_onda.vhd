-- Create Date:    00:42:48 11/08/2024 
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity gen_onda is
    Port ( clk : in  STD_LOGIC;
           rst : in  STD_LOGIC;
			  start : in  STD_LOGIC;
           frec : in  STD_LOGIC_VECTOR (1 downto 0);
           modo : in  STD_LOGIC_VECTOR (1 downto 0);
           onda : out  STD_LOGIC
           );
end gen_onda;

architecture Behavioral of gen_onda is

	-----------------------------------------------------------------------
	-- 	SENALES CONTADORES
	----------------------------------------------------------------------
	signal C_100_reg,C_100_input : std_logic_vector(6 downto 0); -- 99 a 0
	signal c_z100,c_100w: std_logic;
	constant cVIC100 : std_logic_vector(6 downto 0):= "1100011"; -- 99
	
	signal C_500_reg,C_500_input : std_logic; -- cambia cada 200
	signal c_z500,c_500w: std_logic;
	--constant cVIC100 : std_logic_vector(6 downto 0):= "1100011";
	
	signal C_250_reg,C_250_input : std_logic; -- 2 veces 500KHz
	signal c_z250,c_250w: std_logic;
	--constant cVIC250 : std_logic_vector(1 downto 0):= "10";
	
	signal C_25_reg,C_25_input : std_logic_vector(4 downto 0); -- 20 veces 500KHz
	signal c_z25,c_25w: std_logic;
	constant cVIC25 : std_logic_vector(4 downto 0):= "10011";
	
	signal C_2_5_reg,C_2_5_input : std_logic_vector(7 downto 0); -- 200 veces 500KHz
	signal c_z2_5,c_2_5w: std_logic;
	constant cVIC2_5 : std_logic_vector(7 downto 0):= "11000111";
	
	signal listo_reg,listo_input,listo_flanco : std_logic;
	signal salida_reg,salida_input : std_logic;
	signal cta500_reg,cta500_input : std_logic := '1';
	
	signal m25_rdy,m50_rdy,m75_rdy : std_logic;
	
	--signal C_load : std_logic;
	type estado is (apagado,encendido);
	signal est_act,est_prox : estado;
	
begin
	----------------------------------------------------------------
	-- CONTADORES
	----------------------------------------------------------------
	C_100_input <= C_100_reg - 1 when C_z100 = '0'
						else cVIC100; 
	C_z100 <= '1' when C_100_reg = "0000000" else '0';
	
	cta500_input  <= not cta500_reg;
	
	C_500_input <= (not C_500_reg) when cta500_reg = '0' and C_z100 = '1' else C_500_reg;
						
	C_z500 <= '1' when C_500_reg = '0' else '0';
	
	C_250_input <= not C_250_reg; 
	
	C_z250 <= '1' when C_250_reg ='0' else '0';
	
	C_25_input <= C_25_reg - 1 when C_z25 = '0' 
						else cVIC25;
	C_z25 <= '1' when C_25_reg = "00000" else '0';
	
	C_2_5_input <= C_2_5_reg - 1 when C_z2_5 = '0' 
						else cVIC2_5;
	C_z2_5 <= '1' when C_2_5_reg = "00000" else '0';
  -- OR (C_z100 = '1' and cta500_reg = '1' and (C_500_reg = "01")) else '0'
  
  -- ((C_z100 and cta500_reg and C_500_reg) = '1')
	m25_rdy <= '1' when C_2_5_reg = "10011111" OR C_25_reg = "01111" OR ((C_z100 and cta500_reg and C_500_reg) = '1') else '0';
	m50_rdy <= '1' when C_2_5_reg = "01110111" OR C_25_reg = "01010" else '0';
	m75_rdy <= '1' when C_2_5_reg = "01001111" OR C_25_reg = "00101" else '0';
	
	-- modo = 01 25%, 10 50% y 11 75%
	listo_input <= '1' when (modo = "01" and m25_rdy ='1') OR (modo = "10" and m50_rdy='1') OR (modo = "11" and m75_rdy='1') else '0';
	
	listo_flanco <= '1' when listo_reg = '1' and listo_input = '0' else '0';
	
	salida_input <= not salida_reg;
	onda <= start and salida_reg;
	
	
	
	ctrl: process(start,est_act)
	begin
		c_100w <= '0';
		c_500w <= '0';
		c_250w <= '0';
		c_25w <= '0';
		c_2_5w <= '0';
			
		est_prox <= est_act;
	case est_act is
		when apagado => 
					c_100w <= '1';
					c_500w <= '1';
					c_250w <= '1';
					c_25w <= '1';
					c_2_5w <= '1';
					if start = '1' then
						est_prox <= encendido;
					end if;
					
		when encendido =>
					c_100w <= '1';
					c_500w <= '1';
					if (frec = "00" or frec = "01") then
						c_250w <= '1';
					elsif frec = "10" then
						c_25w <= '1';
					else 
						c_2_5w <= '1';
					end if;
						
		end case;
	end process;
	
	syn:process(clk,rst)
	begin
		if rst = '0' then
			est_act <= apagado;
			C_100_reg <= cVIC100;
			C_500_reg <= '1';
			C_250_reg <= '1';
			C_25_reg <= cVIC25;
			C_2_5_reg <= cVIC2_5;
			salida_reg <= '1';
			listo_reg <= '0';
		elsif clk = '1' and clk'event then
			est_act <= est_prox;
			-- tiene que tener habiliatada la escritura
			C_100_reg <= C_100_input;
			C_500_reg <= C_500_input;
			listo_reg <= listo_input;
			if listo_flanco = '1' then
				salida_reg <= salida_input;
				
			end if;
			
			if (C_250w and (not cta500_reg and C_z100 and C_z500)) = '1' then
				C_250_reg <= C_250_input;
			end if;
			
			if (C_25w and C_z500) = '1' then
				C_25_reg <= C_25_input;
			elsif C_25w = '0' then
				C_25_reg <= cVIC25;
			end if;
			
			
			if (C_2_5w and C_z500) = '1' then
				C_2_5_reg <= C_2_5_input;
			elsif C_25w = '0' then
				C_2_5_reg <= cVIC2_5;
			end if;

			
			
		end if;
	end process;

end Behavioral;

