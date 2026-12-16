library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
--use IEEE.NUMERIC_STD.ALL;
-- admin version 2
-- tiene 3 estados y pide confirmacion para ingresar cada numero numero.
-- Estado de carga, de confirmacion del valor ingresado 
-- y fin que pone a la salida el resultado de la multiplicacion
entity admin is
    Port ( clk : in  STD_LOGIC;
           rst : in  STD_LOGIC;
           dato : in  STD_LOGIC_VECTOR (3 downto 0);
           ready_tec : in  STD_LOGIC;
			  ready_multi : in  STD_LOGIC;
           res_multi : in  STD_LOGIC_VECTOR (15 downto 0);
			  go_multi :  out STD_LOGIC;
			  print_dat : out STD_LOGIC_VECTOR (15 downto 0);
           factor1 : out  STD_LOGIC_VECTOR (7 downto 0);
           factor2 : out  STD_LOGIC_VECTOR (7 downto 0));
end admin;

architecture Behavioral of admin is
	type state is (carga,confirmacion, fin);
	signal est_act, est_prox : state;
	
	signal CONT_dato_reg : std_logic_vector(2 downto 0);
	signal CONT_dato_input : std_logic_vector(2 downto 0);
	signal cZero_dato : std_logic;
	
	signal numeros_reg : std_logic_vector(15 downto 0);  -- guarda los 4 numeros de 4 bits, que luego le pasa al display
	signal numeros_input : std_logic_vector(15 downto 0);
	
	-- Signals control
	signal ready_result : std_logic;	-- ready para mostrar resultado por display, copia rdy del multi..
	signal cAlta, cBaja : std_logic;	-- Indica si se decrementa o in crementa el contador
	signal ready_before : std_logic;	-- almacena estado previo del ready del teclado "ready_tec"
	signal ready_event : std_logic;	-- es 1 cuando se produce un evento de teclado similar a ready_tec'event
	signal wAlta, wBaja : std_logic; -- habilita la escritura del control Alta y control baja
	
begin
	
	-- Flanco de ready = se envio un dato
	ready_event <= '1' when ready_before = '0' and ready_tec = '1' else '0';
	
	-- Control de baja o borrado de un numero
	cBaja <= '1' when ready_event = '1' and dato ="1011" and CONT_dato_reg /="100" and wBaja = '1' else '0';
	
	-- Control de alta o para agregar un numero
	cAlta <= '1' when  ready_event = '1' and cZero_dato = '0' and wAlta = '1' else '0';
	
	cZero_dato <= '1' when CONT_dato_reg = "000" else '0';
	
	--Contador de inserciones
	CONT_dato_input <= CONT_dato_reg - 1 when cAlta ='1' else
						 CONT_dato_reg + 1 when cBaja ='1' else
						 CONT_dato_reg;
	
	-- Inputs
	numeros_input <= numeros_reg(11 downto 0) & dato when cAlta ='1' else
							"0000" & numeros_reg(15 downto 4) when cBaja = '1' else
							numeros_reg;	
	-- Outputs
	print_dat <= numeros_reg when ready_result = '0' else res_multi;
	factor1 <= numeros_reg(7 downto 0);
	factor2 <= numeros_reg(15 downto 8);	
	
	logic_clk: process (rst,clk)
	begin
		if rst ='0' then
			-- poner contador y registro a 0
			CONT_dato_reg <= "100";
			numeros_reg <= "0000000000000000";
			ready_before <= '0';
			est_act <= carga;
		elsif rising_edge(clk) then
			-- acutalizar registros
			numeros_reg <= numeros_input;
			CONT_dato_reg <= CONT_dato_input;
			ready_before <= ready_tec;
			est_act <= est_prox;
		end if;
	end process;
	
	state_logic:process(est_act, ready_event, dato, ready_multi,cZero_dato)
	begin
		ready_result <= '0';
		go_multi <= '0';
		wAlta <= '0';
		wBaja <= '0';
		
		est_prox <= est_act;
		case est_act is
			when carga =>
					wAlta <= '1';
					if ready_event = '1' then -- incresa una tecla => voy a confirmar  
						est_prox <= confirmacion;
					end if;
			when confirmacion =>
					wBaja <= '1'; 			-- flag calta no escribe | flag solo cbaja escribe
					if cZero_dato ='1' and ready_event = '1' and dato = "1010" then -- si cont = 0 y evento_tec y es A = termino
							est_prox <= fin;
							go_multi <= '1';
					elsif ready_event = '1' and (dato = "1010" or dato = "1011") then -- si evento_tec y es A => dejo como esta o si es b shift a der y vuelvo
							est_prox <= carga;
					end if;
			when fin =>
					ready_result <= ready_multi; 
		end case;
	end process;

end Behavioral;

