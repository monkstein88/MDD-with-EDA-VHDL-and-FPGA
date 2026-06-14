
-- "case-when" statement can be used just like the "when-else" statemnt except 
-- that it is a sequential and must be inside process.
PROCESS(clock, reset)
BEGIN
   IF(reset = '1') THEN
      a <= "10";
   ELSIF(clock'event AND clock = '1')
      case S is 
	     when "100" => A <= "00";
		 when "010" => A <= "01";
		 when others => A <= "11";
      end case;
   END IF;
END PROCESS;


-- The "choice" in the case when can be expressed with "|", "to" and "downto".
-- The "|" is used to combine several choices into one as shown below:
PROCESS(clock, reset)
BEGIN
   IF(reset = '1) THEN
      a <= "00";
   ELSIF(clock'event and clock = '1') THEN
      case S is 
	     when "000"             => A <= "01";
		 when "001"|"010"|"100" => A <= "01";
		 when "011"|"101"|"110" => A <= "00";
		 when others            => A <= "11"; 
   END IF;
END PROCESS;