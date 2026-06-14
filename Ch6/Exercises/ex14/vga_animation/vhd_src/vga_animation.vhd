--  Ex.14 
--  When using the keyboard as the game controller, we may ignore the disctions between the make and the break codes. The "keyboard_handler" in the animation demo circuit found 
--  in Figure 6.20 still try to detect break code. Modify this circuit such that x"F0" is ignored and see what impact if any to the to circuit behaviour?
--
--  Answer: On the user side, playing the game - nothing changes behaviourly, nothing new or strange is observed. Everything is/feels the same.
--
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
--  necessary since FSM "main" is running a real-time task such that it cannot miss any rising edge of the "slow_clock" while waiting for keyboard "ready" to go high. On the 
--  other hand, "keyboard_handler" FSM can devote its whole attention and check the signal "ready" every clock cycle. We also add the 7-segment displays to the design. The block 
--  "OP" is actually a two-dimensional array of constants storing three pre-defined phrases. The "sevenseg" have been modified to display characters other than just hexadecimal 
--  digits.
--  
--  
--                                                                                                                              +---------------------+
--                                                                                                                              |                     |
--   Key(0) ------------*------------------------------------------------------------------------------------------------------>|   VGA Interface     |-------------------------------> VGA_HS
--                      |                                                                                                       |   with Video RAM    |-------------------------------> VGA_VS
--   CLOCK_50M ----*----+------------------------------------------------------------------------------------------------------>|                     |-------------------------------> VGA_CLK
--                 |    |                                                                                                       |                     |-------------------------------> VGA_BLANK
--                 |    |    +------------------------------------------+   8                                                   |                     |
--                 |    |    |                                        Y |---/---->|                          mem_adr            |                     |-----------------/-------------> VGA_R
--                 |    *--->|                                          |         |-----------------------------/-------------->|    (VGA_mem.vhd)    |                 8
--                 |    |    |                                        X |---/---->|                             15              |                     |-----------------/-------------> VGA_G
--                 *----+--->|      FSM main                            |   7                                                   |                     |                 8
--                 |    |    |                                          |                                                mem_in |                     |-----------------/-------------> VGA_B
--    SW(8:7) -----+----+--->|                                   mem_in |---/-------------------------------------------------->|                     |                 8
--                 |    |    |                                          |   3                                            mem_wr |                     |
--                 |    |    |                                   mem_wr |------------------------------------------------------>|                     |------+
--                 |    |    +------------------------------------------+                                                       |                     |      |
--                 |    |                ^             ^       ^     ^                                                          +---------------------+      |
--                 |    |                | slow_clock  | pdir  | go  | mem_out                                                                               |
--                 |    |                |             |       |     +---------------------------------------------------------------------------------------+
--                 |    |    +----------------+        |       |                                        
--                 |    *--->|                |        |       |                                                    +--------------+                    
--                 |    |    |                |        |       |                      +----+               +------->| sevenseg_mod |----> HEX0                    
--                 *----+--->| display_clock  |        |       |                      |    |               |        +--------------+                      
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
--   constant screen_width  : integer := 160;
--   constant screen_height : integer := 120;
--   
-- Using the same structure of the high-level pseudo-codes for clearing the screen, we may add the conditions to draw the borders and a paddle as follows:
--
--   For(y = 0 to Screen_height - 1) 
--     For(x = 0 to Screen_width -1) 
--	   If(y = PY and (x >= PX and x <= PX + 9)) then 
--	     VRAM(y*256 + x) = pcolor;
--	   If(x < 1 or x > screen_width - 2 or y < 1 or y > screen_height - 2) Then 
--	     VRAM(y*256 + x) = bcolor;
--	   Else 
--	     VRAM(y*256 + x) = background;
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
--         |                  \  "slow_clock" ?   / 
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

LIBRARY IEEE;
  USE IEEE.STD_LOGIC_1164.ALL;
  USE IEEE.NUMERIC_STD.ALL;

