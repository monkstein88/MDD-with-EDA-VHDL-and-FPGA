-- BASIC XGA TEST
LIBRARY IEEE;
 USE IEEE.STD_LOGIC_1164.ALL;
 USE IEEE.NUMERIC_STD.ALL;

 LIBRARY WORK; -- Use any libraries under "work" directory - the folder in which the current project resides.
   USE WORK.ALL;            -- (If any are available/found at all!)

   -- In this section, we will design a test circuit to verify the VGA basic interface design. The horizontal and vertical syncrhonization signals can be verified
   -- by the video monitor. When the synchronization signals are generated correctly, the video monitor will report the correct screen resolution and refresh rate.
   -- The test circuit will also verify that the RGB signals are generated correctly and that the pixel timing is correct. By pixel timing, we mean that when
   -- "hcount" = 0 and "vcount" = 0, the RGB signal we send at this time will decide the color of the upper leftomost pixel on the screen. Similarly, when "hcount" =
   -- 1023 and "vcount" = 767, the RGB signals decide the color of the pixel on the lower rightmost corner of the screen.

   -- The figure below shows the functional block diagram of the screen test circuit. The idea is to generate a low frequency periodic signal called "mclock" using a
   -- counter. This "mclock" is then used for two counters: "mx" and "my". Since the screen resolution is 1024 x 768, "mx" is a modulo-1024 counter and "my" is a
   -- modulo-768 counter. The "X" and "Y" converted from the "hcount" and "vcount" will be converted again to "sx" and "sy" before they are compared to "mx" and "my",
   -- respectively. When "sx = mx AND sy = my", the RGB signals will be send. Otherwose. the RGB signals are all '0's. The circuit shown below is for DE10-Standard board.
   -- The actual color of the pixel will be decided by the "SWR", "SWG" and "SWB".
   -- For the DE10-Standard board - the number of SW will play a role - we have 10 toggle switches SW(9 downto 0) on the DE10-Standard board:
   -- SWR = SW(9 downto 7) && "00000" (3 -bit)
   -- SWG = SW(6 downto 3) && "0000"  (4 -bit)
   -- SWB = SW(2 downto 0) && "00000" (3 -bit)
   --
   --
   --                            +----------------+
   --                            |  XGA interface |----------------------------------------------------------------------------------------------> XGA_HS
   --   KEY(0) --------------*-->|                |----------------------------------------------------------------------------------------------> XGA_VS
   --                        |   |                |----------------------------------------------------------------------------------------------> XGA_CLK
   --                        |   |   (XGA.vhd)    |----------------------------------------------------------------------------------------------> XGA_BLANK_N
   --  CLOCK_50M --------*---|-->|                |---------------------------------------------------/----+
   --                    |   |   |                |----------------------------------------/----+          |
   --                    |   |   +----------------+                                             |  x -> sx |
   --                    |   |                                                          y -> sy |          |                                         +-----------+
   --                    |   *------------------------------+                                   |          |                            +----------->|           |
   --                    |   |                              |                                   |          v                            |            | AND gate  |---/--> XGA_R
   --                    |   |        +----------------+    |      +----------------+  mx       |        +---+     +----------------+   |  SWR---/-->|           |   8
   --                    |   |        |                |    |      |                |--/--------|--------| = |-----|                |---+        8   +-----------+
   --                    |   +------->|                |    +----->|                |           |        +---+     |                |                +-----------+
   --                    |            |   move_clock   |           |    Move_X_Y    |           v                  |    AND gate    |--------------->|           |
   --                    +----------->|                |---------->|                |  my     +---+                |                |                | AND gate  |---/--> XGA_G
   --                                 |                |  mclock   |                |--/----->| = |----------------|                |---+  SWG---/-->|           |   8
   --                                 +----------------+           +----------------+         +---+                +----------------+   |        8   +-----------+
   --                                                                                                                                   |            +-----------+
   --                                                                                                                                   +----------->|           |
   --                                                                                                                                                | AND gate  |---/--> XGA_B
   --                              Functional Block Diagram of VGA interface screen test circuit                                           SWB---/-->|           |   8
   --                                                                                                                                            8   +-----------+
   --
   --
   -- The DE10-Standard board hardware supports:
   --   - "XGA_HS" signal (that goes directly to the video monitor)
   --   - "XGA_VS" signal (that goes directly to the video monitor)
   --   - 3 x 8-bit color signals (XGA_R, XGA_G, XGA_B) that go into ADV7123 chip
   --   - "XGA_CLK", "XGA_BLANK_N" and "XGA_SYNC_N", which are required and go into the ADV7123 chip.
   --     ("XGA_SYNC_N" signal is the compisite synchronization signal and we may ignore it.)
   --     ("XGA_CLK" is the pixel clock and "XGA_BLANK_N"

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
     XGA_R, XGA_G, XGA_B : OUT STD_LOGIC_VECTOR(7 downto 0);
     XGA_PCLK : BUFFER STD_LOGIC;
     XGA_BLANK : OUT STD_LOGIC;
     XGA_HS : OUT STD_LOGIC;
     XGA_VS : OUT STD_LOGIC
   );
