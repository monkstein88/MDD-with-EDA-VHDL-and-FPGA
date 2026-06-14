LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- In this design example, the user operates the stopwatch with just one pushbutton : KEY3. After initialization,
-- the stopwatch display should read "0000". To initiate the stopwatch, the user will press and hold the pushbutton.
-- Once the pushbutton is released, the counting stops and the stopwatch stays at its final time count. After that, 
-- the user may clear the display by pressing  the pushbutton and releasing it. After that, the user may clear the 
-- by pressing the pushhbutton and releasing it. The stopwatch essentially goes back ot its initial state after the 
-- display is cleared. From the small block diagram in the "Stopwatch" , we see that the main function of the 
-- "cotnroller" is to ptoduce two control signals for the "BCD"counter". '"brst" will be used by the "BCD_counter"
-- as its "reset" signal. "bgo" will be used by the "BCD_counter" as its counting enable signal.

-- NOTE: Throughout this book, KEY0 is used to emulate the power-up reset. 


--    Functions of control signals : "brst" and "bgo"           
--  +----------------------------------------------------------------
--  |  brst  |  bgo  |   BCD_counter
--  +----------------------------------------------------------------
--  |    0   |   0   | No counting; display shows the last time count 
--  |    0   |   1   | Counting; display shows the running time count 
--  |    1   |   0   | At reset; display shows = x"0000" 
--  |    1   |   1   | At reset; display shows = x"0000" 
--  +--------+-------+-----------------------------------------------

-- Based on these design specs, a FSM will be constructed. 
-- The FSM should be initialized so that "brst" = '1' and "bgo" = '0'. The stopwatch display is x"0000" and not counting. 
-- When the user presses KEY3 , or "input" = '0', we should immediately provide "brst" = '0' and "bgo" = '1'. This will 
-- take the BCD_counter out of reset state and start counting.
-- When the FSM detects that KEY3 has been released, or "input" = '1', the control signals should change to "brst" = '0'
-- and "bgo" = '0'. This stops the BCD_counter from counting , but does not reset it.The BCD display will remain at the 
-- last time count value just when KEY3 ws released.
-- Finally, when the user presses KEY3 again, the FSM changes the control signals back to "brst" = '0' and "bgo" = '1', 
-- same as just after initialization.
-- The desing of a FSM is all about behaviour modeling.

ENTITY Controller IS 
   PORT(
      RESET : IN std_logic;
	  CLOCK : IN std_logic;
	  INPUT_SS : IN std_logic; -- input Stopwatch counting start/stop
	  INPUT_R : IN std_logic ; -- input Stopwatch counting and display reset
	  bgo   : OUT std_logic;
	  brst  : OUT std_logic
   );
END ENTITY;


ARCHITECTURE FSM_behav OF Controller IS 
   -- The state names for the Controller FSM 
   TYPE FSM_state_type IS (wait1, wait2, wait3, act1, wait4, act2, wait5,act3);
   SIGNAL FSM : FSM_state_type;
BEGIN
   --------------------------------------------------------------------------------------------
   -- This process reates a finite state machine (FSM) with state variable FSM defined above.
   -- It examines the filtered KEY3 (INPUT) and contro the BCD_counter so it behaves like a 
   -- stopwatch.
   --------------------------------------------------------------------------------------------
   Stopwatch_behav : PROCESS(CLOCK, RESET) IS 
   --
   BEGIN
      IF(RESET = '0') THEN -- Master reset 
	     FSM <= wait1;
		 brst <= '1';
		 bgo  <= '0';
	  ELSIF(CLOCK'event AND CLOCK='1') THEN 
	     CASE FSM IS 
            WHEN wait1 =>	
               if(INPUT_SS = '1') then 
                  FSM <= wait2;
               end if;
            WHEN wait2 =>
               if(INPUT_SS = '0') then 
                  FSM <= wait3; 
               end if;
			WHEN wait3 =>
               if(INPUT_SS = '1') then 
                  FSM <= act1; 
               end if;   
            WHEN act1 =>
			   brst <= '0'; -- disable reset BCD counter
               bgo  <= '1'; -- start BCD counter 
			   FSM  <= wait4; 
            WHEN wait4 =>
			   if(INPUT_SS = '0') then  
			      FSM <= act2;
			   end if; 
			WHEN act2 =>
			   bgo <= '0';  -- stop BCD counter 
			   brst <= '0'; -- do not reset BCD counter (keep the value displayed)
			   FSM <= wait5;  
			WHEN wait5 =>
			   if(INPUT_R = '0') then 
			      FSM <= act3; 
			   end if;
            WHEN act3 =>
               bgo  <= '0';   -- stop BCD counter 
               brst <= '1';  -- reset BCD counter 
               FSM  <= wait1; 
            WHEN OTHERS =>
               FSM  <= wait1;			
	     END CASE;
	   END IF;
   END PROCESS;

END ARCHITECTURE;