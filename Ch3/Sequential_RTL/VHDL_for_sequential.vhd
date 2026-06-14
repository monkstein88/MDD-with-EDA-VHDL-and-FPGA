-- All Sequential statements must be put inside a proces, all  flip-flops are
-- connected to signals, which they are "synchronous". In the below case "clock"
-- is expected to be a constant/fixed periodic signal
PROCESS(clock, reset)
BEGIN
   IF(reset = '1') THEN
     -- Here are all the reset statements
   ELSIF(clock'event AND clock = '1') THEN
     -- here are all the statements to be carried out on
     -- the risign edge of the clock
   END IF;

END PROCESS:

--
PROCESS(clock, reset)
BEGIN
  IF(reset ='1') THEN
     x <= "0000";
  ELSIF(clock'event and clock = '1') THEN  -- For this to execute properly, clock must be periodic
     x <= x AND input; -- This means that on the rising edge the new value for x
                       -- is obtained, by ANDing the old (previous) value of 'x'
                       -- with INPUT
  END IF;
END PROCESS;

-- Gated clock Example 1 - by using the Boolean AND operator
PROCESS(clock, reset)
BEGIN
  IF(reset = '1') THEN
    -- here are all the reset statements
  ELSIF(clock'event AND clock = '1' AND control='1') THEN
    -- here are all the statements to be carried out on the rising edge of the
    -- clock when control = 1
  END IF;
END PROCESS;

-- Gated clock Example 2
c_clock <= clock AND control

PROCESS(c_clock, reset)
BEGIN
  IF(reset ='1') THEN
     x <= "0000";
  ELSIF(c_clock'event and c_clock = '1') THEN  -- For this to execute properly, clock must be periodic
     x <= x AND input; -- This means that on the rising edge the new value for x
                       -- is obtained, by ANDing the old (previous) value of 'x'
                       -- with INPUT
  END IF;
END PROCESS;

-- Combinational and Sequential circtuits
...
PROCESS(clock, reset)
BEGIN
  IF(RESET='1') THEN
     X <= '0';
  ELSIF(clock'event AND clock='1') THEN
     X <= a AND b; -- Sequential statatement - X will not change until a rising edge on clock
  END IF;
END PROCESS;
Y <= a AND b; -- This is a concurrent statement
...

-- There are two types of "reset" : synchronous and asynchrounous. The below example shows
-- synchronous reset in vhdl
PROCESS(clock)
--
BEGIN
  IF(clock'event AND clock = '1') THEN
    IF(reset = '1') THEN
      -- here are all the reset statments
    END IF;
    -- Here are all the statments to be carried out
    -- on the rising edge of the clock
  END IF;
END PROCESS;
