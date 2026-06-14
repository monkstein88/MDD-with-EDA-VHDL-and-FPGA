-- An 8-bit 4-to-1 Multiplexer is equivenetl to a four position eencoder
W <= A when Sel = "00" else 
     B when Sel = "01" else 
	 C when Sel = "10" else 
	 D;
	 
	 
-- Multi-layer or hierarchical multiplexer structure implies selecting signals priorities.
G <= A when Sel = "00" else 
     B when Sel = "01" else 
	 C when Sel = "10" else 
	 D;
K <= E when grp = '0' else 
     F;
W <= G when team = "00" else 
     H when team = "01" else 
	 J when team = "10" else 
	 K;
	 
	 
-- The hierarchical structure from the above example has been "clollapsed" or "unrolled"
W <= A when team = "00" and Sel = "00" else
     B when team = "00" and Sel = "01" else
	 C when team = "00" and Sel = "10" else
	 D when team = "00" and Sel = "11" else
	 H when team = "01" else 
	 J when team = "10" else 
	 E when team = "11" and grp = '0'  else
	 F;
	 
	 
-- Multiplexer circuit is registered (clocked) inside a process
-- (By using tbe sequential statments inside a processs, registers are implied for the signals)
-- Because G and K are declared outside the process, within the architecture, and are declared as 
-- signals, this means that the output W, will need two clock cycles to properly propagate and its 
-- end. 
...
...
SIGNAL G,K : std_logic_vector(7 downto 0); -- 
...
   Figure_3_7 : PROCESS(clock, reset)
   BEGIN
      IF(reset = '1') THEN -- Upper level IF_ELSIF
         W <= x"00";
      ELSIF(clock'event and clock = '1') THEN
         
		 -- MUX #1
		 IF(Sel = "00") THEN -- Multiplexer to generate G
		    G <= A;
		 ELSIF(Sel = "01") THEN 
		    G <= B;
		 ELSIF(Sel = "10") THEN 
		    G <= C;
		 ELSE 
		    G <= D;
		 END IF;
		 -- MUX #2
		 IF(grp = '0) THEN -- Multiplexer to generate K
		    K <= E;
		 ELSE 
		    K <= F;
		 END IF;
		 -- MUX 3
		 IF(team = "00") THEN -- Multiplexer to generate W
		    W <= G;
		 ELSIF(team = "01") THEN 
		    W <= H;
		 ELSIF(team = "10") THEN 
		    W <= J;
		 ELSE 
		    W <= K;
		 END IF;
		 	 
      END IF;
   END PROCESS;
   
   
-- So to correctly describe the circuit, without this double clock buffering/waiting, we must
-- declare G and K as variables inside the process. In this way, G and K will be used to indicate
-- wiring between multiplexers and thus will not create registers for them.

   Figure_3_8 : PROCESS(clock, reset)
   
   VARIABLE G, K : STD_LOGIC_VECTOR(7 downto 0); -- For variables we must use := for assignments
   
   BEGIN
      IF(reset = '1') THEN -- Upper level IF_ELSIF
         W <= x"00";
      ELSIF(clock'event and clock = '1') THEN
         
		 -- MUX #1
		 IF(Sel = "00") THEN -- Multiplexer to generate G
		    G := A;
		 ELSIF(Sel = "01") THEN 
		    G := B;
		 ELSIF(Sel = "10") THEN 
		    G := C;
		 ELSE 
		    G := D;
		 END IF;
		 -- MUX #2
		 IF(grp = '0) THEN -- Multiplexer to generate K
		    K := E;
		 ELSE 
		    K := F;
		 END IF;
		 -- MUX 3
		 IF(team = "00") THEN -- Multiplexer to generate W
		    W <= G;
		 ELSIF(team = "01") THEN 
		    W <= H;
		 ELSIF(team = "10") THEN 
		    W <= J;
		 ELSE 
		    W <= K;
		 END IF;
		 	 
      END IF;
   END PROCESS;	 
   
-- Of course, we may deiscard the use of G and K altogether and describe the circuit funcion
-- directly from the three inputs: "Sel", "team", "grp". By using layered (nested) IF-ELSE 
-- statments.

   Figure_3_9 : PROCESS(clock, reset)  
   BEGIN
      IF(reset = '1') THEN -- Upper level IF_ELSIF
         W <= x"00";
      ELSIF(clock'event and clock = '1') THEN
         
		 
		IF(team = "00") THEN
		   IF(Sel = "00") THEN -
		     G := A;
		   ELSIF(Sel = "01") THEN 
		     G := B;
		   ELSIF(Sel = "10") THEN 
		     G := C;
		   ELSE 
		     G := D;
		   END IF;
		ELSIF(team = "01") THEN
		   W <= H;
		ELSIF(team = "10") THEN
           W <= J;
        ELSE
           IF(grp = '0') THEN 
              W <= E;
           ELSE 
              W <= F;
           END IF;			  		 	 
      END IF;
   END PROCESS;	 
   
   
 -- The final case is using CASE-WHEN statement to be used for the multiplexor desctiption:
 
   MUX_CASE : PROCESS(clock, reset)  
   BEGIN
      IF(reset = '1') THEN -- Upper level IF_ELSIF
         W <= x"00";
      ELSIF(clock'event and clock = '1') THEN
         CASE team IS
		    WHEN "00" =>
			   IF(Sel = "00") THEN
			      W <= A;
			   ELSIF(Sel = "01") THEN 
			      W <= B;
			   ELSIF(Sel = "10") THEN
			      W <= C;
			   ELSE
			      W <= D;
			   END IF;
			WHEN "01" =>
			   W <= H;
			WHEN "10" =>
			   W <= J;
			WHEN "11" =>
			   IF(grp = '0') THEN
			      W <= E;
			   ELSE 
			      W <= F;
			WHEN OTHERS =>
			   null;
      END IF:
   END PROCESS;	 