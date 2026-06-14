# Using Intel CYCLONE V SE (5CSXFC6D6F31C6N device) on the DE10 Standard Board


# === SET THE FPGA PINS ALLOCATION TO PORTS ====
# The clock source - 50 MHz crystal - input
set_location_assignment PIN_AF14 -to CLOCK  ;# CLOCK_50

# Push buttons - active low (GND) - (asynchronous) reset on the board
set_location_assignment PIN_AJ4 -to ARESET_N ; # KEY[0]
#              - active low (GND) - (asynchronous) reset on the board
set_location_assignment PIN_AK4 -to KEY_IN ;   # KEY[1]

# LED output - active high (3.3V)
set_location_assignment PIN_AA24 -to LED ;   # LED[0]