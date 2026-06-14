LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- Handshaking is a common name given to any technique that allows two or more digital circuits or systems to communicate with each other using signal wires.
-- Usually only few wires are involved. The handshaking protocol is the descriptions of the sequence of actions from all digital circuits invovled. The 
-- handshaking protocol is the descriptions of the sequence of actions from all digital circuits involved. Again, the sequence of event is the crucial factor 
-- here. 
--
-- The "keyboard.vhd" was designed with a two-wire handshaking with signals: "ready" and "ack". The actions or protocol between the host and the keyboard 
-- interface are:
--   (1.) When the keyboard interface received a new data form the PS/2 interface , it will pull "ready" to high. 
--   (2.) Then the "host", when  detecting  "ready" = '1', can read in the valid data: "scan_code" . 
--   (3.) After the latest new scan code has been fetched, the host should pull "ack" to high to inform the keyboard interface that the data has been read.
--   (4.) The keyboard interface will then pull down "ready" 
--   (5.) Finally, the "host" will also pull down "ack" when it detects "ready" = '0'.
--
-- We have seen how the keyboard interface (keyboard.vhd) handle the handshaking in the previous sections. We will now demonstrate how to implement the 
-- handshaking for the "host" FSM.
--
-- In the previous example "keyboard_basic.vhd" , avoiding hanshaking, we accept only the last part (byte) of the break code into the display. But, using 
-- handshaking signals properly, we can clearly determine the three scenarios as - press, continue to press and release. This will allow the digital curcuit 
-- to be designed to suit the user's expectation.
--
-- To communicate with the keyboard interface properly, our "host" must behave in the following way:
--   1. Wait for "ready" = '1' to indicate that a new scan code is available.
--   2. Once "ready" = '1' is detected, the "host" will fetch and scan code and process it according to the application needs.
--   3. Send "ack" = '1' back to keyboard interface so as to reset " ready" back to '0'.
--   4. Wait for "ready" = '0' to signal the recognition of "ack" = '1' by the keyboard interface.
--   5. Force "ack" = '0' when the "host" detects "ready" = '0'.
--
-- In this example, we will again use a 16-bit "disp_buf" to show the scan codes on the 7-segment displays. The only difference is in the circuit behaviour. 
-- This design will put the new scan code on the display as soon as the user has pressed or hit the key. If the user continues to hold down the same key, 
-- the repeating  scan code will be displayed as well. However, when the user releases the key, the break code will not be displayed, i.e. both x"F0" and x"29"
-- are not displayed as they are part of the break code sequence. Such be behaviour is accomplished by creating a boolean signal (flag) calld "break". To detect 
-- the two-byte break code sequence, we set "break" initially to false. If we receive x"F0"  as the scan code, Boolean variable "break" is set to true. Therefore, 
-- when the second byte of the two-byte break code sequence is received, "break" = true and we may ignore that byte. Of course , we need to reset "break" back to 
-- false at this time.
--
-- This method works fine for any two-byte break code sequence, but not for the three-byte break code sequence. For example, the scan code for the right arrow key 
-- is a two-byte sequence - x"E0" followed by x"74". The break code for the right arrow key is a three-byte sequence of: x"E0" , x"F0" and x"74". When we press and 
-- immediately release the right arrow key the sequemce we will receive is : x"E0" , x"74" , x"E0", x"F0" and x"74". In the below program, we wiil display only
-- the first bytes, or four hexadecima digits, the display will show "74E0".
--


ENTITY keyboard_handshaking IS 
   GENERIC(
     CLOCK_FREQ   : integer  := 50_000_000; -- DE10-Standard Board - CLK0P (50MHz) : FPGA clock :
     CLOCK_PERIOD : time     := 20.000ns   -- equivalent to FPGA clock - time period
   );
   PORT(
     CLOCK_50M : IN STD_LOGIC;
	 KEY : IN STD_LOGIC_VECTOR(3 downto 0);
	 HEX0, HEX1, HEX2, HEX3 : OUT std_logic_vector(6 downto 0);
	 ps2_clk : in std_logic;
	 ps2_dat : in std_logic
   );
END ENTITY keyboard_handshaking;

ARCHITECTURE simple_ps2 OF keyboard_handshaking IS 
   signal scan_code: std_logic_vector(7 downto 0);
   signal disp_buf : std_logic_vector(15 downto 0);
   signal ready, ack : std_logic;
   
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
    
   display0 : entity work.sevenseg port map(disp_buf(3 downto   0), HEX0);
   display1 : entity work.sevenseg port map(disp_buf(7 downto   4), HEX1);
   display2 : entity work.sevenseg port map(disp_buf(11 downto  8), HEX2);
   display3 : entity work.sevenseg port map(disp_buf(15 downto 12), HEX3);

   Receive_and_Shift : PROCESS(CLOCK_50M, KEY(0)) IS
     variable break : boolean;
   BEGIN
      IF(KEY(0) = '0') THEN -- KEY0 is the reset button
         disp_buf <= x"0000";
		 SV <= rdy1;
		 break := false;
		 ack <= '0';
	  ELSIF(CLOCK_50M'event AND CLOCK_50M = '1') THEN 
	     CASE SV IS  
	        WHEN rdy1 =>
			  if(ready = '1') then 
			     SV <= chk1;
			  else 
			     ack <= '0';
			  end if;
			WHEN chk1 =>
			   if(break) then -- check if we are in the release button state break code
                  SV <= ack1; 
                  break := false;
               else 
                  SV <= chk2;
               end if;				  
	        WHEN chk2 =>
			   if(scan_code /= x"F0") then -- do not display scan codes that are break code.
			      disp_buf <= disp_buf(7 downto 0) & scan_code;
               else				  
			      break := true;
	           end if;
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
