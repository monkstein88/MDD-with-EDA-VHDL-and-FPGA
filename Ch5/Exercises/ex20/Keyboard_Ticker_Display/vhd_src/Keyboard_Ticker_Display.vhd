LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

LIBRARY work; -- Use any libraries under "work" directory - the folder in which the current project resides.
              -- (If any are available/found at all!)

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- KEYBOARD TICKER DISPLAY DESIGN - COMPLETE

-- The following is the VHDL code putting everything together in a top-level design file. The "kebyard.vhd" and the "sevenseg_mod.vhd" are instantiated as components.
-- The three "process" statements for the three sequential circuits are listed.

ENTITY Keyboard_Ticker_Display IS 
   PORT(
      CLOCK_50M : IN std_logic;
	  KEY      : IN std_logic_vector(3 downto 0);
	  SW       : IN std_logic_vector(9 downto 0); 
	  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : OUT std_logic_vector(6 DOWNTO 0); 
	  ps2_clk                : in std_logic;
	  ps2_dat                : in std_logic
   );
END ENTITY;


ARCHITECTURE Multi_Process of Keyboard_Ticker_Display IS 
   type text_arr_t   is array (0 to 3) of std_logic_vector(63 downto 0);
   signal displ_text : text_arr_t := ( 
                                       0=> x"F29A0EDA0DE57930", -- "FPgA EdA dESign "
                                       1=> x"D7971A605793A600", -- "Digital SignAl  "
									   2=> x"A3A64905793A6000", -- "AnALog SignAl   "
									   3=> x"D7971A606497C000"  -- "Digital LogiC   "
                                      ); 

   signal scan_code  : std_logic_vector(7 downto 0);
   signal disp_buf   : std_logic_vector(63 downto 0);
   signal ready, ack : std_logic;
   signal slow_clock : std_logic;
   signal align      : std_logic_vector(15 downto 0);
   signal go         : boolean;
   signal SW_val     : std_logic_vector(3 downto 0);
   signal text_sel   : natural range 0 to 3 := 0;
   
   
   -- The FIFO above can also be implmenented as a register file as mentioned in previous chapter. Also, we may use the FIFO structure to handle the 
   -- multi-byte san codes. 
   Type FIFO is array(0 to 2) of std_logic_vector(7 downto 0);
   signal code_fifo : FIFO; 

   signal SHIFT_key_on : std_logic := '0';
   signal ESC_key_on   : std_logic := '0';
   signal CTRL_key_on  : std_logic := '0';
   
   TYPE state IS (rdy1, chk1, chk2, ack1, rdy2);
   SIGNAL SV : state;
      
   -- The state names for the second FSM 
   TYPE TICKER_state IS (init1, init2, shift1, shift2);
   SIGNAL TICKER : TICKER_state;

   -- Type can also be used to define more 
   -- descriptive name for a signal 
   TYPE dir is (sleft, sright);
   signal direction, shift_dir: dir;
   
