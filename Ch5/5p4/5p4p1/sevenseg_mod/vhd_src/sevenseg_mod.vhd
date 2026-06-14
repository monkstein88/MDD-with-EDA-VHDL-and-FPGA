LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;


-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- Ticker Display Example 

-- Not all application requires the "host" to make a distinction between the make and the break codes. The design example here is a ticker display, whose functional block diagram is shown below. 
-- The display buffer, "disp_buf", is 64-bit long but only the first 16 bits are shown on the 7-segment displays. The "sevenseg" was modified to "sevenseg_mod" such that some hexadecimal numbers 
-- are displayed as characters. Hence, we may see "disp_buf" as storing a 16 character long phrase or sentence. Since we can only display four of the 16 characters at a time, the content of 
-- "disp_buf" will be rotated with a speed determined by the "slow_clock". The FSM2: "Ticker_display" controls the rotation of the contents of "disp_buf". We may use the PS/2 keyboard to control the 
-- display:  to pause or to go, as well as selecting the rotating direction. The FSM1: "Rcv_from_keyboard" will communicate with the keyboard interface to receive the scan codes and check for 
-- the command keys to generate two control signals: "direction" and "go".
--
-- Following are the detailed specifications for the ticker display design:
-- 
--  # From the keyboard:
--     - "G" for go, which will start the ticker display rolling;
--     - "S" for stop or pause;
--     - "L" and "R" control the ticker display rotating direction. Note that the change of direction will not occur until the display is back at its initial position. Initially the display is rotating left.
--
--  # The circuit "sevenseg_mod.vhd" has the following modifications:
--     - "0010" or x"2" maps to 'P',
--     - "0011" or x"3" maps to 'n',
--     - "1001" or x"9" maps to 'g' , and 
--     - "0000" or x"0" is blank
--
--  # The pre-stored phrase is: x"F29A0EDA0DE51930"; or should read as "FPgA EdA dESIgn ". The pattern for '5' is read as letter 'S' and '1' as letter 'I'. 
--           
--                              display_clock                         Ticker_display
--                            +----------------+                    +----------------+            +---+                    +--------------+
--                            |                |    slow_clock      |                |            |   |           +------->| sevenseg_mod |----> HEX0
--   KEY(0) --------------*-->| reset          |------------------->|                |            | d |           |        +--------------+
--                        |   |                |                    |                |            | i |           |        +--------------+
--   CLOCK_50M -------*---|-->| clock          |                    |      FSM2      |      64    | s |    16     +------->| sevenseg_mod |----> HEX1
--                    |   |   |                |                    |                |------/---->| p |-----/---->|        +--------------+ 
--                    |   |   |                |                    |                |            | _ |           |        +--------------+
--  SW(3 downto 0) ---|---|-->|                |                    |                |            | b |           +------->| sevenseg_mod |----> HEX2
--                    |   |   |                |                    |                |            | u |           |        +--------------+ 
--                    |   |   +----------------+                    +----------------+            | f |           |        +--------------+
--                    |   |                                           ^           ^               |   |           +------->| sevenseg_mod |----> HEX3
--                    |   |                                           |           |               +---+                    +--------------+ 
--                    |   |                                           |           |
--                    |   |                                    +-----------+   +-----+
--                    |   |                                    | direction |   |  go | 
--                    |   |                                    +-----------+   +-----+ 
--                    |   |                                           |           |
--                    |   |            Keyboard                       |           |
--                    |   |        +----------------+                 |           |
--                    |   |        |                |                 |           |
--                    |   +------->| reset          |              +----------------+
--                    |            |                |    ready     |                | 
--                    +----------->| clock          |------------->|                |
--                                 |                |              |                | 
--                                 |                |     ack      |      FSM1      |
--                  PS2_clk  ----->| ps2clk         |<-------------|                |
--                                 |                |              |                |
--                  PS2_dat  ----->| ps2data        |  scan_code   |                | 
--                                 |                |------/------>|                | 
--                                 +----------------+      8       +----------------+
--                                                                 Rcv_from_keyboard
--                                                             
--     
--                                                   Functional Block Diagram of the Ticker Display Design
--
--
-- The functional block diagram shows four major blocks: "display_clock", "Ticker_display" , "Rcv_from_keyboard", "keyboard". This does not mean we need to construct these blocks in separate VHDL and treat 
-- and treat them as separate component. In fact, since "keyboard.vhd"  has been pre-built, it will be the only major block that is in a spearate VHDL file and will be used as a component. The other two 
-- components included in this design are: "debounce" and "sevenseg_mod". The "debounce" circuit is the same as the one in the previous chapter, it is inside the "keyboard" block.
--  
--
--  MODIFIED HEX-TO-SEVENSEG 
--
-- This is the 7-segment decoder for the 4 digit HEX displays. 
-- Note: This purely a combinational circuit and therefore has no "clock" or "reset" and no register in the circuit.
-- 
-- As specified above, we modifyy the "sevenseg.vhd" for the inputs : x"0", x"2", x"3" and x"9"; and call the new file sevenseg_mod.vhd"
ENTITY sevenseg_mod IS 
  PORT(
    ain  : IN  std_logic_vector(3 DOWNTO 0);
    aout : OUT std_logic_vector(6 DOWNTO 0)
  );
END ENTITY sevenseg_mod;


ARCHITECTURE decoder OF sevenseg_mod IS 
---
BEGIN     --gfedcba
   aout <= "1000000" when ain = x"0" else -- 0 --> blank
           "1111001" when ain = x"1" else -- 1
		   "0100100" when ain = x"2" else -- 2 --> P
		   "0110000" when ain = x"3" else -- 3 --> n
		   "0011001" when ain = x"4" else -- 4
		   "0010010" when ain = x"5" else -- 5
		   "0000010" when ain = x"6" else -- 6
		   "1111000" when ain = x"7" else -- 7
		   "0000000" when ain = x"8" else -- 8
		   "0011000" when ain = x"9" else -- 9 --> g
		   "0001000" when ain = x"A" else -- A
		   "0000011" when ain = x"B" else -- B
		   "1000110" when ain = x"C" else -- C
		   "0100001" when ain = x"D" else -- D
		   "0000110" when ain = x"E" else -- E
		   "0001110" when ain = x"F" else -- F
		   "1111111" ; -- default case   
		   
END ARCHITECTURE;