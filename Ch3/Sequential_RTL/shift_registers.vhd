-- The operator for concatenation is used here - &. It can group together signals
-- to form a new temporary group of signal. In the below example, on the right
-- hand side, a new group of signals is formed, resulting in a hardware shift
-- register that shifts into from LSB to MSB, and specifically shifts 'a' into
-- LSB, and squeezes out the old MSB.

-- Note: when constructing assignment statement, make sure that the data lengths
-- on both sides ar the same. ALso note that 'c' is defined as "buffer" mode
-- since it is both and output and being used internally.

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY sreg IS
 PORT(
  clock : in std_logic;
  reset : in std_logic;
  a     : in std_logic;
  c     : buffer std_logic_vector(3 DOWNTO 0)
 );
END sreg;

ARCHITECTURE sr OF sreg IS
BEGIN
  PROCESS(clock, reset)
  BEGIN
    if(reset = '1') then
      c <= "0000";
    elsif(clock'event and clock='1') then
     c <= c(2 downto 0) & a;
  END PROCESS;
END ARCHITECTURE sr;


-- The above example is reminiscent to a FIFO on a bit level. Now , we can do
-- the same on a register file , or even segment of memory, and then we have a
-- "queue". The folloiwing code shows FIFO design register file. This time the
-- shift is opearated on an 8-bit word at a time.

ARCHITECTURE FIFO_example OF FIFO IS
   TYPE       RF is ARRAY(0 to 7) of STD_LOGIC_VECTOR(7 downto 0);
   SIGNAL R : RF;
BEGIN

   FIFO : PROCESS(clock, reset)
   BEGIN
      if(reset = '0') then
        data_out <= x"00";
      elsif(clock'event and clock='1') then
        if(enable='1') then
          data_out <= R(7);
          R <= data_in & R(0 to 6); -- this is equivalent to "R(6 downto 0) & data_in"
        end if
      end if;
   END PROCESS;

END ARCHITECTURE;

-- LIFO operation. When reading LIFO or stack memory, the content is read from
-- top and all contents are "shifted up" by one position. When writing to LIFO,
-- all the contents are "shifted down" by one position first and then the new
-- content is written on "top". The following LIFO example is with two control
-- signals for "push" and "pop". Push is for writing "data_in" on top of stack,
-- and thus the oldest data is lost.  Pop is to take out the top-of-stac and put
-- it on "data_out".

ARCHITECTURE LIFO_example OF LIFO IS
   TYPE       RF is ARRAY(0 to 7) of STD_LOGIC_VECTOR(7 downto 0);
   SIGNAL R : RF;
BEGIN
   IF(reset = '0') THEN
      data_out <= x"00";
   ELSIF(clock'event and clock = '1') THEN
      if(push = '1') then
        R <= data_in & R(0 to 6); -- new data goes in R(0)
      elsif(pop = '1') then
        data_out <= R(0);
        R <= R(1 to 7) & x"00";
   END IF;
END ARCHITECTURE;
