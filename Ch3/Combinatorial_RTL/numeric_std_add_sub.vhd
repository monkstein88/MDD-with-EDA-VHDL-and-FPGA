-- Example the IEEE.NUMERIC_STD library  functions for addition '+' and substraction '-'.
-- Note that NUMERIC_STD supports only "signed" , "unsigned" or "integer" data types.

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY Add_Sub_STD_4b IS
 PORT(
   Add_Sub : IN  STD_LOGIC;
   X       : IN  UNSIGNED(3 DOWNTO 0);
   Y       : IN  UNSIGNED(3 DOWNTO 0);
   S       : OUT UNSIGNED(3 DOWNTO 0);
 );
END ENTITY;

ARCHITECTURE example OF Add_Sub_STD_4b IS
BEGIN
   S <= (X + Y) WHEN Add_Sub = '1' ELSE
        (X - Y);
END ARCHITECTURE example;

-- The following VHDL code show another posssible way to use numeric_std, where
-- signals X, Y, S are defined as std_logic_vector. A conversion function is 
-- used to convert X and Y from "std_logic_vector" to "signed" for the + function.
-- And then another function to convert back from "signed" to "std_logic_vector".

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY Add_Sub_STD_4b IS
 PORT(
   Add_Sub : IN   STD_LOGIC;
   X       : IN   STD_LOGIC_VECTOR(3 DOWNTO 0);
   Y       : IN   STD_LOGIC_VECTOR(3 DOWNTO 0);
   S       : OUT  STD_LOGIC_VECTOR(3 DOWNTO 0)
 );
END ENTITY;


ARCHITECTURE example OF Add_Sub_STD_4b IS
BEGIN
 S <= std_logic_vector(signed(X) + signed(Y)) WHEN Add_Sub = '0' ELSE
      std_logic_vector(signed(X) - signed(Y));
END ARCHITECTURE;


-- This example shows the use of Altera's (Intel's) LPM (library of parameterized module).
-- Here we demonstrate another way to instantiate component: first declare the component 
-- in the ARCHITECTURE body before "BEGIN",  and then (after "begin) use the PORT MAP to
-- the wirings. Note inclusion of "LIBRARY lpm" and "USE lpm.all" to access Altera's (Intel's)
-- components - in this case "LPM_ADD_SUB"
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

LIBRARY LPM;
USE LPM.ALL;

ENTITY Add_Sub_LPM_4b IS
 PORT(
   Add_Sub  : IN   STD_LOGIC;
   X        : IN   STD_LOGIC_VECTOR(3 DOWNTO 0);
   Y        : IN   STD_LOGIC_VECTOR(3 DOWNTO 0);
   S        : OUT  STD_LOGIC_VECTOR(3 DOWNTO 0);
   C3       : OUT  STD_LOGIC
 );
END ENTITY;

ARCHITECTURE example OF Add_Sub_LPM_4b IS
  
  COMPONENT lpm_add_sub
  GENERIC(
    lpm_direction     :  STRING;
	lpm_hint          :  STRING;
	lpm_represenation :  STRING;
	lpm_type          :  STRING;
	lpm_width         :  NATURAL
  );
  PORT(
    dataa             : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
    add_sub           : IN  STD_LOGIC;
    datab             : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
    cout              : OUT STD_LOGIC;
    result            : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)	
  );
  END COMPONENT;
  
BEGIN
  -- 4-bit adder/substractor using Altera's "LPM_ADD_SUB" component.
  lpm_add_sub_component : lpm_add_sub 
  GENERIC MAP(
     lpm_direction => "unused",
	 lpm_hint => "one_input_is_CONSTANT=NO,Cin_used=NO",
	 lpm_representation => "SIGNED",
	 lpm_type => "LPM_ADD_SUB",
	 lpm_width => 4
  )
  PORT MAP(
    dataa => X, 
	add_sub => not add_sub,
	datab => Y,
	cout =>  C3,
	result => S
  );

END ARCHITECTURE;

