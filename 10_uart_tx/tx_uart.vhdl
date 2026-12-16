library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity TX_UART is
    Port(
        clk     : in  std_logic;
        rst     : in  std_logic;
        trign   : in  std_logic;
        data_in : in  std_logic_vector(7 downto 0);
        so      : out std_logic
    );
end TX_UART;

architecture Behavioral of TX_UART is

	-- Constantes
    constant cPrescaler_27 : unsigned(4 downto 0) := "11010";
    constant cC16_16       : unsigned(3 downto 0) := "1111";
    constant cB10_10       : unsigned(3 downto 0) := "1001";

    -- ==========================================
    -- DATAPATH (Tríadas)
    -- ==========================================
    signal COUNT_Pre_reg   : unsigned(4 downto 0):=(others => '0');
    signal COUNT_Pre_input : unsigned(4 downto 0):=(others => '0');

    signal COUNT_C16_reg   : unsigned(3 downto 0):=(others => '0');
    signal COUNT_C16_input : unsigned(3 downto 0):=(others => '0');

    signal COUNT_B10_reg   : unsigned(3 downto 0):=(others => '0');
    signal COUNT_B10_input : unsigned(3 downto 0):=(others => '0');

    -- -- El registro de entrada paralela que pediste devolver
    signal DATA_pi_reg     : std_logic_vector(7 downto 0):=(others => '0'); -- tipo latch
    signal DATA_pi_input   : std_logic_vector(7 downto 0):=(others => '0');

    signal DATA_sh_reg     : std_logic_vector(9 downto 0):=(others => '0');
    signal DATA_sh_input   : std_logic_vector(9 downto 0):=(others => '0');

    -- ==========================================
    -- SEÑALES DE CONTROL
    -- ==========================================
    signal zero_pre : std_logic;
    signal zero_c16 : std_logic;
	 signal last : std_logic; -- zero_b10
	 --signal w_pre,w_c16,w_b10 : std_logic;

    signal run : std_logic;
    signal DATA_sh_ld  : std_logic;
    signal she : std_logic;
	 signal she_tick, she_reg : std_logic;

    -- FSM de 2 estados
    type t_state is (INIT, TX);
    signal state_present, next_state : t_state;

begin

	-- ==========================================
	-- 1. LÓGICA COMBINACIONAL (Datapath)
	-- ==========================================

	-- Ticks (Banderas de fin de cuenta)
	zero_pre <= '1' when COUNT_Pre_reg = 0 else '0';
	zero_c16 <= '1' when COUNT_C16_reg = 0 else '0';
	last <= '1' when COUNT_B10_reg = 0 else '0';
	she_tick <= '1' when (she = '1' and she_reg = '0') else '0';
	-- Contadores

   COUNT_Pre_input <= cPrescaler_27 when (run = '0' or zero_pre = '1') else
                      COUNT_Pre_reg - 1 when (run = '1') else COUNT_Pre_reg;


    -- C16: Se congela en 15 si run='0'. Si no, descuenta cuando pre=0.
    COUNT_C16_input <= cC16_16 when (run = '0' or (zero_pre = '1' and zero_c16 = '1')) else
                       COUNT_C16_reg - 1 when (run = '1' and zero_pre = '1') else
                       COUNT_C16_reg;

    -- B10: Solo se recarga a 9 cuando la FSM da la orden 'ld'.
    -- Si llega a 0 (last='1'), se QUEDA en 0 para que la FSM pueda ver el final del bit Stop.
    COUNT_B10_input <= cB10_10 when (DATA_sh_ld = '1') else
                       COUNT_B10_reg - 1 when (run = '1' and zero_pre = '1' and zero_c16 = '1' and last = '0') else
                       COUNT_B10_reg;

	-- REGISTROS DE DATOS

   -- Carga el dato paralelo al presionar el trigger estando en INIT
   --DATA_pi_input <= not data_in when ( trign = '0') else DATA_pi_reg;

	-- Esto reemplaza a tu "latch" de forma segura para FPGA.
    -- Si trign=0, copia el dato. Si no, mantiene su valor. Todo sincronizado por clk abajo.
    DATA_pi_input <= not data_in when (trign = '0') else
                     DATA_pi_reg;

	-- Desplazamiento habilitado al terminar cada bit
   she <= '1' when (run = '1' and zero_c16 = '1') else '0'; -- es necesario el zero_pre =1? porque agrega logica

   -- Shift Register: carga el PI negado (como tenías en tu código)
   DATA_sh_input <= ('0' & DATA_pi_input & '1') when (DATA_sh_ld = '1') else
                    ('0' & DATA_sh_reg(9 downto 1)) when (she_tick = '1') else
                    DATA_sh_reg;

   -- Salida serie (shift a derecha, LSB First)
   so <= not DATA_sh_reg(0);

	-- ==========================================
    -- 2. LÓGICA DE CONTROL
    -- ==========================================
    fsm: process(state_present, trign, last, zero_pre, zero_c16)
    begin
        next_state <= state_present;
        run <= '0';
        DATA_sh_ld  <= '0';

        case state_present is
            when INIT =>
						-- DATA_sh_ld <= '1';
                if trign = '0' then
                    DATA_sh_ld <= '1';
                    next_state <= TX;
                end if;

            when TX =>
                run <= '1';

                if (last = '1' and zero_c16 = '1' and zero_pre = '1') then
                    next_state <= INIT;
                end if;

        end case;
    end process;

    -- ==========================================
    -- 3. MEMORIA SECUENCIAL
    -- ==========================================
   sync_proc: process(clk, rst)
    begin
        if (rst = '1') then
            state_present <= INIT;
            DATA_pi_reg   <= (others => '0');
            DATA_sh_reg   <= (others => '0'); -- Ponemos todo en 0 (que será '1' en la línea por el NOT)
            COUNT_Pre_reg <= cPrescaler_27;
            COUNT_C16_reg <= cC16_16;
            COUNT_B10_reg <= cB10_10;
        elsif rising_edge(clk) then
            state_present <= next_state;
            DATA_pi_reg   <= DATA_pi_input;

            COUNT_Pre_reg <= COUNT_Pre_input;
            COUNT_C16_reg <= COUNT_C16_input;
            COUNT_B10_reg <= COUNT_B10_input;

				DATA_sh_reg   <= DATA_sh_input;
				she_reg <= she;

        end if;
    end process;

end Behavioral;

