LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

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


--                      +---------------------+
--    clock ----------->|      2-second       |
--    areset_n -------->|       timer  (FSM)  |
--                      +---------------------+
--                       ^        ^          |
--                       |        |          |
--                 start |  clear |   timeup |
--                       |        |          v
--	                    +---------------------+
--    clock ----------->|        FSM          |
--    areset_n -------->|   For problem 5     |
--                      +---------------------+
--
ENTITY P5_KEY_SEQUENCE_TIME IS
GENERIC(
   CLOCK_FREQ   : integer  := 50_000_000; -- DE10-Standard Board - CLK0P (50MHz) : FPGA clock :
   CLOCK_PERIOD : time     := 20.000ns   -- equivalent to FPGA clock - time period
);
PORT(
   CLOCK    : IN STD_LOGIC; -- (CLOCK_50)
   ARESET_N : IN STD_LOGIC; -- (KEY0) 
   KEY_IN   : IN STD_LOGIC; -- (KEY1)
   LED      : BUFFER STD_LOGIC -- (LED0)
);
END ENTITY;



ARCHITECTURE RTL of P5_KEY_SEQUENCE_TIME IS
   signal key : std_logic;
   signal start, clear, timeup  : std_logic;

   type state_type is (wait1, wait2, wait3, wait4, timer, press);
   signal state : state_type;

   type timer_state is (standby, count, check, done);
   signal tstate : timer_state;
BEGIN

  -- Intantiate the debounce component
  key_debounce : entity work.debounce 
  generic map(
    CLK_FREQ => CLOCK_FREQ,
	CLK_PERIOD => CLOCK_PERIOD,
	DEB_TIME => 20us  -- This is the debounce time we desire and can adjust
  )
  port map(
    pin => KEY_IN,
    output => key,
    clock => CLOCK
  );
  
  -- When the Timer FSM receives the signal start = '1', it starts the counting process. The actual counting 
  -- is done in two states: "count" and "check". The count is incremented by one every two cycles; or 40ns 
  -- for a 50 MHz clock. Therefore, we need to count from 0 to 49999999 (threshold = 49_999_999). There are 
  -- two possibilities that may occur during counting: 
  -- (1) a clear = '1' is received from the main problem5_FSM  and the timer is essentially reset.
  -- (2) the count threshold is reached and the timer issues timeup = '1'. 
  -- The (1) case occurs when the second key press occurs before the 2 second limit has expired and that the timer 
  -- needs to to go back to "standby".
  -- The (2) case is when the 2 second limit is reached and that the problem5_FSM will need to be informed.
  --
  -- In the timer_FSM the increment of "cnt" and the checking of "cnt" against the threshold are in two different
  -- states. However, since "clear" will turn to '1' only for one cycle thus, we need to constantly check the 
  -- signal. As the counting is broken down to two states - "count" and "check" - we need to check for this signal 
  -- in both of them.
  timer_fsm: Process(clock, areset_n) 
     variable cnt : integer range 0 to CLOCK_FREQ;
  begin
     if(areset_n = '0') then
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
               elsif(cnt = CLOCK_FREQ-1) then
                   tstate <= done;
               else
                   tstate <= count;
               end if;
             when done =>
			    timeup <= '1';
				tstate <= standby;
			 when others =>
                tstate <=  standby;
          end case;
     end if;
  end process timer_fsm;
  
  
  -- The idea for the main problem5 FSM to initiate the counting by issuing start = '1'. 
  -- The first two states are identical to previous solutions to confirm the first key press and release. 
  -- Once that is confirmed, we enter state "timer" to initiate the counting of timer FSM. This is accomplished
  -- by issuing start = '1' and followed immediately in the next state by asserting start = '0' . Effectively, 
  -- start = '1' will exist only for one clock cycle. At the state "wait3" , we are waiting for either for 
  -- KEY = '0' or timeup = '1'. Based on this multiple decision making,  the state of "wait3" actually makes 
  -- two decision paths.
  problem5_fsm: Process(clock, areset_n) 
  begin
     if(areset_n = '0') then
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
             when press =>
			    LED <= not LED;
				clear <= '1';
				state <= wait4;
			 when wait4 =>
                if(key = '1') then
                    state <= wait1;
                end if;
             when others =>
                state <= wait1;
        end case;
      end if;
  end process problem5_fsm;  

END ARCHITECTURE;
