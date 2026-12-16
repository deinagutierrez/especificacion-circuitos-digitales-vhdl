-- TestBench Template 

  LIBRARY ieee;
  USE ieee.std_logic_1164.ALL;
  USE ieee.numeric_std.ALL;

  ENTITY tb_FA_Nbits IS
  END tb_FA_Nbits;

  ARCHITECTURE behavior OF tb_FA_Nbits IS 
	--Declaracion de signals para conectar con el DUT (Device Under Test)
	
	SIGNAL a 	 : STD_LOGIC_VECTOR(3 downto 0);
	SIGNAL B     : STD_LOGIC_VECTOR(3 downto 0);
	SIGNAL Cin   : STD_LOGIC;
	SIGNAL Sum   : STD_LOGIC_VECTOR(3 downto 0);
	SIGNAL Cout  : STD_LOGIC;

  -- Component Declaration
          COMPONENT NBitsAdder
          PORT(
                  A     : in  STD_LOGIC_VECTOR(3 downto 0);
						B     : in  STD_LOGIC_VECTOR(3 downto 0);
						Cin   : in  STD_LOGIC;
						Sum   : out STD_LOGIC_VECTOR(3 downto 0);
						Cout  : out STD_LOGIC
                  );
          END COMPONENT;

          

  BEGIN

  -- Component Instantiation
          uut: NBitsAdder PORT MAP(
                  A     => A,
						B     => B,
						Cin   => Cin,
						Sum   => Sum,
						Cout  => Cout
          );


  --  Test Bench Statements
     tb : PROCESS
     BEGIN
			-- Caso 1
        A <= "0000";
        B <= "0000";
        Cin <= '0';
		  wait for 10 ns;
		  assert (Sum = "0000" and Cout = '0') report "Error en el caso 1" severity warning;
        --wait for 1 ns;
		  
		  -- Caso 2
        A <= "0001";
        B <= "0001";
        Cin <= '0';		  
        wait for 10 ns;
		  assert (Sum = "0010" and Cout = '0') report "Error en el caso 2" severity warning;
        
		  
		  -- Caso 3
        A <= "0011";
        B <= "0011";
        Cin <= '0';
        wait for 10 ns;
        assert (Sum = "0110" and Cout = '0') report "Error en el caso 3" severity warning;

        -- Caso 4
        A <= "0101";
        B <= "0101";
        Cin <= '1';
        wait for 10 ns;
        assert (Sum = "1011" and Cout = '0') report "Error en el caso 4" severity warning;
			
			-- Caso 5
        A <= "1111";
        B <= "1111";
        Cin <= '1';
        wait for 10 ns;
        assert (Sum = "1111" and Cout = '1') report "Error en el caso 5" severity warning;

		  
        wait; -- will wait forever
     END PROCESS tb;
  --  End Test Bench 

  END;
