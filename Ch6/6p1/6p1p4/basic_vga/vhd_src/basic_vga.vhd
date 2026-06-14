LIBRARY IEEE;
  USE IEEE.STD_LOGIC_1164.ALL;
  USE IEEE.NUMERIC_STD.ALL;

LIBRARY WORK; -- Use any libraries under "work" directory - the folder in which the current project resides.
  USE WORK.ALL;            -- (If any are available/found at all!)

-- BASIC VGA INTERFACE

-- FPGA: 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- We will not put all the pieces together nad present the designs of a basic VGA interface circuit. In addition ot the generation of horizontal 
-- and vertical timing and RGB signals, the interface will also provide the X and Y numbers indicating the current pixel coordinate on screen. 
-- In the next section, we will use this X and Y coordinates to test this basic VGA interface designs. The design below has clock and reset inputs 
-- and produces "VGA_HS", "VGA_VS", "BLANK" and "X" and "Y"  outputs. The "X" and "Y" are actually the internal horizontal and vertical counts.

ENTITY BASIC_VGA is
  PORT(
    CLOCK   : IN STD_LOGIC;
	RESET     : IN STD_LOGIC;
	VGA_HS    : OUT STD_LOGIC;
	VGA_VS    : OUT STD_LOGIC;
	BLANK     : OUT STD_LOGIC;
	X         : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
	Y         : OUT STD_LOGIC_VECTOR(8 DOWNTO 0)
  );
END ENTITY;


ARCHITECTURE arch_DE10STD_BASIC_VGA OF BASIC_VGA IS 
  signal pclock : std_logic;
BEGIN
  
  PROCESS(pclock, RESET) IS 
    variable hcount : integer range 0 to 800; -- |      c      |       d       |        a      |       b      | 
	                                          -- |0         639|640         655|656         751|752        799|
	variable vcount : integer range 0 to 525; -- |      vc     |      vd       |       va      |      vb      |
	                                          -- |0         479|480         489|490         491|492        524|
  BEGIN
    IF(RESET = '1') THEN
	  hcount := 0;
	  vcount := 0;
	  VGA_HS <= '1';
	  VGA_VS <= '1';
	  BLANK  <= '0';
	ELSIF(pclock'event and pclock = '1') THEN 
	  If(hcount >= 0 and hcount <= 639) and (vcount >= 0 and vcount <= 479) Then 
	    X <= std_logic_vector(to_unsigned(hcount,10));
		Y <= std_logic_vector(to_unsigned(vcount, 9));
	    BLANK <= '1'; -- don't blank the screen twhen in the zone 
	  Else 
	    BLANK <= '0'; -- blank the screen when not in range
	  End If;
	  
	  If(hcount = 799) Then 
	    hcount := 0;
		If(vcount = 524) Then 
		  vcount := 0;
		Else 
		  vcount := vcount + 1;
	    End If;
	  Else 
	    hcount := hcount + 1;
	  End If;
	  
	  If(hcount = 656) Then VGA_HS <= '0';
	  Elsif(hcount = 752) Then VGA_HS <= '1';
	  End If;
	  
	  If(vcount = 490) Then VGA_VS <= '0';
	  Elsif(vcount = 492) Then VGA_VS <= '1';
	  End If;
	  
	END IF;
	
  END PROCESS;
  
  VGA_PLL_inst : entity work.vga_pll port map(
    refclk => CLOCK,
	rst => RESET,
	outclk_0 => pclock
  );

END ARCHITECTURE;