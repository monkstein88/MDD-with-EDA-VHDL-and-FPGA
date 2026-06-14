-- BASIC XGA TEST
LIBRARY IEEE;
 USE IEEE.STD_LOGIC_1164.ALL;
 USE IEEE.NUMERIC_STD.ALL;

 LIBRARY WORK; -- Use any libraries under "work" directory - the folder in which the current project resides.
   USE WORK.ALL;            -- (If any are available/found at all!)

-- The XGA interface with Video RAM constructed in the previous section directly outputs the "XGA_R", "XGA_G" and "XGA_B" to the DE boards's XGA support hardware. In 
-- this section, we will design a circuit to perform a screen test using this new XGA interface design. The functional block diagram of this test circuit is shown 
-- below. A clock gneerator is used to generate a "slow_clock" to move the "ball" similar to that in the previous screen test example. In this version, we will use 
-- a two-level counter with switches inputs to control the frequency of the signal "slow_clock". Instead of receiving the 'X' and 'Y' from the XGA interface, the FSM 
-- "main" will generate its own 'X' and 'Y' and use it as the memory address to write to the Video RAM.
--
--                                                                                      +--------------------------------------+
--                                                                                      |                                      |
-- Key(0) ------------*---------------------------------------------------------------->|            XGA Interface             |-------------------------------> XGA_HS
--                    |                                                                 |            with Video RAM            |-------------------------------> XGA_VS
-- CLOCK_50M ----*----+---------------------------------------------------------------->|             (XGA_mem.vhd)            |-------------------------------> XGA_PCLK
--               |    |                                                                 |                                      |-------------------------------> XGA_BLANK
--               |    |    +---------------------+   9                                  |                                      |
--               |    |    |                   y |---/---->|             19    mem_addr |                                      |-----------------/-------------> XGA_R
--               |    *--->|                     |         |-------------/------------->|                                      |                 8
--               |    |    |                   x |---/---->|                            |                                      |-----------------/-------------> XGA_G
--               *----+--->|                     |   10                  3       mem_wr |                                      |                 8
--               |    |    |    FSM_BALL_BOUNCE  |-----------------------/------------->|                                      |-----------------/-------------> XGA_B
--               |    |    |                     |                                      |                                      |                 8
--               |    |    |                     |                               mem_in |                                      |
--  SW(8:7) -----+----+--->|                     |------------------------------------->|                                      |
--               |    |    +---------------------+                                      |                                      |
--               |    |                ^                                                +--------------------------------------+
--               |    |                | mclock                                     
--               |    |                |                                                
--               |    |    +----------------+                                           
--               |    +--->|                |                                           
--               |         |                |                                           
--               +-------->|   move_clock   |
--                         |                |
--  SW(3:0) -------------->|                |
--                         +----------------+
--
--                                Functional block diagram of the bouncing ball example circuit - XGA_test.vhd 
--
-- The "FSM main" is the main circuit that is going to handle the bouncing of the ball. In a "macro" view, that does not go deep into the details, the FSM behaviour of that
-- circuit is as: First, a "one-time" task to clear the screen is carried out. This is accomplieshed by writing "000" to all 512 x 384 video memory locations. The actions to 
-- clear the entire screen may be described with a high-level pseudo-code as follows:
--   
--    For (y = 0 to 384)
--       For(x = 0 to 512)
--          VRAM(y*256+x) = "000";
--
-- This two-layer loop is implemented in four states : "clean0" , "clean1", "clean2" and "clean3". The Video RAM address buss "mem_addr" has been hard-wired to "X" and "Y" in 
-- the form of "Y & X" mimicking the arrangement in the VGA interface design. To write to the Video RAM, the FSM loads "X" and "Y" with the desired screen coordinate, set up 
-- the input data bus "mem_in", and force "mem_wr" = '1'. The FSM will then wait one clock cycle (state) and turn off "mem_wr" at the second state that follows. In this case, 
-- "mem_wr" = '1' at state "clean0", stays at '1' at the next state "clean1", and finally is turned off, "mem_wr" = '0', at state "clean2".
--
-- The detection of the rising edge of the "move_clock" is accomplished in two states: "sync1" and "sync2" , as in previous examples. The current screen position of the "ball"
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
ENTITY XGA_test IS
   GENERIC(
     EXT_CLK_FREQ : natural := 50_000_000;
     EXT_CLK_PERIOD : time := 20.0000 ns;
     XGA_WIDTH  : natural := 1024;
     XGA_HEIGHT : natural := 768
   );
   PORT(
     CLOCK_50M : IN STD_LOGIC;
     KEY       : IN STD_LOGIC_VECTOR(3 downto 0);
     SW        : IN STD_LOGIC_VECTOR(9 downto 0);
     XGA_R, XGA_G, XGA_B : OUT STD_LOGIC_VECTOR(7 downto 0) ;
     XGA_PCLK : BUFFER STD_LOGIC;
     XGA_BLANK : OUT STD_LOGIC;
     XGA_HS : OUT STD_LOGIC;
     XGA_VS : OUT STD_LOGIC
   );
