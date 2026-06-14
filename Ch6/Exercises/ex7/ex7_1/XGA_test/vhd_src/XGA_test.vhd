-- FPGA: 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- Ex.4 Modify the "VGA.vhd" (either version) and the screen test circuit to fit the new SVGA or XGA resolution. HINT: the boundary conditions have changed and
-- the word lengths for "X" and "Y" may have to be increased.

-- Answer:
  -- For XGA (1024 x 768 @ 60Hz):
  --   Pixel clock (VGA_CLK) = 1024/c = 1024 / 15.8 [us] = 64.8 [MHz]
  --     a = 2.1  [us] * 64.8 [MHz] =  136 [-]
  --     b = 2.5  [us] * 64.8 [MHz] =  162 [-]
  --     c = 15.8 [us] * 64.8 [MHz] = 1024 [-]
  --     d = 0.4  [us] * 64.8 [MHz] =   26 [-]

  --     va  =   6 [-]
  --     vb  =  29 [-]
  --     vc  = 768 [-]
  --     vd  =   3 [-]

 -- BASIC XGA INTERFACE
LIBRARY IEEE;
  USE IEEE.STD_LOGIC_1164.ALL;
  USE IEEE.NUMERIC_STD.ALL;

LIBRARY WORK;   -- Use any libraries under "work" directory - the folder in which the current project resides.
  USE WORK.ALL; -- (If any are available/found at all!)


ENTITY XGA_test IS
  GENERIC(
    CLOCK_FREQ   : natural := 50_000_000;
    CLOCK_PERIOD : time := 20.000 ns;
    XGA_WIDTH    : natural := 1024;
    XGA_HEIGHT   : natural := 768;
    XGA_CLK_FREQ : natural := 40_000_000
  );
  PORT(
    CLOCK_50M : IN STD_LOGIC;
    KEY   : IN STD_LOGIC_VECTOR(3 downto 0);
    SW    : IN STD_LOGIC_VECTOR(9 downto 0);
    XGA_PCLK : BUFFER STD_LOGIC;
    XGA_R, XGA_G, XGA_B : OUT STD_LOGIC_VECTOR(7 downto 0);
    XGA_VS  : OUT STD_LOGIC;
    XGA_HS  : OUT STD_LOGIC;
    XGA_BLANK : OUT STD_LOGIC;
    X : OUT STD_LOGIC_VECTOR(10 DOWNTO 0); -- 11 bits - to cover the range 0 to 1347 (hcount)
    Y : OUT STD_LOGIC_VECTOR( 9 DOWNTO 0)  -- 10 bits - to cover the range 0 to 805 (vcount)
    );
END ENTITY;

ARCHITECTURE XGA_basic_rtl OF XGA_test IS
  ALIAS CLOCK : STD_LOGIC IS CLOCK_50M;
  ALIAS RESET_N : STD_LOGIC IS KEY(0);
BEGIN
  -- Combinatorial part
  XGA_R <= SW(9 downto 7) & "00000";
  XGA_G <= SW(6 downto 3) & "0000";
  XGA_B <= SW(2 downto 0) & "00000";

  -- XGA driver circuit
  XGA_driver : PROCESS(XGA_PCLK, RESET_N) IS
     variable hcount : natural range 0 to 1347; -- |      c      |       d       |        a      |       b      |
                                                -- |0        1023|1024       1049|1050       1185|1186      1347|
     variable vcount : natural range 0 to  805; -- |      vc     |      vd       |       va      |      vb      |
   	                                            -- |0         767|768         770|771         776|777        805|
  BEGIN
    IF(RESET_N = '0') THEN
       hcount := 0;
       vcount := 0;
       XGA_HS <= '1';
       XGA_VS <= '1';
       XGA_BLANK <= '1';
    ELSIF(RISING_EDGE(XGA_PCLK)) THEN

       IF( (hcount >= 0 and hcount <= XGA_WIDTH-1) and (vcount >= 0 and vcount <= XGA_HEIGHT-1) )THEN
          X <= std_logic_vector(to_unsigned(hcount, X'LENGTH));
          Y <= std_logic_vector(to_unsigned(vcount, Y'LENGTH));
          --XGA_BLANK <= '1';
       ELSE
          --XGA_BLANK <= '0';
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
         XGA_HS <= '0';
       ELSIF(hcount = 1186) THEN
         XGA_HS <= '1';
       END IF;
     -- XGA - Vertical sync signal handle
      IF(vcount = 771) THEN  -- Note we start the counting, from 0, for hcount with "c" segment
        XGA_VS <= '0';
      ELSIF(vcount = 777) THEN
        XGA_VS <= '1';
      END IF;

    END IF;
  END PROCESS;

   -- Instantiate the PLL , that will drive the pixel clock for XGA
  XGA_PLL_inst : entity work.xga_pll port map(
    refclk => CLOCK,
    rst    => not RESET_N,
    outclk_0 => XGA_PCLK
  );

END ARCHITECTURE;
