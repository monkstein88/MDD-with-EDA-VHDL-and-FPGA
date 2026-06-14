-- Component instatiation example 

-- To instatiate  these components we refer to the libary "work", and we assume
-- that the files are in the project's folder. 
-- There is no need for a line that says "library work", in the beginning 
display0 : ENTITY work.sevenseg PORT MAP(a0, hex0);
display1 : ENTITY work.sevenseg PORT MAP(a1, hex1);
--  OR, also the alternative:

-- Component instatiation with name association
display0 : ENTITY work.sevenseg PORT MAP(ain => a0, aout = hex0);
display1 : ENTITY work.sevenseg PORT MAP(ain => a1, aout = hex1);

-- adding another component 
ENTITY work.prep PORT MAP(a => x, b => y, c => a1);