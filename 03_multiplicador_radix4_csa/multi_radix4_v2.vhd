library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
-- Esta es otra version parecida a la del parcial 1
-- Teoria 5 Pag 7

entity multi_radix4_v2 is
	generic (N : integer := 8);
	Port (
			clk : in std_logic;
			rst : in std_logic;
			a : in std_logic_vector(N-1 downto 0);
			b : in std_logic_vector(N-1 downto 0);
			res : out std_logic_vector(2*N downto 0);
			ready : out std_logic
			);
end multi_radix4_v2;

architecture Behavioral of multi_radix4_v2 is
	--*************************************************--
	-- Nota: Recordar que N-1 = n | N = n+1 | N+1 = n+2
	--*************************************************--
	COMPONENT csa
	Port(
			a : in std_logic_vector(N downto 0);
			b : in std_logic_vector(N downto 0);
			c : in std_logic_vector(N downto 0);
			u : out std_logic_vector(N downto 0);
			v : out std_logic_vector(N downto 0));
	END COMPONENT;
	
	--------------------------------------------------------------
	-- SENALES CONTADOR
	--------------------------------------------------------------
	constant M : integer := 2;
	constant cVICONT : std_logic_vector(M downto 0):= "100";
	constant cZCONT : std_logic_vector(M downto 0):= "000";
	signal CONT_REG : std_logic_vector(M downto 0);
	signal CONT_Input : std_logic_vector(M downto 0);
	signal C_Zero : std_logic;
	--------------------------------------------------------------
	-- SENALES OPERADORES CSA
	--------------------------------------------------------------
	signal a_op : std_logic_vector(N downto 0);
	signal b_op : std_logic_vector(N downto 0);
	signal c_op : std_logic_vector(N downto 0);
	signal v_op : std_logic_vector(N downto 0);
	signal u_op : std_logic_vector(N downto 0);
	--------------------------------------------------------------
	-- SENALES MULTIPLICADOR
	--------------------------------------------------------------
	signal suma : std_logic_vector(N+1 downto 0);
	signal mndo : std_logic_vector(N-1 downto 0);
	signal P_reg : std_logic_vector(N downto 0);	-- resultado parcial
	signal P_input : std_logic_vector(N downto 0);
	signal P_write : std_logic;
	signal Q_reg : std_logic_vector(N-1 downto 0); -- q es el multiplicador y dnd guardo el result parcial final
	signal Q_input : std_logic_vector(N-1 downto 0);
	signal Q_write : std_logic;
	--------------------------------------------------------------
	-- SENALES FSM
	--------------------------------------------------------------
	type estado is (inicio,cuenta,fin);
	signal est_act,est_prox : estado;
	signal listo : std_logic;
	signal cLoad : std_logic; -- load mndo y q = mdor
	
begin
	--------------------------------------------------------------
	-- CONTADOR
	--------------------------------------------------------------
	C_Zero <= '1' when Cont_Reg = cZCONT and cLoad ='0' else '0';
	CONT_Input <= cVICONT when cLoad ='1' else CONT_Reg - 1;
	--------------------------------------------------------------
	-- INSTANCIA CSA
	--------------------------------------------------------------
	csa1: csa port map (
			a => a_op,	-- P
			b => b_op,	-- mndo x2
			c => c_op,	-- mndo x1
			u => u_op,
			v => v_op
		);
	--------------------------------------------------------------
	-- MULTIPLICADOR
	--------------------------------------------------------------
	mndo <= a;
	a_op <= p_reg;
	b_op <=  (mndo and (N-1 downto 0 => Q_reg(1))) & '0';
	c_op <=  ('0' & (mndo and (N-1 downto 0 => Q_reg(0))));
	
	suma <= (u_op & '0') + ('0' & v_op);
	
	q_input <= (mndo and (N-1 downto 0 => cLoad)) or 
					(suma (0) & v_op(0) & q_reg(N-1 downto 2));
	P_input <= suma(N+1 downto 1); -- son n+1 lineas
	
	--------------------------------------------------------------
	-- SALIDAS
	--------------------------------------------------------------
	res <= ((P_reg & q_reg) and (2*N downto 0 => listo));
	ready <= listo;

	--------------------------------------------------------------
	-- PROCESOS
	--------------------------------------------------------------
	cEstados: process(est_act,C_Zero)
	begin
		cLoad <= '0';
		P_write <= '0';
		Q_write <= '0';
		listo <= '0';
		
		est_prox <= est_act;
		case est_act is
		
			when	inicio => 
				cLoad <= '1';
				Q_write <= '1';
				est_prox <= cuenta;
				
			when	cuenta => 
				
				if C_Zero = '1' then
					est_prox <= fin;
				else
					P_write <= '1';
					Q_write <= '1';
				end if;
			when	fin => 
				listo <= '1';
			
			end case;
		
	end process;
	
	sync:process(clk,rst)
	begin
		if (rst = '0') then
			est_act <= inicio;
			p_reg <= (others => '0');
			Q_reg <= (others => '0');
			cont_reg <= (others => '0');
		elsif clk = '1' and clk'event then
			
			est_act <= est_prox;
			cont_reg <= cont_input;
			
			if P_write = '1' then
			 P_reg <= P_input;
			end if;
			
			if Q_write = '1' then
				Q_reg <= Q_input;
			end if;
			
		end if;
	end process;
	
end Behavioral;

