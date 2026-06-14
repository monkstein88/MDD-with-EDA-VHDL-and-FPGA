-- 3. Assuming that S is "unsigned", A is "signed" and B is "integer". Write the
-- correct VHDL assignment statement with appropriate conversion functions for
-- S = A + B.
  S <= unsigned(A) + unsigned(to_signed(B,B'length))));

-- 4. From the many RLL view figures in this chapter , we see that Quartus II
-- often use two input multiplexers to synthesize a multilxer with more than
-- two set of inputs. Draw a schematic showing a 4-to-1 multiplexer constructed
-- from three 2-to-1 multiplexers. Show the arrangement of the selecting signals

-- Exercise 5
ENTITY MUX_4TO1 IS
  PORT(
    A : IN STD_LOGIC;
    B : IN STD_LOGIC;
    C : IN STD_LOGIC;
    D : IN STD_LOGIC;
    SEL : IN STD_LOGIC_VECTOR(1 downto 0);
    Y : OUT STD_LOGIC;
  );
END ENTITY;


ARCHITECTURE behav of MUX_4TO1 IS
BEGIN

  -- Combinatorial Process
  MUX : PROCESS(SEL)
  BEGIN
    case SEL is
      when "00" =>
        Y <= A;
      when "01" =>
        Y <= B;
      when "10" =>
        Y <= C;
      when others => -- "11"
        Y <= D;
    end case;
  END PROCESS;

END ARCHITECTURE;

-- Exercise 5
ENTITY MUX_4TO1 IS
  PORT(
    A : IN STD_LOGIC;
    B : IN STD_LOGIC;
    C : IN STD_LOGIC;
    D : IN STD_LOGIC;
    SEL : IN STD_LOGIC_VECTOR(1 downto 0);
    Y : OUT STD_LOGIC;
  );
END ENTITY;


ARCHITECTURE behav of MUX_4TO1 IS
BEGIN
   Y <=
      A when SEL = "00" else
      B when SEL = "01" else
      C when Sel = "10" else
      D; -- "11"

END ARCHITECTURE;

ENTITY MUX_4TO1 IS
  PORT(
    A : IN STD_LOGIC;
    B : IN STD_LOGIC;
    C : IN STD_LOGIC;
    D : IN STD_LOGIC;
    SEL : IN STD_LOGIC_VECTOR(1 downto 0);
    Y : OUT STD_LOGIC;
  );
END ENTITY;


ARCHITECTURE behav of MUX_4TO1 IS
   SIGNAL Y1, Y2 : STD_LOGIC;
BEGIN
   Y1 <=
      A when SEL(0) = '0' else
      B ;
   Y2 <=
      C when SEL(1) = '0' else
      D;

  Y <=
     Y1 when SEL(1) = '0' else
     Y2;

END ARCHITECTURE;


-- Exercise 18.
ENTITY SRAM_interface IS
PORT(
  -- Internal side (on the left side of the block)
  mem_out :  OUT STD_LOGIC_VECTOR(7 downto 0); -- 8-bit
  mem_in  :  IN  STD_LOGIC_VECTOR(7 downto 0); -- 8-bit
  mem_addr : IN  STD_LOGIC_VECTOR(18 downto 0); -- 19-bit
  mem_wr   : IN  STD_LOGIC;
  -- External side (on the right side of the block)
  SRAM_DQ : BUFFER STD_LOGIC_VECTOR(15 downto 0);  -- 16-bit
  SRAM_LB_N OUT    STD_LOGIC;
  SRAM_UB_N OUT    STD_LOGIC;
  SRAM_ADDR OUT    STD_LOGIC_VECTOR(17 downto 0); -- 18-bit
  SRAM_WE_N OUT    STD_LOGIC;
  SRAM_OE_N OUT    STD_LOGIC := '0'; -- constantly fixed at '0' (GND)
  SRAM_CE_N OUT    STD_LOGIC := '0'  -- constantly fixed at '0' (GND)
);
END ENTITY;

ARCHITECTURE Funct of SRAM_interface IS
BEGIN
  -- This is going to be purely combinatorial Logic
  mem_out <=
      SRAM_DQ(15 downto 8) WHEN mem_addr(0) = '1' ELSE
      SRAM_DQ(7 downto 0); --  WHEN mem_addr(0) = '0'

  SRAM_DQ <=
      (mem_in & x"00") WHEN (mem_addr(0) = '0' AND mem_wr = '1' ELSE
      (x"00" & mem_in) WHEN (mem_addr(0) = '0' AND mem_wr = '0' ELSE
      (others => 'Z');

  SRAM_LB_N <= not mem_addr(0);
  SRAM_UB_N <= mem_addr(0);
  SRAM_ADDR <= mem_addr(18 downto 1);

  SRAM_WE_N <= not mem_wr;
END ARCHITECTURE

-- Exercise 19
ENTITY FSM IS
PORT(
  -- Internal side (on the left side of the block)
  clk : IN std_logic;
  rst   : IN std_logic;
  x, z  : IN std_logic;
  out   : OUT std_logic;
);
END ENTITY;


ARCHITECTURE behav of FSM IS
  type state_type is (R1, R2 ,W, R3 , R4 , R5);
  signal State : state_type;
BEGIN

  FSM_key : PROCESS(clk, rst)
  BEGIN
    if(reset) then
      out <= '0';
      State = R1;
    elsif(clock'event and clock='1') then
      case State is
          when R1 =>
            out <= '0';
            if(x = '0') then
              State <= R2;
            end if;
          when R2 =>
            if(x = '1') then
              State <= W;
            end if;
          when W =>
            if(z = '0') then
              State <= R1;
            else -- z = '1'
              State <= R3;
            end if;
          when R3 =>
            if(x = '0') then
              State <= R4;
            end if;
          when R4 =>
            if(x = '1') then
              State <= R5;
           end if;
          when R5 =>
            out <= '1';
            if(z = '1') then
              State <= R1;
            end if;
      end case;
    end if;
  END PROCESS:

END ARCHITECTURE;
