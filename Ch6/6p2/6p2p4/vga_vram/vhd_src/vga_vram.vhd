
-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- 6.2.4 BOUNCING BALL EXAMPLE 

-- The VGA interface with Video RAM constructed in the previous section directly outputs the "VGA_R", "VGA_G" and "VGA_B" to the DE boards's VGA support hardware. In 
-- this section, we will design a circuit to perform a screen test using this new VGA interface design. The functional block diagram of this test circuit is shown 
-- below. A clock gneerator is used to generate a "slow_clock" to move the "ball" similar to that in the previous screen test example. In this version, we will use 
-- a two-level counter with switches inputs to control the frequency of the signal "slow_clock". Instead of receiving the 'X' and 'Y' from the VGA interface, the FSM 
-- "main" will generate its own 'X' and 'Y' and use it as the memory address to write to the Video RAM.
--
--                                                                                      +---------------------+
--                                                                                      |                     |
-- Key(0) ------------*---------------------------------------------------------------->|   VGA Interface     |-------------------------------> VGA_HS
--                    |                                                                 |   with Video RAM    |-------------------------------> VGA_VS
-- CLOCK_50M ----*----+---------------------------------------------------------------->|                     |-------------------------------> VGA_CLK
--               |    |                                                                 |                     |-------------------------------> VGA_BLANK
--               |    |    +---------------------+   8                                  |                     |
--               |    |    |                   Y |---/---->|             15     mem_adr |                     |-----------------/-------------> VGA_R
--               |    *--->|      FMS main       |         |-------------/------------->|    (VGA_mem.vhd)    |                 8
--               |    |    |                   X |---/---->|                            |                     |-----------------/-------------> VGA_G
--               *----+--->|                     |   7                                  |                     |                 8
--               |    |    |                     |                               mem_in |                     |-----------------/-------------> VGA_B
--  SW(8:7) -----+----+--->|              mem_in |---/--------------------------------->|                     |                 8
--               |    |    |                     |   3                           mem_wr |                     |
--               |    |    |              mem_wr |------------------------------------->|                     |
--               |    |    +---------------------+                                      |                     |
--               |    |                ^                                                +---------------------+
--               |    |                | slow_clock                                     
--               |    |                |                                                
--               |    |    +----------------+                                           
--               |    +--->|                |                                           
--               |         |                |                                           
--               +-------->| display_clock  |
--                         |                |
--  SW(3:0) -------------->|                |
--                         +----------------+
--
--                                Functional block diagram of the bouncing ball example circuit
--                            
-- The "FSM main" is the main circuit that is going to handle the bouncing of the ball. In a "macro" view, that does not go deep into the details, the FSM behaviour of that
-- circuit is as: First, a "one-time" task to clear the screen is carried out. This is accomplieshed by writing "000" to all 160 x 120 video memory locations. The actions to 
-- clear the entire screen may be described with a high-level pseudo-code as follows:
--   
--    For (y = 0 to 119)
--       For(x = 0 to 159)
--          VRAM(y*256+x) = "000";
--
-- This two-layer loop is implemented in four states : "clean0" , "clean1", "clean2" and "clean3". The Video RAM address buss "mem_adr" has been hard-wired to "X" and "Y" in 
-- the form of "Y & X" mimicking the arrangement in the VGA interface design. To write to the Video RAM, the FSM looads "X" and "Y" with the desired screen coordinate, set up 
-- the input data bus "mem_in", and force "mem_wr" = '1'. The FSM will then wait one clock cycle (state) and turn off "mem_wr" at the second state that follows. In this case, 
-- "mem_wr" = '1' at state "clean0", stays at '1' at the next state "clean1", and finally is turned off, "mem_wr" = '0', at state "clean2".
--
-- The detection of the rising edge of the "slow_clock" is accomplished in two states: "sync1" and "sync2" , as in previous examples. The current screeen position of the "ball"
-- is kept at "ballx" and "bally". To move the "ball" we need to (1) erase the "ball" by writing "000" to the current "Ball" location, (2) calculate the new coordinate or memory 
-- address of the new location on screen, and (3) draw the "ball" in the new location. To erase the "Ball" in its curren position, the FSM load "X" with "ballx" and "Y" with 
-- "bally", "mem_in" = "000" and "mem_wr" = '1' at state "erase1". The FSM idles at the next state "erase2". The FSM forces "mem_wr" = '0' at the following state "update1". The 
-- state "update1" is the beginning of the next macro state of "update/calculate new "ball" position". Since "update1" does not have any memory operation, we may overlap the 
-- "mem_wr" = '0' action here. 
--
-- The ball animation requires that the FSM to "remember" the ball's moving direction. In this example we use the enumeration type definition called "direction" to define a signal 
-- called "dir". The figure below shows the four directions and the arithmetic operations associated with x and y for their movements.
--
--   TYPE direction is (ul, ur, dr, dl);
--   SIGNAL dir: direction;
--
-- At state "update1" we use the formulas shown in the figure below to calculate the new values for "ballx" and "bally". At the next state "update2" we check the boundary condition.
-- Since the "ball" poistion has been updated, the boundaries to be checked are: "ballx" = 0 for the left boundary, "ballx" = 159 for the right boundary, "bally" = 0 for the top 
-- boundary and "bally" = 119 for the bottom boundary. Remember that the values for "ballx" and "bally" have been updated so it actually rerpesents the positon where the ball is 
-- to be drawn in the next set of states.  
--
--         x--                      x++
--         y--  ul              ur  y--
--                ^            ^ 
--                 \          /
--                  \        /
--                   \      /
--                    \    /
--                     +--+
--                     |  |
--                     +--+
--                    /    \
--                   /      \
--                  /        \
--                 /          \
--                v            v
--         x--  dl              dr  x++
--         y++                      y++
--
--
-- Finally, at states "draw1" and "draw2", the FSM draws the "Ball" at the new position. The actions are exactly the same as those for erasing the "ball", except that 
-- "mem_in <= '1' & SW(8 downto 7);" This will allow the user to use switches to control the green and the blue color parts. The FSM idles at state "draw2" and turn off 
-- "mem_wr" in the state that follows "draw2", which is the state "sync1". 
-- 

