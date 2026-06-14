-- FPGA: 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- Ex.4 Modify the "VGA.vhd" (either version) and the screen test circuit to fit the new SVGA or XGA resolution. HINT: the boundary conditions have changed and
-- the word lengths for "X" and "Y" may have to be increased.

-- Answer:
  -- For XGA (1024 x 768 @ 60Hz):
  --   Pixel clock (XGA_CLK) = 1024/c = 1024 / 15.8 [us] = 64.8 [MHz]
  --     a = 2.1  [us] * 64.8 [MHz] =  136 [-]
  --     b = 2.5  [us] * 64.8 [MHz] =  162 [-]
  --     c = 15.8 [us] * 64.8 [MHz] = 1024 [-]
  --     d = 0.4  [us] * 64.8 [MHz] =   26 [-]

  --     va  =   6 [-]
  --     vb  =  29 [-]
  --     vc  = 768 [-]
  --     vd  =   3 [-]

  -- For XGA - Video Memory : 1024 x 768 = 786,432 addresses 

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
--
--
--                             +---------------------------------------------------------------------> XGA_PCLK
--                             |         
--                             |     (XGA_driver : process)     +----+        +----+
--             (xga_pll.qip)   |       +------------+  hs1      | /\ |  hs2   | /\ |                      
--                 +------+    |       |            |---------->|/__\|------->|/__\|-----------------> XGA_HS       
--   CLOCK -*----->|      |    |pclock |            |           +----+        +----+
--          |      | PLL  |----*------>|  Timing    |           +----+        +----+
--   RESET -+--*-->|      |    |       |  Circuit   |  vs1      | /\ |  vs2   | /\ |
--          |  |   +------+    |       |            |---------->|/__\|------->|/__\|-----------------> XGA_VS
--          |  |               |       |            |           +----+        +----+
--          |  +---------------+------>|            |           +----+     
--          |                  |       |            |  b1       | /\ |
--          |                  |       |            |---------->|/__\|-------------------------------> XGA_BLANK
--          |                  |       +------------+           +----+                             
--          |                  |         |     | vcount                                                 
--          |                  |         |     / 10                 +---------------------+       
--          |                  |  hcount |     |            pdata   |      Video RAM      |             
--          |                  |      10 /    +------->|      20    |                     |          +--/---> XGA_R
--          |                  |         |              |-----/---->| address_a           |          |  8
--          |                  |         +------------->|           |                     | pdata    |    
--          |                  |                            "-"---->| data_a          q_a |===/======+--/---> XGA_G
--          |                  |                            '0'---->| wren_a              |   3      |   8    
--          +------+           +----------------------------------->| clock_a             |          |
--                 |                   20                           |                     |          +--/---> XGA_B
--   MEM_ADDR -----+-------------------/--------------------------->| address_b           |             8
--                 |                                                |                     |
--    MEM_IN ------+-------------------/--------------------------->| data_b          q_b |---+
--                 |                   3                            |                     |   |
--    MEM_WR ------+----------------------------------------------->| wren_b              |   |
--                 |                                                |                     |   |
--                 +----------------------------------------------->| clock_b             |   |
--                                                                  +---------------------+   |          
--                                                                      (xga_vram.qip)        |
--                                     3                                                      |
--   MEM_OUT <-------------------------/------------------------------------------------------+
--
--                 XGA interface circuit with a dual-port video RAM; DE10-STANDARD version - (XGA_mem.vhd)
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
-- The video memory size is decided by two factors: (1) the total number of pixels on screen and (2) the color depth (C) each pixel. The total number of pixels on
-- screen is the product size of the screen width (SW) and the screen height (SH). Hence the minimum video memory is SW x SH x C. However, we will need more 
-- memory due to the addressing technique. For XGA standard, SW = 1024 and SH = 768. We need a 10-bit number to hold the "hcount" or "X", and a 10-bit number for 
-- "vcount" or "Y". The video RAM address will be formed by 
-- 
--     Paddr = Y & X;
-- 
-- Mathematically, this equivalent to: 
-- 
--     Paddr = Y*(2^10) + X;	
-- 
-- The concatenation operation simply means grouping together Y and X signals and called it a new signal name "Paddr". This avoids the use of an actual multiplier.
-- Therefoe, for XGA , the actual video memory has 20-bit addresses and thus 2^20 = 1024K words. The Viewable region in the video memory space for the XGA 1024 x 768,
-- shows the memory space of this video memory in a 2-dimensional layout so we can visualizae the viewable region in the Video RAM. Of course, we may easily calculate 
-- that unused or wasted area as: (1024 x 1024) - (1024 x 768) memory locations. The video memory for XGA with 12-bit color depth, as in the DE1 board, will need 
-- 1024K x 12 bits = 12M bits. IF the color depth is 24-bit, as in the DE10-STANDARD board, the video memory size should be 1024K x 24 bits = 24M bits. 
--  So for this reason we will use a 3-bit color depth total for each pixel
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
-- 6.2.3 XGA Interface with Video RAM Design
--
-- The XGA interface with video RAM design shown here will reduce the effective screen resolution from 1024 x 768 to 512 x 384. This will be accomplished by dividing the 
-- screen width and screen height both by two in a technique similar as before. The XGA timing is still for 1024 x 768 @ 60Hz, but since we are dealingn with 2 x 2 pixels 
-- at a time, the screen will show only 512 x 384 large "pixels". As discussed earlier, the video memory for such screen size will 1024 x 512 = 512K memory words. Because 
-- we need 10 bits to hold 512 and 9 bits to represent 384. The total number of the address bits is 19, and the number of words is thus 2^19 = 512K. The color depth is 
-- three bits or one bit for each prime color. The total video RAM size is 512K x 3 bits = 1536Kbits. When creating the dual-port memory using the "Memory Compiler", we will 
-- choose 512K words with 3 bits per word. As shown in the circuit block diagram on the left hand side, memory data is 3-bit and memory address is 19-bit. The relation
-- between the coordinates for the 1024 x 768 and those for the 512 x 384 resoluiton - is 2 to 1, so that in the 1024 x 768 system (everything in the square occupying the 
-- coordinates from (0,0) to (1,1) - will be represented by one pixel (0,0) in the 512 x 384 resolution. Effectively, each memory location in the Video Memory of this 
-- interface design will occupy 4 XGA pixels. These 4 pixels will have the same color; the color decided by the 3-bit data in the correspondng memory location. The video 
-- memory address from the timing circuit, "paddr", is constructed as:
-- 
--   paddr <= std_logic_vector(to_unsigned(vcount/2, 9)) & std_logic_vector(to_unsigned(hcount/2, 10));
-- 
-- Effectively, 
--     
-- 	 paddr <= (vcount/2)*(2^10) + (hcount/2)
-- 	
-- Note that the "divide by 2" operations in the above VHDL code will not need an actual divider since 2 is a power of two number and can be realized by dropping the last 
-- one bit of "vcount" and "hcount", respectively. The following VHDL code reflects this video interface design:

LIBRARY IEEE;
  USE IEEE.STD_LOGIC_1164.ALL;
  USE IEEE.NUMERIC_STD.ALL;

LIBRARY WORK;   -- Use any libraries under "work" directory - the folder in which the current project resides.
  USE WORK.ALL; -- (If any are available/found at all!)

ENTITY XGA_mem IS
  GENERIC(
    EXT_CLK_FREQ   : natural := 50_000_000;
    EXT_CLK_PERIOD : time := 20.000 ns;
    XGA_WIDTH    : natural := 1024;
    XGA_HEIGHT   : natural := 768;
    XGA_CLK_FREQ : natural := 64_800_000
  );
  PORT(
    RESET     : IN STD_LOGIC;
    CLOCK     : IN STD_LOGIC;
    XGA_PCLK  : BUFFER STD_LOGIC;
    XGA_VS    : OUT STD_LOGIC;
    XGA_HS    : OUT STD_LOGIC;
    XGA_BLANK : OUT STD_LOGIC;
	XGA_R     : OUT STD_LOGIC_VECTOR(7 DOWNTO 0); -- 8-bit 'R' color information/depth
	XGA_G     : OUT STD_LOGIC_VECTOR(7 DOWNTO 0); -- 8-bit 'G' color information/depth
	XGA_B     : OUT STD_LOGIC_VECTOR(7 DOWNTO 0); -- 8-bit 'B' color information/depth
	MEM_ADDR  : IN STD_LOGIC_VECTOR(18 DOWNTO 0); -- 19 bit address bus
	MEM_IN    : IN STD_LOGIC_VECTOR(2 DOWNTO 0);  --  3 bit data input bus
	MEM_WR    : IN STD_LOGIC;                     --  1 bit control Read/Write signal
	MEM_OUT   : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)  --  3 bit data output bus
  );
