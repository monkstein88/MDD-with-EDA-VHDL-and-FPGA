-- The FSM VHDL infrastrucure has two distinct parts. The first part is the
-- "enumeration type" and signal declaration right after the architecture
-- declaration and before the "begin"

type state_type is (state1, state2, ..., stateN);
signal State_variable : state_type;

-- The second part is formed by combination of "IF-THEN" and "CASE-WHEN"
-- statements.

FSM_infrastructure : process(clock,reset)
begin
   if(reset = '1') then
      -- All statements that initialize the circuit upon reset
      -- including a statement to assign the 'first' state to
      -- the state variable.
   elsif(clock'event AND clock = '1') then
      case State_variable is
         when state1 =>
            -- All statements when the FSM is in state1
         when state2 =>
            -- All statements when the FSM is in state2
         ......
         when stateN =>
            -- Al statements when the FSM is in stateN
         when others =>
            State <= state1;
      end case;
   end if;

end process;


-- When constructing multiplle FSMs, each FSM can be described in its own
-- process There can be more than one "process" inside "architecture".

type state_type1 is (st1, st2, ..., stN);
signal State1 : state_type1;

type state_type2 is (s1, s2, ..., sN);
signal State2 : state_type2;

FSM1 : process(clock,reset)
begin
   if(reset = '1') then
     ...
   elsif(clock'event AND clock = '1') then
      case State1 is
         when st1 =>
            ...
         when st2 =>
            ...
         when stN =>
            ...
         when others =>    -- Default case
            State1 <= st1;
      end case;
   end if;
end process;


FSM2 : process(clock,reset)
begin
   if(reset = '1') then
     ...
   elsif(clock'event AND clock = '1') then
      case State2 is
         when st1 =>
            ...
         when stN =>
            ...
         when others =>    -- Default case
            State2 <= s1;
      end case;
   end if;
end process;

-- Alternatively, multiple "CASE-WHEN" can co-exist inside an "IF-THEN" clause.
-- Since both FSMs are operated on the same clock and reset signals, they can
-- be described alternatively as follows

FSM_1_and_2 : process(clock, reset)
begin
   if(reset = '1') then
       ....
   elsif(clock'event AND clock = '1') then
      -----------------------------------
      --- FSM #1
      -----------------------------------
      Case State1 is
         when st1 =>
            ...
         when st2 =>
            ...
         when stN =>
            ...
         when others =>    -- Default case
            State1 <= st1;
      End Case;
      -----------------------------------
      --- FSM #2
      -----------------------------------
      Case State2 is
         when s1 =>
            ...
         when s2 =>
            ...
         when sN =>
            ...
         when others =>    -- Default case
            State2 <= st;
      End Case;

   end if;

end process;
