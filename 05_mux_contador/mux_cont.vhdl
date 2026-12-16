library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Objetivo: hacer un multiplexor 4 a 1 y un contador mod 16
-- mux in = inic = "1111", load (valor cargado), inc y dec (incremento y decremento), sel (selector)
-- mux out = mux_sal
-- contador in: mux_sal, clk (clock), y w (signal write)


entity mux_cont is
    Port(
        clk : in STD_LOGIC;                         -- reloj
        w : in STD_LOGIC;                           -- escritura
        sel: in STD_LOGIC_VECTOR(1 downto 0);       -- selector del mux
        load: in STD_LOGIC_VECTOR(3 downto 0);      -- valor de entrada contador
        salida: out STD_LOGIC_VECTOR(3 downto 0)    --salida definitiva
    );
end mux_cont;


architecture Behavioral of mux_cont is
    -- signals
    signal inic_sig : std_logic_vector(3 downto 0) := "1111";
    signal inc_sig  : std_logic_vector(3 downto 0);
    signal dec_sig  : std_logic_vector(3 downto 0);
    signal mux_sal  : std_logic_vector(3 downto 0);
    signal cont_actual : std_logic_vector(3 downto 0);

    begin
        inc_sig <= std_logic_vector(unsigned(cont_actual) + 1);
        dec_sig <= std_logic_vector(unsigned(cont_actual) - 1);

    -- comportamiento mux4a1
    mux: process(sel, load)
    begin
        case sel is
            when "00" => mux_sal <= inic_sig;
            when "01" => mux_sal <= load;
            when "10" => mux_sal <= inc_sig;
            when "11" => mux_sal <= dec_sig;
            when others => mux_sal <= "0000";  -- Default case
        end case;
    end process;

    --comportamiento contador
    cont: process(clk, w, cont_actual)
    begin
        if rising_edge(clk) then
            if w = '1' then
                cont_actual <= mux_sal;
            else                            -- sigue contando
                if(cont_actual = "1111") then
                    cont_actual <= "0000";
                else
                    cont_actual <= std_logic_vector(unsigned(cont_actual) + 1);
                end if;
            end if;
        end if;
    end process;

    salida <= cont_actual;

end Behavioral;
