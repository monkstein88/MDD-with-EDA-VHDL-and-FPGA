# Using Intel CYCLONE V SE (5CSXFC6D6F31C6N device) on the DE10 Standard Board


# === SET THE FPGA PINS ALLOCATION TO PORTS ====
# The clock source - 50 MHz crystal - input
set_location_assignment PIN_AF14 -to CLOCK_50M  ;# CLOCK_50

# Push buttons - active low (GND) 
set_location_assignment PIN_AJ4  -to KEY[0] ;   # KEY(0) segment
set_location_assignment PIN_AK4  -to KEY[1] ;   # KEY(1) segment
set_location_assignment PIN_AA14 -to KEY[2] ;   # KEY(2) segment
set_location_assignment PIN_AA15 -to KEY[3] ;   # KEY(3) segment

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
set_location_assignment PIN_AA24 -to LED[0] ;   # LED[0]
set_location_assignment PIN_AB23 -to LED[1] ;   # LED[1]
set_location_assignment PIN_AC23 -to LED[2] ;   # LED[2]
set_location_assignment PIN_AD24 -to LED[3] ;   # LED[3]
set_location_assignment PIN_AG25 -to LED[4] ;   # LED[4]
set_location_assignment PIN_AF25 -to LED[5] ;   # LED[5]
set_location_assignment PIN_AE24 -to LED[6] ;   # LED[6]
set_location_assignment PIN_AF24 -to LED[7] ;   # LED[7]
set_location_assignment PIN_AB22 -to LED[8] ;   # LED[8]
set_location_assignment PIN_AC22 -to LED[9] ;   # LED[9]
#set_instance_assignment -name GLOBAL_SIGNAL GLOBAL_CLOCK -to CLOCK_50