LIBRARY IEEE;
  USE IEEE.STD_LOGIC_1164.ALL;
  USE IEEE.NUMERIC_STD.ALL;

LIBRARY WORK;   -- Use any libraries under "work" directory - the folder in which the current project resides.
  USE WORK.ALL; -- (If any are available/found at all!)

ENTITY VGA_VRAM IS 
  PORT(
    CLOCK_50M : IN STD_LOGIC;
	SW : IN STD_LOGIC_VECTOR(9 downto 0);
	KEY : IN STD_LOGIC_VECTOR(3 downto 0);
	VGA_CLK : OUT STD_LOGIC;
	VGA_R, VGA_G, VGA_B : OUT STD_LOGIC_VECTOR(7 downto 0);
	VGA_BLANK : OUT STD_LOGIC;
	VGA_HS : OUT STD_LOGIC;
	VGA_VS : OUT STD_LOGIC
  );
END ENTITY;


ARCHITECTURE DE10_STD OF VGA_VRAM IS 
-- memory signals 
   signal mem_in, mem_out, vdata: std_logic_vector(2 downto 0);
   signal mem_addr : std_logic_vector(14 downto 0);
   signal mem_wr   : std_logic;
   signal slow_clock : std_logic;
   signal x, BALLx : unsigned(7 downto 0);
   signal y, BALLy : unsigned(6 downto 0);

   TYPE state IS (clean0, clean1, clean2, clean3 ,
                  sync1,  sync2, 
                  erase1, erase2, 
                  update1, update2, 
                  draw1, draw2);

   SIGNAL SV : state;				  
   
   TYPE direction is (ul, ur, dr, dl);
   SIGNAL dir : direction;