LIBRARY WORK;   -- Use any libraries under "work" directory - the folder in which the current project resides.
  USE WORK.ALL; -- (If any are available/found at all!)


ENTITY VGA_Animation IS 
   PORT(
      CLOCK_50M : IN STD_LOGIC;
	  SW        : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
	  KEY       : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      VGA_CLK   : OUT STD_LOGIC;
	  VGA_R, VGA_G, VGA_B : OUT STD_LOGIC_VECTOR(7 downto 0);
	  VGA_BLANK : OUT STD_LOGIC;
	  VGA_HS    : OUT STD_LOGIC;
      VGA_VS    : OUT STD_LOGIC;
      HEX0, HEX1, HEX2, HEX3 : OUT std_logic_vector(6 DOWNTO 0); 
      PS2_CLK   : IN STD_LOGIC;
      PS2_DAT   : IN STD_LOGIC	  
   );
END ENTITY;


ARCHITECTURE DE10_STD OF VGA_Animation IS 
  alias clock : std_logic is CLOCK_50M;
  alias reset : std_logic is KEY(0);
  
  constant background : std_logic_vector(2 downto 0) := "000";
  constant bcolor     : std_logic_vector(2 downto 0) := "010";
  constant pcolor     : std_logic_vector(2 downto 0) := "011";
  constant screen_width  : integer := 160; 
  constant screen_height : integer := 120;
  
  signal mem_in, mem_out, vdata : std_logic_vector(2 downto 0);
  signal mem_addr : std_logic_vector(14 downto 0);
  signal mem_wr : std_logic;
  signal slow_clock : std_logic;
  signal x, BALLx : unsigned(7 downto 0);
  signal y, BALLy : unsigned(6 downto 0);
  signal scan_code : std_logic_vector(7 downto 0);
  signal ready, ack : std_logic;
  signal go : boolean;
  signal Px : unsigned(7 downto 0);
  signal Py : unsigned(6 downto 0) := to_unsigned(60, 7);
  signal ulv, urv, dlv, drv : unsigned(2 downto 0);
  
  signal OP_num : integer range 0 to 2;
  type display is array (0 to 2) of std_logic_vector(15 downto 0);
  constant OP : display := 
     (x"5102" , -- "StOP"
	  x"304C",  -- "gO=L"
	  x"3046"   -- "gO=r"
	 );
  
  type state is (clean0, clean1, clean2, clean3, 
                 sync1, sync2, 
				 perase1, perase2, pupdate, pdraw1, pdraw2,
				 update1, update2, update3, update4, update5, update6, update7, update8, update9, update10, update11, 
                 erase1, erase2, bupdate, draw1, draw2);
  
  signal SV : state;
  
  type direction is (ul, ur, dr, dl);
  signal dir: direction;
  
  type kstate is (rdy1, chk1, chk2, ack1);
  signal KSV : kstate;
  
  type pdirection is (pleft, pright);
  signal pdir : pdirection;
  
