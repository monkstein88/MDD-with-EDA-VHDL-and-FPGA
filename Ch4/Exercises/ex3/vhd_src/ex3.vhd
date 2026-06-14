LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)
-- Complex Sequence
-- Problem 4: Press and release KEY three times will toggle the on/off of LED.
-- Solution: So here we need to make sure that the key is pressed thrice before
-- toglgling the LED, we essentialy double the number of the waiting states.

ENTITY ex3 IS 
   GENERIC(
     CLOCK_FREQ   : integer  := 50_000_000; -- DE10-Standard Board - CLK0P (50MHz) : FPGA clock :
     CLOCK_PERIOD : time     := 20.000ns   -- equivalent to FPGA clock - time period
   );
   PORT(
     CLOCK_50M : IN STD_LOGIC; -- (CLOCK_50)
     KEY      : IN STD_LOGIC_VECTOR(3 downto 0); -- KEY(0) - reset ;
	 SW       : IN STD_LOGIC_VECTOR(9 downto 0); -- SW(0) toggle swith for LED ON/OFF controll
     LED      : BUFFER STD_LOGIC_VECTOR(9 downto 0)
   );
END ENTITY;


ARCHITECTURE behav OF ex3 IS 
   type fsm_state is ( wait1, wait2, wait3, wait4, ledon);
   signal SW_state : fsm_state := wait1;
   signal SW_db : std_logic := '0';
BEGIN

  -- Intantiate the debounce component
  key_debounce : entity work.debounce 
  generic map(
    CLK_FREQ => CLOCK_FREQ,
	CLK_PERIOD => CLOCK_PERIOD,
	DEB_TIME => 10us  -- This is the debounce time we desire and can adjust
  )
  port map(
    pin => SW(0),
    output => SW_db,
    clock => CLOCK_50M
  );

   LED_Control : PROCESS(KEY(0), CLOCK_50M) IS 
   BEGIN  
	  IF(KEY(0) = '0') THEN 
         SW_state <= wait1;
		 LED(0) <= '0';
      ELSIF(RISING_EDGE(CLOCK_50M)) THEN 
         CASE(SW_state) IS 
            WHEN wait1 =>
               LED(0) <= '0';			
			   if(SW_db = '0') then  -- SW OFF   
				  SW_state <= wait2;
			   end if;
			WHEN wait2 => 
			   if(SW_db = '1') then  -- SW ON
			      SW_state <= wait3;
			   end if;
			WHEN wait3 => 
			   if(SW_db = '0') then  -- SW OFF
			      SW_state <= wait4;
			   end if;
		    WHEN wait4 =>
			    if(SW_db = '1') then  -- SW ON and turn the led
			      SW_state <= ledon;
			    end if;
			WHEN ledon => 
			    LED(0) <= '1';
			    if(SW_db = '0') then  -- SW ON and turn the led
			      SW_state <= wait1;
			    end if;			
			WHEN others =>
			   SW_state <= wait1;
         END CASE;
      END IF;   
  END PROCESS;
 
END ARCHITECTURE;