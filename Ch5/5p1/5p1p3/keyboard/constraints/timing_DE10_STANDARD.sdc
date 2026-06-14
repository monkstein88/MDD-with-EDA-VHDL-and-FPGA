# settings
set_time_format -unit ns -decimal_places 3

# clocks
create_clock -name clock -period 20.0000 [get_ports {clock}]

# define all PLL clocks
derive_pll_clocks

# compute the jitter behavior of the PLLs
derive_clock_uncertainty


