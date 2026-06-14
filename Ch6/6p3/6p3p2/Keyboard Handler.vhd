--  6.3 Animation with Keyboard Controls 
--  
--  This section will introduce an even more complex design where two objects are animated on screen. One of the objects will be controlled by the user via the PS/2 keyboard.
--  In addition, we will intorduce the procedure to read from the Video RAM in the form of collision detection of the two objects. The Video RAM was created to have two 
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
--  "OP" is actually a two-dimensional array of constants storing three pre-defined phrases.. The "sevenseg" have been modified to display characters other than just hexadecimal 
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
--                 |    |    |                                   mem_wr |------------------------------------------------------>|                     |
--                 |    |    +------------------------------------------+                                                       |                     |------+
--                 |    |                ^               ^       ^     ^                                                        +---------------------+      |
--                 |    |                | slow_clock    | pdir  | go  |           mem_out                                                                   |
--                 |    |                |               |       |     +-------------------------------------------------------------------------------------+
--                 |    |    +----------------+          |       |                                        
--                 |    *--->|                |          |       |                                                  +--------------+                    
--                 |    |    |                |          |       |                    +----+               +------->| sevenseg_mod |----> HEX0                    
--                 *----+--->| display_clock  |          |       |                    |    |               |        +--------------+                      
--                 |    |    |                |          |       |                    |    |               |        +--------------+                      
--    SW(3:0) -----+----+--->|                |          |       +---+                | OP |        16     +------->| sevenseg_mod |----> HEX1                      
--                 |    |    +----------------+          |           |                |    |---------/---->|        +--------------+                       
-- 			       |    |                                +-------+   |                |    |               |        +--------------+                      
-- 			       |    |                                        |   |                |    |               +------->| sevenseg_mod |----> HEX2                      
-- 			       |    |    +----------------+     ready     +----------------+      +----+               |        +--------------+                       
--                 |    +--->|                |-------------->|                |         ^                 |        +--------------+                      
-- 				   |         |                | 	  ack     |      FSM       |         |                 +------->| sevenseg_mod |----> HEX3                      
-- 				   +-------->|    Keyboard    |<--------------|    Keyboard    |---------+                          +--------------+                       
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

keyboard_handler : PROCESS(CLOCK_50M, RESET) IS 
   variable break : Boolean;
BEGIN
   IF(RESET = '0') THEN 
      KSV <= rdy1; break := false;
	  go <= false; -- paddle not moving
      dir <= pleft; -- padde direction = left
	  OP_num <= 0; ack <= '0';
   ELSIF(RISING_EDGE(CLOCK_50M)) THEN 
      CASE KSV IS 
	     WHEN rdy1 =>
	        If(ready = '1') Then KSV <= chk1;
		                    Else ack <= '0';
		    End If;
		 WHEN chk1 =>
		    If(break) Then 
			  KSV <= ack1;
			  break := false;
			End If;
	     WHEN chk2 => 
		    If(scan_code = x"F0") Then -- break code detected
			   break := true; 
			Elsif(scan_code = x"75") Then -- up arrow key 
			   go <= true;
		       if(pdir = pleft) then OP_num <= 1; 
			                    else OP_num <= 2;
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
		    ack <= '1'; KSV <= rdy1;
	     WHEN OTHERS =>
		    KSV <= rdy1;
	  END CASE;
   END IF;
END PROCESS;