LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

  
--                                               receiver
--                                  +--------------------------------+  8    +-----+     8
--                                  |                          rxbuf |--/--->|D    |-----/-----> scan_code
--      reset --------------------->| reset                          |       |     |
--                                  |                                |       +-----+
--     PS2_DATA ------------------->| ps2data                        |       +-----+
--                                  |                                | '1'---|D    |----> ready
--     PS2_CLK  ----|debounce| ---->| ps2clkd                        |       |     |
--                                  |                           done |-------|>    |
--                                  +--------------------------------+       +-----+
--                                                                              |     handshaking
--        ack   ----------------------------------------------------------------+    
--          
--                       (Functional block diagram of the keyboard interface cicuit.)
            
-- The main function of the keyboard interface is to adhere to the PS/2 serial data format, and convert the serial data to parallel one byte data.
-- However, the keyboard often sends a sequence of bytes to indicate keyboard status. The keyboard interface is designed to handle a a two-wire 
-- handshaking with signals: "ready" and "ack".
-- The inputs are "reset", "PS2DATA" , "PS2CLK" and and "ack". "reset" is the 
-- master reset active high. "PS2DATA" and "PS2CLK" are the signals of the same name, adjacent to the PS/2 port. The "ack" is the handshaking
-- signal from the "host". The outputs are "scan_code" and "ready". The "scan_code" output is the one byte received from the keyboard. The 
-- "ready" is the handshaking signal send to the "host". First, we use the "debouncer" circuit  to filter the PS/2 clock signal. After travelling
-- a few feet from the keyboard to the DE board, the PS/2 clock signal will need reconditioning to restore the sharpnes of its rising edge for the 
-- "receiver". The "receiver" uses filtered clock "ps2clkd"  as its clock to receive the "ps2data" one bit at a time according to the serial data 
-- format. The "receiver" receives the serial data and fill up the output "rxbuf" one bit at a time. The output , "rxbuf" is not accessible by the 
-- "host" as we don't want the "host" to access the half-baked data. The actual output for the "host" to access is the "scan_code" register. The 
-- contents of this register is updated only when the "stop" bit is received, indicating the completion of the transmission of one data byte. Finally, 
-- the handshaking is handled by one flip-flop. When "receiver" completes its reception of one byte of data, it  will update the "scan_code" register 
-- and pull the signal "done" from 0 to 1. The rising edge of the signal "done" will load the constant '1' to the handshaking flip-flop and make 
-- "ready" = '1'. This indicates that a new byte has been received to the "host". When the "host" access the data, it should make "ack" - '1' to 
-- inform the keyboard interface that the new data has been retrieved. In the keyboard interface design, the "ack" is used as the reset signal to 
-- the handshaking flip-flop. Therefore, when "ack" = '1', it forces "ready" = '0', and prepares for the reception of the next "scan_code" byte.
-- The handshaking is used to inform the "host" or the main FSM the arrival of the new data.

-- Note: the handshaking flip-flop is described in a process called "handshaking". The "receiver" uses a variable called "index" to specify the 
-- internal states. When "index" = -1, the "receiver" is in an idle state since both "ps2clkd" and "ps2data" stay at '1'. As soon as "ps2data" = '0', 
-- the "index" is incremented and "ps2data" is stored in the appropriate bit position in "rxbuf" according to "index". 

-- The statement: " rxbuf(index) <= ps2data;" is another approach to describe a multiplexer structure
ENTITY keyboard IS 
   GENERIC(
     CLOCK_FREQ   : integer  := 50_000_000; -- DE10-Standard Board - CLK0P (50MHz) : FPGA clock :
     CLOCK_PERIOD : time     := 20.000ns   -- equivalent to FPGA clock - time period
   );
   PORT(
      clock : in std_logic;
      reset : in std_logic; 
	  scan_code : out std_logic_vector(7 downto 0);
 	  ready : buffer std_logic;
	  ack   : in  std_logic;
	  ps2clk : in std_logic;
	  ps2data : in std_logic;
	  LEDR    : out std_logic_vector(9 downto 0)
   );
END ENTITY;

ARCHITECTURE keyboard_RTL OF keyboard IS 
   signal rxbuf  : std_logic_vector(7 downto 0);
   signal done   : std_logic;
   signal ps2clkd : std_logic;
   signal parity_bit_rcv : std_logic;
   signal parity_bit_chk : std_logic;
   signal error  : std_logic;
BEGIN 
   
   clk_debounce : entity work.debounce generic map(DEB_TIME => 100 ns, CLK_FREQ => 50_000_000, CLK_PERIOD => 20.000 ns)
                                          port map(pin => ps2clk, output => ps2clkd, clock => clock);

   ---------------------------------------------------------------------------------------------------------------------
   -- Handshaking signal handling
   -- READY goes high when a new byte is recorded.
   -- READY goes low when ack goes high.
   ---------------------------------------------------------------------------------------------------------------------
   handshaking : process(ack, done) is 
   --
   begin 
      if(ack = '1') then 
	     ready <= '0';
	  elsif(done'event and done = '1') then -- on the rising edge of "done" 
	     ready <= '1';
      end if;
   end process handshaking;

   receiver: process(ps2clkd, reset) is 
      -- -1 => start bit, 0-7 => data bits, 8 => parity bit, 9 => stop bit 
	  variable index : integer range -1 to 9 := -1;
   begin 
      if(reset = '1') then 
	    index := -1; -- go into 'idle' state
		rxbuf <= (others => '0'); -- empty buffer
	    scan_code <= (others => '0'); -- empty scan code byte
		done <= '0';
		error <= '0';
	  elsif(ps2clkd'event and ps2clkd = '1') then  -- "ps2data" is sampled on the rising edge of "ps2clock"
        if(index = -1) then -- idle condition
		   if(ps2data = '0') then -- start bit = 0
		       index := index + 1;
		   end if;
		   done <= '0'; 
		elsif(index >= 0 and index <8) then -- data bits
          rxbuf <= rxbuf(6 downto 0) & ps2data; -- use a shift register instead of vector indexing - to conver serial data to parallel data
		  index := index + 1;
        elsif(index = 8) then  -- parity bit (odd parity)
		  parity_bit_rcv <= ps2data; -- store the received parity bit 
		  parity_bit_chk <= rxbuf(7) xnor (rxbuf(6) xnor (rxbuf(5) xnor (rxbuf(4) xnor (rxbuf(3) xnor (rxbuf(2) xnor (rxbuf(1) xnor rxbuf(0)))))));
		  index := index + 1; 
		elsif(index = 9) then
		  if(ps2data = '1') then -- stop bit = 1
             done <= '1';
             if(parity_bit_rcv = parity_bit_chk) then 
			    if(ready = '0' or ack = '1') then 
				  scan_code <= rxbuf; 
				  LEDR(0) <= '0'; -- no warning led 
				else 
				  LEDR(0) <= '1'; -- light up the red led to indicate a scan_code is lost
				end if;  
                error <= '0';
			 else 
			    error <= '1';
			 end if;
			 index := -1;
		  end if;
        end if;			 
      end if;
   end process receiver;
END ARCHITECTURE keyboard_RTL;



