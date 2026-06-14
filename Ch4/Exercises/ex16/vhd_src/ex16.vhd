LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- Description: In the second design example, we will construct a simple stopwatch. 
-- A pushbutton, KEY[3] will be used as the control button and the 7-segment displays will 
-- show the time. For the DE1 and DE2-115 boards, the signal from KEY[3] will be fed through a 
-- debounce circuit. For the DE1-SoC (and DE10-Standard) boards, a debounce circuit had already 
-- been implemnted on board for all KEYS. We will utilize four 7-segment displays for this 
-- design. As such we assume thath the accruracty of the stopwatch is 10 [ms] such that the 
-- two high digitits indicate the seconds and the lower two digits are the 100 [ms] and 10 [ms], 
-- respectively. Thus, we have have a need for a clock generator block that produces 100 [Hz] clock,
-- "Clock_Gen" . The counting will be done in decimal , thus we will design a 4-digit BCD counter -
-- "BCD_counter" block.
-- The "Controller" is a FSM which detects the sequence of user input via the pushbutton and determine 
-- the action of the stopwatch

-- Note: "clock" and "reset" of the "BCD_counter", are different from those for the "Clock_Gen" 
-- and the "Controller" . are different

--                      +--------------------------------+
--    KEY[0] ---------->| reset                          |
--                      |         "Clock_gen"    clk_100 |--------+      
--    CLOCK_50M ------->| clock                          |        |
--                      +--------------------------------+        |       +--------------------------------+
--                                                                |       |                             n0 |------> |sevenseg| ---> HEX0
--                                                                +------>| clock                          |        
--                                                                        |                             n1 |------> |sevenseg| ---> HEX1
--                           +--------------------------------+           |         "BCD_counter"          |
--   KEY[0] ---------------->| reset                          |           |                             n2 |------> |sevenseg| ---> HEX2
--                           |                           brst |---------->| reset                          |
--   CLOCK_50M ------------->| clock    "Controller"          |           |                             n3 |------> |sevenseg| ---> HEX3
--                           |                            bgo |---------->| enable                         |
--  KEY[3] --->|debounce|--->| input                          |           +--------------------------------+
--                           +--------------------------------+

-- Note: In this secodn version of the stopwatch VHDL description, we only keep the "sevenseg" as separate components to be instantiated. The three 
-- sequential circuits : "Clock_Gen" , "BCD_counter" and "Controller" are directly described in the top-level "Stopwatch_II.vhd". In this case each 
-- sequential circuit is described in its own "process" . The hardware complexity remains the same , except that three sequential circuits have been 
-- "unrolled".

ENTITY ex16 IS 
   GENERIC(
     CLOCK_FREQ   : integer  := 50_000_000; -- DE10-Standard Board - CLK0P (50MHz) : FPGA clock :
     CLOCK_PERIOD : time     := 20.000ns   -- equivalent to FPGA clock - time period
   );
   PORT(
     CLOCK_50M : IN STD_LOGIC; -- (CLOCK_50)
     KEY      : IN STD_LOGIC_VECTOR(3 downto 0); -- KEY(0) - reset ; KEY(1) - button
     LEDR     : OUT STD_LOGIC_VECTOR(9 downto 0); -- LEDR(0) - timer countdown to zero
	 HEX0     : OUT STD_LOGIC_VECTOR(6 downto 0); -- (HEX0) - n0 
	 HEX1     : OUT STD_LOGIC_VECTOR(6 downto 0); -- (HEX1) - n1
	 HEX2     : OUT STD_LOGIC_VECTOR(6 downto 0); -- (HEX2) - n2 
	 HEX3     : OUT STD_LOGIC_VECTOR(6 downto 0)  -- (HEX3) - n3 
   );
END ENTITY;

