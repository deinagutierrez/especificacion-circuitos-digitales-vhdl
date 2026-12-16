library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Entidad del Test Bench
entity tb_mux_cont is
    -- en el test bench no se define la entiendad
end tb_mux_cont;
-- Arquitectura del Test Bench
architecture Behavioral of tb_mux_cont is

    -- Declaración de señales internas para el test bench
    signal clk      : std_logic := '0';
    signal w        : std_logic := '0';
    signal sel      : std_logic_vector(1 downto 0) := "00";
    signal load     : std_logic_vector(3 downto 0) := "0000";
    signal salida   : std_logic_vector(3 downto 0);

    -- Constante para definir el periodo del reloj
    constant cCLK_period : time := 10 ns;

    begin

    -- Instanciación del DUT (Design Under Test)
    uut: entity work.mux_cont
        port map (
            clk => clk,
            w => w,
            sel => sel,
            load => load,
            salida => salida
        );

    -- Generación de la señal de reloj
    clk_process: process
    begin
        while True loop
            clk <= '0';
            wait for cCLK_period / 2;
            clk <= '1';
            wait for cCLK_period / 2;
        end loop;
    end process;

    -- Proceso de estímulo
    stimulus: process
    begin
        -- Inicialización de señales
        w <= '0';
        sel <= "00";  -- Seleccionar inic_sig ("1111")
        load <= "0011";
        wait for cCLK_period * 2;

        -- Prueba: Cargar valor específico en el contador usando la señal de escritura
        w <= '1';
        sel <= "01";  -- Seleccionar load
        wait for cCLK_period;

        -- Prueba: Incrementar el contador
        w <= '0';     -- Desactivar escritura para permitir conteo
        sel <= "10";  -- Seleccionar incremento
        wait for cCLK_period * 5;

        -- Prueba: Decrementar el contador
        sel <= "11";  -- Seleccionar decremento
        wait for cCLK_period * 5;

        -- Prueba: Reiniciar el contador (seleccionando "00" debería resetear a "1111")
        sel <= "00";
        wait for cCLK_period;

        -- Prueba: Dejar el contador contando solo
        wait for cCLK_period * 10;

        -- Detener la simulación
        wait;
    end process;
end Behavioral;

