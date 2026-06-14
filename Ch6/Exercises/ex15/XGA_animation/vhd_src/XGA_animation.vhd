-- BASIC XGA TEST
LIBRARY IEEE;
 USE IEEE.STD_LOGIC_1164.ALL;
 USE IEEE.NUMERIC_STD.ALL;

 LIBRARY WORK; -- Use any libraries under "work" directory - the folder in which the current project resides.
   USE WORK.ALL;            -- (If any are available/found at all!)

--  6.3 Animation with Keyboard Controls 
--  
--  This section will introduce an even more complex design where two objects are animated on screen. One of the objects will be controlled by the user via the PS/2 keyboard.
--  In addition, we will introduce the procedure to read from the Video RAM in the form of collision detection of the two objects. The Video RAM was created to have two 
--  independent read/write ports. The RAM port connected to the timing circuit is actually read-only. In previous example, the FSM "main" only writes to Video RAM and never 
--  read from the Video RAM. The content of the Video RAM has been mapped onto the screen, and thus, reading from the Video RAM will allow the circuit to "see" what is on the 
--  video screen. 
--  
--  6.3.1 Design Overview
--  
--  The second object to be added on screen is "paddle". Natuarally, when the "ball" hits the "paddle" it should bounce off and take a different direction for the subsequence 
--  movements. We will add the PS/2 keyboard to the design to control the paddle movement. The figure below shows the functional block diagram of the new design. The keyboard 
--  interface circuit from previous chapter is used here. When adding a new circuit to the design, it is a good practice to redraw the overall functional block diagram. This 
--  will allow to visualize (1) the interconnections and relations between major components; and (2) the input and output ports of the new design. A new FSM: "keyboard_handler"
--  will also be added to perform the handshaking with the keyboard interface and examine the input "scan_code" for the user's paddle control commands. This second FSM is 
--  necessary since FSM "main" is running a real-time task such that it cannot miss any rising edge of the "mclock" while waiting for keyboard "ready" to go high. On the 
--  other hand, "keyboard_handler" FSM can devote its whole attention and check the signal "ready" every clock cycle. We also add the 7-segment displays to the design. The block 
--  "OP" is actually a two-dimensional array of constants storing three pre-defined phrases. The "sevenseg" have been modified to display characters other than just hexadecimal 
--  digits.
--  
--  
--                                                                                                                              +---------------------+
--                                                                                                                              |                     |
--   Key(0) ------------*------------------------------------------------------------------------------------------------------>|   XGA Interface     |-------------------------------> XGA_HS
--                      |                                                                                                       |   with Video RAM    |-------------------------------> XGA_VS
--   CLOCK_50M ----*----+------------------------------------------------------------------------------------------------------>|                     |-------------------------------> XGA_CLK
--                 |    |                                                                                                       |                     |-------------------------------> XGA_BLANK
--                 |    |    +------------------------------------------+   9                                                   |                     |
--                 |    |    |                                        Y |---/---->|                          mem_adr            |                     |-----------------/-------------> XGA_R
--                 |    *--->|                                          |         |-----------------------------/-------------->|    (XGA_mem.vhd)    |                 8
--                 |    |    |                                        X |---/---->|                            19               |                     |-----------------/-------------> XGA_G
--                 *----+--->|      FSM main                            |   10                                                  |                     |                 8
--                 |    |    |                                          |                                                mem_in |                     |-----------------/-------------> XGA_B
--    SW(8:7) -----+----+--->|                                   mem_in |---/-------------------------------------------------->|                     |                 8
--                 |    |    |                                          |   3                                            mem_wr |                     |
--                 |    |    |                                   mem_wr |------------------------------------------------------>|                     |------+
--                 |    |    +------------------------------------------+                                                       |                     |      |
--                 |    |                ^             ^       ^     ^                                                          +---------------------+      |
--                 |    |                | mclock      | pdir  | go  | mem_out                                                                               |
--                 |    |                |             |       |     +---------------------------------------------------------------------------------------+
--                 |    |    +----------------+        |       |                                        
--                 |    *--->|                |        |       |                                                    +--------------+                    
--                 |    |    |                |        |       |                      +----+               +------->| sevenseg_mod |----> HEX0                    
--                 *----+--->| move_clock     |        |       |                      |    |               |        +--------------+                      
--                 |    |    |                |        |       |                      |    |               |        +--------------+                      
--    SW(3:0) -----+----+--->|                |        |       +-----+                | OP |        16     +------->| sevenseg_mod |----> HEX1                      
--                 |    |    +----------------+        |             |                |    |---------/---->|        +--------------+                       
-- 			       |    |                              +---------+   |                |    |               |        +--------------+                      
-- 			       |    |                                        |   |                |    |               +------->| sevenseg_mod |----> HEX2                      
-- 			       |    |    +----------------+     ready     +----------------+      +----+               |        +--------------+                       
--                 |    +--->|                |-------------->|                |        ^                  |        +--------------+                      
-- 				   |         |                | 	  ack     |      FSM       |        |                  +------->| sevenseg_mod |----> HEX3                      
-- 				   +-------->|    Keyboard    |<--------------|    Keyboard    |--------+                           +--------------+                       
--                           |	  Interface   |   scan_code   |     handler    |  OP_num                            
-- 				             |                |-------/------>|                |                                     
--    PS2_CLK -------------->|                |	      8       +----------------+		 
-- 				             |                |
--    PS2_DAT -------------->|  keyboard.vhd  |
--   					     +----------------+				 
-- 								 
-- 								              Functional block diagram of the Animation Demo with Video RAM and keyboard.
-- 								 
-- 								 
-- 6.3.2 Keyboard Handler
--
-- In this example, we use the four arrow keys as the controls for the paddle movement. Since the paddle will move horizontally, we use the left and the right arrow keys to control the 
-- direction, the down arrow key to pause and the up arrow key to resume the movement. The keyboard interface and shaking procedure is as presented in previous chapters.
--
--keyboard_handler : PROCESS(CLOCK_50M, RESET) IS 
--   variable break : Boolean;
--BEGIN
--   IF(RESET = '0') THEN 
--      KSV <= rdy1; break := false;
--	  go <= false; -- paddle not moving
--      dir <= pleft; -- padde direction = left
--	  OP_num <= 0; ack <= '0';
--   ELSIF(RISING_EDGE(CLOCK_50M)) THEN 
--      CASE KSV IS 
--	     WHEN rdy1 =>
--	        If(ready = '1') Then KSV <= chk1;
--		                    Else ack <= '0';
--		    End If;
--		 WHEN chk1 =>
--		    If(break) Then KSV <= ack1; break := false;
--			          Else KSV <= chk2;
--			End If;
--	     WHEN chk2 => 
--		    If(scan_code = x"F0") Then -- break code detected
--			   break := true; 
--			Elsif(scan_code = x"75") Then -- up arrow key 
--			   go <= true;
--		       if(pdir = pleft) then OP_num <= 1; 
--			                    else OP_num <= 2;
--			Elsif(scan_code = x"72") Then -- down arrow key
--			   go <= false; 
--			   OP_num <= 0;
--			Elsif(scan_code = x"6B") Then -- left arrow key 
--			   go <= true; 
--			   pdir <= pleft; 
--			   OP_num <= 1;
--			Elsif(scan_code = x"74") Then -- right arrow key 
--			   go <= true;
--			   pdir <= pright;
--			   OP_num <= 2;
--			End If;
--			KSV <= ack1;
--		 WHEN ack1 =>
--		    ack <= '1'; KSV <= rdy1;
--	     WHEN OTHERS =>
--		    KSV <= rdy1;
--	  END CASE;
--   END IF;
--END PROCESS;
--
-- 6.3.3 Drawing Borders and Initial Paddle
--
-- In VHDL, we may use "alias" to rename signals. We may also use "constant" to define some design parameters. In the previous examples, we used "CLOCK_50M" as the name of
-- the master clock since it is the name used on the DE boards. However, we often refer to the master clock simply as "clock" when we are not concern about the realization 
-- on the DE board. We may use alias on "CLOCK_50M" as well as "KEY(0)":
--
-- alias clock : std_logic is CLOCK_50M;
-- alias reset : std_logic is KEY(0);
-- 
-- We will use "constant" to declare the color for "background", border (bcolor) and paddle (pcolor). The screen width and screen height can also be defined this way.
-- The screen width and screen height can also be defined this way. The advantage is that we may change the constant value in this one place without searching and modifying 
-- the entire VHDL codes for all the related entries.
--
--   constant background : std_logic_vector(2 downto 0) := "000";
--   constant bcolor     : std_logic_vector(2 downto 0) := "010";
--   constant pcolor     : std_logic_vector(2 downto 0) := "011";
--   constant screen_width  : integer := XGA_WIDTH/2; -- 1024 / 2 = 512  (we will use a 10bit value to hold this)
--   constant screen_height : integer := XGA_HEIGHT/2; -- 768 / 2 = 384  (we will use a 9bit value to hold this)
--   
-- Using the same structure of the high-level pseudo-codes for clearing the screen, we may add the conditions to draw the borders and a paddle as follows:
--
--   For(y = 0 to Screen_height - 1) 
--     For(x = 0 to Screen_width -1) 
--	   If(y = PY and (x >= PX and x <= PX + 9)) then 
--	     VRAM(y*1024 + x) = pcolor;
--	   If(x < 1 or x > screen_width - 2 or y < 1 or y > screen_height - 2) Then 
--	     VRAM(y*1024 + x) = bcolor;
--	   Else 
--	     VRAM(y*1024 + x) = background;
--
-- The idea here is to draw the paddle during initialization. To animate the paddle, we only need to erase one oposite pixel and draw one pixel in the new direction. Note that 
-- the paddle is 10 pixels wide in this design. Translating this to the VHDL, we need only to modify state "clean0":
--
--   WHEN clean0 =>
--      mem_wr <= '1';
--      if(y = PY and (x >= PX and x <= PX + 9)) then 
--         mem_in <= pcolor; -- paddle color 
--      elsif(x < 1 or x > screen_width-2 or y < 1 or  y > screen_height-2) then 
--         mem_in <= bcolor;      -- border color
--      else 
--         mem_in <= background;  -- background color	  
--	  end if;
--	  SV <= clean1;
--
-- 6.3.4 Collision Detections
--
-- The above version of the state "clean0" will draw borders on four sides of the screen as well as an initial paddle in the middle of the screen. In previous example, the screen 
-- is empty except for the animated ball. Thus the "collision detection" is actually carried out by checking the boundary condition. Once we have the borders and the paddle drawn, 
-- the "collision detection" is by checking whether the ball is going to move into a "pixel" that has been occupied. This will be accomplished by reading the video RAM content of 
-- the next ball position. If the video RAM content of that position is not "background" then the "ball" is hitting either the paddle or the border. In this example, the "ball" 
-- bounces off the borders or the paddle exactly the same way and thus no need to make distinction between them.
--
-- The memory read operation requires the disabling of write enable signal; and the data will be available on "mem_out" two cycles after the insertion of "mem_adr". The "ball" moves 
-- in only one of the four possible directions. As show in figure below, we only need to read four Video RAM locations, as related to the current position: (BALLx, BALLy) for 
-- collision detection. We will call these values: up_left (ulv), up_right (urv), down_left (dlv) and down_right (drv). We use three states  to read one data item from the Video RAM:
-- at the first state, set up "x" and "y" that form the memory address, "mem_addr", to the Video RAM, the second state is idle, and the memory data is available on "mem_out" at the 
-- third state. Except for the very first read operation, the subsequent reads overlap their first state with the third state of the previous read operation.
--     
--           +----------------+----------------+----------------+
--           |                |                |                |  
--           |    BALLx-1     |                |    BALLx+1     |  
--           |    BALLy-1     |                |    BALLy-1     |  
--           |                |                |                |  
--           |                |                |                |  
--           |                |                |                |  
--           |                |                |                |  
--           |                |                |                |  
--           |      ulv       |                |      urv       |  
--           |                |                |                |  
--           +----------------+----------------+----------------+
--           |                | (BALLx, BALLy) |                |
--           |                |  ul        ur  |                |
--           |                |    ^      ^    |                |
--           |                |     \    /     |                |
--           |                |      +--+      |                |
--           |                |      |  |      |                |
--           |                |      +--+      |                |
--           |                |     /    \     |                |
--           |                |    v      v    |                |
--           |                |  dl        dr  |                |
--           +----------------+----------------+----------------+
--           |                |                |                | 
--           |    BALLx-1     |                |    BALLx+1     | 
--           |    BALLy+1     |                |    BALLy+1     | 
--           |                |                |                | 
--           |                |                |                | 
--           |                |                |                | 
--           |                |                |                | 
--           |                |                |                | 
--           |      dlv       |                |      drv       | 
--           |                |                |                | 
--           +----------------+----------------+----------------+ 
--  
--   Memory mappings for the collision detection by reading from the Video RAMs
--
--  The figure below illustrates all 16 possible cases for the collision detections, including case 0 where no collision is detected. Of course some cases, are not possible, 
--  or, some elements of these cases are not relevant - such as case 15, are not possible. However, using this visual aid, we may easily determine the new direction when a 
--  collision occurs. For example, if the ball is traveling "ul" or up and left, the relevant cases are: 8 to 15 where "ulv" /= 0. Since the ball is traveling up and left, 
--  the "drv" value may be ignored. If "urv" = 0 bit. If "urv" = 0 but "dlv" /= 0, or case 10, we must be hitting something on the left and the new direction should be "ur".
--  If we return to the case the ball is travelling in "ul" direction, "urv" /= 0 but "dlv" = 0, or case 12, the new direction should be "dl". If either "urv" = 0 and 
--  "dlv" = 0 (case 8), or "urv" /= 0 and "dlv" /= 0 (case 14), the new direction should be "dr".
--
--         .     .     .     .
--         .     .     .     .
--         |     |     |     |      +-------+
--     ...-+-----+-----+-----+-...  |       |
--         | = 0 |     | = 0 |      |  (0)  |
--         |     |     |     |      |       |
--     ...-+-----+-----+-----+-...  | ulv=0 |          ........
--         |     | /=0 |     |      | urv=0 |
--         |     |  o  |     |      | dlv=0 |
--     ...-+-----+-----+-----+-...  | drv=0 |
--         | = 0 |     | = 0 |      |       |
--         |     |     |     |      +-------+
--     ...-+-----+-----+-----+-...  
--         |     |     |     |      
--         .     .     .     .
--         .     .     .     .
--                  .                  . 
--                  .                    . 
--                  .                      .
--                  .                        .
--                  .                          .
--                                            
--
--
--
--  In VHDL, these decitions cane be described using a combination of "CASE-WHEN" and "IF_ELSIF" statements:
--
--  CASE dir IS  -- direction of the "ball" traveling is ...
--     WHEN ul => -- up-left
--	    if(ulv /= 0 and urv = 0 and dlv /= 0) then dir <= ur;
--	    elsif(ulv /=0 and urv /= 0 and dlv = 0) then dir <= dl;
--	    elsif(ulv /= 0) then dir <= dr;
--		else dir <= ul;
--	  WHEN ur => -- up-right
--	    if(urv /= 0 and ulv = 0 an) then dir <= ul;
--	    elsif(urv /= 0 and ulv /= 0 and drv = 0) then dir <= dr;
--	    elsif(urv /= 0) then dir <= dr;
--		else dir <= ur;
--	  WHEN dl => -- down-left
--	    if(dlv /= 0 and drv = 0 and ulv /= 0) then dir <= dr;
--		elsif(dlv /= 0 and drv /= 0 and ulv =0) then dir <= ul;
--	    elsif(dlv /= 0) then dir <= ur;
--	    else dir <= dl;
--	  WHEN dr => -- up-right
--	    if(drv /= 0 and dlv = 0 and urv /= 0) then dir <= dl;
--	    elsif(drv /= 0 and dlv /= 0 and urv = 0) then dir <= ur;
--	    elsif(drv /= 0) then dir <= ul;
--		else dir <= dr;
--  END CASE;
--  
--  6.3.5 Main FSM Design
--
-- Because we are animating two objects on screen, we will have to move them in sequence. We shall move the paddle first and then the ball; giving the padddle the priority 
-- in occupying a "pixel". The paddle movement is similar to that shown earlier: erase, update and then draw. The update part will depend on the signal "go" and "pdir" from 
-- from the keyboard as well as the boundary condition. Since we now have borders, the boundary conditions are adjusted accordingly. The paddle is 10 pixels wide with a 
-- constant "PY". "PX" is the positon of the leftmost pixel. Therefore, when moving right, we erase the pixel at (PX, PY) and update PX to PX + 1 (if PX < screenwidth - 11) 
-- and then drwaw the pixel at (PX + 9, PY).
--
-- The animation of the "ball" has to be changed since we are not using the boundary conditions for collision detections. The sequence of events is: read the memory content 
-- from four corners, check if the direction needs to be changed, then erase, update and draw. The flowchart for the FSM "main" in this design is shown below.
--
--
--                                   . . .
--                                 .       .
--                                .   rst   .
--                                 .       .
--                                   . . .
--                                     |
--                                     |
--                                     |
--                                     v
--                     +---------------------------------+
--                     |    Draw bordders and initial    |  States: clean0, clean1, clean2 and clean3
--                     |  paddle while clear the screen  |
--                     +---------------------------------+
--                                     |
--         +-------------------------->|
--         |                           |
--         |                           v
--         |   no              -------------------
--         +------------------/  rising edge of   \     States: Sync1 and Sync2
--         |                  \  "mclock" ?   / 
--         |                   -------------------
--         |                           |
--         |                           | yes
--         |                           |
--         |                           v
--         |             +---------------------------+
--         |             |  Animate paddle according |  States: Perase1, Perase2, Pupdate, Pdrwa1
--         |             |  to "go" and "pdir":      |  and Pdraw2
--         |             |  erase, update and draw   |
--         |             +---------------------------+
--         |                           |
--         |                           |
--         |                           v
--         |              +------------------------+
--         |              |   Read from Video RAM: |     States: update1, update2, update3, update4, 
--         |              | ulv, urv, dlv, and drv |     update5, update6, update7, update8 and update9
--         |              +------------------------+
--         |                           |
--         |                           |
--         |                           v
--         |            +---------------------------+
--         |            |    Collision detection    |     States: update10
--         |            | change "dir" if necessary |     
--         |            +---------------------------+
--         |                          |
--         |                          |
--         |                          v
--         |            +---------------------------+
--         |            | Animate ball according to |     States: erase1, erase2, Bupdate, draw1 and draw2 
--         |            |           "dir":          |
--         |            | erase, update and draw    |
--         |            +---------------------------+ 
--         |                          |
--         |                          |
--         +--------------------------v
--
--               Flowchart of the FSM "main" for video animation demo with two on-screen objects and keybooard controls.
--
ENTITY XGA_animation IS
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
     XGA_VS : OUT STD_LOGIC;
	 HEX0, HEX1, HEX2, HEX3 : OUT std_logic_vector(6 DOWNTO 0); 
     PS2_CLK   : IN STD_LOGIC;
     PS2_DAT   : IN STD_LOGIC	
   );
