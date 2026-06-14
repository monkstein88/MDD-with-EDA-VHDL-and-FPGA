--- Sequential process statement ---
PROCESS (a) IS -- This is a process that tries to implement a combinatorial circuit

BEGIN
   IF(a="00") THEN
      b <= "0010";
   ELSIF(a = "01") THEN
      b <= "1001";
   ELSIF(a = "10") THEN 
      b <= "0101";
   ELSE
      b <= "1111";
   END IF;
END PROCESS;