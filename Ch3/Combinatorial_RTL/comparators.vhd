-- Comparators are important for making Boolan decisions. When comparing two
-- signals or numbers, there are six possible relations:
-- = , /= , > , >= , < , <=

-- Use WHEN-ELSE statements  to demonstrate the use of these six relations, this
-- is not really a useful circuit, it is just as an example.
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Comp_combinational IS
   PORT(
     X, Y, Z : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
     S       : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
     A, B    : IN  STD_LOGIC_VECTOR(3 DOWNTO 0)
   );
END ENTITY;

ARCHITECTURE example OF Comp_combinational IS
BEGIN
   S <= X      WHEN  A  = B ELSE
        Y      WHEN  A /= B ELSE
        Z      WHEN  A >  B ELSE
        not X  WHEN  A >= B ELSE
        not Y  WHEN  A <  B ELSE
        not Z  WHEN  A <= B ELSE
        X;
END ARCHITECTURE;

-- IF the output is registered (clocked circuit), we must use sequential VHDL
-- statmenets such as "IF-THEN" statements. Also clock and reset signals for
-- the registers.
ENTITY Comp_sequential IS
   PORT(
     X, Y, Z      : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
     S            : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
     A, B         : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
     clock, reset : IN  STD_LOGIC
   );
END ENTITY;

ARCHITECTURE example OF Comp_sequential IS
BEGIN

  Sequential_example : PROCESS(clock, reset)
  BEGIN
    IF(reset = '1') THEN
        S <= x"0";
    ELSIF(clock'event and clock = '1') THEN
      IF(A = B) THEN
        S <= X;
      ELSIF(A /= B) THEN
        S <= Y;
      ELSIF(A >  B) THEN
        S <= Z;
      ELSIF(A >= B) THEN
        S <= not X;
      ELSIF(A <  B) THEN
        S <= not Y;
      ELSIF(A <= B) THEN
        S <= not Z;
      ELSE
        S <= X;
      END IF;

    END IF;
  END PROCESS;

END ARCHITECTURE;
