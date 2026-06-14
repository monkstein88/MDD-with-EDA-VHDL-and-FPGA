library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


ENTITY tb_pulse_delayer IS --- This has to be empty (in term of PORT), as the test bench is a Stimuli Driver for the Device Under Test (DUT) it envelops. Thus, it does not have an interface to the outside world.
GENERIC(
   TB_CLOCK_FREQ   : integer  := 50_000_000; -- Test Bench : FPGA clock
   TB_CLOCK_PERIOD : time     := 20 ns      -- Test Bench : FPGA clock - time period 
);
END ENTITY;


ARCHITECTURE testbench OF tb_pulse_delayer IS
   signal ARESET_N       : std_logic ;
   signal CLK50			 : std_logic	;
   signal KEY0	     : std_logic	;

   signal clk_ena		         : boolean   ;
	
	
	component pulse_delayer is -- Just expose the pins (external signals) that we are interested at monitoring.
	  generic(
	    CLOCK_FREQ   : integer   ;
       CLOCK_PERIOD : time         
	  );
	  port(
	    ARESET_N     : IN  STD_LOGIC;
	    CLOCK        : IN  STD_LOGIC;
       ENABLE        : in std_logic; 
        
       RISE_DLY_VAL  : in std_logic_vector(9 downto 0); 
		 FALL_DLY_VAL  : in std_logic_vector(9 downto 0); 
		
		PWM_IN        : in std_logic;
		PWM_OUT       : out std_logic   
	  );
	end component;
	
BEGIN

  -- Instantiate the component that is to be tested and tie it up.
  UUT : pulse_delayer
  GENERIC MAP(
    CLOCK_FREQ        => TB_CLOCK_FREQ,
    CLOCK_PERIOD      => TB_CLOCK_PERIOD
  )
  PORT MAP(
    ARESET_N => ARESET_N,
	 CLOCK    => CLK50,
	 ENABLE   => ENABLE,
	 RISE_DLY_VAL => RISE_DLY_VAL,
	 FALL_DLY_VAL => FALL_DLY_VAL,
	 PWM_IN   => PWM_In,
	 PWM_OUT  => PWM_Out
  );
  
  -- Generate the simulated 50 MHz system clock 
	clk50 <= not clk50 after TB_CLOCK_PERIOD/2 when clk_ena else '0';
	
  -- Start the simulation process	
	STIMULI_PROCESS : PROCESS
	BEGIN
	  -- Set initial values for the stimuli
	  clk_ena <= false;
	  ARESET_N <= '1';
	  ENABLE <= '1';
	  
	  PWM_In <= '0';
	  -- wait for some time
	  wait for 1 us;
	
	  -- enable clk and wait for 3 clk periods
	  clk_ena <= true;
	  wait for 1 us;
	  
	  PWM_In <= '1';
	  wait for 100 ns;
	  PWM_In <= '0';
	  wait for 200 ns;
	  PWM_In <= '1';
	  wait for 200 ns;
	  PWM_In <= '0';
	  wait for 500 ns;
	  PWM_In <= '1';
	  wait for 20 ns; -- TB_CLOCK_PERIOD
	  PWM_In <= '1';
	  wait for 20 ns; -- TB_CLOCK_PERIOD
	  PWM_In <= '0';
	  wait for 20 ns; -- TB_CLOCK_PERIOD
	  PWM_In <= '0';
	  wait for 2 us;
	  PWM_In <= '1';
	  wait for 2 us;
	  PWM_In <= '0';
	  wait for 2 us;
	  PWM_In <= '1';
	  wait for 2 us;
	  PWM_In <= '0';
	  wait for 5 us;
	  PWM_In <= '0';
	  wait for 5 us;
	  PWM_In <= '1';
	  wait for 5 us;
	  PWM_In <= '0';
	  wait for 5 us;
	  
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