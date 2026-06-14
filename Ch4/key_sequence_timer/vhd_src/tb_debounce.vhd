library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


ENTITY tb_debounce IS --- This has to be empty (in term of PORT), as the test bench is a Stimuli Driver for the Device Under Test (DUT) it envelops. Thus, it does not have an interface to the outside world.
GENERIC(
   TB_CLOCK_FREQ   : integer  := 50_000_000; -- Test Bench : FPGA clock
   TB_CLOCK_PERIOD : time     := 20 ns      -- Test Bench : FPGA clock - time period 
);
END ENTITY;


ARCHITECTURE testbench OF tb_debounce IS
   signal areset_n   : std_logic ;
   signal clk50	     : std_logic ;
   signal key_in	 : std_logic ;
   signal key_out    : std_logic ;
   
   signal clk_ena    : boolean   ;
   
   component debounce is 
      generic(
        CLK_FREQ   : natural; 
        CLK_PERIOD : time; 
        DEB_TIME   : time 
	  );
      port(
	    pin    : IN  std_logic;
        output : OUT std_logic;
        clock  : IN  std_logic
      );
   end component;
   
BEGIN 

   UUT : debounce
    GENERIC MAP(
	  CLK_FREQ        => TB_CLOCK_FREQ,
	  CLK_PERIOD      => TB_CLOCK_PERIOD,
	  DEB_TIME          => 10 us
     )
     PORT MAP(
   	   pin      => key_in,
   	   output   => key_out,
   	   clock    => clk50
     );


-- Generate the simulated 50 MHz system clock 
	clk50 <= not clk50 after TB_CLOCK_PERIOD/2 when clk_ena else '0';
	
  -- Start the simulation process	
	STIMULI_PROCESS : PROCESS
	BEGIN
	  -- Set initial values for the stimuli
	  clk_ena <= false;

	  key_in <= '1';
	  -- wait for some time
	  wait for TB_CLOCK_PERIOD*100;
	
	  -- enable clk and wait for 3 clk periods
	  clk_ena <= true;
	  wait for TB_CLOCK_PERIOD*5000;


	  --- Execute a 1st press and release quickly
	  key_in <= '0';
	  wait for TB_CLOCK_PERIOD*5000;
	  key_in <= '1';
	  
	  
	  -- Wait for 1 second
	  wait for TB_CLOCK_PERIOD*5000;
	  
	  ---Then, execute a 2st press and release quickly
	  key_in <= '0';
	  wait for TB_CLOCK_PERIOD*5000;
	  key_in <= '1';
	  
	  
	  -- Disable clock
	  clk_ena <= false;
	  -- End the simulation 
	  wait;
	  
	  
	  -- RESULTS: 
	  --  - From the Modelsim diagrams - it seems that the produced delays for Rising and Falling edge, which are taking place , include + 3*CLOCK_PERIOD delay in addition to the desired value
	  --  - Also , signals (pulses) shorter in length  (period in HIGH state) than the desired Rise delay, are going to be filtered out.
	  --  - Everything looks OK and as expected - PASS.
	END PROCESS STIMULI_PROCESS;

END ARCHITECTURE;