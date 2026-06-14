-- Let's design a circuit to detect an input seuqence. The circuit has an input
-- called "input" and an output name "output". Initially output is '0'. When
-- input goes from '1' to and then back '1', "output" changes to '1'. After
-- that, once "input" goes back to '1', output changes back to '0', then the
-- process repeats.

-- When describing an FSM in VHDL, we first define the states using enumeration
-- type. The enumeration type is defined by stating every value "allowed" for
-- the "type" in a descending order. Recall that "std_logic" is defined as an
-- enumeration tpe n the "std_logic_1164". In this example, the FLS has four
-- states: standby, ready , go and waiting. The signa; "State" is the state
-- variable of the FMS and is defined in two steps: first defined a type that
-- includes all the states, and then defines the state variable signal belongs
-- to that type. In this case, the state variable neeed not be asigned with any
-- real values.


-- Note that 'output' is not mentioned in states: 'ready' and 'waiting'. However,
-- this is not a problem, becasue "output" is registeed, its value in these two
-- states is simpl the old value assigned during the previous state. In
-- synchronous proceses, which the FSM is in,
LIBRARY IEEE:
USE IEEE.std_logic_1164.all;

ENTITY FSM IS
  PORT(
    clock  : IN  std_logic;
    reset  : IN  std_logic;
    input  : IN  std_logic;
    output : OUT std_logic
  );
END FSM;

ARCHITECTURE fsm1 of FSM IS
   type state_type is (standby, ready, go, waiting);
   signal State : state_type;
BEGIN
   FSM_key : PROCESS(clock,reset)
     if(reset = '1') then
        State <= standby;
        output <= '0';
    elsif(clock'event AND clock = '1') then
       case State is
           when standby =>
              output <= '0';
              if(input = '0') then
                State <= ready;
              end if;
           when ready =>
              if(input = '1') then
                State <= go;
              end if;
           when go =>
              output <= '1';
              if(input = '0') then
                State <= waiting;
              end if;
          when waiting =>
              if(input = '1') then
                State <= standby;
              end if;
          when others =>
             State <= standby;
      end case;
    end if;
  END PROCESS;

END ARCHITECTURE fsm1;