BEGIN 
   ps2keyboard : entity work.keyboard port map(
      clock => CLOCK_50M,
	  reset => not KEY(0),
	  scan_code => scan_code, 
      ready => ready,
	  ack => ack,
	  ps2clk => ps2_clk,
	  ps2data => ps2_dat
   );
   
   display0 : entity work.sevenseg_mod port map(disp_buf(43 downto 40), HEX0);
   display1 : entity work.sevenseg_mod port map(disp_buf(47 downto 44), HEX1);
   display2 : entity work.sevenseg_mod port map(disp_buf(51 downto 48), HEX2);
   display3 : entity work.sevenseg_mod port map(disp_buf(55 downto 52), HEX3);
   display4 : entity work.sevenseg_mod port map(disp_buf(59 downto 56), HEX4);
   display5 : entity work.sevenseg_mod port map(disp_buf(63 downto 60), HEX5);
   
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
   
   display_clock : PROCESS(CLOCK_50M, KEY(0), ESC_key_on) IS 
      variable loopcount   : natural range 0 to 500_000_000; -- this will produce a 0.1 [Hz] clock with 50 [MHz] clock source
   BEGIN
      IF( (KEY(0) = '0') and (ESC_key_on = '1') )THEN 
         loopcount := 0;
		 slow_clock <= '0';
      ELSIF(CLOCK_50M'event AND CLOCK_50M = '1') THEN 
         if(loopcount < ( (50_000_000/2)/to_integer(unsigned('0' & SW_val)+1))) then 
   	        loopcount := loopcount + 1; 
		 else 
		    loopcount := 0; 
            slow_clock <= not slow_clock;			
         end if;
      END IF;
   END PROCESS;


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

   -- The original code contains an FSM with six states. Among the six states, four of them are didicated to examining the four command keys. In this method, one state is dedicated to the 
   -- checking of one command key. If we need to check for N command keys, with this technique, we will need N states. Alternateviley, we may redraw/restructure the flow. Since the 
   -- checking are all against the sam scan code, there is no need to go through multiple state to perform the checking. Instead, we may use a multiple choice circuit as described in 
   -- previous chapters. In VHDL , such circuit may be described by using either "IF-ELSIF" or "CASE-WHEN" statement. 

   -- In this example, the "code_fifo(0)" is the newest entry and "code_fifo(2)" is the oldest. The shift direction is opposite to that in the previous example.
   Receive_and_Shift : PROCESS(CLOCK_50M, KEY(0)) IS
    --
   BEGIN
      IF(KEY(0) = '0') THEN -- KEY0 is the reset button
		 SV <= rdy1;
		 ack <= '0';
		 code_fifo <= (others => (others => '0'));
		 go <= false;
   	     direction <= sleft;
	     SW_val <= (others => '0');
		 text_sel <= 0;
		 SHIFT_key_on <= '0';
		 ESC_key_on <= '0';
		 CTRL_key_on <= '0'; 	 
	  ELSIF(CLOCK_50M'event AND CLOCK_50M = '1') THEN 
	     CASE SV IS  
	        WHEN rdy1 =>
			  if(ready = '1') then 
			     SV <= chk1;
			  else 
			     ack <= '0';
			  end if;
			WHEN chk1 =>
			   code_fifo <= scan_code & code_fifo(0 to 1); 
               SV <= chk2;
			WHEN chk2 => -- This method relies, that the very first code that is going to be received and process, after the system is reset/powered , is a make code. 
			             -- As it ignores/skips over the first element "code_fifo(0)", and makes its decision on the subsequent (following) scan code that is 
						 -- received afterwards, and put into the fifo "code_fifo(1)",
			   If( (code_fifo(1) = x"F0") and (code_fifo(2) /= x"E0") )Then -- A one-byte break code 			      
				  if(code_fifo(0)=x"12" or code_fifo(0)=x"59") then -- A release on either the L-SHIFT or R-SHIFT is detected
			         SHIFT_key_on <= '0';  
				  elsif(code_fifo(0)=x"14") then -- A release on the left CTRL (L-CTRL) key
			         CTRL_key_on <= '0';
				  elsif(code_fifo(0)=x"76") then -- A release on the ESC key
					 ESC_key_on <= '0';
					 
	
				  end if;
  				  
			   Elsif( (code_fifo(1) = x"E0") and (code_fifo(0) /= x"F0") )Then -- A two-byte make code
				 if(code_fifo(0)=x"14") then -- A press on the right CTRL (R-CTRL)
				    CTRL_key_on <= '1';
				 elsif(code_fifo(0)  = x"75") then  -- UP arrow key
				    go <= true;
				 elsif(code_fifo(0)  = x"72") then -- DOWN arrow key
				    go <= false; 
				 elsif(code_fifo(0)  = x"6B") then -- LEFT arrow key
				    direction <= sleft; 
				 elsif(code_fifo(0)  = x"74") then -- RIGHT arrow key		
				    direction <= sright; 
				 end if;
					   
               Elsif( (code_fifo(1) = x"F0") and (code_fifo(2) = x"E0") )Then -- A two-byte break code 
				 if(code_fifo(0)=x"14") then -- A release on the right CTRL (R-CTRL)
					CTRL_key_on <= '0';
				 end if;
					 
			   Elsif( (code_fifo(0) /= x"F0") and (code_fifo(0) /= x"E0")  )Then 
			      if(code_fifo(0)=x"12" or code_fifo(0)=x"59") then -- A press on either the left or right SHIFT is detected
			         SHIFT_key_on <= '1';
				  elsif(code_fifo(0)=x"14") then -- A press on the left CTRL (L-CTRL)
					    CTRL_key_on <= '1';
				  elsif(code_fifo(0)=x"76") then -- A press on the ESC 
					    ESC_key_on <= '1';
						
						text_sel <= 0;	
					    go <= false; 
					    direction <= sleft; 
					    SW_val <= x"0"; 

			      elsif(code_fifo(0)  = x"45") then -- 0 numeral key
			         SW_val <= x"0";
			      elsif(code_fifo(0)  = x"16") then -- 1 numeral key
			         SW_val <= x"1";
			      elsif(code_fifo(0)  = x"1E") then -- 2 numeral key	
			         SW_val <= x"2";
			      elsif(code_fifo(0)  = x"26") then -- 3 DOWN arrow key
			         SW_val <= x"3"; 
			      elsif(code_fifo(0)  = x"25") then --  4 numeral key
			         SW_val <= x"4"; 
			      elsif(code_fifo(0)  = x"2E") then -- 5 numeral key	
			         SW_val <= x"5"; 
			      elsif(code_fifo(0)  = x"36") then -- 6 numeral key
			         SW_val <= x"6"; 
			      elsif(code_fifo(0)  = x"3D") then -- 7 numeral key
			         SW_val <= x"7"; 
			      elsif(code_fifo(0)  = x"3E") then -- 8 numeral key
			         SW_val <= x"8"; 
			      elsif(code_fifo(0)  = x"46") then --  9 numeral key
			         SW_val <= x"9"; 
			      elsif(code_fifo(0)  = x"1C") then -- A character key	
			         SW_val <= x"A";
			      elsif(code_fifo(0)  = x"32") then -- B character key	
			         SW_val <= x"B";
			      elsif(code_fifo(0)  = x"21") then -- C character key	
			         SW_val <= x"C"; 
			      elsif(code_fifo(0)  = x"23") then -- D character key	
			         SW_val <= x"D"; 
			      elsif(code_fifo(0)  = x"24") then -- E character key	
			         SW_val <= x"E";
			      elsif(code_fifo(0)  = x"2B") then -- F character key	
			         SW_val <= x"F";
			      elsif(code_fifo(0)  = x"1D") then -- W character key		
			         text_sel <= 0;	  
			      elsif(code_fifo(0)  = x"22") then -- X character key		
			         text_sel <= 1;	 	  
			      elsif(code_fifo(0)  = x"35") then -- Y character key		
			         text_sel <= 2;	 	  
			      elsif(code_fifo(0)  = x"1A") then -- Z character key		
			         text_sel <= 3;
			      end if; 					 
			   End If;
               SV <= ack1;			   
			WHEN ack1 =>
			   ack <= '1';
			   SV <= rdy2; 
	        WHEN rdy2 => 
			   if(ready = '0') then 
			      ack <= '0';
				  SV <= rdy1;
			   end if;
			WHEN OTHERS =>
               SV <= rdy1;
         END CASE;			   
	  END IF;
   END PROCESS;
  
   -- TICKER DISPLAY CONTROLLER

   -- The FSM2 "Ticker_display" from the Functional Block Diagram manges the "disp_buf" and decides on what will be shown on the 7-segment displays. This FSM receives the "slow_clock" signal 
   -- from the "display_clock" and the two control signals: "direction" and "go" from the "Rcv_from_keyboard". The "slow_clock" is treated as a periodic or timing signal rather than a "clock".
   -- The FSM will run on the 50 [MHz] "clock_50М". We will use two states to detect the rising edge of the signal "slow_clock". We detect the rising edge because it occurs only once in one 
   -- cycle of "slow_clock" and thus give us the correct timing. The flowchart explaination of the FSM is. The first two decision diamonds constitute the detection of the rising edge of  
   -- "slow_clock". First, we make sure that "slow_clock" = '0'. Once "slow_clock" = '0' is confirmed, we move to the next state oand wait for "slow_clock" = '1'. When we finally see 
   -- "slow_clock" = '1', we know it is the rising edge of the signal "slow_clock".
   -- 
   -- After the rising edge of the "slow_clock" is detected, we know it is time to rotate the dsiplay. Howerver, the control signal "go" mus be checked first. The display will be rotated only 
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

   Ticker_display: PROCESS(CLOCK_50M, KEY(0), ESC_key_on) IS 
   -- 
   BEGIN
      IF( (KEY(0)='0') or (ESC_key_on ='1') )THEN -- KEY0 is the reset button
         TICKER <= init1;
   	     align <= "1000000000000000";
   	     disp_buf <= displ_text(0);
         shift_dir <= sleft;
      ELSIF(CLOCK_50M'event AND CLOCK_50M = '1') THEN 
         CASE TICKER IS 
   	        WHEN init1 => 
   		       if(slow_clock = '0') then 
                  TICKER <= init2; 
   		  	   end if;
   		    WHEN init2 => 
   		       if(slow_clock = '1') then 
   		  	      if(go) then TICKER <= shift1;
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
   		       if(align = x"8000") then -- we are at the display initial position 
   		  	      shift_dir <= direction; 
				  disp_buf <= displ_text(text_sel);
   		  	   end if;
   		  	   TICKER <= init1;
   		    WHEN OTHERS => 
   		       TICKER <= init1;
   	        END CASE;
      END IF;
   END PROCESS;
   
   
END ARCHITECTURE;