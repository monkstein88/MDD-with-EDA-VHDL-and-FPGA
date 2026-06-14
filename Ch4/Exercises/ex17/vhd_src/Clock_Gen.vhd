LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- This will be a clock signal generator - with clock division, for example , the four outputs of 
-- a 4-bit counter,  can each be used as a clock signal - dividing the frequency by 2, at each counter
ENTITY Clock_Gen IS 
   PORT(
     CLOCK_50 : IN STD_LOGIC; -- 50 [MHz] input
     RESET    : IN STD_LOGIC;
     CLK_100  : BUFFER STD_LOGIC -- 100 [Hz] output
   );
END ENTITY;

-- For the stopwatch we need a frequency generator with a fixed frequency output to keep time. Here we 
-- will use a modulo-N counter for that purpose. A modulo-N counter is a counter that counts from 0 to N-1. 
-- A pulse is generated when the counter goes from N-1 to 0. So once every N cycles, thus f/N MHz. 
-- A vrariable "loopcount" implemts a module-2500000 counter - which toggles

ARCHITECTURE alone OF Clock_Gen IS
 signal io_clk_100 : std_logic;
BEGIN

  -------------------------------------------------------------------------------------------------------
  -- This circuit generatea a 100 Hz clock from the 50 MHz clock. The singal clk_100 is initialized to
  -- '0' and is flipped each time loocount reaches 249999. Thus, the cycle time of clk_100 is decided by 
  -- 2 * 250000  = 500000; and the frequency of CLK_100 is 50 MHz/ 500000 = 100 Hz
  -------------------------------------------------------------------------------------------------------
   Clock_Gen_100Hz: PROCESS(CLOCK_50, RESET) IS
      variable loopcount : integer range 0 to 250000;
   BEGIN 
      If(RESET = '0') then -- async reset , active low
	     CLK_100 <= '0';
         loopcount := 0;
      Elsif(rising_edge(CLOCK_50)) then		 
	     if(loopcount = 249999) then 
		    loopcount := 0; 
			CLK_100 <= not CLK_100; -- flip clk_100 
		 else 
		    loopcount := loopcount + 1;
		 end if; 
	  End if;
   END PROCESS;    
END ARCHITECTURE;