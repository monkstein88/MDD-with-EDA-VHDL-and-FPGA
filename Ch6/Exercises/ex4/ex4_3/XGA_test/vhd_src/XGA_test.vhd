-- BASIC XGA TEST
LIBRARY IEEE;
 USE IEEE.STD_LOGIC_1164.ALL;
 USE IEEE.NUMERIC_STD.ALL;

 LIBRARY WORK; -- Use any libraries under "work" directory - the folder in which the current project resides.
   USE WORK.ALL;            -- (If any are available/found at all!)

-- The XGA interface with Video RAM constructed in the previous section directly outputs the "XGA_R", "XGA_G" and "XGA_B" to the DE boards's XGA support hardware. In 
-- this section, we will design a circuit to perform a screen test using this new XGA interface design. The functional block diagram of this test circuit is shown 
-- below. A clock gneerator is used to generate a "slow_clock" to move the "ball" similar to that in the previous screen test example. In this version, we will use 
-- a two-level counter with switches inputs to control the frequency of the signal "slow_clock". Instead of receiving the 'X' and 'Y' from the VGA interface, the FSM 
-- "main" will generate its own 'X' and 'Y' and use it as the memory address to write to the Video RAM.
--
--                                                                                      +--------------------------------------+
--                                                                                      |                                      |
-- Key(0) ------------*---------------------------------------------------------------->|            XGA Interface             |-------------------------------> XGA_HS
--                    |                                                                 |            with Video RAM            |-------------------------------> XGA_VS
-- CLOCK_50M ----*----+---------------------------------------------------------------->|             (XGA_mem.vhd)            |-------------------------------> XGA_PCLK
--               |    |                                                                 |                                      |-------------------------------> XGA_BLANK
--               |    |    +---------------------+   9                                  |                                      |
--               |    |    |                  mY |---/---->|             19    mem_addr |                                      |-----------------/-------------> XGA_R
--               |    *--->|      Move_X_Y       |         |-------------/------------->|                                      |                 8
--               |    |    |                  mX |---/---->|                            |                                      |-----------------/-------------> XGA_G
--               *----+--->|                     |   10                          mem_wr |                                      |                 8
--               |    |    +---------------------+                        '1' --------->|                                      |-----------------/-------------> XGA_B
--               |    |                ^                                                |                                      |                 8
--               |    |                |                                         mem_in |                                      |
--  SW(9:7) -----+----+----------------+----------------------------------------------->|                                      |
--               |    |                |                                                |                                      |
--               |    |                |                                                +--------------------------------------+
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
--                                                          Functional block diagram of the bouncing ball example circuit - XGA_test.vhd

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
  SIGNAL mclock : STD_LOGIC ;  -- move clock that will be utilized for moving the pixel
  SIGNAL mx     : UNSIGNED(9 DOWNTO 0);
  SIGNAL my     : UNSIGNED(8 DOWNTO 0);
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
	  MEM_ADDR  => std_logic_vector(my) & std_logic_vector(mx),
	  MEM_IN    => SW(9 downto 7),
	  MEM_WR    => '1',
	  MEM_OUT   => open  
   );
	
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
   
  -- This process moves the object down-right diagonally, each "mclock" cycle, by one pixel position (both on X and Y)
  move_x_y : PROCESS(mclock, RESET_N) IS
  -- ...
  BEGIN
    IF(RESET_N = '0') THEN
      mx <= to_unsigned(0, mx'LENGTH);
      my <= to_unsigned(0, my'LENGTH);
    ELSIF(RISING_EDGE(mclock)) THEN
      IF(mx < to_unsigned(XGA_WIDTH/2-1, mx'LENGTH)) THEN
        mx <= mx + 1;
      ELSE
        mx <= to_unsigned(0, mx'LENGTH);
      END IF;
      IF(my < to_unsigned(XGA_HEIGHT/2-1, my'LENGTH)) THEN
        my <= my + 1;
      ELSE
        my <= to_unsigned(0, my'LENGTH);
      END IF;
    END IF;
  END PROCESS;
END ARCHITECTURE;
