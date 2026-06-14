LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)
-- Complex Sequence
-- Problem 4: Press and release KEY three times will toggle the on/off of LED.
-- Solution: So here we need to make sure that the key is pressed thrice before
-- toglgling the LED, we essentialy double the number of the waiting states.

ENTITY ex2 IS 
   GENERIC(
     CLOCK_FREQ   : integer  := 50_000_000; -- DE10-Standard Board - CLK0P (50MHz) : FPGA clock :
     CLOCK_PERIOD : time     := 20.000ns   -- equivalent to FPGA clock - time period
   );
   PORT(
     CLOCK_50M : IN STD_LOGIC; -- (CLOCK_50)
     KEY      : IN STD_LOGIC_VECTOR(3 downto 0); -- KEY(0) - reset ; KEY(1) - button
     LED      : BUFFER STD_LOGIC_VECTOR(9 downto 0)
   );
END ENTITY;


ARCHITECTURE behav OF ex2 IS 

type p4 is (wait1, wait2, wait3, wait4, wait5, press, wait6);
signal state : p4;

BEGIN 
problem4 : process(CLOCK_50M, KEY(0)) is
    begin
       if(KEY(0)='0') then
          LED(0)   <= '0';
          state <= wait1;
       elsif(CLOCK_50M'event and CLOCK_50M = '1') then
          case state is
             when wait1 =>
                  if(KEY(1) = '0') then
                      state <= wait2;
                   end if;
             when wait2 =>
                   if(KEY(1) = '1') then
                      state <= wait3;
                   end if;
             when wait3 =>
                  if(KEY(1) = '0') then
                     state <= wait4;
                  end if;
		     when wait4 =>
                  if(KEY(1) = '1') then
                     state <= wait5;
                  end if;
			 when wait5 =>
                  if(KEY(1) = '0') then
                     state <= press;
                  end if;	  
            when press =>
                 LED(0) <= not LED(0);
                 state <= wait6;
            when wait6 =>
               if(KEY(1) = '1') then
                  state <= wait1;
              end if;
           when others =>
                 state <= wait1;
          end case;
       end if;
    end process;
END ARCHITECTURE;