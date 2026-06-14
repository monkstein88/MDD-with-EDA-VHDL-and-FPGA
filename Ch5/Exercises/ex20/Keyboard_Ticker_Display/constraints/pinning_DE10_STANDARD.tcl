# Using Intel CYCLONE V SE (5CSXFC6D6F31C6N device) on the DE10 Standard Board


# === SET THE FPGA PINS ALLOCATION TO PORTS ====
# The clock source - 50 MHz crystal - input
set_location_assignment PIN_AF14 -to CLOCK_50M  ;# CLOCK_50/CLOCK_50N/clock

# Push buttons - active low (GND) 
set_location_assignment PIN_AJ4  -to KEY[0] ;   # KEY(0) segment
set_location_assignment PIN_AK4  -to KEY[1] ;   # KEY(1) segment
set_location_assignment PIN_AA14 -to KEY[2] ;   # KEY(2) segment
set_location_assignment PIN_AA15 -to KEY[3] ;   # KEY(3) segment

# PS/2 interface - Keyboard and Mouse 
set_location_assignment PIN_AB25 -to ps2_clk ;   # for Keyboard
set_location_assignment PIN_AA25 -to ps2_dat ;   # for Keyboard

# Push buttons - active high - down position (towards edge of board) - '0' , high position (towards board's inwards) - '1'
set_location_assignment PIN_AB30 -to SW[0] ;   # SW(0) segment
set_location_assignment PIN_Y27  -to SW[1] ;   # SW(1) segment
set_location_assignment PIN_AB28 -to SW[2] ;   # SW(2) segment
set_location_assignment PIN_AC30 -to SW[3] ;   # SW(3) segment
set_location_assignment PIN_W25  -to SW[4] ;   # SW(0) segment
set_location_assignment PIN_V25  -to SW[5] ;   # SW(1) segment
set_location_assignment PIN_AC28 -to SW[6] ;   # SW(2) segment
set_location_assignment PIN_AD30 -to SW[7] ;   # SW(3) segment
set_location_assignment PIN_AC29 -to SW[8] ;   # SW(2) segment
set_location_assignment PIN_AA30 -to SW[9] ;   # SW(3) segment

# LEDs
set_location_assignment PIN_AA24 -to LEDR[0] ;   # LEDR(0)
set_location_assignment PIN_AB23 -to LEDR[1] ;   # LEDR(1)
set_location_assignment PIN_AC23 -to LEDR[2] ;   # LEDR(2)
set_location_assignment PIN_AD24 -to LEDR[3] ;   # LEDR(3)
set_location_assignment PIN_AG25 -to LEDR[4] ;   # LEDR(4)
set_location_assignment PIN_AF25 -to LEDR[5] ;   # LEDR(5)
set_location_assignment PIN_AE24 -to LEDR[6] ;   # LEDR(6)
set_location_assignment PIN_AF24 -to LEDR[7] ;   # LEDR(7)
set_location_assignment PIN_AB22 -to LEDR[8] ;   # LEDR(8)
set_location_assignment PIN_AC22 -to LEDR[9] ;   # LEDR(9)
#set_instance_assignment -name GLOBAL_SIGNAL GLOBAL_CLOCK -to CLOCK_50

# 7-segment (HEX) display output - active high (3.3V)

set_location_assignment PIN_W17  -to HEX0[0] ;   # HEX0-'a' segment
set_location_assignment PIN_V18  -to HEX0[1] ;   # HEX0-'b' segment
set_location_assignment PIN_AG17 -to HEX0[2] ;   # HEX0-'c' segment
set_location_assignment PIN_AG16 -to HEX0[3] ;   # HEX0-'d' segment
set_location_assignment PIN_AH17 -to HEX0[4] ;   # HEX0-'e' segment
set_location_assignment PIN_AG18 -to HEX0[5] ;   # HEX0-'f' segment
set_location_assignment PIN_AH18 -to HEX0[6] ;   # HEX0-'g' segment

set_location_assignment PIN_AF16 -to HEX1[0] ;   # HEX0-'a' segment
set_location_assignment PIN_V16  -to HEX1[1] ;   # HEX0-'b' segment
set_location_assignment PIN_AE16 -to HEX1[2] ;   # HEX0-'c' segment
set_location_assignment PIN_AD17 -to HEX1[3] ;   # HEX0-'d' segment
set_location_assignment PIN_AE18 -to HEX1[4] ;   # HEX0-'e' segment
set_location_assignment PIN_AE17 -to HEX1[5] ;   # HEX0-'f' segment
set_location_assignment PIN_V17  -to HEX1[6] ;   # HEX0-'g' segment

set_location_assignment PIN_AA21 -to HEX2[0] ;   # HEX0-'a' segment
set_location_assignment PIN_AB17 -to HEX2[1] ;   # HEX0-'b' segment
set_location_assignment PIN_AA18 -to HEX2[2] ;   # HEX0-'c' segment
set_location_assignment PIN_Y17  -to HEX2[3] ;   # HEX0-'d' segment
set_location_assignment PIN_Y18  -to HEX2[4] ;   # HEX0-'e' segment
set_location_assignment PIN_AF18 -to HEX2[5] ;   # HEX0-'f' segment
set_location_assignment PIN_W16  -to HEX2[6] ;   # HEX0-'g' segment

set_location_assignment PIN_Y19  -to HEX3[0] ;   # HEX0-'a' segment
set_location_assignment PIN_W19  -to HEX3[1] ;   # HEX0-'b' segment
set_location_assignment PIN_AD19 -to HEX3[2] ;   # HEX0-'c' segment
set_location_assignment PIN_AA20 -to HEX3[3] ;   # HEX0-'d' segment
set_location_assignment PIN_AC20 -to HEX3[4] ;   # HEX0-'e' segment
set_location_assignment PIN_AA19 -to HEX3[5] ;   # HEX0-'f' segment
set_location_assignment PIN_AD20 -to HEX3[6] ;   # HEX0-'g' segment

set_location_assignment PIN_AD21 -to HEX4[0] ;   # HEX0-'a' segment
set_location_assignment PIN_AG22 -to HEX4[1] ;   # HEX0-'b' segment
set_location_assignment PIN_AE22 -to HEX4[2] ;   # HEX0-'c' segment
set_location_assignment PIN_AE23 -to HEX4[3] ;   # HEX0-'d' segment
set_location_assignment PIN_AG23 -to HEX4[4] ;   # HEX0-'e' segment
set_location_assignment PIN_AF23 -to HEX4[5] ;   # HEX0-'f' segment
set_location_assignment PIN_AH22 -to HEX4[6] ;   # HEX0-'g' segment

set_location_assignment PIN_AF21 -to HEX5[0] ;   # HEX0-'a' segment
set_location_assignment PIN_AG21 -to HEX5[1] ;   # HEX0-'b' segment
set_location_assignment PIN_AF20 -to HEX5[2] ;   # HEX0-'c' segment
set_location_assignment PIN_AG20 -to HEX5[3] ;   # HEX0-'d' segment
set_location_assignment PIN_AE19 -to HEX5[4] ;   # HEX0-'e' segment
set_location_assignment PIN_AF19 -to HEX5[5] ;   # HEX0-'f' segment
set_location_assignment PIN_AB21 -to HEX5[6] ;   # HEX0-'g' segment