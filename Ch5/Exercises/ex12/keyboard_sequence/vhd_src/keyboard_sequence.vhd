LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

 -- USING SHIFT REGISTER TO DETECT BREAK CODES

-- In the previous example, we use a boolean variable or flag "break" to indicate the detection of x"F0", the leading byte of a break code. 
-- Alternatively, we may implement this using a shift register or a FIFO. The following is a modified version of that of keyboard_shaking.vhd. 
-- First, a new signal "code_fifo" is defined as a 16-bit register. It is in fact a two-byte FIFO where "code_fifo(15 downto 8)" is the older 
-- byte and "code_fifo(7 downto 0) is the new byte. Notice that the "break" flag in Example 5.3.2 is gone. Instead of checking the "break" flag, 
-- at  "chk1", we simply perform the FIFO operation by shifting in the new scan_code. At "chk2" , all we need is to make sure that the older byte 
-- is not x"F0" to distingquish between the make and break codes.


ENTITY keyboard_sequence IS 
   GENERIC(
     CLOCK_FREQ   : integer  := 50_000_000; -- DE10-Standard Board - CLK0P (50MHz) : FPGA clock :
     CLOCK_PERIOD : time     := 20.000ns   -- equivalent to FPGA clock - time period
   );
   PORT(
     CLOCK_50M : IN STD_LOGIC;
	 KEY : IN STD_LOGIC_VECTOR(3 downto 0);
	 HEX0, HEX1, HEX2, HEX3 : OUT std_logic_vector(6 downto 0);
	 LEDR : OUT std_logic_vector( 9 downto 0);
	 ps2_clk : in std_logic;
	 ps2_dat : in std_logic
   );
END ENTITY keyboard_sequence;

ARCHITECTURE simple_ps2 OF keyboard_sequence IS 
   signal scan_code: std_logic_vector(7 downto 0);
   signal disp_buf : std_logic_vector(15 downto 0);
   signal ready, ack : std_logic;
   
   -- The FIFO above can also be implmenented as a register file as mentioned in previous chapter. Also, we may use the FIFO structure to handle the 
   -- multi-byte san codes. 
   Type FIFO is array(0 to 2) of std_logic_vector(7 downto 0);
   signal code_fifo : FIFO; 
   --                                 'N'       'O'
   constant LED_ON_cmd : FIFO :=     (x"31" , x"44", x"00");
    --                                  'F'     'F'    'O'
   constant LED_OFF_cmd : FIFO :=     (x"31" , x"44", x"44");

   signal shift_on : std_logic := '0';
   
   TYPE state IS (rdy1, chk1, chk2, ack1, rdy2);
   SIGNAL SV : state;
BEGIN 
   ps2keyboard : entity work.keyboard 
     port map(
       clock => CLOCK_50M,
	   reset => not KEY(0),
	   scan_code => scan_code,
	   ready => ready,
       ack => ack, 
       ps2clk => ps2_clk,
       ps2data => ps2_dat
	 );
    
   display0 : entity work.sevenseg port map(disp_buf(3  downto  0), HEX0);
   display1 : entity work.sevenseg port map(disp_buf(7  downto  4), HEX1);
   display2 : entity work.sevenseg port map(disp_buf(11 downto  8), HEX2);
   display3 : entity work.sevenseg port map(disp_buf(15 downto 12), HEX3);
  
  
   -- In this example, the "code_fifo(0)" is the newest entry and "code_fifo(2)" is the oldest. The shift direction is opposite to that in the previous example.
   Receive_and_Shift : PROCESS(CLOCK_50M, KEY(0)) IS
      variable kbd_cmd_input : FIFO;
   BEGIN
      IF(KEY(0) = '0') THEN -- KEY0 is the reset button
         disp_buf <= x"0000";
		 SV <= rdy1;
		 ack <= '0';
		 code_fifo <= (others => (others => '0'));
		 kbd_cmd_input := (others => (others => '0'));
		 shift_on <= '0';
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
			   If(code_fifo(1) = x"F0" and code_fifo(2) /= x"E0" ) Then -- A one-byte break code 
			      if(code_fifo(0)=x"12" or code_fifo(0)=x"59") then -- A press on either the left or right SHIFT is detected
					    shift_on <= '0';
			      end if;
  				  
			   Elsif(code_fifo(1) = x"E0") Then -- A two-byte make code
			      if(code_fifo(0) /= x"F0") then 
                     disp_buf <= code_fifo(1) & code_fifo(0);					 
                  end if;				   
               Elsif(code_fifo(2) = x"E0" and code_fifo(1) = x"F0" ) Then -- A two-byte break code 
			                  
			   Else -- A one-byte make code         
			      if( (code_fifo(0) /= x"F0") and (code_fifo(0) /= x"E0")  ) then 
                     disp_buf <= disp_buf(7 downto 0) & code_fifo(0) ;
					 
					 kbd_cmd_input := code_fifo(0) & kbd_cmd_input(0 to 1); -- buffer in the keyboard inputs (make codes only)
					 
					 -- check for SHIFT press
					 if(kbd_cmd_input(0)=x"12" or kbd_cmd_input(0)=x"59") then -- A press on either the left or right SHIFT is detected
					    shift_on <= '1';
					 end if;
				     
					 -- check if "ON" is typed - turn on LEDR(0)
					 if(kbd_cmd_input(0 to 1) = LED_ON_cmd(0 to 1) ) then 
                         LEDR(0) <= '1';
                     end if; 
					 
					 -- check if "OFF" is typed - turn off LEDR(0)
					 if( kbd_cmd_input(0 to 2) = LED_OFF_cmd(0 to 2) ) then 
                         LEDR(0) <= '0';
                     end if; 
					 					 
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
   
   
END ARCHITECTURE simple_ps2;