BEGIN 
  
  VGA_interface: entity work.vga_mem port map(
     CLOCK_50M => clock, 
     PCLOCK    => VGA_CLK, 
     RESET     => not reset, 
     MEM_ADDR  => mem_addr, 
     MEM_OUT   => mem_out, 
     MEM_IN    => mem_in, 
     MEM_WR    => mem_wr, 
     VGA_HS    => VGA_HS, 
     VGA_VS    => VGA_VS, 
	 BLANK     => VGA_BLANK, 
     R         => VGA_R, 
	 G         => VGA_G, 
	 B         => VGA_B
  );
  mem_addr <= std_logic_vector(y) & std_logic_vector(x);
  
  ps2keyboard_interface : entity work.keyboard port map(
     clock     => clock,
     reset     => not reset,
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
  
  keyboard_handler : PROCESS(clock, reset) IS 
    variable break : Boolean;
  BEGIN
     IF(reset = '0') THEN 
        KSV <= rdy1; 
		break := false;
  	    go <= false;   -- paddle not moving
        pdir <= pleft; -- padde direction = left
  	    OP_num <= 0; 
		ack <= '0';
     ELSIF(clock'event and clock = '1') THEN 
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
  		  	     -- break := true;  -- ignoring the "F0" break code 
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
  
  display_clock: PROCESS(clock, reset) IS 
     variable loopcount : integer range 0 to 200000;
	 variable switchcount : integer range 0 to 15;
  BEGIN 
     IF(reset = '0') THEN 
	    loopcount := 0;
		switchcount := 0;
		slow_clock <= '0';
	 ELSIF(clock'event and clock = '1') THEN 
       If(loopcount >= 199999) Then 
	      loopcount := 0;
		  if(switchcount >= UNSIGNED(SW(3 downto 0))) then 
		     slow_clock <= not slow_clock;
			 switchcount := 0;
		  else 
		     switchcount := switchcount + 1;
		  end if;
	   Else
	      loopcount := loopcount + 1;
	   End If;
	 END IF;
  END PROCESS;
  
  main : PROCESS(clock, reset) IS 
  --
  BEGIN
     IF(reset = '0') THEN  
	    mem_wr <= '0';   -----------------------------
	    x <= "00000000"; -- initialization Video RAM 
		y <= "0000000";  -- address: x = 0 and y = 0  
		SV <= clean0;    -----------------------------
		dir <= dr;
		BALLx <= "00000001"; -- put ball's position 
		BALLy <= "0000001";  -- at (1,1);
		Px    <= to_unsigned(75, 8);
	 ELSIF(clock'event and clock = '1') THEN 
	    CASE SV IS 
		   WHEN clean0 =>
		      mem_wr <= '1';
			  If(y = Py and (x >= Px and x <= Px+9)) Then 
			     mem_in <= pcolor;  -- paddle color
			  Elsif(x < 1 or x > screen_width-2 or y < 1 or y > screen_height-2) Then 
			     mem_in <= bcolor; -- border color
			  Else 
                 mem_in <= background; -- screen size is 160 x 120			  
			  End If;
			  SV <= clean1;
		   WHEN clean1 =>
		      x <= x+1; 
			  SV <= clean2; 
		   WHEN clean2 =>
		      mem_wr <= '0'; -- disable the write enable
			  If(x > screen_width - 1) Then 
			     x <= "00000000";
				 y <= y+1;
				 SV <= clean3; 
			  Else 
			     SV <= clean0;
			  End If;
		   WHEN clean3 =>
		      If(y > screen_height - 1) Then 
			     SV <= sync1;
			  Else
			     SV <= clean0;
			  End If;
		   ---------------------------------------------------------------------------------
		   WHEN sync1 =>     -- sync1 and sync2 wait	  
		      mem_wr <= '0'; -- for the rising edge 
              If(slow_clock = '0') Then  -- of slow_clock 			  
			     SV <= sync2; 
			  End If;
		   WHEN sync2 =>
		      If(slow_clock = '1') Then
                 SV <= perase1;
              End If;			  
		   ----------------------------------------------------------------------------------
		   WHEN perase1 => 
              If(go and pdir=pleft and Px > 1) Then 
                 x <= Px + 9; 
				 mem_wr <= '1';
              Elsif(go and pdir=pright and Px < screen_width-11) Then 
                 x <= Px;
                 mem_wr <= '1';				 
              Else 
			     mem_wr <= '0';
              End If;	
              y <= Py;
              mem_in <= "000";
              SV <= perase2;			  
		   WHEN perase2 =>
		      SV <= pupdate;
		   -----------------------------------------------------------------------------------
		   WHEN pupdate =>
		      Case pdir Is 
                 When pleft =>
                   if(go and Px > 1) then 
                      Px <= Px - 1;
                   end if;					  
			     When pright =>
				   if(go and Px < screen_width - 11) then 
				      Px <= Px + 1; 
				   end if;
			  End Case;
              SV <= pdraw1;			  
		   WHEN pdraw1 => 
              If(go) Then 
			    if(pdir = pleft) then 
				   x <= Px;
				else 
		           x <= Px + 9;
		        end if;
			    y <= Py;
                mem_wr <= '1';
                mem_in <= pcolor;
              End If;				
			  SV <= pdraw2;
		   WHEN pdraw2 =>
              SV <= update1;
           WHEN update1 =>  -- check up_left screen value
              x <= BALLx - 1; 
			  y <= BALLy - 1;
              mem_wr <= '0';  -- read from Video RAM
              SV <= update2; 
           WHEN update2 =>
              SV <= update3;
           WHEN update3 =>
              ulv <= unsigned(mem_out); -- read screen 
              y <= y + 2;
              SV <= update4; 
           WHEN update4 =>   -- check down_left
              SV <= update5; 		   
		   WHEN update5 =>
              dlv <= unsigned(mem_out); 
              x <= x + 2;
			  SV <= update6;
           WHEN update6 =>  -- check down_right
              SV <= update7;
           WHEN update7 =>
		      drv <= unsigned(mem_out); 
			  y <= y - 2;
              SV <= update8; 
           WHEN update8	=>  -- check up_right		  
			  SV <= update9;
		   WHEN update9 => 
		      urv <= unsigned(mem_out); 
			  SV <= update10;
		   WHEN update10 => 
		       Case dir Is  -- direction of the "ball" traveling is ...
                  When ul => -- up-left
                   if(ulv /= 0 and urv = 0 and dlv /= 0) then dir <= ur;
                   elsif(ulv /=0 and urv /= 0 and dlv = 0) then dir <= dl;
                   elsif(ulv /= 0) then dir <= dr;
               	   else dir <= ul;
				   end if;
                 When ur => -- up-right
                   if(urv /= 0 and ulv = 0 and drv /= 0) then dir <= ul;
                   elsif(urv /= 0 and ulv /= 0 and drv = 0) then dir <= dr;
                   elsif(urv /= 0) then dir <= dl;
               	   else dir <= ur;
				   end if;
                 When dl => -- down-left
                   if(dlv /= 0 and drv = 0 and ulv /= 0) then dir <= dr;
               	   elsif(dlv /= 0 and drv /= 0 and ulv =0) then dir <= ul;
                   elsif(dlv /= 0) then dir <= ur;
                   else dir <= dl;
				   end if;
                 When dr => -- up-right
                   if(drv /= 0 and dlv = 0 and urv /= 0) then dir <= dl;
                   elsif(drv /= 0 and dlv /= 0 and urv = 0) then dir <= ur;
                   elsif(drv /= 0) then dir <= ul;
               	   else dir <= dr;
				   end if;
               End Case;
			   SV <= erase1; 
		   --------------------------------------------------------------------------------------------------------------------
		   WHEN erase1 => 
		      x <= BALLx;
			  y <= BALLy;
			  mem_wr <= '1';
			  mem_in <= background;
			  SV <= erase2;
		   WHEN erase2 => 
		      SV <= bupdate;
		   ----------------------------------------------------------------------------------------------------------------------
		   WHEN bupdate => 
		      mem_wr <= '0'; 
			  Case dir Is 
			     When ul => 
				   BALLx <= BALLx - 1;
				   BALLy <= BALLy - 1;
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
			  SV <= draw1;
		   WHEN draw1 => 
              x <= BALLx; 
			  y <= BALLy;
              mem_wr <= '1';
			  mem_in <= '1' & SW(8 downto 7);
			  SV <= draw2;
		   WHEN draw2 => 
		      SV <= sync1;
		   WHEN others => 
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