 -- 6.1.1  VGA TIMING SPECIFICATIONS 
 
 -- The VGA standard was created when video displays meant CRT (cathode ray tube) displays. The CRT display relies on the two sets of deflection coils; 
 -- one for horizontal sweep and one for the vertical sweep. The display of the pixels (picture eleemnts) starts from the upper left and then sweep 
 -- horizontally to finish one horizontal line. After one horizontal line is completed, the deflection coils need to sweep back to the left. This can 
 -- be seen from the horizontal timing specification to be discussed later. Remember that , at any given time, only one pixel is being displayed. When all 
 -- horizontal lines a completed, one vidoe frame is completed. At this time, both deflection coils need to sweep back to the upper left position. This 
 -- is seen in the vertical timing specition. Finally, the refresh rate defines how many frames to be displayed per second. The refresh rate may be 60 [Hz]
 -- 75 [Hz] , etc. depends on the VGA monitor performance. Modern video monitors are capable of various VGA formats and can automatically adjust and 
 -- compensate for the video signals. This means that even though the timing signal we generate is not 100% preccise, the monitor can usually compensate 
 -- for that if the error is not significant. 
 
 -- We need to generate two timing signals as how for the VGA: horizontal synchronization ("VGA_HS") and vertical synchronization ("VGA_VS"). The horizontal 
 -- synchronization signal will be generated as shown as . However, we are going to start the counting from region "c" since this is the region map to the 
 -- screen display. Start the counting from "c" will make the "horizontal" count consistent with the X-axis coordinate on the screen. We may translate the 
 -- timing specification to the horizontal count values as follows. Let us use the 640x480 @ 60 [Hz] VGA standard as an example. First, the actual pixel 
 -- clock  frequency is calculated as in the formula: 640/c or 640/25.4 [us] = 25.197 [MHz]. The "horizontal counts" for region "c" is 640, or 640 cycles 
 -- of a pixel clock whose frequency is 25.197 [MHz]. Therefore, the counts for all regions can be calculated as follows:
 
 -- a = 3.8 [us] * 25.197 [MHz] = 95.75 (use a = 96)
 -- b = 1.9 [us] * 25.197 [MHz] = 47.87 (use b = 48)
 -- c = 25.4 [us] * 25.197 [MHz] = 640 (remember that 25.197 = 640/c)
 -- d = 0.6 [us] * 25.197 [MHz] = 15.12 (use d = 16)
 
 -- Note that the calculated results are all rounded to the nearest integer. There is no rule for round up or round down; since the numeric errors created with 
 -- such rounding is negligible. To generate the "VGA_HS" for 640 x 480 @ 60 [Hz], we will count from 0 to 799 since 96 + 48 + 640 + 16 = 800. As mentioned 
 -- before, we will start the counting from "c" and thus:
 
 -- |   c         |        d       |           a      |       b      |
 -- |0         639|640          655|656            751|752        799|
 
 -- The "a" region, where the horizantal sync needs to be low or '0' is between count = 656 and count = 751. The signal "VGA_HS" is initially at '1' , and then 
 -- is pulled to '0' when the horizontal count is 656, and finally is pulled back up to '1' when the count reaches 752. 
 
 -- As for "VGA_VS" , the "vertical count" values are listed in the table , with the unit "line". Therefore, the "vertical count" is increment by one each time 
 -- the "horizontal count" goes from 799 back to 0; indicating the completion of one horizontal line. For VGA (640 x 480 @ 60 Hz), we need to count from 0 to 
 -- 524, since 2 + 33 + 480 + 10 = 525. Similarly, the vertical count begins at region "vc". The "va" region, where the vertical sync needs to be low or '0'
 -- is between count = 490 and count = 491. Hence the signal "VGA_VS" is initially at '1' , and then is pulled down to '0' when the vertical count is 490, and 
 -- finally is pulled back up to '1' when the count reaches 492.
 
 -- |       vc          |        vd         |        va       |       vb       |
 -- |0               479|480             489|490           491|492          524|
 
 -- We may verify the numbers: 800 for the "horizantal count" and 525 for the "vertical count" as follows: (800 x 525) / 25 MHz = 16.8 us; and 1/16.8 us = 59.52 Hz 
 -- for the 60 Hz refresh rate. As we will see below, the frequency we obtain from Altera's PLL is about 25 MHz. The numbers derived above give us about 60 Hz 
 -- frame rate as is required by the VGA standard. Following VHDL code uses the two-level counter description to implement the timing circuit for the 640 x 480 
 -- @ 60 Hz VGA. The frist level counter is "hcount" and the second level counter is "vcount". The generation of "vga_hs" and "vga_vs" are acccording to the 
 -- calculations above. 
 
  PROCESS(pclock, reset) THEN 
     variable hcount : integer range 0 to 800;
	 variable vcount : integer range 0 to 525;
  BEGIN
    IF(RESET = '1') THEN 
	  hcount := 0;   vcount := 0;
	  vga_hs <= '1'; vga_vs <= '1'; 
	ELSIF(PCLOCK'event and pclock = '1') THEN 
	  
	  if(hcount = 799) then 
	    hcount := 0;
		if(vcount = 524) then 
		  vcount := 0;
		else 
		  vcount := vcount + 1;
		end if;
	  else 
	    hcount := hcount + 1;
	  end if;
	  
	  if(hcount = 656) then vga_hs <= '0';
	  elsif(hcount = 752) then vga_hs <= '1';
	  end if;
	  
	  if(vcount = 490) then vga_vs <= '0';
	  elsif(vcount = 492) then vga_vs <= '1';
	  end if;
	
	END IF;
  END PROCESS;
  
 -- Following the above calculation example, we may create timing circuit for any screen resolutions and refresh rates listed. For instance, if we wish to generate 
 -- the timing signals for XGA (1024 x 768 @ 60 Hz), the pixel clock is 1024/15.8 [us] = 64.810 [MHz]. Following the above method we obtain the counts: a = 136, b = 162, 
 -- c = 1024 and d = 26 for the horizontal timing. The horizontal synchronization signal should be '0' when "horizontal count" is between 1050 and 1185. Similarly, the 
 -- vertical synchronization signal should be '0' when "vertical count" is between 771 and 776.
