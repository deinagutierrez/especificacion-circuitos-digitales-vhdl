library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_level is
    Port ( clk : in  STD_LOGIC;
           rst : in  STD_LOGIC;
           col : in  STD_LOGIC_VECTOR (3 downto 0);
           fil : out  STD_LOGIC_VECTOR (3 downto 0);
           select_d : out  STD_LOGIC_VECTOR (3 downto 0);
           digito_d : out  STD_LOGIC_VECTOR (7 downto 0));
end top_level;

architecture Behavioral of top_level is
	
	-- Componentes
	 COMPONENT admin
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         dato : IN  std_logic_vector(3 downto 0);
         ready_tec : IN  std_logic;
         ready_multi : IN  std_logic;
         res_multi : IN  std_logic_vector(15 downto 0);
			go_multi : OUT STD_LOGIC;
         print_dat : OUT  std_logic_vector(15 downto 0);
         factor1 : OUT  std_logic_vector(7 downto 0);
         factor2 : OUT  std_logic_vector(7 downto 0)
        );
    END COMPONENT;
	 
	 COMPONENT ctrl_teclado
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         col : IN  std_logic_vector(3 downto 0);
         fil : OUT  std_logic_vector(3 downto 0);
         tecla : OUT  std_logic_vector(3 downto 0);
			ready : OUT  std_logic
        );
    END COMPONENT;
	 
	 COMPONENT multiplicador
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         a : IN  std_logic_vector(7 downto 0);
         b : IN  std_logic_vector(7 downto 0);
			calc : IN std_logic;
         res : OUT  std_logic_vector(15 downto 0);
         ready : OUT  std_logic
        );
	 END COMPONENT;
	 
	 COMPONENT display
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         nro1 : IN  std_logic_vector(3 downto 0);
         nro2 : IN  std_logic_vector(3 downto 0);
         nro3 : IN  std_logic_vector(3 downto 0);
         nro4 : IN  std_logic_vector(3 downto 0);
         selector : OUT  std_logic_vector(3 downto 0);
         digito : OUT  std_logic_vector(7 downto 0)
        );
    END COMPONENT;
	 
	-- Signals para conexion
	signal rdy_tec_admin : std_logic;
	signal rdy_mult_admin : std_logic;
	signal print_dato	: std_logic_vector(15 downto 0);
	signal dato_in_tec_admin : std_logic_vector(3 downto 0);
	signal res_mult_admin : std_logic_vector(15 downto 0);
	signal factor1, factor2 : std_logic_vector (7 downto 0);
	signal go_multi_admin :std_logic;
begin

	 entAdmin: admin PORT MAP (
          clk => clk,
          rst => rst,
          dato => dato_in_tec_admin,
          ready_tec => rdy_tec_admin,
          ready_multi => rdy_mult_admin,
          res_multi => res_mult_admin,
			 go_multi => go_multi_admin,
          print_dat => print_dato,
          factor1 => factor1,
          factor2 => factor2
        );
	 entTec: ctrl_teclado PORT MAP (
          clk => clk,
          rst => rst,
          col => col,
          fil => fil,
          tecla => dato_in_tec_admin,
			 ready => rdy_tec_admin
        );
		  
	entMulti: multiplicador PORT MAP (
          clk => clk,
          rst => rst,
          a => factor1,
          b => factor2,
			 calc => go_multi_admin,
          res => res_mult_admin,
          ready => rdy_mult_admin
        );
		  
	entDisplay: display PORT MAP (
          clk => clk,
          rst => rst,
          nro1 => print_dato(3 downto 0),
          nro2 => print_dato(7 downto 4),
          nro3 => print_dato(11 downto 8),
          nro4 => print_dato(15 downto 12),
          selector => select_d,
          digito => digito_d
        );
		
end Behavioral;