ARCHITECTURE behav_RTL OF ex16 IS 
   CONSTANT INIT_TIMER_VAL : natural range 0 to 9999 :=  1488;
   CONSTANT N3_INIT : natural range 0 to 9 := INIT_TIMER_VAL/1000;
   CONSTANT N2_INIT : natural range 0 to 9 := (INIT_TIMER_VAL - (N3_INIT*1000))/100;
   CONSTANT N1_INIT : natural range 0 to 9 := (INIT_TIMER_VAL - (N3_INIT*1000) - (N2_INIT*100) )/10;
   CONSTANT N0_INIT : natural range 0 to 9 := (INIT_TIMER_VAL - (N3_INIT*1000) - (N2_INIT*100) - (N1_INIT*10));

   signal clk_100 :std_logic; --internally generated 100[Hz] clock 
   signal n0_disp, n1_disp, n2_disp, n3_disp : unsigned(3 downto 0); -- decimal digits 
   signal n0_curr : unsigned(3 downto 0) := to_unsigned(N0_INIT,4);  -- (n0 - x 10 [msec])
   signal n1_curr : unsigned(3 downto 0) := to_unsigned(N1_INIT,4);  -- (n1 : x 100 [msec])
   signal n2_curr : unsigned(3 downto 0) := to_unsigned(N2_INIT,4);  -- (n2 : x 1 [sec])
   signal n3_curr : unsigned(3 downto 0) := to_unsigned(N3_INIT,4);  -- (n3 : x 10 [sec])
   signal n0_save, n1_save, n2_save, n3_save : unsigned(3 downto 0);
   signal brst, bgo : std_logic; -- BCD_counter control signals
   
   TYPE FSM_state_type IS(wait1, wait2, act1, wait3, act2, wait4, act3); 
   SIGNAL FSM : FSM_state_type;
   

   