END ENTITY;

ARCHITECTURE XGA_mem_rtl OF XGA_mem IS
   -- Component declaration: PLL clock generation for the XGA's Pixel clock (PCLOCK)
   COMPONENT xga_pll IS
      PORT(
		refclk   : in  std_logic ;  --  refclk.clk
		rst      : in  std_logic ;  --   reset.reset
		outclk_0 : out std_logic    -- outclk0.clk
      );
   END COMPONENT;
   -- Component declaration: 2-Port Syncrhonous RAM for XGA Video application
   COMPONENT xga_vram IS
       PORT
	   (
	   	 address_a : IN STD_LOGIC_VECTOR (18 DOWNTO 0);
	   	 address_b : IN STD_LOGIC_VECTOR (18 DOWNTO 0);
	   	 clock_a   : IN STD_LOGIC ;
	   	 clock_b   : IN STD_LOGIC ;
	   	 data_a	   : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
	   	 data_b	   : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
       	 wren_a	   : IN STD_LOGIC  ;
       	 wren_b	   : IN STD_LOGIC  ;
       	 q_a	   : OUT STD_LOGIC_VECTOR (2 DOWNTO 0);
       	 q_b	   : OUT STD_LOGIC_VECTOR (2 DOWNTO 0)
       );           
   END COMPONENT;
   -- 
   SIGNAL hs1, hs2 : std_logic ;
   SIGNAL vs1, vs2 : std_logic ;
   SIGNAL b1       : std_logic ;
   SIGNAL paddr    : std_logic_vector(18 downto 0);
   SIGNAL pdata    : std_logic_vector( 2 downto 0);
