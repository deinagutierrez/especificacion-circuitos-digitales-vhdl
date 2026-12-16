library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity multiplicador is
generic (N: integer := 8);
	Port(	
			clk	: in std_logic;
			rst	: in std_logic;
			a		: in std_logic_vector(N-1 downto 0);		-- factor 1
			b		: in std_logic_vector(N-1 downto 0);		-- factor 2
			calc	: in std_logic;									-- indica si aun estoy ingresando numeros
			res	: out std_logic_vector(2*N-1 downto 0);	-- devuleve el resultado
			ready	: out std_logic									-- termino el multiplicador
	);
end multiplicador;

architecture Behavioral of multiplicador is
-- contador

	signal cont_reg	: std_logic_vector(3 downto 0);
	signal cont_in		: std_logic_vector(3 downto 0);
	signal cZero		: std_logic;
	signal clcont		: std_logic;	-- ctrl load contador
	signal dcont		: std_logic;	-- ctrl cont decrementar
	
	-- estdos
	type t_estado is (inicio,cuenta,fin);
	signal est_act,est_prox : t_estado;
	
	-- multiplicador
	signal mando		: std_logic_vector(N downto 0):= ('0'&A); -- multiplicando
	signal res_reg	: std_logic_vector(2*N-1 downto 0);
	signal res_input	: std_logic_vector(2*N-1 downto 0);
	signal suma			: std_logic_vector(N downto 0)	:= (others => '0');
	signal r1_reg		: std_logic_vector(N-1 downto 0)	:= (others => '0');
	signal r1_input	: std_logic_vector(N-1 downto 0)	:= (others => '0');
	signal r2_reg		: std_logic_vector(N-1 downto 0)	:= (others => '0');
	signal r2_input	: std_logic_vector(N-1 downto 0)	:= (others => '0');		
	signal clm			: std_logic;	-- ctrl load multiplicador
	signal cls			: std_logic;	--	ctrl load suma
	signal csm			: std_logic;
	
	-- Senales para capturar la salida correcta del multiplicador
	signal cZero_prev : std_logic;
		
begin

	--multiplicador
	r1_input <= suma(N downto 1) and (N-1 downto 0 =>cls);	
	r2_input <= ((N-1 downto 0 =>clm) and B) OR ((suma(0)&r2_reg(N-1 downto 1)) and (N-1 downto 0 =>csm));

	mando 	<= ('0'&A) and (N downto 0 => r2_reg(0));	
	suma 		<= mando + ('0' & r1_reg) ;
	
	-- contador
	cZero 	<= '1' when cont_reg = (3 downto 0 =>'0') else '0';	
	cont_in 	<= (cont_reg - 1) when dcont ='1' else 
					"1000" when clcont='1' else "0000";
	
	-- Captura el resultado cuando viene el flanco de cZero
	res_input <= r1_reg & r2_reg when cZero_prev = '0' and cZero = '1' else res_reg;
	
	-- salidas
	ready <= cZero;
	res 	<= res_reg;
	
	p2: process(est_act,czero, calc)
		begin
		clcont 	<= '0';
		dcont 	<= '0';
		cls		<= '0';
		clm		<= '0';
		csm		<= '0';
		
		est_prox <= est_act;
		
		case est_act is
			when inicio =>
								clcont	<= '1';
								clm		<= '1';
								est_prox <= cuenta;
			when cuenta =>
								if (CZero = '0') then
									dcont <= '1';
									cls	<= '1';
									csm	<= '1';
								else
									est_prox <= fin;
								end if;
			when fin =>
								
								if calc = '1' then
									est_prox <= inicio;
								else
									est_prox <= fin;
								end if;
		end case;		
	end process;
	
	p1:process(clk,rst)
		begin			
			if (rst = '0') then
				est_act	<= inicio;
				res_reg <= "0000000000000000";
			elsif rising_edge(clk) then
				est_act	<= est_prox;		-- update state
				
				cont_reg	<= cont_in;			-- update cont
				
				r1_reg	<= r1_input;		-- update registers
				r2_reg	<= r2_input;
				
				cZero_prev <= cZero;
				res_reg <= res_input;
			end if;
			
	end process;


end Behavioral;
