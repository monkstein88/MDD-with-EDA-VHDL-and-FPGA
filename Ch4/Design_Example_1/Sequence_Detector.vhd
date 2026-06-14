-- Combinational case
-- Problem 1: Press and hold key will turn on LED ; LED is of otherwise
-- Solution: This requires only an inverter: "LED <= not key"; (key is active
-- low)
    LED <= not key;

-- Single Event Part I
-- Problem 2: Press and release KEY (action on release) will toggle on/off of
-- LED
-- Solution: We must check for sequence of event such that KEY = '1' followed by
-- KEY = '0' followed by KEY ='1' and then repeat. The action (turn LED On and
-- Off ) on the release, we will first check to make sure that KEY ='0'. Once
-- we confirm that (at "wait_for_release" state) KEY = '0', we will wait for
-- KEY = '1'. Once KEY ='1' is detected, we know that the key that had been
-- pressed is now just being released - so it is time to toggle the LED at
-- the state "release". Note that we do not dwell on the state "release".
   ...
   type p2 is (wait_for_press, wait_for_release, release);
   signal state : p2;
   ...

   problem2 : process(clock, reset)
   begin
      if(reset='0') then
         LED <= '0';
         state <= wait_for_press;
      elsif(clock'event and clock ='1') then
         case state is
            when wait_for_press =>
               if(key='0') then
                  state <= wait_for_release;
               end if;
            when wait_for_release =>
               if(key ='1') then
                  state <= release;
               end if;
            when release =>
               LED <= not LED;
               state <= wait_for_press;
            when others =>
               state <= wait_for_press;
         end case;
      end if;
   end process;

-- Single Event Part II
-- Problem 3: Same as Problem 2 except action on press
-- Solution: The behaviour now changes a little - the LED toggles as soon as the
-- the key is pressed

...
type p3 is (wait_for_press, press, wait_for_release);
signal state : p3;
...

problem3 : process(clock, reset)
begin
   if(reset='0') then
      LED <= '0';
      state <= wait_for_press;
   elsif(clock'event and clock ='1') then
      case state is
         when wait_for_press =>
            if(key='0') then
               state <= press;
            end if;
         when press =>
            LED <= not LED:
            state <= wait_for_release;
         when wait_for_release =>
            if(key = '1') then
               state <= wait_for_press;
            end if;
         when others =>
            state <= wait_for_press;
      end case;
   end if;
end process;

-- Complex Sequence
-- Problem 4: Press and release KEY twice will toggle the on/off of LED. No
-- action between the first and the second "press and release" of the KEY.
-- Solution: So here we need to make sure that the key is pressed twice before
-- toglgling the LED, we essentialy double the number of the waiting states.

...
type p4 is (wait1, wait2, wait3, press, wait4);
signal state : p4;
...

problem4 : process(clock, reset)
begin
   if(reset='0') then
      LED   <= '0';
      state <= wait1;
   elsif(clock'event and clock = '1') then
      case state is
         when wait1 =>
              if(key = '0') then
                  state <= wait2;
               end if;
         when wait2 =>
               if(key = '1') then
                  state <= wait3;
               end if;
         when wait3 =>
              if(key = '0') then
                 state <= press;
              end if;
        when press =>
             LED <= not LED;
             state <= wait4;
        when wait4 =>
           if(key = '1') then
              state <= wait1;
          end if;
       when others =>
             state <= wait1;
      end case;
   end if;
end process;


-- Sequence with Time constraint
-- Problem 5: Press and release KEY twice within 2 seconds will toggle the On/Off
-- of LED. When time expired and the user does not press KEY for the second time,
-- the next press of KEY is considered the first press of the key.
-- Solution: There are many possible solutions to this problem, in this example
-- the solution was designed to showcase the use of multiple FSMs. A designated
-- FSM is designed to keep track of the 2 second limit specified.


-- The idea is for the main problem5 FSM to initiate the counting by issuing
-- start = '1'.  When the timer FSM receives this signal, it starts the time
-- counting process

LIBRARY IEEE;
USE IEEE.std_logic_1164.all;

ENTITY fsm IS
   PORT(
      clock : IN std_logic;
      reset : IN std_logic;
      keyin : IN std_logic;
      LED   : BUFFER std_logic
   );
END fsm;


ARCHITECTURE problem5 of fsm IS
   signal key : std_logic;
   signal start, clear, timeup  : std_logic;

   type state_type is (wait1, wait2, wait3, wait4, timer, press);
   signal state : state_type;

   type timer_state is (standby, count, check, done);
   signal tstate : timer_state;
BEGIN

    -- Instantiate a debounce component
   key_debounce : entity work.debounce
   generic map(
      CYCLES => 8
   )
   port map(
      pin => keyin,
      output => key,
      clock => clock
   );


  timer_fsm: Process(clock, reset)
     variable cnt : integer range 0 to 50_000_000;
  begin
     if(reset = '0') then
         timeup <= '0';
         cnt := 0;
         tstate <= standby;
     elsif(clock'event and clock = '1') then
          case tstate is
             when standby =>
                timeup <= '0';
                if(start = '1') then
                   tstate <= count;
                   cnt := 0;
                end if;
             when count =>
                cnt := cnt + 1;
                if(clear = '1') then
                   tstate <= standby;
                else
                   tstate <= check;
                end if;
             when check =>
               if(clear = '1') then
                  tstate <= standby;
               elsif(cnt = 49_999_999) then
                   timer_state <= done;
               else
                   timer_state <= count;
               end if;
             when others =>
                tstate <=  standby;
          end case;
     end if;
  end timer_fsm;


  problem5: Process(clock, reset)
  begin
     if(reset = '0') then
        LED   <= '0';
        start <= '0';
        clear <= '0';
        state <= wait1;
     elsif(clock'event and clock = '1') then
        case state is
            when wait1 =>
                clear <= '0';
                start <= '0';
                if(key = '0') then
                    state <= wait2;
                end if;
             when wait2 =>
                if(key = '1') then
                   state <= timer;
                end if;
             when timer =>
                start <= '1';
                state <= wait3;
             when wait3 =>
                start <= '0';
                if(key = '0') then
                   state <= press;
                elsif(timeup = '1') then
                   state <= wait1;
                end if;
             when wait4 =>
                if(key = '1') then
                    state <= wait1;
                end if;
             when others =>
                state <= wait1;
        end case;
      end if;
  end problem5;

END ARCHITECTURE;
