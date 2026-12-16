
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity ctrl_teclado is
	Port( clk: in std_logic;
			rst: in std_logic;
			col: in std_logic_vector(3 downto 0);		--columnas
			fil: out std_logic_vector(3 downto 0);		--filas
			tecla: out std_logic_vector(3 downto 0);
			ready: out std_logic
			);
end ctrl_teclado;

architecture Behavioral of ctrl_teclado is
	-- component de div_frec
	type t_estado is(esperar,antirebote,exito);
	signal est_act,est_prox : t_estado;
	
	signal kp 				: std_logic:= '0'; -- key press
	
	-- contadores
	constant M	: integer 	:= 13;
	
	-- escala de prueba con flanco a 5ns: 20flancos= 00101 5bits
	-- 1 ms son 5000 flancos a 10ns c/u = 1 0011 1000 1000 = 13 bits
	constant J	: integer 	:= 18; 
	-- escala de prueba con flanco a 5ns: 160 flancos=00001001 8bits
	-- 80 ms son 400mil = 110000011010000000 = 18bits
	
	constant VICONTFIL	: std_logic_vector(M-1 downto 0):= "1001110001000";		--valor inicial cont_fila
	constant VICONTKP		: std_logic_vector(J-1 downto 0):= "110000011010000000";	-- valor inicial contador kp
	
	-- Registros
	signal cont_input_fil 	: std_logic_vector(M-1 downto 0):= (others=> '0');
	signal cont_reg_fil		: std_logic_vector(M-1 downto 0):= VICONTFIL;
 	signal cZero_fil 			: std_logic:= '0';
	
	signal cont_input_kp		: std_logic_vector(J-1 downto 0):= (others=> '0');
	signal cont_reg_kp 		: std_logic_vector(J-1 downto 0) := VICONTKP;
	signal cZero_kp			: std_logic:= '0';
	signal dcont_kp			: std_logic:= '0';
	
	signal fil_en				: std_logic_vector(3 downto 0):= "1000";
	signal shift_input_fil	: std_logic_vector(3 downto 0):= "1000";
	signal cshift_fil			: std_logic:= '0';
	
	signal t						: std_logic_vector(3 downto 0):= (others=> '0'); -- tecla
	signal rdy					: std_logic:= '0';
	
	function deco_tecla (combinacion : std_logic_vector(7 downto 0)) return std_logic_vector is
		 variable tecla : std_logic_vector(3 downto 0);
		 begin
			case combinacion is
				when "00010100" => tecla := "0000";	--0
				when "10001000" => tecla := "0001";	--1
				when "10000100" => tecla := "0010";	--2
				when "10000010" => tecla := "0011";	--3
				when "01001000" => tecla := "0100";	--4
				when "01000100" => tecla := "0101";	--5
				when "01000010" => tecla := "0110";	--6
				when "00101000" => tecla := "0111";	--7
				when "00100100" => tecla := "1000";	--8
				when "00100010" => tecla := "1001";	--9
				when "10000001" => tecla := "1010";	--A
				when "01000001" => tecla := "1011";	--B
				when "00100001" => tecla := "1100";	--C
				when "00010001" => tecla := "1101";	--D
				when "00011000" => tecla := "1110";	--E
				when "00010010" => tecla := "1111";	--F
				when others => tecla :="1111";
			end case;
			return tecla;
	end function;
	
begin
		-- contadores
		-- cont1 rotar fila
		cZero_fil 		<= '1' when cont_reg_fil = (M-1 downto 0 =>'0') else '0';
		cont_input_fil <= (cont_reg_fil - 1) when cZero_fil = '0' else VICONTFIL;
		
		-- cont2 antirebote
		cZero_kp 		<= '1' when cont_reg_kp = (J-1 downto 0 =>'0') else '0';
		cont_input_kp 	<= (cont_reg_kp -1) when kp ='1' else VICONTKP;				
		--(cont_reg_kp -1) when (czero_kp ='0' and dcont_kp ='1') else 
			--					VICONTKP when clcont_kp = '1' else (others=>'0'); -- CAMBIAR VI
		
		-- esperar
		kp 	<= '0' when rst = '0' else 
					'0' when col = "0000" else '1';
		--'0' when col = "0000" else '1';
		
		-- Iternal signals
		shift_input_fil <= (fil_en(0) & fil_en(3 downto 1));-- when cshift_fil ='1' else fil_en;
		
		-- Outputs
		fil 	<= fil_en;
		tecla <= t;
		ready <= rdy;

		-- mfs
		
	logica_estados: process(est_act,kp,cZero_fil,cZero_kp,fil_en,col)
		begin	
			-- senales en 0
			rdy <= '0';
			cshift_fil <= '0';
			t <= "0000";
			
			est_prox <= est_act;
			
			case est_act is
						when esperar =>							
						
							if  (kp ='1')then
								est_prox <= antirebote;	
							elsif (cZero_fil = '1') then
								cshift_fil<= '1';
							end if;
							
						when antirebote =>
							-- cont2 activo
							if ( cZero_kp = '1') then -- tecla presionada y contador = 0 
								est_prox <= exito;
							elsif (kp = '0') then -- si deja de presionar la tecla vuelvo a esperar
								est_prox <= esperar;
							end if;
								
						when exito =>
						
								if kp ='0' then
									est_prox<= esperar;
								else
									-- dar el valor de tecla o numero
									rdy <= '1';
									t <= deco_tecla(fil_en&col);
								end if;
			end case;
	end process;
		
	logic_clk: process(rst,clk,cshift_fil)
		begin
			if (rst ='0') then
				cont_reg_fil <= VICONTFIL;
				cont_reg_kp <= VICONTKP;
				fil_en <="1000";
				--kp <= '0';
				est_act<= esperar;
			
			elsif rising_edge(clk) then  
				est_act<= est_prox;
				
				cont_reg_fil <= cont_input_fil;
				cont_reg_kp <= cont_input_kp;
				
				if cshift_fil ='1' then
					fil_en <= shift_input_fil;
				end if;
				
			end if;
	end process;

end Behavioral;