BEGIN
   vga : entity work.vga_mem port map(
      CLOCK_50M => CLOCK_50M,
      RESET => not KEY(0),
	  MEM_ADDR => mem_addr,
	  MEM_OUT => mem_out,
	  MEM_IN => mem_in, 
      MEM_WR => mem_wr, 
	  PCLOCK => VGA_CLK,
	  VGA_HS => VGA_HS,
      VGA_VS => VGA_VS,
	  BLANK => VGA_BLANK,
      R => VGA_R, 
      G => VGA_G, 
      B => VGA_B
   );
   mem_addr <= std_logic_vector(y) & std_logic_vector(x);
   ------------------------------------------------------------------------
   display_clock : PROCESS(CLOCK_50M, KEY(0)) IS 
      variable loopcount : integer range 0 to 200000;
	  variable switchcount : integer range 0 to 15;
   BEGIN
      IF(KEY(0) = '0') THEN 
	     loopcount := 0;
		 switchcount := 0;
		 slow_clock <= '0';
	  ELSIF(CLOCK_50M'event AND CLOCK_50M = '1') THEN 
	     if(loopcount >= 199999) then 
            loopcount := 0;
            if(switchcount >= UNSIGNED(SW(3 downto 0))) then 
               slow_clock <= not slow_clock;
               switchcount := 0;
            else 
               switchcount := switchcount + 1;
            end if;
         else 
            loopcount := loopcount + 1;
         end if;			
	  END IF;
   END PROCESS;
   --------------------------------------------------------------------------
   main : PROCESS(CLOCK_50M, KEY(0)) IS 
   --
   BEGIN 
      IF(KEY(0) = '0') THEN 
	     mem_wr <= '0'; -----------------------------------
		 x <= "00000000"; -- initialization of Video RAM
		 y <= "0000000" ; -- address: x = 0 and y = 0
		 SV <= clean0; -----------------------------------
		 dir <= dr;  -- down-right
		 BALLx <= "11111111"; -- put ball's position 
		 BALLy <= "1111111" ; -- at {-1, 1}
	  ELSIF(CLOCK_50M'event AND CLOCK_50M = '1') THEN 
	     CASE SV IS 
		    WHEN clean0 =>
			   mem_wr <= '1'; 
			   mem_in <= "000";
			   SV <= clean1;
	        WHEN clean1 =>
			   x <= x + 1;
			   SV <= clean2; 
			WHEN clean2 =>
			   mem_wr <= '0';
			   if(x > 159) then 
			      x <= "00000000";
				  y <= y + 1;
				  SV <= clean3;
			   else 
			      SV <= clean0;
			   end if;
		    WHEN clean3 =>
			   if(y > 119) then 
			      SV <= sync1;
			   else
                  SV <= clean0;
               end if;
            WHEN sync1 =>
               mem_wr <= '0';
               if(slow_clock = '0') then
			      SV <= sync2;
			   end if;
			WHEN sync2 =>
			   if(slow_clock = '1') then 
			      SV <= erase1;
			   end if;
			WHEN erase1 =>
               x <= BALLx;
   			   y <= BALLy;
			   mem_wr <= '1';
			   mem_in <= "000"; 
			   SV <= erase2; 
			WHEN erase2 => 
               SV <= update1;
            WHEN update1 =>
               mem_wr <= '0';
			   Case dir Is 
			      When ul =>
			         BALLy <= BALLy - 1;
					 BALLx <= BALLx - 1;
			      When ur =>
				     BALLy <= BALLy - 1;
					 BALLx <= BALLx + 1;
				  When dl =>
				     BALLy <= BALLy + 1;
				     BALLx <= BALLx - 1;
				  When dr =>
				     BALLy <= BALLy + 1;
					 BALLx <= BALLx + 1;
			   End Case;
               SV <= update2; 
            WHEN update2 => -- The bouncing of the BALL, when screen edges are reached, we need to deflect.
               Case dir Is
                  When ul => -- while moving upwards and left ...
				     If(BALLx = 0 and BALLy = 0) Then dir <= dr; -- if we hit the upper left corner
                     Elsif(BALLx = 0) Then dir <= ur; -- if we hit the left (vertical) border/limit of the screen
					 Elsif(BALLy = 0) Then dir <= dl; -- if we hit the top (horizontal) border/limit of the screen
				     End If;
				  When ur => -- while moving upwards and right ...
				     If(BALLx = 159 and BALLy = 0) Then dir <= dl; -- if we hit the upper right corner 
				     Elsif(BALLx = 159) Then dir <= ul;  -- if we hit the right (vertical) border/limit of the screen
					 Elsif(BALLy = 0) Then dir <= dr; -- if we hit the top (horizontal) border/limit of the screen
					 End If;
				  When dl => -- while moving downwards and left ...
				     If(BALLx = 0 and BALLy = 119) Then dir <= ur; -- if we hit the lower left corner 
				     Elsif(BALLx = 0) then dir <= dr; -- if we hit the left (vertical) border/limit of the screen
					 Elsif(BALLy = 119) then dir <= ul;  -- if we hit the bottom (horizontal) border/limit of the screen
					 End If;
				  When dr => -- while moving downwards and right ...
				     If(BALLx = 159 and BALLy = 119) Then dir <= ul; -- if we hit the lower right corner 
					 Elsif(BALLx = 159) Then dir <= dl; -- if we hit the right (vertical) border/limit of the screen
					 Elsif(BALLy = 119) Then dir <= ur;  -- if we hit the bottom (horizontal) border/limit of the screen
					 End If;
				  End Case;
				  SV <= draw1;
			WHEN draw1 => 
			   x <= BALLx;
			   y <= BALLy;
			   mem_wr <= '1';
			   mem_in <= '1' & SW(8 downto 7);
			   SV <= draw2;
			WHEN draw2 =>
			   SV <= sync1;
			WHEN OTHERS =>
			   SV <= clean0;
		 END CASE;
	  END IF;
   END PROCESS;
END ARCHITECTURE;