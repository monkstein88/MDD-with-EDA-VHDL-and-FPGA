LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

ENTITY ex7 IS 
   GENERIC(
     CLOCK_FREQ   : integer  := 50_000_000; -- DE10-Standard Board - CLK0P (50MHz) : FPGA clock :
     CLOCK_PERIOD : time     := 20.000ns   -- equivalent to FPGA clock - time period
   );
   PORT(
     CLOCK_50M : IN STD_LOGIC; -- (CLOCK_50)
     KEY      : IN STD_LOGIC_VECTOR(3 downto 0); -- KEY(0) - reset ;
	 SW       : IN STD_LOGIC_VECTOR(9 downto 0); -- SW(0) toggle swith for LED ON/OFF controll
     LED      : BUFFER STD_LOGIC_VECTOR(9 downto 0)
   );
END ENTITY;


ARCHITECTURE behav OF ex7 IS 
   type fsm_state is ( s1, s2, s3, s4);
   signal KEY_state : fsm_state := s1;
BEGIN

   LED_Control : PROCESS(KEY(0), CLOCK_50M) IS 
      variable counterON  : natural range 0 to 8 := 0;
	  variable counterOFF : natural range 0 to 8 := 0;
   BEGIN  
	  IF(KEY(0) = '0') THEN 
         KEY_state <= s1;
		 LED(0) <= '0';
		 counterON  := 0;
		 counterOFF := 0;
      ELSIF(RISING_EDGE(CLOCK_50M)) THEN 
         CASE(KEY_state) IS 
            WHEN s1 =>                            -- LED OFF  
               LED(0) <= '0';			
			   if(KEY(2) = '1') then  
				  KEY_state <= s2;
			   end if;
			WHEN s2 =>                            -- LED OFF 
			   if(KEY(2) = '0') then  
			      counterON := counterON + 1;
				  if(counterON < 3) then 				     
					 KEY_state <= s1;
				  else
				     counterON := 0;
				     KEY_state <= s3;
				  end if;
			   end if;
			WHEN s3 =>                           -- LED ON  
			    LED(0) <= '1';	
			   if(KEY(2) = '1') then  
				  KEY_state <= s4;
			   end if;
		    WHEN s4 =>                           -- LED ON
			   if(KEY(2) = '0') then  
			     counterOFF := counterOFF + 1;
				 if(counterOFF < 2) then 				 
					KEY_state <= s3;
				 else
				    counterOFF := 0;
				    KEY_state <= s1;
				 end if;
			   end if;		
			WHEN OTHERS =>   
			   KEY_state <= s1;
         END CASE;
      END IF;   
  END PROCESS;
END ARCHITECTURE;