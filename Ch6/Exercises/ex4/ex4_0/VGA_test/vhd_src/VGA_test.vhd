LIBRARY IEEE;
  USE IEEE.STD_LOGIC_1164.ALL;
  USE IEEE.NUMERIC_STD.ALL;

LIBRARY WORK; -- Use any libraries under "work" directory - the folder in which the current project resides.
  USE WORK.ALL;            -- (If any are available/found at all!)

-- BASIC VGA INTERFACE

-- FPGA: 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- We will not put all the pieces together and present the designs of a basic VGA interface circuit. This is the basic timing circuit designed to 
-- produce the correct horizontal and vertical synchronization signals as the VGA standard requires. In addition to the generation of horizontal 
-- and vertical timing and RGB signals, the interface will also provide the X and Y numbers indicating the current pixel coordinate on screen. 
-- In the next section, we will use this X and Y coordinates to test this basic VGA interface designs. The design below has clock and reset inputs 
-- and produces "VGA_HS", "VGA_VS", "BLANK" and "X" and "Y" outputs. The "X" and "Y" are actually the internal horizontal and vertical counts.

-- In the DE10-STANDARD version, "VGA_basic" has the "pclock" as an additional output. This is because the ADV7123 IC requires the pixel clock input. 
-- Since "pclock" is generated and also used internally, we must define its mode as "buffer" not "out".
-- For the DE10-STANDARD version of "VGA.vhd" (a.k.a vga_basic.vhd) is alsomst indentical to that for the DE2-115. Except that the PLL is no longer 
-- created as a megafunction: "ALTPLL". 

ENTITY VGA_test is
  PORT(
   CLOCK_50M : IN STD_LOGIC;
   KEY       : IN STD_LOGIC_VECTOR(3 downto 0);
   SW        : IN STD_LOGIC_VECTOR(9 downto 0);
   VGA_R, VGA_G, VGA_B : OUT STD_LOGIC_VECTOR(7 downto 0);
   VGA_CLK : BUFFER STD_LOGIC;
   VGA_BLANK_N : OUT STD_LOGIC;
   VGA_HS : OUT STD_LOGIC;
   VGA_VS : OUT STD_LOGIC;
   X      : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
   Y      : OUT STD_LOGIC_VECTOR(8 DOWNTO 0)
  );
END ENTITY;

ARCHITECTURE behav_DE10STD_VGA OF VGA_test IS 
   ALIAS RESET_N : STD_LOGIC IS KEY(0);
BEGIN
  
  VGA_R <= SW(9 downto 7) & "00000";
                                     
  VGA_G <= SW(6 downto 3) & "0000"; 
                                   
  VGA_B <= SW(2 downto 0) & "00000";
  
  PROCESS(VGA_CLK, RESET_N) IS 
    variable hcount : integer range 0 to 800; -- |      c      |       d       |        a      |       b      | 
	                                          -- |0         639|640         655|656         751|752        799|
	variable vcount : integer range 0 to 525; -- |      vc     |      vd       |       va      |      vb      |
	                                          -- |0         479|480         489|490         491|492        524|
  BEGIN
    IF(RESET_N = '0') THEN
	  hcount := 0;
	  vcount := 0;
	  VGA_HS <= '1';
	  VGA_VS <= '1';
	  VGA_BLANK_N  <= '0';
	ELSIF(VGA_CLK'event and VGA_CLK = '1') THEN 
	  If(hcount >= 0 and hcount <= 639) and (vcount >= 0 and vcount <= 479) Then 
	    X <= std_logic_vector(to_unsigned(hcount,10));
		Y <= std_logic_vector(to_unsigned(vcount, 9));
	    VGA_BLANK_N <= '1'; -- don't blank the screen twhen in the zone 
	  Else 
	    VGA_BLANK_N <= '0'; -- blank the screen when not in range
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
    refclk   => CLOCK_50M, -- input clock 50 MHz
	rst      => not RESET_N, 
	outclk_0 => VGA_CLK -- output clock 25.20 MHz
  );

END ARCHITECTURE;