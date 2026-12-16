library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity display is
    Port ( clk : in  STD_LOGIC;
           rst : in  STD_LOGIC;
           nro1 : in  STD_LOGIC_VECTOR (3 downto 0);	-- primer 7 segmentos
           nro2 : in  STD_LOGIC_VECTOR (3 downto 0);	-- segundo 7 segmentos
           nro3 : in  STD_LOGIC_VECTOR (3 downto 0);	-- tercero 7 segmentos
           nro4 : in  STD_LOGIC_VECTOR (3 downto 0);	-- cuarto 7 segmentos
           selector : out  STD_LOGIC_VECTOR (3 downto 0);	--selector del 7 segmentos a mostrar
           digito : out  STD_LOGIC_VECTOR (7 downto 0));		-- segmentos encendidos
end display;

architecture Behavioral of display is

		-- Signals para conversion de bin a segmentos
		signal digito_bin : std_logic_vector(3 downto 0); -- numero a mostrar selecionado
		signal segmentos_en : std_logic_vector(7 downto 0);
		
		--	Registros shift para el desplazamiento del selector
		signal shift_reg : std_logic_vector (3 downto 0);
		signal shift_input : std_logic_vector (3 downto 0);

		-- Contadores
		signal CONT_prescaler_reg : std_logic_vector (15 downto 0); --"1100001101010000";
		signal CONT_prescaler_input : std_logic_vector (15 downto 0);
		signal CONT_refresh_reg : std_logic_vector (1 downto 0); 
		signal CONT_refresh_input : std_logic_vector (1 downto 0);
		constant cVIPRES : std_logic_vector(15 downto 0):= "0000000000000010"; -- valor inicial prescaler "1100001101010000"
		constant cZPRES : std_logic_vector(15 downto 0):= (others => '0');	-- cero de prescaler
		
		-- Senales de control
		signal cZero_prescaler : std_logic;		-- 1 = 1ms else 0
		signal cZero_refresh		: std_logic; 	-- 1 = 2ms else 0
	
begin
		cZero_prescaler <= '1' when CONT_prescaler_reg = cZPRES else '0';
		CONT_prescaler_input <= cVIPRES when cZero_prescaler = '1' else CONT_prescaler_reg - 1;
		
		cZero_refresh <= '1' when CONT_refresh_reg = "00" else '0';
		CONT_refresh_input <= "10" when cZero_refresh  = '1' else CONT_refresh_reg - 1;
		
		shift_input <= (shift_reg(0) & shift_reg(3 downto 1)) when cZero_refresh  = '1' else shift_reg;
		
		segmentos_en <= 
						 "11111100" when digito_bin = "0000" else -- 0 
						 "01100000" when digito_bin = "0001" else -- 1
						 "11011010" when digito_bin = "0010" else -- 2
						 "11110010" when digito_bin = "0011" else -- 3
						 "01100110" when digito_bin = "0100" else -- 4
						 "10110110" when digito_bin = "0101" else -- 5
						 "10111110" when digito_bin = "0110" else -- 6
						 "11100000" when digito_bin = "0111" else -- 7
						 "11111110" when digito_bin = "1000" else -- 8
						 "11110110" when digito_bin = "1001" else -- 9
						 "11111010" when digito_bin = "1010" else -- A
						 "00111110" when digito_bin = "1011" else -- B
						 "10011100" when digito_bin = "1100" else -- C
						 "01111010" when digito_bin = "1101" else -- D
						 "11011110" when digito_bin = "1110" else -- E
						 "10001110" when digito_bin = "1111" else -- F
						 "00000011"; -- ( G y DP encendido en caso de error)
		
		-- Inputs 
		
		digito_bin <=	(nro1 and (3 downto 0 => shift_reg(3)) ) or
							(nro2 and (3 downto 0 => shift_reg(2)) ) or
							(nro3 and (3 downto 0 => shift_reg(1)) ) or
							(nro4 and (3 downto 0 => shift_reg(0)) );
		-- Outputs
		selector <= not shift_reg;		
		digito <= segmentos_en; 
		
		process(clk,rst,cZero_refresh)
		begin
			if rst = '0' then
				CONT_prescaler_reg <= cVIPRES;
				shift_reg <= "1000";
				CONT_refresh_reg  <= "10";
			elsif rising_edge(clk) then
			
				CONT_prescaler_reg <= CONT_prescaler_input;
				
				if cZero_prescaler ='1' then
					CONT_refresh_reg <= CONT_refresh_input;
				end if;
				
				if cZero_refresh = '1' and cZero_prescaler ='1' then
					shift_reg	<= shift_input;
				end if;
			end if;
		end process;

end Behavioral;