BEGIN 
   -- We will use structured - component instantiation approach for this design. Connecting blocks representing according the
   display0 : entity work.sevenseg port map(std_logic_vector(n0_disp), HEX0);
   display1 : entity work.sevenseg port map(std_logic_vector(n1_disp), HEX1);
   display2 : entity work.sevenseg port map(std_logic_vector(n2_disp), HEX2);
   display3 : entity work.sevenseg port map(std_logic_vector(n3_disp), HEX3);

   n0_disp <= n0_save when ( ((FSM = act3) OR (FSM = wait1) OR (FSM = wait2)) AND (KEY(2)='0') ) else n0_curr; 
   n1_disp <= n1_save when ( ((FSM = act3) OR (FSM = wait1) OR (FSM = wait2)) AND (KEY(2)='0') ) else n1_curr; 
   n2_disp <= n2_save when ( ((FSM = act3) OR (FSM = wait1) OR (FSM = wait2)) AND (KEY(2)='0') ) else n2_curr; 
   n3_disp <= n3_save when ( ((FSM = act3) OR (FSM = wait1) OR (FSM = wait2)) AND (KEY(2)='0') ) else n3_curr; 

  -- This will be a clock signal generator - with clock division, for example , the four outputs of 
  -- a 4-bit counter,  can each be used as a clock signal - dividing the frequency by 2, at each counter	
  -------------------------------------------------------------------------------------------------------
  -- This circuit generatea a 100 Hz clock from the 50 MHz clock. The singal clk_100 is initialized to
  -- '0' and is flipped each time loocount reaches 249999. Thus, the cycle time of clk_100 is decided by 
  -- 2 * 250000  = 500000; and the frequency of CLK_100 is 50 MHz/ 500000 = 100 Hz
  -------------------------------------------------------------------------------------------------------
   Clock_Gen_100Hz: PROCESS(CLOCK_50M, KEY(0)) IS
      variable loopcount : integer range 0 to 250000;
   BEGIN 
      If(KEY(0) = '0') then -- async reset , active low
	     CLK_100 <= '0';
         loopcount := 0;
      Elsif(rising_edge(CLOCK_50M)) then		 
	     if(loopcount = 249999) then 
		    loopcount := 0; 
			CLK_100 <= not CLK_100; -- flip clk_100 
		 else 
		    loopcount := loopcount + 1;
		 end if; 
	  End if;
   END PROCESS;  
   
   -- T2-digit BCD counter design. BCD treats a  4-bit binary number (or one hexadecimal digit)
   -- as if tis a decimal digit. As such, we need to check when the digit is '0' , before we 
   -- decrement it and if so, we will artificially force the result to '9'
   -- n0 and n1 are both declared as "std_logic_vecto(3 downto 0) are used to represent the decimal digits. 
   Running_Counter: PROCESS(clk_100, brst) IS
   --
   BEGIN
      IF(brst = '1') THEN -- asynchronous reset, active high
         n0_curr <=  to_unsigned(N0_INIT,4);  -- (n0 - x 10 [msec])
		 n1_curr <=  to_unsigned(N1_INIT,4);  -- (n1 : x 100 [msec])
		 n2_curr <=  to_unsigned(N2_INIT,4);  -- (n2 : x 1 [sec])
		 n3_curr <=  to_unsigned(N3_INIT,4);  -- (n3 : x 10 [sec])
		 LEDR(0) <= '0';
	  ELSIF( (clk_100'event and clk_100 = '1') and bgo = '1') THEN   -- Also a gated clock scheme is used to include an ENABLE ("bgo" signal. The "Running_Counter" will count only when 
	    If( not((n0_curr = b"0000") AND (n1_curr = b"0000") AND (n2_curr = b"0000") AND (n3_curr = b"0000")) ) Then
           LEDR(0) <= '0';		
		   If(n0_curr = b"0000") then -- when n0 = 0 , reset it to 9        -- ENABLE ("bgo") = '1';
	          n0_curr <= b"1001";
		   	  If(n1_curr = b"0000" ) then -- when n1 = 0, reset n1 to 9
	             n1_curr <= b"1001";
		   		 If(n2_curr = b"0000") then -- when n2 = 0, reset n2 to 9
		   		    n2_curr <= b"1001";
		   			If(n3_curr = b"0000") then -- when n3 = 0, reset n3 to 9
		   			   n3_curr <= b"1001";
		   			Else 
		   			   n3_curr <= n3_curr - 1; -- when n3 /= 0, dec n1
		   			End If;
		   	     Else
                    n2_curr <= n2_curr - 1; -- when n2 /= 0, dec n2
                 End If;				
		   	   Else 
		   	      n1_curr <= n1_curr - 1; -- when n1 /= 0, dec n1
		   	   End If;
	        Else 
		       n0_curr <= n0_curr - 1; -- when n0 /= 0, dec n0
	        End if;
		Else
		   LEDR(0) <= '1';  -- when all the digits reach '0000'
		End If;
      END IF;

    END PROCESS;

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

  --------------------------------------------------------------------------------------------
  -- This process reates a finite state machine (FSM) with state variable FSM defined above.
  -- It examines the filtered KEY3 (INPUT) and contro the BCD_counter so it behaves like a 
  -- stopwatch.
  --------------------------------------------------------------------------------------------
   Stopwatch_behav : PROCESS(CLOCK_50M, KEY(0)) IS 
   --
   BEGIN
      IF(KEY(0) = '0') THEN -- Master reset 
	     FSM <= wait1;
		 brst <= '1';
		 bgo  <= '0';
	  ELSIF(CLOCK_50M'event AND CLOCK_50M='1') THEN 
	     CASE FSM IS 
            WHEN wait1 =>	
               if(KEY(3) = '1') then 
                  FSM <= wait2;
               end if;
            WHEN wait2 =>
               if(KEY(3) = '0') then 
                  FSM <= act1; 
               end if;
            WHEN act1 =>
			   brst <= '0'; -- disable reset BCD counter
               bgo  <= '1'; -- start BCD counter 
			   FSM  <= wait3; 
            WHEN wait3 =>
			   if(KEY(3) = '1') then  
			      FSM <= act2;
			   end if; 
			WHEN act2 =>
			   bgo <= '0';  -- stop BCD counter 
			   brst <= '0'; -- disable reset BCD counter
			   FSM <= wait4;  
			WHEN wait4 =>
			   if(KEY(3) = '0') then 
			      FSM <= act3; 
                  -- when the second press happens store the values of the stopwatch, before it's reset
				  n0_save <= n0_curr;
				  n1_save <= n1_curr;
				  n2_save <= n2_curr;
				  n3_save <= n3_curr;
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
