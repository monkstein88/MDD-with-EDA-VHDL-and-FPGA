LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;


-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- SLOW CLOCK GENERATOR 

-- The following VHDL code describes a frequency generator with external input to control the output frequency This design uses two layers of counters: "loopcount" and "switchcount". 
-- The first layer counter uses "loopcount" to count from 0 to 1999999. This means that it takes 2000000 cycles for "loopcount" to go back to 0 and to increment "switchcount" by 1. 
-- Assuming that the frequency of the input "clock" is f [MHz], then "switchcount" is being incremented at frequency f/2000000 [MHz]. When we use the 50 [MHz] clock available on the 
-- DE10-STANDARD board, the "switchcount" is being incremented at 25 [Hz]. The second layer counter "switchcount" will count from 0 to "SW(3 downto 0)". The variable "switchcount" was 
-- declared as  "integer range 0 to 15" and therefore was realized as a 4-bit number. When "SW(3 downto 0)" = x"0", then "switchcount >= unsigned(SW(3 downto 0))" is always true. 
-- Therefore, "switchcount" will stay at 0 and "slow_clock" is being toggled between '0' and '1' at 25 [Hz]. The frequency of "slow_clock" is thus 25/2 [Hz] = 12.5 [Hz] and duty cycle 
-- of 50%. When "SW(3 downto 0)" = x"7", then "switchcount" counts from 0 to 7 and then back to 0. The "slow_clock" is being toggled between '0' and '1' when "switchcount" goes from 
-- 7 back to 0 or at 25/8 [Hz]. The frequency of "slow_clock" is thus 25/16 [Hz] = 1.5625 [Hz], and with a duty cycle of 50%.

-- The condition "switchcount >= usigned(SW(3 downto 0))" is used to accomodate the exertnal inputs to determine the output's frequency. If we use "switchcount = usngined(SW(3 downto 0))"
-- instead, we may create a situtation where user changes the value of "SW(3 downto 0)" say from 9 to 3, while "switchcount" = x"4". Since the "equal to" comparison will not find a match,
-- "switchcount" will continue to be incremented from x"4" to x"F" and then finally back to x"0". Since "switchcount" is a 4-bit signal, it can only hold values up to x"F". A match is 
-- found when eventually "switchount" = x"3". This creates a prolong gap when changing the "switchcount" values.

   display_clock : PROCESS(CLOCK_50M, KEY(0)) IS 
      variable loopcount : integer range 0 to 2000000;
      variable switchcount : integer range 0 to 15;
   BEGIN
      IF(KEY(0) = '0') THEN 
         loopcount := 0;
   	  switchcount := 0; 
   	  slow_clock <= '0';
      ELSIF(CLOCK_50M'event AND CLOCK_50M = '1') THEN 
         if(loopcount >= 1999999) then 
   	        loopcount := 0;
   		    if(switchcount >= UNSIGNED(SW(3 downto 0))) then 
   		       slow_clock <= not slow_clock;
   			   switchcount := 0;
   	        else 
   		       switchcount := switchcount + 1;
   		    end if;
		 else 
		    loopcount := loopcount + 1;   
         end if;
      END IF;
   END PROCESS;