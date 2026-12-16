library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
-- EJERCICIO DEL PARCIAL ECD 2024
entity multi_radix4 is
	generic (N : integer := 8); -- n= 7 = N-1 y n+1 =8=N y n+2=9= N+1
    Port ( clk : in  STD_LOGIC;
           rst : in  STD_LOGIC;
           a : in  STD_LOGIC_VECTOR (7 downto 0);
           b : in  STD_LOGIC_VECTOR (7 downto 0);
			  res: out STD_LOGIC_VECTOR (15 downto 0);
           rdy : out  STD_LOGIC);
end multi_radix4;

architecture Behavioral of multi_radix4 is
	--constant M : integer := 9;
	component csa
		Port ( a : in  STD_LOGIC_VECTOR (N downto 0);
				 b : in  STD_LOGIC_VECTOR (N downto 0);
				 c : in  STD_LOGIC_VECTOR (N downto 0);
				 u : out  STD_LOGIC_VECTOR (N downto 0);
				 v : out  STD_LOGIC_VECTOR (N downto 0));
	end component;
	
	---------------------------------------------------
	-- Registros operaciones
	---------------------------------------------------
	
	signal suma : std_logic_vector(N+1 downto 0);
	signal mndo : std_logic_vector(N-1 downto 0);
	signal mdor_reg : std_logic_vector(N-1 downto 0):= (others => '0');
	signal mdor_input : std_logic_vector(N-1 downto 0):= (others => '0');
	signal mdor_write : std_logic:='0';
	signal cmult_load : std_logic:='0';
	
	signal p_input : std_logic_vector(N-1 downto 0):= (others => '0');
	signal p_reg  : std_logic_vector(N-1 downto 0):= (others => '0');
	signal p_write : std_logic:='0';
	
	signal a_op,b_op,c_op: std_logic_vector(N downto 0):= (others => '0');
	signal u_op,v_op: std_logic_vector(N downto 0):= (others => '0');

	---------------------------------------------------
	-- Contador
	---------------------------------------------------
	signal Cont_reg : std_logic_vector(2 downto 0);
	signal cont_input : std_logic_vector(2 downto 0);
	signal Cont_write :std_logic;
	signal Cont_Zero :std_logic;
	signal Cont_Load :std_logic;
	constant cVICONT : std_logic_vector(2 downto 0):= "100";
	constant cZero : std_logic_vector(2 downto 0):= "000";
	
	---------------------------------------------------
	-- FSM
	---------------------------------------------------
	type state is (inicio, cuenta,fin);
	signal est_act,est_prox : state;
	signal mndox2,mndox1 : std_logic;
	signal listo_fsm : std_logic;
	
begin
	
	--------------------------------------------------------------
	-- Contador
	--------------------------------------------------------------
	Cont_input <= Cont_reg - '1' when Cont_load = '0' else cVICONT;
	Cont_Zero <= '1' when Cont_reg = cZero else '0';
	--------------------------------------------------------------
	-- Instancia
	--------------------------------------------------------------
	csa1: csa port map(
				a => a_op,
				b => b_op,
				c => c_op,
				u => u_op,
				v => v_op
				);
	--------------------------------------------------------------
	-- Operaciones
	--------------------------------------------------------------
	a_op <= '0'& (p_reg and (N-1 downto 0 =>p_write));
	b_op <= (mndo and (N-1 downto 0 => (mndox2 and mdor_reg(1)))) & '0';
	c_op <= '0' &(mndo and (N-1 downto 0 => (mndox1 and mdor_reg(0))));
	
	suma <= (u_op &'0') + ('0'& v_op);
	
	p_input <= suma(N+1 downto 2);
	
	mndo <= a;
	mdor_input <= (suma(1 downto 0) & mdor_reg(N-1 downto 2)) or (b and (N-1 downto 0 => cmult_load));

	--------------------------------------------------------------
	-- Salidas
	--------------------------------------------------------------
	res <= (p_reg & mdor_reg and (2*N-1 downto 0 => listo_fsm));
	--p_reg & mdor_reg when listo_fsm = '1' else (2*N-1 downto 0 => '0');
	--
	rdy <= listo_fsm;
	--------------------------------------------------------------
	-- Procesos
	--------------------------------------------------------------
	process(est_act, Cont_zero)
	begin
	mndox2 <= '0';
	mndox1 <= '0';
	Cont_Load <= '0';
	Cont_write <= '0';
	listo_fsm <= '0';
	p_write <= '0';
	mdor_write <= '0';
	cmult_load <= '0';
	est_prox <= est_act;
	
	case est_act is
		when inicio =>
							Cont_Load <= '1';
							cmult_load <= '1';
							est_prox <= cuenta;
							Cont_write <= '1';
							p_write <= '1';
							mdor_write <= '1';
		when cuenta =>
							if (Cont_zero = '1') then
								est_prox <= fin;
							else
								Cont_write <= '1';
								p_write <= '1';
								mdor_write <= '1';
								mndox2 <= '1';
								mndox1 <= '1';
								
							end if;
		when fin =>
						listo_fsm <= '1';
	end case;
	end process;
	
	change_est: process(clk,rst, Cont_write)
	begin
		if rst = '0' then
			est_act <= inicio;
			p_reg <=(others => '0');
			mdor_reg <=(others => '0');
			cont_reg <=(others => '0');
			
		elsif clk ='1' and clk'event then
			est_act <= est_prox;
			if mdor_write = '1' then
				mdor_reg <= mdor_input;
			end if;
			
			if Cont_write = '1' then
				Cont_reg <= Cont_input;
			end if;
			
			if p_write = '1' then
				p_reg <= p_input;
			end if;
			
		end if;
	end process;


end Behavioral;

