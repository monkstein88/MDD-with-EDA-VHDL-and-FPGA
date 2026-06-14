-- Registers are created whenever the assignment is conditioned by time. In other
-- wordsif the assignment of a value to a signal occurs inside the "process" and
-- within clock and reset structure mentioned above.
...
SIGNAL a, b  :  IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL c     :  OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
...
PROCESS(clock, reset)
BEGIN
  IF(reset='1') THEN
     c <= "0000";
  ELSIF(clock'event AND clock = '1') THEN
     c <= a and b; -- This is boolean bitwise logic (c, a and b are assumed 4-bit
                   -- ())
  END IF;
END PROCESS;

-- Register file is formed by a group of data registers, this is described as
-- an array of "std_logic_vector". The first step is ot create a new type and
-- then declare the signal that represents the entire register file as that
-- type. In the example, type "RF" registers file with four 4-bit registers.

ARCHITECTURE demo OF demo1 IS
  TYPE RF IS ARRAY (0 TO 3) OF STD_LOGIC_VECTOR(3 DOWNTO 0);
  SIGNAL R : RF;
BEGIN
  PROCESS(clock, reset)
  BEGIN
    IF(reset = '1') THEN
      r(0) <= "0000" ; r(1) <= "0000";
      r(2) <= "0000" ; r(3) <= "0000";
    ELSIF(clock'event AND clock = '1') THEN
      r(0) <= a;   r(1) <= b;
      r(2) <= c;   r(3) <= d;
    END IF;
  END PROCESS;
  w <= r(0); x <= r(1); y <= r(2); z <= r(3);
END ARCHITECTURE;
