
-- 7.1.5. TEXT VIDEO SCREEN TEST 
--
-- We will now construct a text video screen test circuit as in the below figure to verify the working of the VGA interface with font table presented in the last section. The VGA screen will display 
-- 80 x 60 characters, and so we need a 7-bit "X" for a range of 0 to 79 and a 6-bit "Y" for 0 to 59. The Video RAM (VRAM) size is 8192 x 7. The idea for the screen test is to fill up the entire 
-- screen with characters and to show all 128 fonts in the table. The operations of the FSM "screen_test" may be described in a high-level pseudo-code as follows:
--
--   Data = 0;
--   For(y = 0 to 59) 
--      VRAM(y*128 + x) = data;
--       Data = data + 1;
--
-- "Data" is a 7-bit unsigned number and its range is from 0 to 127. When we write "data" to the Video RAM, the VGA interface will treat it as an ASCII code and display the appropriate bitmap font on 
-- the video screen. The first row will show the fonts with ASCII codes 0 to 79. The second row will begin with ASCII cod 80 or x"50", or character "P". When "Data" reaches 127 it will start from 0 
-- again and so we will see the fonts for ASCII codes 0 to 31 in the last part of the second row. The third row will begin with ASCII code 32 or x"20" , or space, and so on.
--
--                                                             
--                                                              +----------------------+ 
--                +-------------------------------------------->|   VGA interface      |----------------> VGA_PCLK
--                |                                             |   with Video RAM     |----------------> VGA_HS
--                |  +----------------------------------------->|        and           |----------------> VGA_VS 
--                |  |   +---------------+                      |     Font Table       |----------------> VGA_BLANK
--    CLOCK_50M >-*--+-->| FSM           |   7                  |                      |     8
--                   |   | screen_test  X|---/-->|     mem_addr |                      |-----/----------> VGA_R
--    RESET_N   >----*-->|               |   6   |--------/---->|                      |     8
--                       |              Y|---/-->|       13     |                      |-----/----------> VGA_G
--                       |               |          10   mem_in |                      |     8
--                       |         mem_in|----------/---------->|                      |-----/----------> VGA_B
--                       |               |               mem_wr |                      |     10
--                       |         mem_wr|--------------------->|                      |-----/----------> MEM_OUT
--                       +---------------+                      +----------------------+ 
--                         
--     Functional Block Diagram of the Text Video screen test circuit showing connections to the VGA itnerface with font table.                                        
-- 
--
--  .........
--
--  7.3.1  COLORED TEXT 
--
-- ...
--
-- The screen test circuit shown earlier can be modified to test this colored text video interface design. The data widths for "mem_in" and "mem_out" are increased from seven to ten. A 3-bit 
-- signal called "color" is added to test the colored text design. "Color" is initialized to 1 and will be incremented by one each time but will stay within the range of 1 to 7, since "color" = 0 
-- is not visible anyway (it is just black).
-- 
-- ...
--
 LIBRARY IEEE;
   USE IEEE.STD_LOGIC_1164.ALL; -- defines the "std_logic", "std_logic_vector" types of signals and wires.
   USE IEEE.NUMERIC_STD.ALL;    -- defines many arithmetic operators in the form of functions, for signed and unsigned arithmetic
   
 LIBRARY WORK;   -- Use any libraries under "work" directory - the folder in which the current project resides.
   USE WORK.ALL; -- (If any are available/found at all!)
   
 LIBRARY altera_mf; -- This is Altera/Intel's own propietary library pack. 
				    -- It invokes the built-in circuits described in Altera's/Intel's own proprietary Megafunctions
					
 ENTITY VGA_TEXT_SCREEN_TEST_COLOR IS 
    GENERIC(
	  EXT_CLK_FREQ : natural := 50_000_000;
	  EXT_CLK_PERIOD : time := 20.0000 ns;
	  VGA_WIDTH  : natural := 640;
	  VGA_HEIGHT : natural := 480);
	PORT(
	   CLOCK_50M : IN STD_LOGIC;
	   KEY       : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	   VGA_PCLK  : OUT STD_LOGIC;
	   VGA_R, VGA_G, VGA_B : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	   VGA_HS    : OUT STD_LOGIC;
	   VGA_VS    : OUT STD_LOGIC;
	   VGA_BLANK : OUT STD_LOGIC);
 END ENTITY;
 
 ARCHITECTURE DE10_STANDARD OF VGA_TEXT_SCREEN_TEST_COLOR IS 
    COMPONENT vga_color IS
	   PORT(
	      CLOCK    : IN  STD_LOGIC;
	      RESET    : IN  STD_LOGIC;
	      MEM_ADDR : IN  STD_LOGIC_VECTOR(12 DOWNTO 0);
	      MEM_OUT  : OUT STD_LOGIC_VECTOR( 9 DOWNTO 0);
	      MEM_IN   : IN  STD_LOGIC_VECTOR( 9 DOWNTO 0);
          MEM_WR   : IN  STD_LOGIC;
          VGA_PCLK : OUT STD_LOGIC;
	      VGA_R, VGA_G, VGA_B : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
          VGA_VS   : OUT STD_LOGIC ;	  
          VGA_HS   : OUT STD_LOGIC ;
          VGA_BLANK: OUT STD_LOGIC);	
	END COMPONENT; 
	
	ALIAS clock   : std_logic is CLOCK_50M;
	ALIAS reset_n : std_logic is KEY(0);
	CONSTANT screen_width  : integer := VGA_WIDTH/8;
	CONSTANT screen_height : integer := VGA_HEIGHT/8;
	SIGNAL data : std_logic_vector(6 downto 0);
	SIGNAL color : std_logic_vector(2 downto 0);
	SIGNAL mem_in, mem_out : std_logic_vector(9 downto 0);
	SIGNAL mem_addr : std_logic_vector(12 downto 0);
	SIGNAL mem_wr   : std_logic;
    SIGNAL x        : unsigned(6 downto 0);
    SIGNAL y        : unsigned(5 downto 0);

    TYPE state IS (clean0, clean1, clean2, clean3, done);
    SIGNAL SV : state;
 BEGIN
    
	VGA_FONT_inst : vga_color 
	port map(
	  CLOCK     => clock,
	  RESET     => not reset_n,
	  MEM_ADDR  => mem_addr,
	  MEM_OUT   => mem_out,
	  MEM_IN    => mem_in,
	  MEM_WR    => mem_wr,
	  VGA_PCLK  => VGA_PCLK,
	  VGA_R     => VGA_R,
	  VGA_G     => VGA_G,
	  VGA_B     => VGA_B,
	  VGA_VS    => VGA_VS,
	  VGA_HS    => VGA_HS,
	  VGA_BLANK => VGA_BLANK
    );
    mem_addr <= std_logic_vector(y) & std_logic_vector(x);
	
	screen_test : PROCESS (clock, reset_n) IS 
	--
	BEGIN
	   IF(reset_n = '0') THEN 
	      mem_wr <= '0'; 
	      x <= to_unsigned(0, x'LENGTH); -- initilization of 
		  y <= to_unsigned(0, y'LENGTH); -- x = 0 and y = 0
		  data <= "0000000";
		  color <= "001";
		  SV <= clean0;
	   ELSIF(RISING_EDGE(clock)) THEN 
	      CASE SV IS 
		     WHEN clean0 => 
			    mem_wr <= '1';
				mem_in <= color & data;
				SV <= clean1;
			 WHEN clean1 => -- (in this state, allow the write operation 1 idle clock while we do other stuff)
			    x <= x+1;
				data <= std_logic_vector(unsigned(data)+1);
				color <= std_logic_vector(unsigned(color)+1);
				SV <= clean2;
			 WHEN clean2 =>
			    mem_wr <= '0';
				if(color = "000") then color <= "001"; end if;
				if(x>screen_width-1) then 
				   x <= to_unsigned(0, x'LENGTH);
				   y <= y+1;
				   SV <= clean3;
				else 
				   SV <= clean0;
				end if;
			 WHEN clean3 =>
			    if(y > screen_height-1) then 
				   SV <= done;
				else 
				   SV <= clean0;
				end if;
			 WHEN done =>
			    null; 
			 WHEN OTHERS =>
			    SV <= clean0;
	      END CASE; 
	   END IF;
	END PROCESS;
 END ARCHITECTURE;