-- ESTE ES UN MULTIPLICADOR DE 8 BITS MEJOR CODIFICADO PARA EL PARCIAL
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity multiplicador is
	generic (N : integer := 8);
	Port(	
			clk	: in std_logic;
			rst	: in std_logic;
			a		: in std_logic_vector(N-1 downto 0);
			b		: in std_logic_vector(N-1 downto 0);
			res	: out std_logic_vector(2*N-1 downto 0);
			ready	: out std_logic
	);
end multiplicador;

architecture Behavioral of multiplicador is
	
	signal CONT_reg : std_logic_vector(3 downto 0);
	signal CONT_input : std_logic_vector(3 downto 0);
	signal CONT_Zero : std_logic;
	signal CONT_load : std_logic;
	signal CONT_write : std_logic;
	constant cVICONT : std_logic_vector(3 downto 0) := "1000";
	constant cZCONT : std_logic_vector(3 downto 0) := "0000";
	

	signal P_reg : std_logic_vector(N-1 downto 0);
	signal Q_reg : std_logic_vector(N-1 downto 0);
	signal P_input : std_logic_vector(N-1 downto 0);
	signal Q_input : std_logic_vector(N-1 downto 0);
	signal PyQ_write : std_logic;
	signal clm : std_logic;
	
	signal suma : std_logic_vector(N downto 0);
	
	type estado is (inicio, cuenta,fin);
	signal est_act,est_prox : estado;
	signal listo : std_logic;
	
begin

	------------------------------------------------------------
	-- CONTADOR
	------------------------------------------------------------
	CONT_input <= cVICONT when CONT_load = '1' else CONT_reg - 1;
	CONT_Zero <= '1' when CONT_reg = cZCONT and CONT_load = '0' else '0';
	------------------------------------------------------------
	-- MULTIPLICADOR
	------------------------------------------------------------
	--mndo_input <= a when mndo_cLoad = '1' else mndo_reg; -- no tengo que tener senal de write
	
	suma <= ('0' & P_reg) + (('0' & A) and (N downto 0 => Q_reg(0)));
	
	P_input <= suma(N downto 1); -- esto es prueba de write
	Q_input <= B when clm = '1' else 
						(suma(0) & Q_reg(N-1 downto 1));
	------------------------------------------------------------
	-- SALIDA
	-----------------------------------------------------------
	res <= (P_reg & Q_reg) and (2*N-1 downto 0 => listo);
	ready <= listo;
	------------------------------------------------------------
	-- FSM
	------------------------------------------------------------
	logic_est: process(CONT_Zero, est_act)
	begin
		listo <= '0';
		PyQ_write <= '0';
		CONT_load <= '0';
		clm <= '0';
		CONT_write <= '0';
		est_prox <= est_act;
		case est_act is
			when inicio =>
					CONT_load <= '1';
					CONT_write <= '1';
					PyQ_write <= '1';
					clm <= '1';
					est_prox <= cuenta;
			when cuenta =>
					if CONT_Zero = '1' then
						est_prox <= fin;
					else
						PyQ_write <= '1';
						CONT_write <= '1';
					end if;
			when fin =>
					listo <= '1';
		end case;
		
	end process;
	
	clk_p: process(clk,rst)
	begin
		if (rst = '0') then
			est_act <= inicio;
			P_reg <= (others => '0');
			Q_reg <= (others => '0');
			CONT_reg <= (others => '0');
		elsif clk ='1' and clk'event then
			est_act <= est_prox;
			if CONT_write = '1' then
			CONT_reg <= CONT_input;
			end if;
			if PyQ_write = '1' then
				Q_reg <= Q_input;
				P_reg <= P_input;
			end if;
			
		end if;
	end process;
	
	
end Behavioral;