END ENTITY;

ARCHITECTURE XGA_test_rtl OF XGA_test IS
  -- Components declaration:
  COMPONENT XGA
    PORT(
      RESET : IN STD_LOGIC;
      CLOCK : IN STD_LOGIC;
      XGA_PCLK : BUFFER STD_LOGIC;
      XGA_VS  : OUT STD_LOGIC;
      XGA_HS  : OUT STD_LOGIC;
      XGA_BLANK : OUT STD_LOGIC;
      X : OUT STD_LOGIC_VECTOR(10 DOWNTO 0);
      Y : OUT STD_LOGIC_VECTOR( 9 DOWNTO 0)
    );
  END COMPONENT XGA;
  -- Alias declaration:
  ALIAS CLOCK   : STD_LOGIC IS CLOCK_50M;
  ALIAS RESET_N : STD_LOGIC IS KEY(0);
  -- Constants declaration:
  -- ...
  -- Signal declaration:
  SIGNAL mclock : STD_LOGIC := '0';  -- move clock that will be utilized for moving the pixel
  SIGNAL x : STD_LOGIC_VECTOR(10 DOWNTO 0);
  SIGNAL mx, sx : UNSIGNED(10 DOWNTO 0);
  SIGNAL y : STD_LOGIC_VECTOR(9 DOWNTO 0);
  SIGNAL my, sy : UNSIGNED(9 DOWNTO 0);
BEGIN
   -- Instantiate and wire the "XGA.vhd" component
   XGA_Interface : XGA
    -- generic map(
    --   CLOCK_FREQ => EXT_CLK_FREQ,
    --   CLOCK_PERIOD => EXT_CLK_PERIOD
    -- )
     port map(
       RESET => not RESET_N,
       CLOCK => CLOCK,
       XGA_PCLK => XGA_PCLK,
       XGA_VS => XGA_VS,
       XGA_HS => XGA_HS,
       XGA_BLANK => XGA_BLANK,
       X => x,
       Y => y
     );

   -- Combinatorial (concurrent) statements
   sx <= unsigned(x);   sy <= unsigned(y);

   XGA_R <= SW(9 downto 7) & "00000" WHEN ((mx = sx) and (my = sy))
                                      ELSE (others => '0');
   XGA_G <= SW(6 downto 3) & "0000" WHEN ((mx = sx) and (my = sy))
                                     ELSE (others => '0');
   XGA_B <= SW(2 downto 0) & "00000" WHEN ((mx = sx) and (my = sy))
                                      ELSE (others => '0');
  
   -- This process creates a slower clock, for moving the object.
   move_clock : PROCESS(CLOCK,RESET_N ) IS
      variable loopcount : natural range 0 to 2_000_000;
   BEGIN
     IF(RESET_N = '0') THEN
        loopcount := 0;
        mclock <= '0';
     ELSIF(RISING_EDGE(CLOCK)) THEN
        IF(loopcount < 2_000_000) THEN
          loopcount := loopcount +1;
        ELSE
          loopcount := 0;
          mclock <= not mclock;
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
      IF(mx < to_unsigned(XGA_WIDTH, mx'LENGTH)) THEN
        mx <= mx + 1;
      ELSE
        mx <= to_unsigned(0, mx'LENGTH);
      END IF;
      IF(my < to_unsigned(XGA_HEIGHT, my'LENGTH)) THEN
        my <= my + 1;
      ELSE
        my <= to_unsigned(0, my'LENGTH);
      END IF;
    END IF;
  END PROCESS;
END ARCHITECTURE;
