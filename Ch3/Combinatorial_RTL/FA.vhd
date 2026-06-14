-- When a group of wires or signals is treated as a number, we may perform
-- arithmetic operations on them. The most basic arithmetic block is an 
-- adder, and the most basic one is a one-bit full adder (FA)
-- S = X xor Y xor Cin
-- Cout = X*Y + X*Cin + Y*Cin

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY FA is 
  PORT(
    Ci : IN STD_LOGIC;
	X  : IN STD_LOGIC;
	Y  : IN STD_LOGIC;
	S  : OUT STD_LOGIC;
	Co : OUT STD_LOGIC;
  );
END ENTITY;

ARCHITECTURE EX1 OF FA is 
BEGIN
   S  <= X xor Y xor Ci;   
   Co <= (X and Y) + (X and Ci) + (Y and Ci);
END ARCHITECTURE;
