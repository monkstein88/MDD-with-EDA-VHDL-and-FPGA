LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- KEYBOARD COMMAND INTERPRETER

-- As shown in the Functional Block diagram, the circuite "Rcv_from_keyboard" sits between the keyboard interface and the circuit "Ticker_display". The mission of this circuit is to communicate 
-- with the keyboard interface via handshaking and then examine the scan codes to set up the two control signals: "go" amd "direction". As pecified earlier, the key "G" (scan code = x"34") 
-- should force = "go" = '1' and the key "S" (scan code =x"18") should force "go := '0'". Similarly, the key "L" (scan code = x"4B") should set direcion "direcion" = "sleft" and the key "R" 
-- (scan code = x"2D") for "direction" = "sright". The signal "direction" is delcared using the enumeration type with two values: "sleft" and "sright". Because left and right are both VHDL 
-- reserved words , we have to use the alternative versions.


-- The flowchart of this FMS explaiened : The beginning and the end of the flow shows the handshaking process to the keyboard interface. In this version, the checking for "ready" = '0' after 
-- pulling "ack" = '1' was merged with the checking for "ready" =  '1' at the beginning. Since this circuit is merely using the keyboard input as simple controls, there is no need to distinguish
-- between make and break codes. The checking is thus quite straightforward.

-- The examination of the four command keys requires the FSM to check the received scan code against the four pre-define values one at a time. We naturally will consider using four states for 
-- the examinations, each state for one command key.The VHDL code that describes such behaviour is shown here:

TYPE KEYIN_state IS (wait_for_ready, exam_code1, exam_code2, exam_code3, exam_code4, DONE);
SIGNAL KEYIN : KEYIN_state;
...
TYPE dir is(sleft, sright);
SIGNAL direction, shift_dir : dir;
...
Rcv_from_Keyboard : PROCESS(CLOCK_50, KEY(0)) IS 
--
BEGIN 
   IF(KEY(0) = '0') THEN -- KEY0 is the reset button 
      go <= false; 
	  direction <= sleft; 
	  KEYIN <= wait_for_ready; 
	  ack <= '0';  
   ELSIF(clock_50'event AND clock_50 = '1' ) THEN 
      CASE KEYIN IS 
	    WHEN wait_for_ready => 
	       if(ready = '1') then 
		        KEYIN <= exam_code1;
		     else 
		        ack <= '0';
		     end if;
	    WHEN exam_code1 =>
		   if(scan_code = x"34") then -- 'g' for go 
			  go <= true; 
			  KEYIN <= DONE;
		   else 
		      KEYIN <= exam_code2;
		   end if;
	    WHEN exam_code2 => 
		   if(scan_done = x"1B") then -- 's' for stop
		      go <= false; 
              KEYIN <= DONE;
           else 
              KEYIN <= exam_code3; 
           end if;
        WHEN exam_code3		   
           if(scan_code = x"4B") then -- 'l' for left 
		      direction <= sleft;
			  KEYIN <= DONE;
		   else 
		      KEYIN <= exam_code4;
		   end if;
		WHEN exam_code4 =>
           if(scan_code = x"2D") then -- 'r' for right
              direction <= sright;
           end if;
              KEYIN <= DONE;
        WHEN DONE =>
           ack <= '1'; 
           KEYIN <= wait_for_ready;
        WHEN OTHERS =>
           KEYIN <= wait_for_ready;
      END CASE;
   END IF;	  
END PROCESS; 

-- The above code contains an FSM with six states. Among the six states, four of them are didicated to examining the four command keys. In this method, one state is dedicated to the 
-- checking of one command key. If we need to check for N command keys, with this technique, we will need N states. Alternateviley, we may redraw/restructure the flow. Since the 
-- checking are all against the sam scan code, there is no need to go through multiple state to perform the checking. Instead, we may use a multiple choice circuit as described in 
-- previous chapters. In VHDL , such circuit may be described by using either "IF-ELSIF" or "CASE-WHEN" statement. 

Rcv_from_Keyboard : PROCESS(CLOCK_50, KEY(0)) IS 
--
BEGIN 
   IF(KEY(0) = '0') THEN -- KEY0 is the reset button 
      go <= false;
	  direction <= sleft;
	  KEYIN <= wait_for_ready;
	  ack <= '0';
   ELSIF(clock_50'event AND clock_50 = '1') THEN 
      CASE KEYIN IS 
         WHEN wait_for_ready => 
            if(ready = '1') then 
               KEYIN <= exam_code1;
            else 
               ack <= '0';
            end if;
         WHEN exam_code1 => 
            if(scan_code = x"34") then 
               go <= true;
            elsif(scan_code = x"1B")  then 
               go <= false; 
            elsif(scan_code = x"4B") then 
               direction <= sleft; 
            elsif(scan_code = x"2D") then 			   
	           direction <= sright; 
			else 
			   null; -- do nothing
	        end if;
	        KEYIN <= DONE;
	     WHEN DONE =>
		    ack <= '1';
			KEYIN <= wait_for_ready;
	     WHEN OTHERS =>
		    KEYIN <= wait_for_ready;
	  END CASE;
   END IF;
END PROCESS;

-- In the above alternative code, we have a FSM with only three states. In this case, only one state is dedicated to the examinations for all the N command keys. The multiple-choice described
-- using the "IF-ELSIF" statement in the state "exam_code1" may be described using the "CASE-WHEN" instead:
   
   case scan_code is 
      when x"34" => 
	     go <= true; 
	  when x"1B" => 
	     go <= false; 
	  when x"4B" => 
	     direction <= sleft;
	  when x"2D" =>
	     direction <= sright;
	  when others =>
	     null;
   end case;
   
   