END ENTITY;

ARCHITECTURE XGA_animation_rtl OF XGA_animation IS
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
  -- Types declarations : 
  TYPE display IS ARRAY (0 to 2) of STD_LOGIC_VECTOR(15 downto 0);
  TYPE state IS (clean0, clean1, clean2, clean3 , -- first, clear the whole screen.
                 sync1,  sync2,  --  detection of the rising edge of the "move_clock" is accomplished here
 	             perase1, perase2, pupdate, pdraw1, pdraw2,
	             update1, update2, update3, update4, update5, update6, update7, update8, update9, update10, update11, 
                 erase1, erase2, bupdate, draw1, draw2);
  TYPE bdirection is (ul, ur, dr, dl);
  TYPE pdirection is (pleft, pright);
  TYPE kstate is (rdy1, chk1, chk2, ack1);
  -- Constants declaration:
  CONSTANT BACKGROUND : STD_LOGIC_VECTOR(2 DOWNTO 0) := "000"; -- Background's color  (black)
  CONSTANT BCOLOR     : STD_LOGIC_VECTOR(2 DOWNTO 0) := "010"; -- Border's color (green)
  CONSTANT PCOLOR     : STD_LOGIC_VECTOR(2 DOWNTO 0) := "011"; -- Paddle's color (light blue)
  CONSTANT SCREEN_WIDTH : NATURAL := XGA_WIDTH/2;
  CONSTANT SCREEN_HEIGHT: NATURAL := XGA_HEIGHT/2;
  CONSTANT OP : display := 
   (x"5102" , -- "StOP"
    x"304C",  -- "gO=L"
    x"3046"   -- "gO=r"
   );
  -- Signal declaration:
  SIGNAL mclock   : STD_LOGIC ;  -- move clock that will be utilized for moving the pixel
  SIGNAL mem_in, mem_out: STD_LOGIC_VECTOR(2 downto 0);
  SIGNAL mem_addr : STD_LOGIC_VECTOR(18 downto 0);
  SIGNAL mem_wr   : STD_LOGIC;
  SIGNAL x, BALLx, PADDLx : UNSIGNED(9 DOWNTO 0); -- 10-bit wide 'X' (horizontal) coordinate. Current screeen position of the "ball" is kept at "BALLx" ... . The current position of the "paddle" is kept at "PADDLx"
  SIGNAL y, BALLy, PADDLy : UNSIGNED(8 DOWNTO 0); -- 9-bit wide 'X' (horizontal) coordinate. ...  and "BALLy".                                               ... and "PADDLy"
  
  SIGNAL scan_code : STD_LOGIC_VECTOR(7 DOWNTO 0);
  SIGNAL ready, ack : STD_LOGIC; 
  SIGNAL go : BOOLEAN;      
  SIGNAL ulv, urv, dlv, drv : UNSIGNED(2 downto 0);
  
  SIGNAL OP_num : INTEGER range 0 to 2;
  SIGNAL SV : state;		-- FSM main states		  
  SIGNAL bdir : bdirection; -- Ball's movement direction
  SIGNAL pdir : pdirection; -- Paddle's movement direction
  SIGNAL KSV : kstate; -- Keyboards handler fsm
  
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
	  XGA_G     => XGA_G,
	  XGA_B     => XGA_B,
	  MEM_ADDR  => mem_addr,
	  MEM_IN    => mem_in,
	  MEM_WR    => mem_wr,
	  MEM_OUT   => mem_out  
   );
   -- Hardwire the "Y" & "X" concatenaded vector to the MEM_ADDR bus
   mem_addr <= STD_LOGIC_VECTOR(y) & STD_LOGIC_VECTOR(x);

   ps2keyboard_interface : entity work.keyboard port map(
     clock     => CLOCK,
     reset     => not RESET_N,
     scan_code => scan_code,
     ready     => ready,
     ack       => ack,
     ps2clk    => PS2_CLK,
     ps2data   => PS2_DAT
   );
   
  dsp0: entity work.sevenseg_mod port map(OP(OP_num)( 3 downto  0), HEX0);
  dsp1: entity work.sevenseg_mod port map(OP(OP_num)( 7 downto  4), HEX1);
  dsp2: entity work.sevenseg_mod port map(OP(OP_num)(11 downto  8), HEX2);
  dsp3: entity work.sevenseg_mod port map(OP(OP_num)(15 downto 12), HEX3);
  ----------------------------------------------------------------------------
  keyboard_handler : PROCESS(CLOCK, RESET_N) IS 
    variable break : Boolean;
  BEGIN
     IF(RESET_N = '0') THEN 
        KSV <= rdy1; 
		break := false;
  	    go <= false;   -- paddle not moving
        pdir <= pleft; -- padde direction = left
  	    OP_num <= 0; 
		ack <= '0';
     ELSIF(CLOCK'event and CLOCK = '1') THEN 
        CASE KSV IS 
  	       WHEN rdy1 =>
  	          If(ready = '1') Then 
			     KSV <= chk1;
  		      Else 
			     ack <= '0';
  		      End If;
  		   WHEN chk1 =>
  		      If(break) Then 
			     KSV <= ack1; 
				 break := false;
  		  	  Else 
			     KSV <= chk2;
  		  	  End If;
  	       WHEN chk2 => 
  		      If(scan_code = x"F0") Then -- break code detected
  		  	     break := true; 
  		  	  Elsif(scan_code = x"75") Then -- up arrow key 
  		  	     go <= true;
  		         if(pdir = pleft) then 
				    OP_num <= 1; 
  		  	     else 
				    OP_num <= 2;
			     end if;
  		  	  Elsif(scan_code = x"72") Then -- down arrow key
  		  	     go <= false; 
  		  	     OP_num <= 0;
  		  	  Elsif(scan_code = x"6B") Then -- left arrow key 
  		  	     go <= true; 
  		  	     pdir <= pleft; 
  		  	     OP_num <= 1;
  		  	  Elsif(scan_code = x"74") Then -- right arrow key 
  		  	     go <= true;
  		  	     pdir <= pright;
  		  	     OP_num <= 2;
  		  	  End If;
  		  	  KSV <= ack1;
  		   WHEN ack1 =>
  		      ack <= '1'; 
			  KSV <= rdy1;
  	       WHEN OTHERS =>
  		      KSV <= rdy1;
  	    END CASE;
     END IF;
  END PROCESS;
  --------------------------------------------------------------------------------------
  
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
  MAIN_FSM : PROCESS(CLOCK, RESET_N) IS
  -- ...
  BEGIN
    IF(RESET_N = '0') THEN            
      mem_wr <= '0';
	  mem_in <= "000";
	  x <= to_unsigned(0, x'LENGTH); -- initialization of Video RAM
      y <= to_unsigned(0, y'LENGTH); -- address: x = 0 and y = 0
	  bdir <= dr; -- ball's initial direction of movement - down right                     
	  BALLx <= "0000000001"; -- put ball's position , where it will start, 
	  BALLy <=  "000000001"; -- at {1, 1}
	  PADDLx <= to_unsigned((screen_width/2)-10, PADDLx'LENGTH); -- Paddle's initial position is in the middle of screen width and ...
	  PADDLy <= to_unsigned(screen_height/2 , PADDLy'LENGTH); -- ... in the  middle of the screen height
	  SV <= clean0;
    ELSIF(RISING_EDGE(CLOCK)) THEN
      CASE SV IS 
	     WHEN clean0 => -- start-up to "clear"-ing process of the screen, but also in that process paint the screen border and the paddle.
	        mem_wr <= '1'; -- write to VRAM
	        If(y = PADDLy and (x >= PADDLx and x <= PADDLx+19)) Then -- If we are in the coordinates occupied by the "Paddle" ...
			   mem_in <= pcolor; -- ... fill in the space with color of the paddle
            ElsIf(x < 1 or x > screen_width-2 or y < 1 or y > screen_height-2) Then -- If we are in the coordinates occupied by screen border	
               mem_in <= bcolor;-- fill in the space with color of the border
			Else 
               mem_in <= background; -- fill in the background
            End If;			  
			SV <= clean1; 
	     WHEN clean1 => -- wait for one clock cycle to write to memory (stay at mem_wr = '1'), 
		    x <= x + 1; -- prepare the next address in the meantime
		    SV <= clean2;
		 WHEN clean2 => -- turn off 'mem_wr' on the next clock cycle
		    mem_wr <= '0'; -- disable the write enable
		    if(x <= (screen_width-1)) then 
			   SV <= clean0; 
			else 
			   x <= "0000000000";
			   y <= y + 1;
			   SV <= clean3;
			end if;
		 WHEN clean3 =>
		    if(y <= (screen_height-1)) then 
		       SV <= clean0;
			else 
			   SV <= sync1;
	        end if;
		 ---------------------------------------------------------------------------------
		 WHEN sync1 =>   -- Detect rising edge of 'mclock' ('move_clock' process)
		    mem_wr <= '0';
			if(mclock = '0') then 
			   SV <= sync2;
		    end if;
		 WHEN sync2 =>
		    if(mclock = '1') then 
			   SV <= perase1;
		    end if;
		 ---------------------------------------------------------------------------------
		 WHEN perase1 => -- Erase the "PADDLE's old positition by writing "000" to the current "PADDLE" location
		    If(go and pdir = pleft and PADDLx > 1) Then 
			   x <= PADDLx + 19; -- erase the rightmost pixel of the paddle
			   mem_wr <= '1';
			ElsIf(go and pdir = pright and PADDLx < screen_width-21) Then 
			   x <= PADDLx; -- erase the leftmost pixel of the paddle
			   mem_wr <= '1';
			Else 
			   mem_wr <= '0'; -- do not erase anything, we do not move the "PADDLE" anywhere 
			End If;
			y <= PADDLy;
			mem_in <= "000";
			SV <= perase2;
		 WHEN perase2 => -- (hold the write state for one clock)
		    SV <= pupdate;
		 ----------------------------------------------------------------------------------- Move the PADDLE , first
		 WHEN pupdate => -- Calculate the new coordinate or memory address of the "PADDLE"
            Case pdir Is 
               When pleft => -- if paddle is moving, and the new paddle movement direction is to the left
                  if(go and PADDLx > 1) then 
				     PADDLx <= PADDLx - 1;
				  end if;
               When pright => -- if paddle is moving, and the new paddle movement direction is to the right
			      if(go and PADDLx < screen_width-21) then 
			         PADDLx <= PADDLx + 1;
				  end if;
			End Case;
			SV <= pdraw1; 
	     WHEN pdraw1 => -- Draw the new position of "PADDLE" to the VRAM - one pixel
		    If(go) Then -- if paddle is moving ...
               if(pdir = pleft) then   			
		          x <= PADDLx;
		       else 
			      x <= PADDLx + 19;
			   end if;
			   y <= PADDLy;
			   mem_in <= pcolor; -- paddle color
			   mem_wr <= '1';
		    End If;
			SV <= pdraw2;
	     WHEN pdraw2 => -- (wait for one cycle for writing)
		    SV <= update1;
		 -------------------------------------------------------------------------------------- Check the BALL's (current) position for collisions around it, second
		 WHEN update1 =>  -- Check the Ball for "collision detection", by checking if the ball is moving into a pixel that is not background. We only need to read four Video RAM locations, as related to the current position: (BALLx, BALLy) for  collision detection.
		    x <= BALLx - 1; -- Check the UP_LEFT  (ulv)                
		    y <= BALLy - 1; -- screen VRAM
			mem_wr <= '0';
			SV <= update2;
		 WHEN update2 => -- (idling/waiting for 2 cycles for reading)
		    SV <= update3;
		 WHEN update3 =>	
			ulv <= unsigned(mem_out); 
			y <= y + 2;    -- Check the DOWN_LEFT  (dlv) 
			SV <= update4; -- screen VRAM
		 WHEN update4 => 
		    SV <= update5;
		 WHEN update5 =>
			dlv <= unsigned(mem_out);
			x <= x + 2;     -- Check the DOWN_RIGHT (drv) 
			SV <= update6;  -- screen VRAM
		 WHEN update6 =>
		    SV <= update7;
		 WHEN update7 =>
			drv <= unsigned(mem_out);
			y <= y - 2;     -- Check the UP_RIGHT (urv) 
			SV <= update8;  -- screen VRAM
		 WHEN update8 =>
            SV <= update9;
         WHEN update9 =>
            urv <= unsigned(mem_out);
            SV  <= update10; 
         WHEN update10 => -- Depending on the "BALL"s current movement direction, and, the four immediate adjacent (neighbouring) "BALL"s position for collision detection, decide
       		Case bdir Is -- direction of the "ball"s next traveling direction 
			   When ul => -- ... up-left ...
			      if(ulv /= 0 and urv = 0 and dlv /= 0) then bdir <= ur;
                  elsif(ulv /= 0 and urv /= 0 and dlv = 0) then bdir <= dl;				  
			      elsif(ulv /= 0) then bdir <= dr;
				  else bdir <= ul; -- if no colision, just continue moving in the same direction 
				  end if;
			   When ur => -- ... up-right ... 
			      if(urv /= 0 and ulv = 0 and drv /= 0) then bdir <= ul;
				  elsif(urv /= 0 and ulv /= 0 and drv = 0) then bdir <= dr;
				  elsif(urv /= 0) then bdir <= dl;
				  else bdir <= ur; -- if no colision, just continue moving in the same direction 
				  end if;
			   When dl => -- ... down-left ...
			      if(dlv /= 0 and drv = 0 and ulv /= 0) then bdir <= dr;
                  elsif(dlv /= 0 and drv /= 0 and ulv = 0) then bdir <= ul;
                  elsif(dlv /= 0) then bdir <= ur;
                  else bdir <= dl; -- if no colision, just continue moving in the same direction 
                  end if;
           	   When dr =>
                  if(drv /= 0 and dlv = 0 and urv /= 0) then bdir <= dl; 
                  elsif(drv /= 0 and dlv /= 0 and urv = 0) then bdir <= ur; 
                  elsif(drv /= 0) then bdir <= ul;
                  else bdir <= dr; 
                  end if; -- if no colision, just continue moving in the same direction 				  
			End Case;
			SV <= erase1;
			------------------------------------------------------------------------------------ Erase the BALL at its current position and draw it at the new position, third 
	     WHEN erase1 => 
			x <= BALLx; 
			y <= BALLy;
			mem_in <= background;
			mem_wr <= '1';
			SV <= erase2;
		 WHEN erase2 =>
			SV <= bupdate; -- (wait for 1 cycle for VRAM writing)
		 WHEN bupdate =>
			mem_wr <= '0'; -- (disable writing to VRAM)
			Case bdir Is 
			   When ul => 
			     BALLx <= BALLx-1;
				 BALLy <= BALLy-1;
			  When ur =>
			     BALLx <= BALLx+1;
				 BALLy <= BALLy-1;
			  When dl =>
			     BALLx <= BALLx-1;
				 BALLy <= BALLy+1;
			   When dr =>
			     BALLx <= BALLx+1;
				 BALLy <= BALLy+1;
			End Case;
			SV <= draw1;
		 WHEN draw1 =>
			x <= BALLx;
			y <= BALLy;
			mem_in <= '1' & SW(8 downto 7);
			mem_wr <= '1';
			SV <= draw2;
		 WHEN draw2 => -- (wait/idle for 1 cycle for VRAM writing)
		    SV <= sync1; 	
		 WHEN OTHERS =>
		    SV <= clean0;
	  END CASE;
    END IF;
  END PROCESS;

END ARCHITECTURE;

-- In this anumation demo design example, the behavior of the FSM "main" is fairly complex, i.e. with 27 states. If we express the FSM's behaviour using the traditional state 
-- diagram or flowchart, the complexity is overwhelming. In this chapter, two methods were introduced: (1) using high level pseudo-codes, or (2) using "macro" view flowcharts.
-- At this level, designing a FSM is similar to software programming. The desired behavior is first stated in algorithm then expressed in high-level pseudo-codes or macro 
-- flowchart, and finally implemented with Boolean decisions and digital actions in a state machine. The difference is that a software program runs on an existing machine and 
-- the FSM is to incorporate the behavior into the machine itself. The central processing unit (CPU) of a computer is actually a complex but programmable FSM. The FSMs created 
-- ini this book are all custom made for target applications and are not programmable.