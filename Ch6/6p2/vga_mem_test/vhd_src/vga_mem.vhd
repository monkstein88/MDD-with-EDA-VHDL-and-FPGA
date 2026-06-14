-- 6.2 Video Memory
-- 
-- In previous screen test examples, we contol only one animated object on screen by keeping "mx" and "my" in registers or in the form of counters. 
-- This approach is impractical when we deal with many objects on screen. The typical approach of video system design is to use a video RAM. Video 
-- RAM is a memory whose storage space is mapped onto the screen. Thereby transforms the problem of keeping track of "hcount" and "vcount" to the 
-- design problem of dealing with video memory read/write operations. Here, we will introduce FPGA's built-in memory blocks and show how to incorporate 
-- them in the digital designs. We will also address the memory read and write timing issues. 
-- 
-- 6.2.1 General Organization
-- 
-- As we have learned from designing the screen test circuits, the "hcount" and "vcount" in the VGA timing circuit represents the screen coordinate of 
-- the current pixel. The idea of video memory is to convert the screen coordinates to video memory addresses such that one memory location represents 
-- one pixel on screen. To simplify the design, we will use a dual-port Video RAM as in the figure below, such that port A is used by the timing circuit 
-- to constantly read from the video memory and show whatever stored in the memory onto screen; and port B will be used by other circuit to write to the 
-- Video RAM. Even though they share the same memory space, the operations of ports A and B are totally independent. 
-- 
--                                       
--                                                             +----+        +----+
--                                     +-----------+  hs1      | /\ |  hs2   | /\ |                      
--                 +------+            |           |---------->|/__\|------->|/__\|-------------> VGA_HS       
--   clock -*----->|      |  pclock    |           |           +----+        +----+
--          |      | PLL  |----*------>|  Timing   |           +----+        +----+
--   reset -+--*-->|      |    |       |  Circuit  |  vs1      | /\ |  vs2   | /\ |
--          |  |   +------+    |       |           |---------->|/__\|------->|/__\|-------------> VGA_VS
--          |  |               |       |           |           +----+        +----+
--          |  +---------------+------>|           |           +----+     
--          |                  |       |           |  b1       | /\ |
--          |                  |       |           |---------->|/__\|--------------------------------+
--          |                  |       +-----------+           +----+                                |
--          |                  |         |     |                                                     |
--          |                  |         |     / vcount             +---------------------+          |
--          |                  |         |     |                    |      Video RAM      |          |
--          |                  |  hcount /     +------->|   paddr   |                     |          |
--          |                  |         |              |-----/---->| address_a           |          v
--          |                  |         +------------->|           |                     | pdata  +----+ 
--          |                  |                            "-"---->| data_a          q_a |---/--->| D  |---/--->
--          |                  |                            '0'---->| wren_a              |        |    |        R,G,B      
--          +------+           +----------------------------------->| clock_a             |        +----+
--                 |                                                |                     |
--   mem_adr ------+-------------------/--------------------------->| address_b           |
--    mem_in ------+-------------------/--------------------------->| data_b          q_b |---+
--    mem_wr ------+----------------------------------------------->| wren_b              |   |
--                 +----------------------------------------------->| clock_b             |   |
--                                                                  +---------------------+   |          
--                                                                                            |
--                                                                                            |
--   mem_out <-------------------------/------------------------------------------------------+
--
--                          VGA interface circuit with a dual-port video RAM; DE1 version
--
--                                       
--                                                             +----+        +----+
--                                     +-----------+  hs1      | /\ |  hs2   | /\ |                      
--                 +------+            |           |---------->|/__\|------->|/__\|-------------> VGA_HS       
--   clock -*----->|      |  pclock    |           |           +----+        +----+
--          |      | PLL  |----*------>|  Timing   |           +----+        +----+
--   reset -+--*-->|      |    |       |  Circuit  |  vs1      | /\ |  vs2   | /\ |
--          |  |   +------+    |       |           |---------->|/__\|------->|/__\|-------------> VGA_VS
--          |  |               |       |           |           +----+        +----+
--          |  +---------------+------>|           |           +----+     
--          |                  |       |           |  b1       | /\ |
--          |                  |       |           |---------->|/__\|---------------------------> BLANK
--          |                  |       +-----------+           +----+                             
--          |                  |         |     |                                                  
--          |                  |         |     / vcount             +---------------------+       
--          |                  |         |     |                    |      Video RAM      |       
--          |                  |  hcount /     +------->|   paddr   |                     |       
--          |                  |         |              |-----/---->| address_a           |       
--          |                  |         +------------->|           |                     | pdata 
--          |                  |                            "-"---->| data_a          q_a |---/------->   R,G,B   
--          |                  |                            '0'---->| wren_a              |                
--          +------+           +----------------------------------->| clock_a             |       
--                 |                                                |                     |
--   mem_adr ------+-------------------/--------------------------->| address_b           |
--    mem_in ------+-------------------/--------------------------->| data_b          q_b |---+
--    mem_wr ------+----------------------------------------------->| wren_b              |   |
--                 +----------------------------------------------->| clock_b             |   |
--                                                                  +---------------------+   |          
--                                                                                            |
--                                                                                            |
--   mem_out <-------------------------/------------------------------------------------------+
--
--                          VGA interface circuit with a dual-port video RAM; DE10-STANDARD version
-- 
-- As shown in the figure above, the Video RAM is constructed from a dual-port "altsyncram" megafunction. The name "altsyncram" means Altera's syncrhonous 
-- RAM. The term "syncrhonous" refers to the fact that the memory address, data and write enable signals will be loaded to a set of registers be before they 
-- are actullay used by the RAM itself. Therefore, the read and write  operations to the "altsyncram" are all syncrhonized with the rising edge of the clock 
-- signal. When the memory address, data and write enable are sent to the "altsyncram", the actual RAM will not see them until the next rising edge of the 
-- clock. Therefore, there is one cycle mandatory delay for the memory read and write operations. The input registers are mandatory but the output registers 
-- are optional, and we will often choose not to have registered outputs. To get the correct timing we need to delay "VGA_HS" and "VGA_VS" signals so they 
-- are synchronized with the RGB signals. In the figure above, a block with " /\ " is used to indicate the insertion of a one clock cycle delay. We need to delay
-- "VGA_HS" and "VGA_VS" for two clock cycles and the "blank signal for one "/__\" clock cycle. In practice, one clock cycle delay is realized by one 'D flip-flop'
-- 
-- The DE1 version shown in the figure implements the "blank" function by loading the "pdata" from the Video RAM to output registers for RGB via the "blank" signal.
-- Because "VGA_HS" and "VGA_VS" must synchronize with the RGB outputs, they are delayed for two pixel clock cycles. In the DE2-115 and the DE10-STANDARD versions, 
-- we no longer need to implement the "blank" function. The signal "blank" is the "VGA_BLANK_N" to be sent to the video DACs. The "pdata" will also be directly
-- sent to the video DACs without a register as in the figure above. However, the video DACs in ADV7123 do have registers for the inputs, and therefore, we still 
-- need to insert two clock cycle delays for both "VGA_HS" and "VGA_VS".
-- 
-- The functional block diagram above, has many buses marked but without specifying the width. Also, we did not specify the Video RAM size. These numbers will 
-- be determined next after we examine the hardware resources constraints. Besides the DE boards' hardware suupports for the VGA ports, we must consider the 
-- built-in memory capacities fo different FPGAs. In addition we need to examine the memory sizes related to the color depth selection and the screen coordinate 
-- to memory adress mapping scheme.
-- 
-- 6.2.2 Color Depth and Memory Space Utilization
-- 
-- The video memory size is decided by two factors: (1) the toal number of pixels on screen and (2) the color depth (C) each pixel. The total number of pixels on
-- screen is the product size of the screen width (SW) and the screen height (SH). Hence the minimum video memory is SW x SH x C. However, we will need more 
-- memory due to the addressing technique. For VGA standard, SW = 640 and SH = 480. We need a 10-bit number to hold the "hcount" or "X", and a 9-bit number for 
-- "vcount" or "Y". The video RAM address will be formed by 
-- 
--     Paddr = Y & X;
-- 
-- Mathematically, this equivalent to: 
-- 
--     Paddr = Y*(2^10) + X;	
-- 
-- The concatenation operation simply means grouping together Y and X signals and called it a new signal name "Paddr". This avoids the use of an actual multiplier.
-- Therefoe, for VGA , the actual video memory has 19-bit address es and thus 2^19 = 512K words. The Viewable region in the video memory space for the VGA 640 x 480,
-- shows the memory space of this video memory in a 2-dimensional layout so we can visualizae the viewable region in the Video RAM. Of course, we may easily calculate 
-- that unused or wasted area as: (1024 x 512) - (640 x 480) memory locations. The video memory for VGA with 12-bit color depth, as in the DE1 board, will need 
-- 512K x 12 bits = 6M bits. IF the color depth is 24-bit, as in the DE10-STANDARD board, the video memory size should be 512K x 24 bits = 12M bits. 
-- 
-- For Altera's FPGAs, the built in memory comes in blocks. Cyclone IV E has M9Ks and Cyclone V SoC uses M10Ks. An M4K block has 4K bits, M9K block has 9K bits, and 
-- a M10K block has 10K bits. Besides the total number of memory bits, we also need to consider the number of memory blocks. Because the built-in memory will be 
-- utilized in the unit of blocks, not bits. It is obvious that we will not be able to support the full color depth for the VGA 640 x 480 screen resolutions for any 
-- of the DE boards. We will have to reduce the screen resolution and not use the maximum color depth. The technique used in the previous screen test will be used here 
-- to reduce the effective screen resolution. We may then use the formula above to determine the maximum color depth for the design.
-- 
-- To access the Altera FPGA's built-in memory, we will use the "MegaWizard Plug-In Manager" as before. Under "Memory Compiler" section, we select "RAM: 2-port" for 
-- the video RAM. Since we want completely independent operations of ports A and B, we choose to have spearate clocks. As mentioned earlier, the "altsyncram" have 
-- mandatory input registers. Also we choose to not have output registers. This means that we expect to only have one clock cycle delay for the memory read nad write 
-- operation. 
-- 
-- 6.2.3 VGA Interface with Video RAM Design
-- 
-- The VGA interface with video RAM design shown here will reduce the effective screen resolution from 640 x 480 to 160 x 120. This will be accomplished by dividing the 
-- screen width and screen height both by four in a technique similar as before. The VGA timing is still for 640 x 480 @ 60Hz, but since we are dealingn with 4 x 4 pixels 
-- at a time, the screen will show only 160 x 120 large "pixels". As discussed earlier, the video memory for such screen size will 256 x 128 = 32K memory words. Because 
-- we need 8 bits to hold 160 and 7 bits to represent 120. The total number of the address bits is 15, and the number of words is thus 2^15 = 32K. The color depth is 
-- three bits or one bit for each prime color. The total video RAM size is 32K x 3 bits = 96Kbits. When creating the dual-port memory using the "Memory Compiler", we will 
-- choose 32K words with 3 bits per word. As shown in the circuit block diagram on the left hand side, memory data is 3-bit and memory address is 15-bit. The relation
-- between the coordinates for the 640 x 480 and those for the 160 x 120 resoluiton - is 4 to 1, so that in the 640 x 480 system (everything in the square occupying the 
-- coordinates from (0,0) to (3,3) - will be represented by one pixel (0,0) in the 160 x 120 resolution. Effectively, each memory location in the Video Memory of this 
-- interface design will occupy 16 VGA pixels. These 16 pixels will have the same color; the color decided by the 3-bit data in the correspondng memory location. The video 
-- memory address from the timing circuit, "paddr", is constructed as:
-- 
--   paddr <= std_logic_vector(to_unsigned(vcount/4, 7)) & std_logic_vector(to_unsigned(hcount/4, 8));
-- 
-- Effectively, 
--     
-- 	 paddr <= (vcount/4)*(2^8) + (hcount/4)
-- 	
-- Note that the "divide by 4" operations in the above VHDL code will not need an actual divider since 4 is a power of two number and can be realized by dropping the last 
-- two bits of "vcount" and "hcount", respectively. The following VHDL code reflects this video interface design:

LIBRARY IEEE;
  USE IEEE.STD_LOGIC_1164.ALL;
  USE IEEE.NUMERIC_STD.ALL;

LIBRARY WORK;   -- Use any libraries under "work" directory - the folder in which the current project resides.
  USE WORK.ALL; -- (If any are available/found at all!)

-- FPGA: 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

ENTITY vga_mem IS 
   PORT(
      CLOCK_50M     : IN  STD_LOGIC;
      PCLOCK    : BUFFER STD_LOGIC; -- the pixel clock is used by the VGA interface circuitn and is sent to the VGA DAcs on-board.
	  RESET     : IN  STD_LOGIC;
	  MEM_ADDR  : IN  STD_LOGIC_VECTOR(14 downto 0);
	  MEM_OUT   : OUT STD_LOGIC_VECTOR(2 downto 0);
	  MEM_IN    : IN  STD_LOGIC_VECTOR(2 downto 0);
	  MEM_WR    : IN  STD_LOGIC;
	  VGA_HS    : OUT STD_LOGIC;
	  VGA_VS    : OUT STD_LOGIC;
	  BLANK     : OUT STD_LOGIC; -- the "blank" signal is generated and sent out directly to the 
	  R,G,B     : OUT STD_LOGIC_VECTOR(7 downto 0)
   );
END ENTITY;


ARCHITECTURE DE10_STD of vga_mem IS 
  signal hs1, hs2 : std_logic;
  signal vs1, vs2 : std_logic;
  signal b1 : std_logic;
  signal pdata : std_logic_vector(2 downto 0);
  signal paddr : std_logic_vector(14 downto 0);
BEGIN
  -- 32K Words: 1 Word = 3bits
  Video_RAM : entity work.vram port map(
	address_a	 => paddr,
	address_b	 => MEM_ADDR,
	clock_a	 => PCLOCK,
	clock_b	 => CLOCK_50M,
	data_a	 => (others => '-'), -- Don't care
	data_b	 => MEM_IN,
	wren_a	 => '0',
	wren_b	 => MEM_WR,
	q_a	 => pdata,
	q_b	 => MEM_OUT
  );
  
  -- the assignments of RGB color signals are unconditional.
  R <= (others => pdata(2));
  G <= (others => pdata(1));
  B <= (others => pdata(0));
  
  Timing_Circuit : PROCESS(PCLOCK, RESET) IS 
    variable hcount : integer range 0 to 800;
	variable vcount : integer range 0 to 525;
  BEGIN
    IF(RESET = '1') THEN 
	   hcount := 0; vcount := 0;
	   vga_hs <= '1'; vga_vs <= '1';
	   paddr <= (others => '0');
	ELSIF(PCLOCK'EVENT AND PCLOCK = '1') THEN 
	   If( (hcount >= 0 and hcount <= 639) And (vcount >= 0 and vcount <= 479) ) Then 
	      paddr <= std_logic_vector(to_unsigned(vcount/4, 7)) & std_logic_vector(to_unsigned(hcount/4, 8));
	      b1 <= '1'; -- don't blank the screen when in the zone
	   Else
	      b1 <= '0'; -- blank the screen when not in range
	   End If;
       If(hcount = 799) Then 
	      hcount := 0;
          if(vcount = 524) then 
             vcount := 0;
          else 
		     vcount := vcount + 1;
		  end if;
	   Else 
          hcount := hcount + 1;
       End If;
       
	   If(hcount = 656) then hs1 <= '0';
	   Elsif(hcount = 752) then hs1 <= '1';
	   End If;
	   
	   If(vcount = 490) Then vs1 <= '0';
	   Elsif(vcount = 492) Then vs1 <= '1';
	   End If;
	   
	   hs2 <= hs1;     vs2 <= vs1;     blank <= b1;
	   vga_hs <= hs2;  vga_vs <= vs2; 
	   
	END IF;
  END PROCESS;
  
 VGA_PLL : entity work.vgapll port map(
    refclk    =>  CLOCK_50M,
	rst       =>  RESET,
	outclk_0  =>  PCLOCK
 );

END ARCHITECTURE;