END ENTITY;

ARCHITECTURE XGA_test_rtl OF XGA_test IS
  -- Components declaration:
  COMPONENT XGA_mem
    PORT(
       RESET : IN STD_LOGIC;
       CLOCK : IN STD_LOGIC;
       XGA_PCLK : BUFFER STD_LOGIC;
       XGA_VS  : OUT STD_LOGIC;
       XGA_HS  : OUT STD_LOGIC;
       XGA_BLANK : OUT STD_LOGIC;
	   XGA_R     : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	   XGA_G     : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	   XGA_B     : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	   MEM_ADDR  : IN STD_LOGIC_VECTOR(18 DOWNTO 0); -- 19 bit address bus
	   MEM_IN    : IN STD_LOGIC_VECTOR(2 DOWNTO 0);  --  3 bit data input bus
	   MEM_WR    : IN STD_LOGIC;                     --  1 bit control Read/Write signal
	   MEM_OUT   : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)  --  3 bit data output bus
    );
  END COMPONENT XGA_mem;
  -- Alias declaration:
  ALIAS CLOCK   : STD_LOGIC IS CLOCK_50M;
  ALIAS RESET_N : STD_LOGIC IS KEY(0);
  -- Constants declaration:
  -- ...
  -- Signal declaration:
  SIGNAL mclock   : STD_LOGIC ;  -- move clock that will be utilized for moving the pixel
  SIGNAL mem_in, mem_out: STD_LOGIC_VECTOR(2 downto 0);
  SIGNAL mem_addr : STD_LOGIC_VECTOR(18 downto 0);
  SIGNAL mem_wr   : STD_LOGIC;
  SIGNAL x, BALLx : UNSIGNED(9 DOWNTO 0); -- 10-bit wide 'X' (horizontal) coordinate. Current screeen position of the "ball" is kept at "BALLx" ...
  SIGNAL y, BALLy : UNSIGNED(8 DOWNTO 0); -- 9-bit wide 'X' (horizontal) coordinate. ...  and "BALLy". 
  
  TYPE state IS (clean0, clean1, clean2, clean3 , -- first, clear the whole screen.
                 sync1,  sync2,  --  detection of the rising edge of the "move_clock" is accomplished here
                 erase1, erase2, 
                 update1, update2, 
                 draw1, draw2);

   SIGNAL SV : state;				  
   
   TYPE direction is (ul, ur, dr, dl);
   SIGNAL dir : direction; 
  
