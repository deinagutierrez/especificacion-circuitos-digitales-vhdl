library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;


entity msf_flechas is
	generic(N : integer:= 22);
	Port(
			izq,der,baliza,rst, clk: in std_logic;
			luces : out std_logic_vector(7 downto 0));
end msf_flechas;

architecture Behavioral of msf_flechas is
	 -- Definición de los estados
    type t_estado is (apagado, en1, en2, en3);
    signal est_act, est_prox : t_estado;
	 constant cCONT_inicial : std_logic_vector(N-1 downto 0) := "1001100010010110011111"; --2.4999.999
	 signal CONT_reg :  std_logic_vector(N-1 downto 0);
	 signal CONT_input :  std_logic_vector(N-1 downto 0);
	 signal CONT_zero :  std_logic := '0';
	 signal b0,b1,b2,f1,f2 : std_logic := '0';
begin

    -- Contador
	 CONT_zero <= '1' when CONT_reg = "0000000000000000" else '0';
	 --CONT_input <= CONT_reg - 1 when CONT_zero = '0' else cCONT_inicial;
	 CONT_Reg <= CONT_input;
	 
	 luces(0) <= f1;
	 luces(1) <= f1;
	 luces(2) <= b1;
	 luces(3) <= b0;
	 luces(4) <= b0;
	 luces(5) <= b2;
	 luces(6) <= f2;
	 luces(7) <= f2;
	 -- Proceso de actualización de est_act
    process(clk, rst)
    begin
        if rst = '0' then
            est_act <= apagado;
				CONT_input <= cCONT_inicial;
        elsif (clk'event and clk = '1') then
				if (CONT_zero = '1') then
					est_act <= est_prox;
					CONT_input <= cCONT_inicial;
				else
					CONT_input <= CONT_reg - 1;
				end if;				
            
        end if;
    end process;
	 
	-- Proceso de lógica de estados
    process(est_act, izq, der, baliza)
    begin
        -- Por defecto, todas las salidas están apagadas
        f1 <= '0';
        b0 <= '0';
        b1 <= '0';
        b2 <= '0';
        f2 <= '0';
			
		  est_prox <= est_act;
        case est_act is
            when apagado =>
                    est_prox <= en1;
		
            when en1 =>
				
							b0 <= izq or der or baliza;
							est_prox <= en2;
					 
            when en2 =>
                
                    b0 <= izq or der or baliza;
                    b1 <= izq or baliza;
                    b2 <= der or baliza;
                    est_prox <= en3;

            when en3 =>
                    b0 <= izq or der or baliza;
                    b1 <= izq or baliza;
                    b2 <= der or baliza;
                    f1 <= izq or baliza;
                    f2 <= der or baliza;
						  est_prox <= apagado;
        end case;
    end process;

end Behavioral;
