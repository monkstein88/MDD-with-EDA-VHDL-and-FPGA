-- Create a 4-bit adder/subtracotr with signal nADD/SUB as the control.
-- The operation X - Y, is going to be performed as X + (-Y), this using
-- the 2nd complement on Y, which is bit inversion of Y , then adding 1.
-- The signal nADD/SUB is also fed to the original carry input to provide
-- the add '1' for the 2's complement.


LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Add_Sub_4b IS
   PORT(
     Add_Sub : IN  STD_LOGIC;
	   X       : IN  STD_LOGIC_VECTOR(3 downto 0);
	   Y       : IN  STD_LOGIC_VECTOR(3 downto 0);
	   S       : OUT STD_LOGIC_VECTOR(3 downto 0);
	   C3      : OUT STD_LOGIC
   );
END ENTITY;

ARCHITECTURE example OF Add_Sub_4b IS
   SIGNAL C0, C1, C2 : STD_LOGIC;
BEGIN
  -- Note that the 'xor' operation is declared/utilized directly in the PORT MAP
   fa0 : ENTITY work.FA PORT MAP(Add_Sub, X(0), Y(0) xor Add_Sub, S(0), C0);
   fa1 : ENTITY work.FA PORT MAP(C0     , X(1), Y(1) xor Add_Sub, S(1), C1);
   fa2 : ENTITY work.FA PORT MAP(C1     , X(2), Y(2) xor Add_Sub, S(2), C2);
   fa3 : ENTITY work.FA PORT MAP(C2     , X(3), Y(3) xor Add_Sub, S(3), C3);
END ARCHITECTURE;