BEGIN
  -- Instantiate the PLL , that will drive the pixel clock for XGA
  XGA_PLL_inst : xga_pll PORT MAP(
    refclk   => CLOCK,
    rst      => RESET,
    outclk_0 => XGA_PCLK
  );
  -- Instantiate the VRAM, that will hold the R,G,B pixel data for the XGA screen.
  XGA_VRAM_inst : xga_vram PORT MAP(
	address_a => paddr,
	address_b => MEM_ADDR,
	clock_a	  => XGA_PCLK,
	clock_b	  => CLOCK,
	data_a	  => (others => '-'), -- Don't care
	data_b	  => MEM_IN,
	wren_a	  => '0', -- just for "read only" port
	wren_b	  => MEM_WR,
	q_a	      => pdata,
	q_b	      => MEM_OUT
  );
  
   -- pixel data filler: XGA_R, XGA_G, XGA_B. Note: The assignments of RGB color signals are unconditional.
   XGA_R <= (others => pdata(2)); 
   XGA_G <= (others => pdata(1));
   XGA_B <= (others => pdata(0));    
   
   -- XGA driver circuit (sequential circuit)
  XGA_driver : PROCESS(XGA_PCLK, RESET) IS
     variable hcount : natural range 0 to 1347; -- |      c      |       d       |        a      |       b      |
                                                -- |0        1023|1024       1049|1050       1185|1186      1347|
     variable vcount : natural range 0 to 805 ; -- |      vc     |      vd       |       va      |      vb      |
   	                                            -- |0         767|768         770|771         776|777        805|
  BEGIN
    IF(RESET = '1') THEN
       hcount := 0; 
	   vcount := 0;
	   XGA_HS <= '1'; 
	   XGA_VS <= '1';
	   XGA_BLANK <= '0';
	   hs1 <= '1'; hs2 <= '1';
	   vs1 <= '1'; vs2 <= '1';
       b1 <= '0';
    ELSIF(RISING_EDGE(XGA_PCLK)) THEN
       IF( (hcount >= 0 and hcount <= XGA_WIDTH-1) and (vcount >= 0 and vcount <= XGA_HEIGHT-1) )THEN
          paddr <= std_logic_vector(to_unsigned(vcount/2, 9)) & std_logic_vector(to_unsigned(hcount/2, 10));
          b1 <= '1'; -- don't blank the screen when in the zone
       ELSE
          b1 <= '0'; -- blank the screen when not in range
       END IF;

       IF(hcount < 1347) THEN
         hcount := hcount + 1;
       ELSE
         hcount := 0;
		 IF(vcount < 805) THEN
           vcount := vcount + 1;
         ELSE
           vcount := 0;
         END IF;
       END IF;

       -- XGA - Horizontal sync signal handle
       IF(hcount = 1050) THEN  -- Note we start the counting, from 0, for hcount with "c" segment
         hs1 <= '0';
       ELSIF(hcount = 1186) THEN
         hs1 <= '1';
       END IF;
       -- XGA - Vertical sync signal handle
       IF(vcount = 771) THEN  -- Note we start the counting, from 0, for vcount with "vc" segment
         vs1 <= '0';
       ELSIF(vcount = 777) THEN
         vs1 <= '1';
       END IF;
	  
	   XGA_HS <= hs2; hs2 <= hs1;
	   XGA_VS <= vs2; vs2 <= vs1;
	   XGA_BLANK <= b1;

    END IF;
  END PROCESS;
END ARCHITECTURE;
