-- Counters are useful for keeping tally and acting as frequency dividers.
-- 4-bit binary counter example

ENTITY counter IS
  PORT(
    clock, reset : IN  STD_LOGIC;
    count        : BUFFER  STD_LOGIC_VECTOR(3 downto 0)
  );
END ENTITY;

ARCHITECTURE example OF counter IS
BEGIN
   Counter_Example : PROCESS(clock, reset)
   BEGIN
      IF(reset = '1') THEN
         count <= x"00";
      ELSIF(clock'event AND clock = '1') THEN
         count <= std_logic_vector(unsigned(count) + 1);
      END IF;
   END PROCESS;
END ARCHITECTURE;


-- Adding an Enable control signal to the counter, this is accomplished by
-- adding another layer of "IF" statement., but in hardware this is realized
-- by utilizing the existing "ENA" input to the register
ENTITY counter IS
  PORT(
    clock, reset : IN      STD_LOGIC;
    count        : BUFFER  STD_LOGIC_VECTOR(3 downto 0);
    enable       : IN      STD_LOGIC;
  );
END ENTITY;

ARCHITECTURE example OF counter IS
BEGIN
   Counter_Example : PROCESS(clock, reset)
   BEGIN
      IF(reset = '1') THEN
         count <= x"00";
      ELSIF(clock'event AND clock = '1') THEN
         IF(enable = '1') THEN
           count <= std_logic_vector(unsigned(count) + 1);
         END IF;
      END IF;
   END PROCESS;
END ARCHITECTURE;

-- The following example shows a two-level counter design. The first level is a
-- 20-bit counter defined by a variable called "loopcount". The second level is
-- a -4bit counter via a signal called "count" which will count once only when
-- "loopcount" has reached 999999 and is about to go back to 0.

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY counter IS
  PORT(
    clock : IN std_logic;
    reset : IN std_logic;
    count : BUFFER std_logic_vector(3 downto 0)
  );
END ENTITY;

ARCHITECTURE example OF counter IS
BEGIN

  Counter1 : PROCESS(clock, reset)
    variable loopcount : integer range 0 to 1000000;
  BEGIN
    if(reset = '1') then
      loopcount := 0;
      count <= "0000";
    elsif(clock'event AND clock '1') then
      if(loopcount = 999999) then
        loopcount := 0;
        count <= std_logic_vector(unsigned(count) + 1);
    end if;
  END PROCESS;

END ARCHITECTURE;

-- In the below example, we will use the code from the above example, but with
-- utilizing some of the DE1, DE1-SoC or DE2-115 on board switch inputs
-- Counter design with external inputs as increments
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY counter IS
  PORT(
    clock : IN STD_LOGIC;
    reset : IN STD_LOGIC;
    count : BUFFER STD_LOGIC_VECTOR(3 downto 0)
  );
END ENTITY;

ARCHITECTURE example OF counter IS
BEGIN

  Counter2 : PROCESS(clock, reset)
    VARIABLE loopcount : INTEGER range 0 to 1000000;
  BEGIN
    if(reset = '1') then
      loopcount := 0;
      count <= "0000";
    elsif(clock'event AND clock='1') then
      loopcount := loopcount + to_integer(unsigned(SW(7 downto 0)));
    end if;
  END PROCESS;

END ARCHITECTURE;
