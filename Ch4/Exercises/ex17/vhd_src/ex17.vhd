LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

LIBRARY WORK;
USE WORK.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

-- Description: In the second design example, we will construct a simple stopwatch. 
-- A pushbutton, KEY[3] will be used as the control button and the 7-segment displays will 
-- show the time. For the DE1 and DE2-115 boards, the signal from KEY[3] will be fed through a 
-- debounce circuit. For the DE1-SoC (and DE10-Standard) boards, a debounce circuit had already 
-- been implemnted on board for all KEYS. We will utilize four 7-segment displays for this 
-- design. As such we assume thath the accruracty of the stopwatch is 10 [ms] such that the 
-- two high digitits indicate the seconds and the lower two digits are the 100 [ms] and 10 [ms], 
-- respectively. Thus, we have have a need for a clock generator block that produces 100 [Hz] clock,
-- "Clock_Gen" . The counting will be done in decimal , thus we will design a 4-digit BCD counter -
-- "BCD_counter" block.
-- The "Controller" is a FSM which detects the sequence of user input via the pushbutton and determine 
-- the action of the stopwatch

-- Note: "clock" and "reset" of the "BCD_counter", are different from those for the "Clock_Gen" 
-- and the "Controller" . are different

--                      +--------------------------------+
--    KEY[0] ---------->| reset                          |
--                      |         "Clock_gen"    clk_100 |--------+      
--    CLOCK_50M ------->| clock                          |        |
--                      +--------------------------------+        |       +--------------------------------+
--                                                                |       |                             n0 |------> |sevenseg| ---> HEX0
--                                                                +------>| clock                          |        
--                                                                        |                             n1 |------> |sevenseg| ---> HEX1
--                           +--------------------------------+           |         "BCD_counter"          |
--   KEY[0] ---------------->| reset                          |           |                             n2 |------> |sevenseg| ---> HEX2
--                           |                           brst |---------->| reset                          |
--   CLOCK_50M ------------->| clock    "Controller"          |           |                             n3 |------> |sevenseg| ---> HEX3
--                           |                            bgo |---------->| enable                         |
--  KEY[3] --->|debounce|--->| input                          |           +--------------------------------+
--                           +--------------------------------+

ENTITY ex17 IS 
   GENERIC(
     CLOCK_FREQ   : integer  := 50_000_000; -- DE10-Standard Board - CLK0P (50MHz) : FPGA clock :
     CLOCK_PERIOD : time     := 20.000ns   -- equivalent to FPGA clock - time period
   );
   PORT(
     CLOCK_50M : IN STD_LOGIC; -- (CLOCK_50M)
     KEY      : IN STD_LOGIC_VECTOR(3 downto 0); -- KEY(0) - reset ; KEY(1) - button
     HEX0     : OUT STD_LOGIC_VECTOR(6 downto 0); -- (HEX0) - n0 
	 HEX1     : OUT STD_LOGIC_VECTOR(6 downto 0); -- (HEX1) - n1
	 HEX2     : OUT STD_LOGIC_VECTOR(6 downto 0); -- (HEX2) - n2 
	 HEX3     : OUT STD_LOGIC_VECTOR(6 downto 0)  -- (HEX3) - n3 
   );
END ENTITY;

ARCHITECTURE struct_RTL OF ex17 IS 
   signal clk_100 : std_logic; -- internally generated 100 Hz
   signal n0, n1, n2, n3 : unsigned (3 downto 0); -- decimal digits 
   signal BCD_rst, BCD_go : std_logic; -- BCD_counter contro singals
BEGIN 
   -- We will use structured - component instantiation approach for this design. Connecting blocks representing according the
   display0 : entity work.sevenseg port map(std_logic_vector(n0), HEX0);
   display1 : entity work.sevenseg port map(std_logic_vector(n1), HEX1);
   display2 : entity work.sevenseg port map(std_logic_vector(n2), HEX2);
   display3 : entity work.sevenseg port map(std_logic_vector(n3), HEX3);
   CLK_100_generator : entity work.Clock_Gen port map(CLOCK_50 => CLOCK_50M, reset =>  KEY(0), clk_100 => clk_100);  
   BCD_counter_module : entity work.BCD_counter port map(CLOCK => clk_100, RESET => BCD_rst, ENABLE => BCD_go, n0 => n0, n1 => n1, n2 => n2, n3 => n3);
   Controller_module : entity work.Controller port map(RESET => KEY(0), clock =>  CLOCK_50M , input_ss => KEY(3), input_r => KEY(2) , bgo => BCD_go, brst => BCD_rst );
END ARCHITECTURE;
