LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

-- T2-digit BCD counter design. BCD treats a  4-bit binary number (or one hexadecimal digit)
-- as if tis a decimal digit. As such, we need to check when the digit is '9' , before we 
-- increment it and if so, we will artificially force the result to '0' instead of 0xA or 10.
-- n0 and n1 are both declared as "std_logic_vecto(3 downto 0) are used to represent the decimal digits.
ENTITY BCD_counter IS 
   PORT(
     CLOCK     : IN STD_LOGIC;
	 RESET    : IN STD_LOGIC;
     ENABLE    : IN STD_LOGIC;
	 n0, n1, n2, n3 : BUFFER UNSIGNED(3 downto 0)
   );
END ENTITY BCD_counter;


-- Also a gated clock scheme is used to include an "ENABLE" signal. The "BCD_counter" will count only when 
-- "ENABLE" = '1';

ARCHITECTURE alone OF BCD_Counter IS 
-- 
BEGIN 

   Running_Counter: PROCESS(CLOCK, RESET, ENABLE) IS
   --
   BEGIN
      IF(RESET = '1') THEN -- asynchronous reset, active high
         n0 <= b"0000";  -- (n0 - x 10 [msec])
		 n1 <= b"0000";  -- (n1 : x 100 [msec])
		 n2 <= b"0000";  -- (n2 : x 1 [sec])
		 n3 <= b"0000";  -- (n3 : x 10 [sec])
	  ELSIF( (CLOCK'event and CLOCK = '1') and ENABLE = '1') THEN 
	     If(n0 = b"1001") then -- when n0 = 9 , reset it to 0
	        n0 <= b"0000";
			If(n1 = b"1001" ) then -- when n1 = 9, reset n1 to 0
	            n1 <= b"0000";
				If(n2 = b"1001") then 
				    n2 <= b"0000";
					If(n3 = b"1001") then 
					   n3 <= b"0000";
					Else 
					   n3 <= n3 + 1;
					End If;
			    Else
                   n2 <= n2 + 1; -- when n1 /= 9, inc n1
                End If;				
			Else 
			   n1 <= n1 + 1; -- when n1 /= 9, inc n1
			End If;
	     Else 
		    n0 <= n0 + 1; -- when n0 /=9 ,inc n0
	     End if;
      END IF;
   END PROCESS;

END ARCHITECTURE alone;
