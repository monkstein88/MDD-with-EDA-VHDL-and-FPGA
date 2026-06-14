-- In this example, the component "debounce" will accept a parameter called "CYCLES", which will
-- determine the number of cycles for the pushbutton (key) debounce delay.
LIBRARY IEEE;
USE IEEE.std_logic_1164.ALL;


ENTITY debounce IS 
GENERIC(
   ---    Necessary parameters to be stated/set to intantiate and configure this component properly    --- 
   CLK_FREQ  : natural := 50_000_000; -- This is default (expected) input clock frequency  - 20 ns (for 50 MHz clock).
   CLK_PERIOD : time := 20 ns; -- This is default (expected)  input clock period  - 20 ns (for 50 MHz clock).
   DEB_TIME  : time := 10 us -- This is default (desired) debounce filter time - 10 us. 
);
PORT(
   pin    : IN  std_logic;
   output : OUT std_logic;
   clock  : IN  std_logic
);
END ENTITY;


ARCHITECTURE RTL of debounce IS 
   constant DEB_CYCLES : natural := DEB_TIME/CLK_PERIOD;
   signal shift : std_logic_vector (DEB_CYCLES-1 downto 0);
   signal init_state : boolean := true;  
   signal output_deb : std_logic;
BEGIN 

   -- Combinational statement - takes care of the very initial state, just as the circuit is turned ON and there is still not established state. 
   -- So, in the very initial state (till the very first clock cycle takes place), just propagate the input to the output directly. After the first
  output <= 
          pin WHEN (init_state = true) ELSE 
          output_deb;
  
  -- Sequential Process - handling the debouncing
   Process(clock) is 
      variable is_HIGH : boolean;
	  variable is_LOW  : boolean;
   Begin  
      if(rising_edge(clock)) then 
	     if(init_state = false) then 
		    shift <= shift(DEB_CYCLES-2 downto 0) & pin;
	     else 
		    shift <= (others => pin); -- Assume the pin input state ...
		 end if;
		 is_HIGH := true;
		 is_LOW  := true;
		
		 for i in (DEB_CYCLES-1) downto 0 loop 
		    if(shift(i) = '1') then 
		       is_LOW := false;
		    elsif(shift(i) = '0') then 
		       is_HIGH := false;
		    end if;
		 end loop;
	     
		 --  in the very initial state , just propagate the input to the output directly. 
	     if(init_state = true) then 
		    output_deb <= pin;
			init_state <= false;
		 else -- then, after the first iteration is established, go ahead with the proper debouncing
	        if(is_LOW) then 
		       output_deb <= '0';
	        elsif(is_HIGH) then 
		       output_deb <= '1';
		    end if;
	     end if;
	  end if;
   End Process;
   
END ARCHITECTURE;
