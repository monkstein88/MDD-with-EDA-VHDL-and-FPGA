-- VHDL code example --

LIBRARY ieee; -- Utilize standard IEEE VHDL library packages:
USE ieee.std_logic_1164.all;  -- defines the "std_logic", "std_logic_vector" types of signals and wires.
USE ieee.numeric_std.all;     -- defines many arithmetic operators in the form of functions, for signed and unsigned arithmetic
USE ieee.numeric_bit.all;

LIBRARY work; -- Use any libraries under "work" directory - the folder in which the current project resides.
              -- (If any are available/found at all!)

LIBRARY altera_mf; -- This is Altera/Intel's own propietary library pack. 
				   -- It invokes the built-in circuits described in Altera's/Intel's own proprietary Megafunctions

ENTITY example_basic IS -- Port interface list
  PORT(
    CLOCK_50 : IN STD_LOGIC;
	KEY      : IN STD_LOGIC_VECTOR(3 downto 0);
    HEX0     : OUT STD_LOGIC_VECTOR(6 downto 0);
  );
END ENTITY example_basic;


ARCHITECTURE ex1 OF example_basic is -- Description of the circuit

  SIGNAL ain : UNSIGNED(3 downto 0);
  
BEGIN
  -- The following is a 4-BIT HEX value to 7-SEGMENT DISPLAY decoder (active-LOW).
  HEX0 <= "1000000" WHEN ain = "0000" ELSE -- '0' 
          "1111001" WHEN ain = "0001" ELSE -- '1' 
		  "0100100" WHEN ain = "0010" ELSE -- '2'
          "0110000" WHEN ain = "0011" ELSE -- '3'
		  "0011001" WHEN ain = "0100" ELSE -- '4'
		  "0010010" WHEN ain = "0101" ELSE -- '5'
		  "0000010" WHEN ain = "0110" ELSE -- '6'
		  "1111000" WHEN ain = "0111" ELSE -- '7'
		  "0000000" WHEN ain = "1000" ELSE -- '8'
		  "0011000" WHEN ain = "1001" ELSE -- '9'
		  "0001000" WHEN ain = "1010" ELSE -- 'A'
		  "0000011" WHEN ain = "1011" ELSE -- 'b'
		  "1000110" WHEN ain = "1100" ELSE -- 'c'
		  "0100001" WHEN ain = "1101" ELSE -- 'd'
		  "0000110" WHEN ain = "1110" ELSE -- 'E'
		  "0001110" WHEN ain = "1111" ELSE -- 'F'
		  "1111111"; -- default

  -- The following part is a binary counter described in sequential statements.
  counter: PROCESS(CLOCK_50, KEY(0))
	VARIABLE loopcount : INTEGER range 0 to 1000000; -- temporary value holder
  BEGIN
    IF(KEY(0) = '0') THEN
      loopcount := 0;
	  ain <= "0000";
	ELSIF(CLOCK_50'event AND CLOCK_50='1') THEN
	  IF(loopcount = 1000000) THEN
	    loopcount := 0;
		ain <= ain + 1;
	  ELSE
	    loopcount = loopcount + 1;
	  END IF;
	END IF;
  END PROCESS;

END ARCHITECTURE ex1;