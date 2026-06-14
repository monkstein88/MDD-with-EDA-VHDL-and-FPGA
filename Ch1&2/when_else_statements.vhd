-- Different set of signals (not necessarily related) are involved in the decision/selection process
A <= "00" WHEN b = c ELSE
     "01" WHEN e = f ELSE
	 "11";
	 
-- Utilizing not care operator "-" for bits that are not to be considered	 
A <= "00" WHEN std_match(S, "1--") ELSE
     "01" WHEN std_match(S, "-1-") ELSE
	 "10" WHEN std_match(S, "--1") ELSE
	 "11";
	 
	 