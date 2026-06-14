-- Generic mapping

/*
	Another important mapping item in the component instantiation is the "generic map".
	This feature allows designers to construct parameterized components.
*/

-- In this example, the component "debounce" will accept a parameter called "CYCLES", which will
-- determine the number of cycles for the pushbutton (key) debounce delay.
clk_debounce : ENTITY work.debounce
  GENERIC MAP(CYCLES => 8)
  PORT MAP(pin => ps2clkd, clock => clock)
  ; 
  
 ----------------------- The content of the "debounce.vhd" ---------------------------
 LIBRARY IEEE;
 USE IEEE.STD_LOGIC_1164.ALL;
 
 ENTITY debounce IS
   GENERIC(
     CYCLES : natural := 8 -- This is the default value of cycles. 
   );
   PORT(
     pin    : IN std_logic;	 
	 output : OUT std_logic;
	 clock  : IN std_logic
   );
 END debounce;
 
 ARCHITECTURE debounce OF debounce IS
   signal shift : std_logic_vector (CYCLES-1 downto 0);
 BEGIN
 
   PROCESS(clock) IS
     variable is_zero : boolean;
	 variable is_one  : boolean; 
   BEGIN
     IF(clock'event and clock='1') THEN
	   shift <= shift(CYCLES-2 downto 0) & pin;
	   is_zero := true;
	   is_one  := true;
	   
	   FOR i IN (CYCLES-1) downto 0 LOOP
	     IF(shift(i) = '1') THEN
		   is_zero := false;
		 ELSIF(shift(i) = '0') THEN
		   is_one := false;
		 END IF;
	  END LOOP;
	  
	  IF(is_zero) THEN
        output <= '0';
      ELSIF(is_one) THEN
        output <= '1';
      ELSE
        output <= output;	  
	  END IF;	 
	 END IF;
   END PROCESS;
 
 END ARCHITECTURE debounce;