	LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY sevenseg IS 
  PORT(
    ain  : IN  std_logic_vector(3 DOWNTO 0);
    aout : OUT std_logic_vector(6 DOWNTO 0)
  );
END ENTITY sevenseg;


ARCHITECTURE decoder OF sevenseg IS 
---
BEGIN     --gfedcba
   aout <= "1000000" when ain = x"0" else -- 0 --> o
           "1100011" when ain = x"1" else -- 1 --> u
		   "0100100" when ain = x"2" else -- 2  
		   "0110000" when ain = x"3" else -- 3  
		   "0010001" when ain = x"4" else -- 4 --> y
		   "0010010" when ain = x"5" else -- 5 --> S
		   "0000010" when ain = x"6" else -- 6  
		   "1111000" when ain = x"7" else -- 7     
		   "0000000" when ain = x"8" else -- 8     
		   "0011000" when ain = x"9" else -- 9  
		   "1001000" when ain = x"A" else -- A --> n
		   "0000011" when ain = x"B" else -- B     
		   "1000110" when ain = x"C" else -- C
		   "0100001" when ain = x"D" else -- D     
		   "0000110" when ain = x"E" else -- E     
		   "1111111" when ain = x"F" else -- F --> blank
		   "1111111" ; -- default case   
		
END ARCHITECTURE;