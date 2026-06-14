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
   aout <= "1000000" when ain = "0000" else -- 0
           "1111001" when ain = "0001" else -- 1
		   "0100100" when ain = "0010" else -- 2
		   "0110000" when ain = "0011" else -- 3
		   "0011001" when ain = "0100" else -- 4
		   "0010010" when ain = "0101" else -- 5
		   "0000010" when ain = "0110" else -- 6
		   "1111000" when ain = "0111" else -- 7
		   "0000000" when ain = "1000" else -- 8
		   "0011000" when ain = "1001" else -- 9
		   "0001000" when ain = "0100" else -- A
		   "0000011" when ain = "0101" else -- B
		   "1000110" when ain = "0110" else -- C
		   "0100001" when ain = "0111" else -- D
		   "0000110" when ain = "1000" else -- E
		   "0001110" when ain = "1001" else -- F
		   "1111111" ; -- default case   
END ARCHITECTURE;