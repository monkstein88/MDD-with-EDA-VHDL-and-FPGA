LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

-- 5CSXFC6D6F31C6 device (DE10-STANDARD board kit)

 -- 

ENTITY your_circuit IS 
   GENERIC(
     CLOCK_FREQ   : integer  := 50_000_000; -- DE10-Standard Board - CLK0P (50MHz) : FPGA clock :
     CLOCK_PERIOD : time     := 20.000ns;   -- equivalent to FPGA clock - time period
	 DATA_WIDTH   : natural  := 8;
	 Q_WIDTH      : natural  := 8
   );
   PORT(
     CLOCK_50M : IN STD_LOGIC;
	 ARESET_N  : IN STD_LOGIC;
	 -- comm. handshake signals
	 CTR       : OUT STD_LOGIC;
	 ACK       : OUT STD_LOGIC;
	 RTS       : IN  STD_LOGIC;
	 -- data bus
	 data      : IN STD_LOGIC_VECTOR(DATA_WIDTH downto 1);
	 q         : OUT STD_LOGIC_VECTOR(DATA_WIDTH downto 1);
   );
END ENTITY your_circuit;

ARCHITECTURE RTL_behav OF your_circuit IS 
   TYPE state IS (init_ctr, wait_rts, proc_data_q, handle_ack_ctr, deassert_ack);
   SIGNAL SV : state; 
BEGIN 
   
   Receive_and_Shift : PROCESS(CLOCK_50M, KEY(0)) IS
   --
   BEGIN
      IF(ARESET_N = '0') THEN -- 
         CTR <= '0';
		 ACK <= '1';
		 q   <= (others => '0');
		 SV  <= init_ctr;
	  ELSIF(CLOCK_50M'event AND CLOCK_50M = '1') THEN 
	     CASE SV IS  
	        WHEN init_ctr =>
			  CTR <= '1'
			  SV <= wait_rts;
			WHEN wait_rts =>
			  if(RTS = '1') then
			     SV <= proc_data_q;
			  end if;
			WHEN proc_data_q =>
			   q <= data;
			   SV <= handle_ack_ctr;
			WHEN handle_ack_ctr =>
			   ACK <= '1';
			   CTR <= '0';
			   SV <= deassert_ack
			WHEN deassert_ack =>
			   if(RTS = '0') then 
			      ACK <= '0';
				  SV <= init_ctr;
			   end if;	  
			WHEN OTHERS =>
               SV <= init_ctr;
         END CASE;			   
	  END IF;
   END PROCESS;
END ARCHITECTURE RTL_behav;


