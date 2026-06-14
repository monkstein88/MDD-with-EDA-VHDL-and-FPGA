-- Crearte the 4-bit adder, by instantiating the "FA" entity/component,
-- in the work directory

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Add4b IS
   PORT(
      Ci : IN   STD_LOGIC;
	  X  : IN   STD_LOGIC_VECTOR(3 downto 0);
	  Y  : IN   STD_LOGIC_VECTOR(3 downto 0);
	  S  : OUT  STD_LOGIC_VECTOR(3 downto 0);
	  C3 : OUT  STD_LOGIC
   );
END ENTITY;


ARCHITECTURE example of Add4b IS
   SIGNAL C0, C1, C2 : STD_LOGIC;
BEGIN
   fa0 : ENTITY work.FA PORT MAP(Ci, X(0), Y(0), S(0), C0);
   fa1 : ENTITY work.FA PORT MAP(C0, X(1), Y(1), S(1), C1);
   fa2 : ENTITY work.FA PORT MAP(C1, X(2), Y(2), S(2), C2);
   fa3 : ENTITY work.FA PORT MAP(C2, X(3), Y(3), S(3), C3);
END ARCHITECTURE;