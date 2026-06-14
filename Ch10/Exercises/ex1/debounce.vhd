-- In this example, the component "debounce" will accept a parameter called "CYCLES", which will
-- determine the number of cycles for the pushbutton (key) debounce delay.
LIBRARY IEEE;
USE IEEE.std_logic_1164.ALL;


ENTITY debounce IS 
GENERIC(
   ---    Necessary parameters to be stated/set to intantiate and configure this component properly    --- 
   CYCLES : natural := 2; -- (default = 2)
);
PORT(
   pin    : IN  std_logic;
   output : OUT std_logic;
   clock  : IN  std_logic
);
END ENTITY;


ARCHITECTURE RTL of debounce IS 
   signal shift : std_logic_vector (CYCLES-1 downto 0);
BEGIN 
  DEBOUNCE_CHECK : assert (CYCLES <= 16) 
     report "Debouncer's maximum allowed number for 'CYCLES' is limited to 16!\n\r"; 
	 severity warning;
	 
  PROCESS(clock) IS 
     variable is_zero : boolean; 
     variable is_one  : boolean;
  BEGIN 
     If(clock'event and clock = '1') Then 
        shift <= shift(CYCLES-2 downto 0) & pin; 
        is_zero := true;
        is_one  := true; 
        For i In CYCLES-1 downto 0 Loop 
           if(shift(i) = '1') then 
              is_zero := false; 
           elsif(shift(i) = '0') then 
              is_one  := false; 
           end if;
        End Loop;
        
        If(is_zero) Then 
           output <= '0'; 
        Else 
           output <= '1';
        End If; 
     End If; 
  END PROCESS;
  
END ARCHITECTURE;
