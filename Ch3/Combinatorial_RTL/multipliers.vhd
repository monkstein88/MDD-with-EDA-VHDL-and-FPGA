-- Multipliers are not conisederd RTL components due to their complexity. Here
-- we are going to deal with array or parallel multipliers that do not need
-- multiple steps or cycles to complete their operation.
-- Altera's FPGAs come with built-in multipliers, each multiplier block consists
-- of two 9-bit multipliers and can be configured as one 18-bit multiplier.
-- The '*' operator invokes multiplier operations and for 'signed' or 'unsigned'
-- numbers


-- The following VHDL code shows the creation of an unsigned multiplier and a
-- signed multiplier. Conversion functions are used as before for the two
-- different versions of multipliers.
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY Mul_STD_8b IS
   PORT(
     X : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
     Y : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
     P : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
     Q : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
   );
END ENTITY;

ARCHITECTURE example OF Mul_STD_8b IS
BEGIN
    P <= STD_LOGIC_VECTOR(unsigned(X) * unsigned(Y));
    Q <= STD_LOGIC_VECTOR(signed(X) * signed(Y));
END ARCHITECTURE;
