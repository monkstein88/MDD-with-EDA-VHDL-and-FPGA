-- FPGA: 5CSXFC6D6F31C6 device (DE10-STANDARD board kit) 
-- Description: A 4-bit counter example

LIBRARY IEEE;
   USE IEEE.std_logic_1164.all;
   USE IEEE.numeric_std.all; 
   
   
ENTITY counter IS
   GENERIC(
	  EXT_CLK_FREQ   : NATURAL := 50_000_000;
	  EXT_CLK_PERIOD : TIME    := 20.0000 ns
   );
   PORT(
      CLOCK, ARESET_N : IN     STD_LOGIC; 
      COUNT           : BUFFER STD_LOGIC_VECTOR(3 downto 0)
   );
END ENTITY; 


ARCHITECTURE RTL of counter IS 
-- 
BEGIN 
   Counter_Example : PROCESS(CLOCK, ARESET_N) IS 
   --
   BEGIN 
      IF(ARESET_N = '0') THEN 
	     COUNT <= x"0";
	  ELSIF(RISING_EDGE(CLOCK)) THEN 
	     COUNT <= std_logic_vector(unsigned(COUNT) + 1);
	  END IF;
   END PROCESS;
END ARCHITECTURE;