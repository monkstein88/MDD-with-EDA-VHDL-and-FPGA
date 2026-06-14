LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- TICKER DISPLAY CONTROLLER

-- The FSM2 "Ticker_display" from the Functional Block Diagram manges the "disp_buf" and decides on what will be shown on the 7-segment displays. This FSM receives the "slow_clock" signal 
-- from the "display_clock" and the two control signals: "direction" and "go" from the "Rcv_from_keyboard". The "slow_clock" is treated as a periodic or timing signal rather than a "clock".
-- The FSM will run on the 50 [MHz] "clock_50". We will use two states to detect the rising edge of the signal "slow_clock". We detect the rising edge because it occurs only once in one 
-- cycle of "slow_clock" and thus give us the correct timing. The flowchart explaination of the FSM is. The first two decision diamonds constitute the detection of the rising edge of  
-- "slow_clock". First, we make sure that "slow_clock" = '0'. Once "slow_clock" = '0' is confirmed, we move to the next state oand wait for "slow_clock" = '1'. When we finally see 
-- "slow_clock" = '1', we know it is the rising edge of the signal "slow_clock".
-- 
-- After the rising edge of the "slow_clock" is detected, we know it is time to rate the dsiplay. Howerver, the control signal "go" mus be checked first. The display will be rotated only 
-- when "go" is true. When we confirm that the display should be rotated, we move to the next state. In this state, we must check the rotating direction: "sleft" or "sright". The design
-- specification stated that the change of display rotating direction will not occur until the display is back at its initial position. The pre-stored phrase is: x"F29A0EDA0DE51930" or 
-- should read as "FPgA EdA dESIgn". Since we can see only the first four characters at a time, initially, the four 7-segment displays show "FPgA". When the user hits the 'G' key, the 
-- display will begin to rotate to the left since the initial rotating direction is "sleft". At the next rising edge of "slow_clock", the displays changes to "PgA ", and then "gA E", and 
-- so on. If the user hits the command key 'R' at this time ,rotating direction will not change immediately. Instead, we will have to wait until thee display is back at the initial position 
-- or "FPgA", beofre we change the rotating direction. After the direction has been changed, at the next rising edge of "slow_clock", ,the display will read " FPg", and the "n FP", and so
-- on. 
--
-- A 16-bit signal called "align" is used to keep track of the "initial position". We will initialize "align" = "1000000000000000" or x"8000". Since "disp_buf" holds 16 hexadecimal digits 
-- and rotates one hexadecimal digit at time, we will rotate "align" one bit at a time in tandem. Regardless of the rotating direction, when "align" = x"8000" again, we know that the display 
-- is back at its initial position and that the rotating direction may be changed. Internally, the FSM "Ticker_display" use a signal named "Shift_dir" to indicate the rotating direction.
-- The control signal "dir" from the FSM "Rcv_from_keyboard" will only be loaded to "Shift_dir" when "align" = x"8000". The complete flowchart is shown
--

Ticker_display: PROCESS(CLOCK_50, KEY(0)) IS 
-- 
BEGIN
   IF(KEY(0)='0') THEN -- KEY0 is the reset button
      TICKER <= init1;
	  align <= "1000000000000000";
	  disp_buf <= x"F29A0EDA0DE51930";
      shift_dir <= sleft;
   ELSIF(clock_50'event AND clock_50 = '1') THEN 
      CASE TICKER IS 
	     WHEN init1 => 
		    if(slow_clock = '0') then 
               TICKER <= init2; 
			end if;
		 WHEN init2 => 
		    if(slow_clock = '1') then 
			   if(go) then TICKER <= shfit1;
			          else TICKER <= init1;
			   end if;
			end if;
         WHEN shift1 =>
            Case shift_dir is 
               when sleft =>
                  disp_buf <= disp_buf(59 downto 0) & disp_buf(63 downto 60);
				  align <= align(14 downto 0) & align(15);
			   when sright =>
                  disp_buf <= disp_buf(3 downto 0) & disp_buf(63 downto 4);
                  align    <= align(0) & align(15 downto 1);
               when others =>				  
			      null;
		    End Case;
			TICKER <= shift2;
		 WHEN shift2 =>
		    if(align = x"8000") then 
			   shift_dir <= direction; 
			end if;
			TICKER <= init1;
		 WHEN OTHERS => 
		    TICKER <= init1;
	  END CASE;
   END IF;
END PROCESS;