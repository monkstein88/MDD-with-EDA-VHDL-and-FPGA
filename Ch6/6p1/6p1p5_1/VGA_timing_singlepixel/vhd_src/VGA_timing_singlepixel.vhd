LIBRARY IEEE;
  USE IEEE.STD_LOGIC_1164.ALL;
  USE IEEE.NUMERIC_STD.ALL;

LIBRARY WORK; -- Use any libraries under "work" directory - the folder in which the current project resides.
  USE WORK.ALL;            -- (If any are available/found at all!)

-- 6.1.5 SCREEN TEST CIRCUIT

-- In this section, we will design a test circuit to verify the VGA basic interface design. The horizontal and vertical syncrhonization signals can be verified
-- by the video monitor. When the synchronization signals are generated correctly, the video monitor will report the correct screen resolution and refresh rate. 
-- The test circuit will also verify that the RGB signals are generated correctly and that the pixel timing is correct. By pixel timing, we mean that when 
-- "hcount" = 0 and "vcount" = 0, the RGB signal we send at this time will decide the color of the upper leftomost pixel on the screen. Similarly, when "hcount" =
-- 639 and "vcount" = 479, the RGB signals decide the color of the pixel on the lower rightmost corner of the screen.

-- The figure below shows the functional block diagram of the screen test circuit. The idea is to generate a low frequency periodic signal called "mclock" using a 
-- counter. This "mclock" is then used for two counters: "mx" and "my". Since the screen resolution is 640 x 480, "mx" is a modulo-640 counter and "my" is a 
-- modulo-480 counter. The "X" and "Y" converted from the "hcount" and "vcount" will be converted again to "sx" and "sy" before they are compared to "mx" and "my",
-- respectively. When "sx = mx AND sy = my", the RGB signals will be send. Otherwose. the RGB signals are all '0's. The circuit shown below is for DE10-Standard board.
-- The actual coloc of the pixel will be decided by the "SWR", "SWG" and "SWB".
-- For the DE10-Standard board - the number of SW will play a role - we have 10 toggle switches SW(9 downto 0) on the DE10-Standard board:
-- SWR = SW(9 downto 7) && "00000" (3 -bit)
-- SWG = SW(6 downto 3) && "0000"  (4 -bit)
-- SWB = SW(2 downto 0) && "00000" (3 -bit)
--
--                                                
--                            +----------------+  
--                            |  VGA interface |----------------------------------------------------------------------------------------------> VGA_HS
--   KEY(0) --------------*-->|                |----------------------------------------------------------------------------------------------> VGA_VS
--                        |   |                |----------------------------------------------------------------------------------------------> VGA_CLK
--                        |   |   (VGA.vhd)    |----------------------------------------------------------------------------------------------> VGA_BLANK_N
--  CLOCK_50M --------*---|-->|                |---------------------------------------------------/----+
--                    |   |   |                |----------------------------------------/----+          | 
--                    |   |   +----------------+                                             |  x -> sx |                                   
--                    |   |                                                          y -> sy |          |                                         +-----------+  
--                    |   *------------------------------+                                   |          |                            +----------->|           |
--                    |   |                              |                                   |          v                            |            | AND gate  |---/--> VGA_R
--                    |   |        +----------------+    |      +----------------+  mx       |        +---+     +----------------+   |  SWR---/-->|           |   8  
--                    |   |        |                |    |      |                |--/--------|--------| = |-----|                |---+        8   +-----------+
--                    |   +------->|                |    +----->|                |           |        +---+     |                |                +-----------+          
--                    |            |   move_clock   |           |    Move_X_Y    |           v                  |    AND gate    |--------------->|           |        
--                    +----------->|                |---------->|                |  my     +---+                |                |                | AND gate  |---/--> VGA_G        
--                                 |                |  mclock   |                |--/----->| = |----------------|                |---+  SWG---/-->|           |   8  
--                                 +----------------+           +----------------+         +---+                +----------------+   |        8   +-----------+
--                                                                                                                                   |            +-----------+  
--                                                                                                                                   +----------->|           |
--                                                                                                                                                | AND gate  |---/--> VGA_B
--                              Functional Block Diagram of VGA interface screen test circuit                                           SWB---/-->|           |   8  
--                                                                                                                                            8   +-----------+
--
--
-- The DE10-Standard board hardware supports:
--   - "VGA_HS" signal (that goes directly to the video monitor)
--   - "VGA_VS" signal (that goes directly to the video monitor)
--   - 3 x 8-bit color signals (VGA_R, VGA_G, VGA_B) that go into ADV7123 chip
--   - "VGA_CLK", "VGA_BLANK_N" and "VGA_SYNC_N", which are required and go into the ADV7123 chip.
--     ("VGA_SYNC_N" signal is the compisite synchronization signal and we may ignore it.)
--     ("VGA_CLK" is the pixel clock and "VGA_BLANK_N"

ENTITY VGA_timing_singlepixel IS 
  PORT(
     CLOCK_50M : IN STD_LOGIC;
	 KEY       : IN STD_LOGIC_VECTOR(3 downto 0);
	 SW        : IN STD_LOGIC_VECTOR(9 downto 0);
	 VGA_R, VGA_G, VGA_B : OUT STD_LOGIC_VECTOR(7 downto 0);
	 VGA_CLK : OUT STD_LOGIC;
	 VGA_BLANK_N : OUT STD_LOGIC;
	 VGA_HS : OUT STD_LOGIC;
	 VGA_VS : OUT STD_LOGIC
  );
END ENTITY;


ARCHITECTURE behav_DE10STD OF VGA_timing_singlepixel IS 
   signal x : std_logic_vector(9 downto 0);
   signal y : std_logic_vector(8 downto 0);
   signal sx, mx : unsigned(9 downto 0);
   signal sy, my : unsigned(8 downto 0);
   signal mclock : std_logic;
BEGIN
   
   VGA : entity work.vga_basic port map(
      CLOCK  => CLOCK_50M, -- input clock 50 MHz
	  RESET  => not KEY(0), 
	  VGA_HS => VGA_HS ,
	  VGA_VS => VGA_VS,
	  pclock => VGA_CLK,
	  BLANK  => VGA_BLANK_N,
	  X      => x,
	  Y      => y
  );
   
  sx <= unsigned(x);   sy <= unsigned(y); 
  
  VGA_R <= x"FF" when ((sy=my or sy=my+3) and (sx>=mx and sx<=mx+3)) or 
                      ((sx=mx or sx=mx+3) and (sy>my and sy<my+3)) or 
                      (sx=mx+1 and sy=my+1)
                 else (others => '0');
  VGA_G <= x"FF" when ((sy=my or sy=my+3) and (sx>=mx and sx<=mx+3)) or 
                      ((sx=mx or sx=mx+3) and (sy>my and sy<my+3)) or 
                      (sx=mx+2 and sy=my+1) or (sx=mx+1 and sy=my+2)
                 else (others => '0');                   
  VGA_B <= x"FF" when (sx=mx+2 and sy=my+2)
                 else (others => '0');   
									 
  move_clock : PROCESS(CLOCK_50M, KEY(0)) IS  
     variable loopcount : integer range 0 to 2_000_000;
  BEGIN 
     IF(KEY(0) = '0') THEN 
	    loopcount := 0;
	    mclock <= '0';
     ELSIF(CLOCK_50M'EVENT AND CLOCK_50M='1') THEN 
		If(loopcount >= 1_999_999) Then 
		   loopcount := 0;
		   mclock <= not mclock;
		Else 
		   loopcount := loopcount + 1;
		End If;
	 END IF;
  END PROCESS;
  
  Move_X_Y : PROCESS(mclock, key(0)) IS 
  --
  BEGIN
     IF(KEY(0) = '0') THEN  
	    mx <= to_unsigned(0, 10); -- initialization
		my <= to_unsigned(0, 9);  -- x = 0 and y = 0
	 ELSIF(mclock'EVENT AND mclock = '1') THEN 
	    If(mx = 639) Then mx <= to_unsigned(0, 10);
		             Else mx <= mx + 1; End If;
		If(my = 479) Then my <= to_unsigned(0, 9);
		             Else my <= my + 1; End If;
     END IF;
  END PROCESS;
END ARCHITECTURE;

-- When the above screen test circuit is running, only one pixel is shown moving on screen. The pixel moving speed determined by the frequency of "mclock". The "mclock" frequency
-- is 50 MHz / (2 x 2_000_000) = 12.5 Hz. The pixel should begins at location (0,0) and proceed to move down on right because we will continously increment "mx" and "my" by one.
-- When the pixel reaches the bottom of the screen, "my" = 479, it will continue on back to the top of the screen: "my" = 0. Because the value of "mx" is incremented by one at 
-- this time, the pixel will continue on the next horizontal position. In other words, the pixel initially is at (0, 0) , it will move to (1, 1) after 1/12.5 seconds , and so on.
-- When the pixel reaches (479, 479), it will then show up at (480 , 0) after another 1/12.5 seconds.
--
-- In the above DE10-Standard version, the color of the pixel is decided by the 10 switches, as defined by "SWR", "SWG" and "SWB". The hardware support on DE10-Standard is up to 8-bit 
-- per color, however since there are only 10 switches, we can only assign between 3 or 4 switches per prime color. So, a total of 2^10 colors can be tested. The problem with this test 
-- circuit is that a pixel is too small to see the color changes. We may modify the conversion of "x" to "sx" and "y" to "sy" as follows:
--  ... 
--  sx <= unsigned(x)/8;   sy <= unsigned(y)/8; 
--  ...
-- This effectively "reduces" the resolution to 1/8 width and 1/8 height, or a screen resolution of 640/8 x 480/8 = 80 x 60. A "pixel" in this resolution is actually 64 pixels in the 
-- original 640 x 480 screen. We may examine this by noting that when "x" is changing from 0 to 7 , "sx" stays at 0, and so on. Therefore, if we also change the "mx to a modulo-80 
-- counter and the "my" to a module-60 counter, the new large "pixel" will move accrosss the screen just like in previous circuit.
-- ...
-- if(mx = 79) then mx <= to_unsigned(0, 10); ... end if;
-- if(my = 59) then my <= to_unsigned(0, 9); ... end if;
-- ...
-- The above modified test circuit will show a large 8 x 8 pixel and therefore much easier to verify the color changes. However, the large "pixel" is no longer moving smoothly but will 
-- "jump" from one location to the next. This visual effect was caused by the fact that the movement is incremented effectively by 8 each time. The next example test circuit will show 
-- a 4 x 4 pattern and move the pattern across the screen as before but its movement will be incremented by one at a time. If a 4 x 4 pattern (16 pixel) is to be displayed on screen and 
-- let "mx" and "my" represent the coordinate of the top-left pixel, we may easily deduce the coordinates of the other 15 pixels,as show later. We will assume a 3-bit color depth such 
-- that the "VGA_R" will either all 0's or all 1', and so are "VGA_G" and "VGA_B". The figure below also shows the color scheme for the planned 4x4 pattern. Instead of storing the 
-- pattern in constants or variables, we may hard-wire the pattern directly in the Bollean relations as follows:
-- ...
-- VGA_R <= x"FF" when ((sy=my or sy=my+3) and (sx>=mx and sx<=mx+3)) or 
--                     ((sx=mx or sx=mx+3) and (sy>my and sy<my+3)) or 
--                     ((sx=mx+1 and sy=my+1) 
--                else (others => '0');
-- VGA_G <= x"FF" when ((sy=my or sy=my+3) and (sx>=mx and sx<=mx+3)) or 
--                     ((sx=mx or sx=mx+3) and (sy>my and sy<my+3)) or 
--                     ((sx=mx+1 and sy=my+1) or (sx=mx+1 and sy=my+2)
--                else (others => '0');                   
-- VGA_B <= x"FF" when (sx=mx+2 and sy=my+2)
--                else (others => '0');   
-- ...