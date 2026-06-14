LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

-- This is the 7-segment decoder for the 4 digit HEX displays. 
-- Note: This purely a combinational circuit and therefore has no "clock" or "reset" and no register in the circuit.
ENTITY sevenseg IS 
  PORT(
    ain  : IN  std_logic_vector(3 DOWNTO 0);
    aout : OUT std_logic_vector(6 DOWNTO 0)
  );
END ENTITY sevenseg;


ARCHITECTURE decoder OF sevenseg IS 
---
BEGIN
   aout <= "1000000" when ain = x"0" else -- 0
           "1111001" when ain = x"1" else -- 1
		   "0100100" when ain = x"2" else -- 2
		   "0110000" when ain = x"3" else -- 3
		   "0011001" when ain = x"4" else -- 4
		   "0010010" when ain = x"5" else -- 5
		   "0000010" when ain = x"6" else -- 6
		   "1111000" when ain = x"7" else -- 7
		   "0000000" when ain = x"8" else -- 8
		   "0011000" when ain = x"9" else -- 9
		   "0001000" when ain = x"A" else -- A
		   "0000011" when ain = x"B" else -- B
		   "1000110" when ain = x"C" else -- C
		   "0100001" when ain = x"D" else -- D
		   "0000110" when ain = x"E" else -- E
		   "0001110" when ain = x"F" else -- F
		   "1111111" ; -- default case   
END ARCHITECTURE;