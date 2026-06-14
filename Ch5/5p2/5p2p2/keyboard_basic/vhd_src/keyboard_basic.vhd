LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- A PS/2 keyboard uses a non-standard "scan code". Most keys are assigned with one-byte scan codes while some have multi-byte scan codes.
-- On top of that, the microprocessor on the keyboard will send a byte sequence based on the scan code, to inform the status: key being pressed,
-- key continues to be pressed, and key being released. Previous design example of detecting sequence will be applied here. Instead of detecting 
-- the sequence of changes in a 1-bit signal , we need to detect the changes in the sequence of butes.

-- Make and Break codes:
-- When a PS/2 kebyard's key is hit/pressed , a "make code" is send, i.e. if "Enter" key is pressed, x"5A" is sent from keyboard to the "host". 
-- When the key is released, a "break code" is sent. The break code is formed by adding x"F0" in fron of the make code. Thus, when "Enter" key 
-- is released, two consecutive bytes x"F0" and x"5A" are sent from the keyboard in that order. If one continues to hold down "Enter" key, the 
-- keyboard will continue (with a fixed interval of few hundred ms) to send the make code x"5A". When designing a digital circuit that uses 
-- keyboard as the input device, the make and break code sequences can be utilized to create the desired human-to-machine interfacing touch-and-feel.
-- As said previously, contuining to hold a a key after it is pressed, will continue to producee the same make code in a fixed interval. The repeat 
-- rate depends on the keyboard's design. Most keyboards will allow the "host "to send command to program the repeating interval.

-- There are several two-byte scan coddes where x"E0" is always the first byte in the "make code" . In these cases, the "break code"  will have 
-- three bytes and x"F0" is the second byte. For example , the down arrow key make code is x"E0" folllowed by x"72", and the break code is 
-- x"E0" followed by x"F0" followed by x"72".


-- The "keyboard.vhd" interface design handles the reception of the PS/2 "scan" codes. We will now design the "host" (keyboard_basic.vhd) that will 
-- deal with the "make" and "break" codes.Therefore, the host will need only to communicate with the keyboard interface via handshaking to receive 
-- the current scan code.

-- The first example uses the characteristics of the "make "code" and "break code" to determine the moment of "key releases". We will use FSM, with 
-- just one state variable "status". By checking the scan code x"F0" we want to shift in the scan code to the display buffer (dis_buf) only for the 
-- one byte rigth after x"F0". With only very few exceptions, the byte that follows x"F0" is usually the same as the make code itself. From users'
-- point of view the display (for this example will display the contents of "disp_buf" on the six 7-segment display on the DE10-STANDARD board) is 
-- updated only after a key is released. Even though the keyboard interface was designed with handshaking capability, in this design we will not 
-- use handshaking. By allowing only the scan code at the last part of a break code, we guarantee that one key press will result in one byte being 
-- included into the display.

-- Note: To ignore the handshaking, we will not mention "ready" in the component instantiation pf the "keyboard" interfaace. However, since "ack" 
-- is an input to the keyboard interface, we cannot simply ignore it. Here ,we connect it to a constant '1'.

ENTITY keyboard_basic IS 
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
END ENTITY keyboard_basic;

ARCHITECTURE simple_ps2 OF keyboard_basic IS 
   signal scan_code: std_logic_vector(7 downto 0);
   signal disp_buf : std_logic_vector(15 downto 0);
   signal status : boolean;
BEGIN 
   ps2keyboard : entity work.keyboard 
     port map(
       clock => CLOCK_50M,
	   reset => not KEY(0),
	   scan_code => scan_code,
       ack => '1', -- Force ack = '1' and ignore "ready"
       ps2clk => ps2_clk,
       ps2data => ps2_dat
	 );
    
   display0 : entity work.sevenseg port map(disp_buf(3 downto   0), HEX0);
   display1 : entity work.sevenseg port map(disp_buf(7 downto   4), HEX1);
   display2 : entity work.sevenseg port map(disp_buf(11 downto  8), HEX2);
   display3 : entity work.sevenseg port map(disp_buf(15 downto 12), HEX3);

   Receive_and_Shift : PROCESS(CLOCK_50M, KEY(0)) IS
   --
   BEGIN
      IF(KEY(0) = '0') THEN -- KEY0 is the reset button
         disp_buf <= x"0000";
		 status <= false;
	  ELSIF(CLOCK_50M'event AND CLOCK_50M = '1') THEN 
	     if(status = false) then 
		    if(scan_code = x"F0") then 
			   status <= not status;
			end if;
	     elsif(scan_code /= x"F0") then 
		    status <= not status;
            disp_buf <= disp_buf(7 downto 0) & scan_code;	    
		 end if;   
	  END IF;
	  
   END PROCESS;
   
END ARCHITECTURE simple_ps2;