BEGIN
   -- Instantiate and wire the "XGA_mem.vhd" component
   XGA_Interface : XGA_mem
    -- generic map(
    --   CLOCK_FREQ => EXT_CLK_FREQ,
    --   CLOCK_PERIOD => EXT_CLK_PERIOD
    -- )
   PORT MAP(
      RESET     => not RESET_N,
	  CLOCK     => CLOCK,
	  XGA_PCLK  => XGA_PCLK,
	  XGA_VS    => XGA_VS,
	  XGA_HS    => XGA_HS,
	  XGA_BLANK => XGA_BLANK,
	  XGA_R     => XGA_R,
	  XGA_G     => XGA_B,
	  XGA_B     => XGA_G,
	  MEM_ADDR  => mem_addr,
	  MEM_IN    => mem_in,
	  MEM_WR    => mem_wr,
	  MEM_OUT   => mem_out  
   );
   -- Hardwire the "Y" & "X" concatenaded vector to the MEM_ADDR bus
   mem_addr <= STD_LOGIC_VECTOR(y) & STD_LOGIC_VECTOR(x);

   -- This process creates a slower clock, for moving the object.
   move_clock : PROCESS(CLOCK, RESET_N) IS
      variable loopcount : natural range 0 to 200_000;
	  variable switchcount : natural range 0 to 15;
   BEGIN
     IF(RESET_N = '0') THEN
        loopcount := 0;
        mclock <= '0';
		switchcount := 0;
     ELSIF(RISING_EDGE(CLOCK)) THEN
        IF(loopcount < 200_000) THEN
          loopcount := loopcount +1;
        ELSE
          loopcount := 0;
		  IF(switchcount < UNSIGNED(SW(3 downto 0))) THEN 
		     switchcount := switchcount + 1;
	      ELSE 
		     switchcount := 0;
			 mclock <= not mclock;
		  END IF;
        END IF;
     END IF;
   END PROCESS;
 
  -- This process that moves the ball and bounces it off from the limits of the screen diagonally.
  FSM_BALL_BOUNCE : PROCESS(CLOCK, RESET_N) IS
     variable ball_clr : natural range 0 to 7; -- a 3-bit value , represing each bit representint RGB 1-bit color
  BEGIN
    IF(RESET_N = '0') THEN            
      mem_wr <= '0';
	  x <= to_unsigned(0, x'LENGTH); -- initialization of Video RAM
      y <= to_unsigned(0, y'LENGTH); -- address: x = 0 and y = 0
	  dir <= dr; -- initial direction of movement - down right                     
	  BALLx <= "1111111111"; -- put ball's position , where it will start, 
	  BALLy <=  "111111111"; -- at {-1, -1}
	  ball_clr := 0; -- initially, make the ball RED only
	  SV <= clean0;
    ELSIF(RISING_EDGE(CLOCK)) THEN
      CASE SV IS 
	     WHEN clean0 => -- start-up to "clear"-ing process of the screen.
	        mem_wr <= '1'; -- write to VRAM
	        mem_in <= "000";
			SV <= clean1; 
	     WHEN clean1 => -- wait for one clock cycle to write to memory (stay at mem_wr = '1'), 
		    x <= x + 1; -- prepare the next address in the meantime
		    SV <= clean2;
		 WHEN clean2 => -- turn off 'mem_wr' on the next clock cycle
		    mem_wr <= '0';
		    if(x < (XGA_WIDTH/2-1)) then 
			   SV <= clean0; 
			else 
			   x <= "0000000000";
			   y <= y + 1;
			   SV <= clean3;
			end if;
		 WHEN clean3 =>
		    if(y < (XGA_HEIGHT/2-1)) then 
		       SV <= clean0;
			else 
			   SV <= sync1;
	        end if;
		 WHEN sync1 =>   -- Detect rising edge of 'mclock' ('move_clock' process)
		    mem_wr <= '0';
			if(mclock = '0') then 
			   SV <= sync2;
		    end if;
		 WHEN sync2 =>
		    if(mclock = '1') then 
			   SV <= erase1;
		    end if;
		 WHEN erase1 => -- Erase the "BALL"'s current positition by writing "000" to the current "BALL" location
		    x <= BALLx;
			y <= BALLy;
			mem_in <= "000";
			mem_wr <= '1'; -- write to VRAM
			SV <= erase2;
		 WHEN erase2 => -- (hold the write state for one clock)
		    SV <= update1;
		 WHEN update1 => -- Calculate the new coordinate or memory address of the new location on screen
		    mem_wr <= '0'; -- stop writing to VRAM
		    Case dir is -- if the ball is moving in some the directions, its next position will be...
			   When ul => -- up-left
			     BALLy <= BALLy - 1;
				 BALLx <= BALLx - 1;
			   When ur => -- up-right 
			     BALLy <= BALLy - 1;
				 BALLx <= BALLx + 1;
			   When dl => -- down-left
			     BALLy <= BALLy + 1;
				 BALLx <= BALLx - 1;
			   When dr => -- up-right 
			     BALLy <= BALLy + 1;
				 BALLx <= BALLx + 1;
			End Case;
			SV <= update2; 
		 WHEN update2 => -- Check, if in the new 'BALL' position is at the edges of the screen - boundary condition. In case, we need to change the moving 'dir':
		    Case dir Is -- so, depending on the moving direction ...
			   When ul => -- while moving upwards and left ...
			     If(BALLx = 0 and BALLy = 0) Then dir <= dr; ball_clr := ball_clr + 1; -- if we hit the upper left corner
                 Elsif(BALLx = 0)            Then dir <= ur; ball_clr := ball_clr + 1; -- if we hit the left (vertical) border/limit of the screen
				 Elsif(BALLy = 0)            Then dir <= dl; ball_clr := ball_clr + 1; -- if we hit the top (horizontal) border/limit of the screen
			     End If;
			   When ur => -- while moving upwards and right ...
			     If(BALLx = (XGA_WIDTH/2-1) and BALLy = 0) Then dir <= dl; ball_clr := ball_clr + 1; -- if we hit the upper right corner 
			     Elsif(BALLx = (XGA_WIDTH/2-1))            Then dir <= ul; ball_clr := ball_clr + 1; -- if we hit the right (vertical) border/limit of the screen
				 Elsif(BALLy = 0)                          Then dir <= dr; ball_clr := ball_clr + 1; -- if we hit the top (horizontal) border/limit of the screen
				 End If;
			   When dl => -- while moving downwards and left ...
			     If(BALLx = 0 and BALLy = (XGA_HEIGHT/2-1)) Then dir <= ur; ball_clr := ball_clr + 1; -- if we hit the lower left corner 
			     Elsif(BALLx = 0)                           Then dir <= dr; ball_clr := ball_clr + 1; -- if we hit the left (vertical) border/limit of the screen
				 Elsif(BALLy = (XGA_HEIGHT/2-1))            Then dir <= ul; ball_clr := ball_clr + 1; -- if we hit the bottom (horizontal) border/limit of the screen
				 End If;
			   When dr => -- while moving downwards and right ...
			     If(BALLx = (XGA_WIDTH/2-1) and BALLy = (XGA_HEIGHT/2-1)) Then dir <= ul; ball_clr := ball_clr + 1; -- if we hit the lower right corner 
				 Elsif(BALLx = (XGA_WIDTH/2-1) )                          Then dir <= dl; ball_clr := ball_clr + 1; -- if we hit the right (vertical) border/limit of the screen
				 Elsif(BALLy = (XGA_HEIGHT/2-1))                          Then dir <= ur; ball_clr := ball_clr + 1; -- if we hit the bottom (horizontal) border/limit of the screen
				 End If;
			   End Case;
			   SV <= draw1;
		 WHEN draw1 =>  -- update/draw the BALL at the new position
		    x <= BALLx;
			y <= BALLy;
			--mem_in <= '1' & SW(8 downto 7);
			mem_in <= std_logic_vector(to_unsigned(ball_clr, mem_in'LENGTH));
			mem_wr <= '1';
		    SV <= draw2;
		 WHEN draw2 => -- (hold the write state for one clock)
		    SV <= sync1;
		 WHEN OTHERS =>
		    SV <= clean0;
	  END CASE;
    END IF;
  END PROCESS;

  
END ARCHITECTURE;
