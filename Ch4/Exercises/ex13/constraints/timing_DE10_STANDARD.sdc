# settings
set_time_format -unit ns -decimal_places 3

# clocks
create_clock -name CLOCK_50M -period 20.0000 [get_ports {CLOCK_50M}]
#create_clock -name CLK_100 -period 10000000.0000 [get_ports {CLK_100}]

# define all PLL clocks
derive_pll_clocks

# compute the jitter behavior of the PLLs
derive_clock_uncertainty


