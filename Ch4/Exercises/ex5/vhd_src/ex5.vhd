LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

ENTITY ex5 IS 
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


ARCHITECTURE behav OF ex5 IS 
   type fsm_state is ( s1_ledOFF, s2, s3, s4_ledON, s5, s6, s7_ledblink);
   signal SW_state : fsm_state := s1_ledOFF;
   signal SW_db : std_logic_vector(1 downto 0) := "00";
BEGIN

   SW_DEB_GEN: FOR i IN 0 TO 1 GENERATE
     -- Intantiate the debounce component
    SW_debouncer : entity work.debounce 
    generic map(
      CLK_FREQ => CLOCK_FREQ,
	  CLK_PERIOD => CLOCK_PERIOD,
	  DEB_TIME => 10us  -- This is the debounce time we desire and can adjust
    )
    port map(
      pin => SW(i),
      output => SW_db(i),
      clock => CLOCK_50M
    );
  END GENERATE SW_DEB_GEN;
 
   LED_Control : PROCESS(KEY(0), CLOCK_50M) IS 
      variable loopcounter : natural range 0 to CLOCK_FREQ := 0;
   BEGIN  
	  IF(KEY(0) = '0') THEN 
         SW_state <= s1_ledOFF;
		 LED(0) <= '0';
		 loopcounter := 0;
      ELSIF(RISING_EDGE(CLOCK_50M)) THEN 
         CASE(SW_state) IS 
            WHEN s1_ledOFF =>                    -- LED OFF  
               LED(0) <= '0';			
			   if(SW_db(1 downto 0) = "01") then  
				  SW_state <= s2;
			   end if;
			WHEN s2 =>                            -- LED OFF 
			   if(SW_db(1 downto 0) = "01") then  
			      SW_state <= s2;
			   elsif((SW_db(1 downto 0) = "11") ) then 
			      SW_state <= s3;
			   else 
			       SW_state <= s1_ledOFF;
			   end if;
			WHEN s3 =>                             -- LED OFF  
			   if(SW_db(1 downto 0) = "11") then  
			      SW_state <= s3;
			   elsif((SW_db(1 downto 0) = "10") ) then 
			      SW_state <= s4_ledON;
			   else 
			       SW_state <= s1_ledOFF;
			   end if;
		    WHEN s4_ledON =>                       -- LED ON
			   LED(0) <= '1';
			   if((SW_db(1 downto 0) = "11") ) then 
			      SW_state <= s5;
			   end if;
			WHEN s5 =>                            -- LED ON
			   if(SW_db(1 downto 0) = "11") then  
			      SW_state <= s5;
			   elsif((SW_db(1 downto 0) = "01") ) then 
			      SW_state <= s6;
			   else 
			      SW_state <= s4_ledON;
			   end if;
			WHEN s6 =>                           -- LED ON
			   if(SW_db(1 downto 0) = "01") then  
			      SW_state <= s6;
			   elsif((SW_db(1 downto 0) = "00") ) then 
			      SW_state <= s7_ledBlink;
			   else 
			      SW_state <= s4_ledON;
			   end if;    
			WHEN s7_ledBlink =>      -- Blink twice
			    if(loopcounter < (1*(CLOCK_FREQ/4)))then 
			       LED(0) <= '0';
 				   loopcounter := loopcounter + 1;
			    elsif(loopcounter < (2*(CLOCK_FREQ/4)))then 
				   LED(0) <= '1';
 				   loopcounter := loopcounter + 1;
				elsif(loopcounter < (3*(CLOCK_FREQ/4)))then 
				   LED(0) <= '0';
				   loopcounter := loopcounter + 1;
				elsif(loopcounter < (4*(CLOCK_FREQ/4)))then 
				   LED(0) <= '1';
				   loopcounter := loopcounter + 1; 
			    else 
				   SW_state <= s1_ledOFF;
				   loopcounter := 0;
				end if;
			WHEN OTHERS =>   
			   SW_state <= s1_ledOFF;
         END CASE;
      END IF;   
  END PROCESS;
END ARCHITECTURE;