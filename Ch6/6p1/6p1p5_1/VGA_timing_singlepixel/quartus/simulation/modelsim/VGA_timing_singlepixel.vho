-- Copyright (C) 2018  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 18.1.0 Build 625 09/12/2018 SJ Standard Edition"

-- DATE "09/02/2022 22:33:17"

-- 
-- Device: Altera 5CSXFC6D6F31C6 Package FBGA896
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY ALTERA_LNSIM;
LIBRARY CYCLONEV;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE ALTERA_LNSIM.ALTERA_LNSIM_COMPONENTS.ALL;
USE CYCLONEV.CYCLONEV_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	VGA_timing_singlepixel IS
    PORT (
	CLOCK_50M : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	VGA_R : OUT std_logic_vector(7 DOWNTO 0);
	VGA_G : OUT std_logic_vector(7 DOWNTO 0);
	VGA_B : OUT std_logic_vector(7 DOWNTO 0);
	VGA_CLK : OUT std_logic;
	VGA_BLANK_N : OUT std_logic;
	VGA_HS : OUT std_logic;
	VGA_VS : OUT std_logic
	);
END VGA_timing_singlepixel;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AC30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_W25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_V25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AD30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AC29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AA30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_R[0]	=>  Location: PIN_AK29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_R[1]	=>  Location: PIN_AK28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_R[2]	=>  Location: PIN_AK27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_R[3]	=>  Location: PIN_AJ27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_R[4]	=>  Location: PIN_AH27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_R[5]	=>  Location: PIN_AF26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_R[6]	=>  Location: PIN_AG26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_R[7]	=>  Location: PIN_AJ26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_G[0]	=>  Location: PIN_AK26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_G[1]	=>  Location: PIN_AJ25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_G[2]	=>  Location: PIN_AH25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_G[3]	=>  Location: PIN_AK24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_G[4]	=>  Location: PIN_AJ24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_G[5]	=>  Location: PIN_AH24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_G[6]	=>  Location: PIN_AK23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_G[7]	=>  Location: PIN_AH23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_B[0]	=>  Location: PIN_AJ21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_B[1]	=>  Location: PIN_AJ20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_B[2]	=>  Location: PIN_AH20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_B[3]	=>  Location: PIN_AJ19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_B[4]	=>  Location: PIN_AH19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_B[5]	=>  Location: PIN_AJ17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_B[6]	=>  Location: PIN_AJ16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_B[7]	=>  Location: PIN_AK16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_CLK	=>  Location: PIN_AK21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_BLANK_N	=>  Location: PIN_AK22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_HS	=>  Location: PIN_AK19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_VS	=>  Location: PIN_AK18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF VGA_timing_singlepixel IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLOCK_50M : std_logic;
SIGNAL ww_KEY : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_SW : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_VGA_R : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_VGA_G : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_VGA_B : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_VGA_CLK : std_logic;
SIGNAL ww_VGA_BLANK_N : std_logic;
SIGNAL ww_VGA_HS : std_logic;
SIGNAL ww_VGA_VS : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ : std_logic;
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\ : std_logic;
SIGNAL \VGA|Add1~6\ : std_logic;
SIGNAL \VGA|Add1~37_sumout\ : std_logic;
SIGNAL \VGA|Add1~17_sumout\ : std_logic;
SIGNAL \VGA|Add1~18\ : std_logic;
SIGNAL \VGA|Add1~21_sumout\ : std_logic;
SIGNAL \VGA|Add1~22\ : std_logic;
SIGNAL \VGA|Add1~25_sumout\ : std_logic;
SIGNAL \VGA|Add1~26\ : std_logic;
SIGNAL \VGA|Add1~29_sumout\ : std_logic;
SIGNAL \VGA|Add1~30\ : std_logic;
SIGNAL \VGA|Add1~33_sumout\ : std_logic;
SIGNAL \VGA|Add1~38\ : std_logic;
SIGNAL \VGA|Add1~13_sumout\ : std_logic;
SIGNAL \VGA|Equal0~1_combout\ : std_logic;
SIGNAL \VGA|hcount~2_combout\ : std_logic;
SIGNAL \VGA|Add1~14\ : std_logic;
SIGNAL \VGA|Add1~9_sumout\ : std_logic;
SIGNAL \VGA|hcount~1_combout\ : std_logic;
SIGNAL \VGA|Equal0~0_combout\ : std_logic;
SIGNAL \VGA|Add1~34\ : std_logic;
SIGNAL \VGA|Add1~1_sumout\ : std_logic;
SIGNAL \VGA|hcount~0_combout\ : std_logic;
SIGNAL \VGA|Add1~2\ : std_logic;
SIGNAL \VGA|Add1~5_sumout\ : std_logic;
SIGNAL \VGA|X[6]~feeder_combout\ : std_logic;
SIGNAL \VGA|Add0~25_sumout\ : std_logic;
SIGNAL \VGA|vcount~5_combout\ : std_logic;
SIGNAL \VGA|Add0~26\ : std_logic;
SIGNAL \VGA|Add0~1_sumout\ : std_logic;
SIGNAL \VGA|vcount~0_combout\ : std_logic;
SIGNAL \VGA|Add0~2\ : std_logic;
SIGNAL \VGA|Add0~5_sumout\ : std_logic;
SIGNAL \VGA|vcount~3_combout\ : std_logic;
SIGNAL \VGA|vcount~2_combout\ : std_logic;
SIGNAL \VGA|Add0~10\ : std_logic;
SIGNAL \VGA|Add0~13_sumout\ : std_logic;
SIGNAL \VGA|vcount~7_combout\ : std_logic;
SIGNAL \VGA|vcount~1_combout\ : std_logic;
SIGNAL \VGA|Add0~6\ : std_logic;
SIGNAL \VGA|Add0~37_sumout\ : std_logic;
SIGNAL \VGA|vcount~6_combout\ : std_logic;
SIGNAL \VGA|Add0~38\ : std_logic;
SIGNAL \VGA|Add0~21_sumout\ : std_logic;
SIGNAL \VGA|vcount~12_combout\ : std_logic;
SIGNAL \VGA|Add0~22\ : std_logic;
SIGNAL \VGA|Add0~17_sumout\ : std_logic;
SIGNAL \VGA|vcount~11_combout\ : std_logic;
SIGNAL \VGA|Add0~18\ : std_logic;
SIGNAL \VGA|Add0~33_sumout\ : std_logic;
SIGNAL \VGA|vcount~10_combout\ : std_logic;
SIGNAL \VGA|Add0~34\ : std_logic;
SIGNAL \VGA|Add0~29_sumout\ : std_logic;
SIGNAL \VGA|vcount~9_combout\ : std_logic;
SIGNAL \VGA|vcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA|Add0~30\ : std_logic;
SIGNAL \VGA|Add0~9_sumout\ : std_logic;
SIGNAL \VGA|vcount~8_combout\ : std_logic;
SIGNAL \VGA|vcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA|LessThan3~0_combout\ : std_logic;
SIGNAL \VGA|Y[8]~0_combout\ : std_logic;
SIGNAL \CLOCK_50M~inputCLKENA0_outclk\ : std_logic;
SIGNAL \Add6~21_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[13]~q\ : std_logic;
SIGNAL \LessThan4~1_combout\ : std_logic;
SIGNAL \LessThan4~4_combout\ : std_logic;
SIGNAL \LessThan4~0_combout\ : std_logic;
SIGNAL \LessThan4~3_combout\ : std_logic;
SIGNAL \move_clock:loopcount[0]~q\ : std_logic;
SIGNAL \Add6~22\ : std_logic;
SIGNAL \Add6~25_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[1]~q\ : std_logic;
SIGNAL \Add6~26\ : std_logic;
SIGNAL \Add6~29_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[2]~q\ : std_logic;
SIGNAL \Add6~30\ : std_logic;
SIGNAL \Add6~33_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[3]~q\ : std_logic;
SIGNAL \Add6~34\ : std_logic;
SIGNAL \Add6~37_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[4]~q\ : std_logic;
SIGNAL \Add6~38\ : std_logic;
SIGNAL \Add6~13_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[5]~q\ : std_logic;
SIGNAL \Add6~14\ : std_logic;
SIGNAL \Add6~17_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[6]~q\ : std_logic;
SIGNAL \Add6~18\ : std_logic;
SIGNAL \Add6~41_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[7]~q\ : std_logic;
SIGNAL \Add6~42\ : std_logic;
SIGNAL \Add6~45_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[8]~q\ : std_logic;
SIGNAL \Add6~46\ : std_logic;
SIGNAL \Add6~49_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[9]~q\ : std_logic;
SIGNAL \Add6~50\ : std_logic;
SIGNAL \Add6~9_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[10]~q\ : std_logic;
SIGNAL \Add6~10\ : std_logic;
SIGNAL \Add6~53_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[11]~q\ : std_logic;
SIGNAL \Add6~54\ : std_logic;
SIGNAL \Add6~57_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[12]~q\ : std_logic;
SIGNAL \Add6~58\ : std_logic;
SIGNAL \Add6~61_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[13]~DUPLICATE_q\ : std_logic;
SIGNAL \Add6~62\ : std_logic;
SIGNAL \Add6~65_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[14]~q\ : std_logic;
SIGNAL \Add6~66\ : std_logic;
SIGNAL \Add6~5_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[15]~q\ : std_logic;
SIGNAL \Add6~6\ : std_logic;
SIGNAL \Add6~1_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[16]~q\ : std_logic;
SIGNAL \Add6~2\ : std_logic;
SIGNAL \Add6~69_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[17]~q\ : std_logic;
SIGNAL \Add6~70\ : std_logic;
SIGNAL \Add6~73_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[18]~q\ : std_logic;
SIGNAL \Add6~74\ : std_logic;
SIGNAL \Add6~77_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[19]~q\ : std_logic;
SIGNAL \Add6~78\ : std_logic;
SIGNAL \Add6~81_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[20]~q\ : std_logic;
SIGNAL \LessThan4~2_combout\ : std_logic;
SIGNAL \mclock~0_combout\ : std_logic;
SIGNAL \mclock~feeder_combout\ : std_logic;
SIGNAL \mclock~q\ : std_logic;
SIGNAL \Add2~33_sumout\ : std_logic;
SIGNAL \Add2~2\ : std_logic;
SIGNAL \Add2~5_sumout\ : std_logic;
SIGNAL \Add2~6\ : std_logic;
SIGNAL \Add2~9_sumout\ : std_logic;
SIGNAL \Add2~10\ : std_logic;
SIGNAL \Add2~29_sumout\ : std_logic;
SIGNAL \Equal8~0_combout\ : std_logic;
SIGNAL \Equal8~1_combout\ : std_logic;
SIGNAL \Equal8~2_combout\ : std_logic;
SIGNAL \Add2~34\ : std_logic;
SIGNAL \Add2~37_sumout\ : std_logic;
SIGNAL \Add2~38\ : std_logic;
SIGNAL \Add2~25_sumout\ : std_logic;
SIGNAL \Add2~26\ : std_logic;
SIGNAL \Add2~13_sumout\ : std_logic;
SIGNAL \Add2~14\ : std_logic;
SIGNAL \Add2~17_sumout\ : std_logic;
SIGNAL \Add2~18\ : std_logic;
SIGNAL \Add2~21_sumout\ : std_logic;
SIGNAL \mx[5]~DUPLICATE_q\ : std_logic;
SIGNAL \Add2~22\ : std_logic;
SIGNAL \Add2~1_sumout\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~2\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~14\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \LessThan1~2_combout\ : std_logic;
SIGNAL \Add3~13_sumout\ : std_logic;
SIGNAL \Add3~2\ : std_logic;
SIGNAL \Add3~5_sumout\ : std_logic;
SIGNAL \Add3~6\ : std_logic;
SIGNAL \Add3~9_sumout\ : std_logic;
SIGNAL \Equal9~0_combout\ : std_logic;
SIGNAL \Equal9~1_combout\ : std_logic;
SIGNAL \Add3~14\ : std_logic;
SIGNAL \Add3~17_sumout\ : std_logic;
SIGNAL \Add3~18\ : std_logic;
SIGNAL \Add3~21_sumout\ : std_logic;
SIGNAL \Add3~22\ : std_logic;
SIGNAL \Add3~25_sumout\ : std_logic;
SIGNAL \Add3~26\ : std_logic;
SIGNAL \Add3~29_sumout\ : std_logic;
SIGNAL \Add3~30\ : std_logic;
SIGNAL \Add3~33_sumout\ : std_logic;
SIGNAL \Add3~34\ : std_logic;
SIGNAL \Add3~1_sumout\ : std_logic;
SIGNAL \LessThan2~0_combout\ : std_logic;
SIGNAL \my[5]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA_R~3_combout\ : std_logic;
SIGNAL \LessThan2~5_combout\ : std_logic;
SIGNAL \LessThan2~3_combout\ : std_logic;
SIGNAL \LessThan2~4_combout\ : std_logic;
SIGNAL \LessThan2~6_combout\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \VGA_R~13_combout\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \VGA_R~14_combout\ : std_logic;
SIGNAL \my[0]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan2~1_combout\ : std_logic;
SIGNAL \VGA_R~4_combout\ : std_logic;
SIGNAL \LessThan2~2_combout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \LessThan0~4_combout\ : std_logic;
SIGNAL \VGA_R~11_combout\ : std_logic;
SIGNAL \LessThan0~7_combout\ : std_logic;
SIGNAL \VGA_R~12_combout\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \LessThan1~1_combout\ : std_logic;
SIGNAL \VGA_R~15_combout\ : std_logic;
SIGNAL \LessThan0~5_combout\ : std_logic;
SIGNAL \LessThan0~6_combout\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \VGA_R~9_combout\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \VGA_R~10_combout\ : std_logic;
SIGNAL \Add0~26\ : std_logic;
SIGNAL \Add0~30\ : std_logic;
SIGNAL \Add0~34\ : std_logic;
SIGNAL \Add0~2\ : std_logic;
SIGNAL \Add0~6\ : std_logic;
SIGNAL \Add0~10\ : std_logic;
SIGNAL \Add0~13_sumout\ : std_logic;
SIGNAL \Add0~14\ : std_logic;
SIGNAL \Add0~17_sumout\ : std_logic;
SIGNAL \Add0~18\ : std_logic;
SIGNAL \Add0~21_sumout\ : std_logic;
SIGNAL \LessThan3~2_combout\ : std_logic;
SIGNAL \VGA_R~2_combout\ : std_logic;
SIGNAL \Add0~9_sumout\ : std_logic;
SIGNAL \Add0~1_sumout\ : std_logic;
SIGNAL \Add0~25_sumout\ : std_logic;
SIGNAL \Add0~29_sumout\ : std_logic;
SIGNAL \Add0~33_sumout\ : std_logic;
SIGNAL \LessThan3~0_combout\ : std_logic;
SIGNAL \Add0~5_sumout\ : std_logic;
SIGNAL \LessThan3~1_combout\ : std_logic;
SIGNAL \LessThan3~3_combout\ : std_logic;
SIGNAL \LessThan1~5_combout\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \LessThan1~4_combout\ : std_logic;
SIGNAL \LessThan1~3_combout\ : std_logic;
SIGNAL \LessThan1~6_combout\ : std_logic;
SIGNAL \VGA_R~7_combout\ : std_logic;
SIGNAL \VGA_R~5_combout\ : std_logic;
SIGNAL \VGA_R~6_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \VGA_R~1_combout\ : std_logic;
SIGNAL \VGA_R~8_combout\ : std_logic;
SIGNAL \Equal5~1_combout\ : std_logic;
SIGNAL \Equal4~1_combout\ : std_logic;
SIGNAL \Equal5~0_combout\ : std_logic;
SIGNAL \Equal4~2_combout\ : std_logic;
SIGNAL \Equal4~3_combout\ : std_logic;
SIGNAL \Equal5~2_combout\ : std_logic;
SIGNAL \Equal4~0_combout\ : std_logic;
SIGNAL \VGA_R~0_combout\ : std_logic;
SIGNAL \VGA_R~16_combout\ : std_logic;
SIGNAL \VGA_R~17_combout\ : std_logic;
SIGNAL \LessThan0~8_combout\ : std_logic;
SIGNAL \VGA_R~18_combout\ : std_logic;
SIGNAL \Add5~14\ : std_logic;
SIGNAL \Add5~17_sumout\ : std_logic;
SIGNAL \Equal7~1_combout\ : std_logic;
SIGNAL \Add5~13_sumout\ : std_logic;
SIGNAL \Equal7~2_combout\ : std_logic;
SIGNAL \Add5~18\ : std_logic;
SIGNAL \Add5~2\ : std_logic;
SIGNAL \Add5~5_sumout\ : std_logic;
SIGNAL \Add5~6\ : std_logic;
SIGNAL \Add5~9_sumout\ : std_logic;
SIGNAL \Add5~1_sumout\ : std_logic;
SIGNAL \Equal7~0_combout\ : std_logic;
SIGNAL \Add5~10\ : std_logic;
SIGNAL \Add5~22\ : std_logic;
SIGNAL \Add5~25_sumout\ : std_logic;
SIGNAL \Add5~21_sumout\ : std_logic;
SIGNAL \Equal7~3_combout\ : std_logic;
SIGNAL \VGA_G~1_combout\ : std_logic;
SIGNAL \Add4~14\ : std_logic;
SIGNAL \Add4~18\ : std_logic;
SIGNAL \Add4~22\ : std_logic;
SIGNAL \Add4~26\ : std_logic;
SIGNAL \Add4~30\ : std_logic;
SIGNAL \Add4~2\ : std_logic;
SIGNAL \Add4~5_sumout\ : std_logic;
SIGNAL \Add4~1_sumout\ : std_logic;
SIGNAL \Add4~6\ : std_logic;
SIGNAL \Add4~9_sumout\ : std_logic;
SIGNAL \Equal6~0_combout\ : std_logic;
SIGNAL \Add4~17_sumout\ : std_logic;
SIGNAL \Add4~13_sumout\ : std_logic;
SIGNAL \Equal6~1_combout\ : std_logic;
SIGNAL \Equal6~2_combout\ : std_logic;
SIGNAL \Add4~29_sumout\ : std_logic;
SIGNAL \Add4~25_sumout\ : std_logic;
SIGNAL \Add4~21_sumout\ : std_logic;
SIGNAL \Equal6~3_combout\ : std_logic;
SIGNAL \VGA_G~0_combout\ : std_logic;
SIGNAL \VGA_G~2_combout\ : std_logic;
SIGNAL \VGA_B~0_combout\ : std_logic;
SIGNAL \VGA|process_0~0_combout\ : std_logic;
SIGNAL \VGA|BLANK~q\ : std_logic;
SIGNAL \VGA|Equal2~0_combout\ : std_logic;
SIGNAL \VGA|VGA_HS~0_combout\ : std_logic;
SIGNAL \VGA|VGA_HS~q\ : std_logic;
SIGNAL \VGA|Equal0~2_combout\ : std_logic;
SIGNAL \VGA|Equal4~2_combout\ : std_logic;
SIGNAL \VGA|vcount~4_combout\ : std_logic;
SIGNAL \VGA|Equal4~0_combout\ : std_logic;
SIGNAL \VGA|Equal4~1_combout\ : std_logic;
SIGNAL \VGA|VGA_VS~0_combout\ : std_logic;
SIGNAL \VGA|VGA_VS~q\ : std_logic;
SIGNAL my : std_logic_vector(8 DOWNTO 0);
SIGNAL mx : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA|X\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|fboutclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA|Y\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \VGA|hcount\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA|vcount\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \ALT_INV_move_clock:loopcount[20]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[19]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[18]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[17]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[14]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[13]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[12]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[11]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[10]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[15]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[16]~q\ : std_logic;
SIGNAL \VGA|ALT_INV_Add0~37_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add0~33_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add0~29_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add0~25_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add0~17_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add0~13_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add0~9_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add0~5_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add0~1_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add1~37_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add1~33_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add1~29_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add1~25_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add1~21_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add1~17_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add1~13_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add1~9_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add1~5_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_Add1~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add5~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add5~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add5~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add5~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add5~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add5~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add5~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~1_sumout\ : std_logic;
SIGNAL ALT_INV_mx : std_logic_vector(9 DOWNTO 0);
SIGNAL \ALT_INV_Add0~33_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~25_sumout\ : std_logic;
SIGNAL ALT_INV_my : std_logic_vector(8 DOWNTO 0);
SIGNAL \ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~37_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~33_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~33_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~37_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~33_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~1_sumout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[13]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_mx[5]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_my[0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_my[5]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_LessThan4~4_combout\ : std_logic;
SIGNAL \ALT_INV_mclock~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan4~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan4~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan4~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal4~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~6_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal4~1_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~5_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~4_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal0~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~3_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~1_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_hcount~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_hcount~1_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_hcount~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal8~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal8~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal9~0_combout\ : std_logic;
SIGNAL \ALT_INV_mclock~q\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA|ALT_INV_hcount\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA|ALT_INV_LessThan3~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_VGA_VS~q\ : std_logic;
SIGNAL \VGA|ALT_INV_VGA_HS~q\ : std_logic;
SIGNAL \ALT_INV_VGA_G~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal7~3_combout\ : std_logic;
SIGNAL \ALT_INV_Equal7~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal7~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal7~0_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_G~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal6~3_combout\ : std_logic;
SIGNAL \ALT_INV_Equal6~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal6~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal6~0_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~18_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~17_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~8_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~15_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~6_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~5_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~4_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~1_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~14_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~13_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~12_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~11_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~7_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~0_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~10_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~9_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~6_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~5_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~4_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~0_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~8_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~7_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~6_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~5_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~4_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~0_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~6_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~5_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~4_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~0_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal5~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Y\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \ALT_INV_Equal5~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal5~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~3_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_X\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \ALT_INV_Equal4~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~0_combout\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_KEY <= KEY;
ww_SW <= SW;
VGA_R <= ww_VGA_R;
VGA_G <= ww_VGA_G;
VGA_B <= ww_VGA_B;
VGA_CLK <= ww_VGA_CLK;
VGA_BLANK_N <= ww_VGA_BLANK_N;
VGA_HS <= ww_VGA_HS;
VGA_VS <= ww_VGA_VS;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(0);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(1);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(2);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(3);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(4);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(5);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(6);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(7);

\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(0);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(1);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(2);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(3);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(4);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(5);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(6);
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(7);

\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ <= (gnd & gnd & gnd & \CLOCK_50M~input_o\);

\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ <= (\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ & \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\
& \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ & \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ & \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\
& \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ & \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ & \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\
);

\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ <= \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\(6);

\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ <= (\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ & 
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ & \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ & 
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ & \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ & 
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ & \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ & 
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\);
\ALT_INV_move_clock:loopcount[20]~q\ <= NOT \move_clock:loopcount[20]~q\;
\ALT_INV_move_clock:loopcount[19]~q\ <= NOT \move_clock:loopcount[19]~q\;
\ALT_INV_move_clock:loopcount[18]~q\ <= NOT \move_clock:loopcount[18]~q\;
\ALT_INV_move_clock:loopcount[17]~q\ <= NOT \move_clock:loopcount[17]~q\;
\ALT_INV_move_clock:loopcount[14]~q\ <= NOT \move_clock:loopcount[14]~q\;
\ALT_INV_move_clock:loopcount[13]~q\ <= NOT \move_clock:loopcount[13]~q\;
\ALT_INV_move_clock:loopcount[12]~q\ <= NOT \move_clock:loopcount[12]~q\;
\ALT_INV_move_clock:loopcount[11]~q\ <= NOT \move_clock:loopcount[11]~q\;
\ALT_INV_move_clock:loopcount[9]~q\ <= NOT \move_clock:loopcount[9]~q\;
\ALT_INV_move_clock:loopcount[8]~q\ <= NOT \move_clock:loopcount[8]~q\;
\ALT_INV_move_clock:loopcount[7]~q\ <= NOT \move_clock:loopcount[7]~q\;
\ALT_INV_move_clock:loopcount[4]~q\ <= NOT \move_clock:loopcount[4]~q\;
\ALT_INV_move_clock:loopcount[3]~q\ <= NOT \move_clock:loopcount[3]~q\;
\ALT_INV_move_clock:loopcount[2]~q\ <= NOT \move_clock:loopcount[2]~q\;
\ALT_INV_move_clock:loopcount[1]~q\ <= NOT \move_clock:loopcount[1]~q\;
\ALT_INV_move_clock:loopcount[0]~q\ <= NOT \move_clock:loopcount[0]~q\;
\ALT_INV_move_clock:loopcount[6]~q\ <= NOT \move_clock:loopcount[6]~q\;
\ALT_INV_move_clock:loopcount[5]~q\ <= NOT \move_clock:loopcount[5]~q\;
\ALT_INV_move_clock:loopcount[10]~q\ <= NOT \move_clock:loopcount[10]~q\;
\ALT_INV_move_clock:loopcount[15]~q\ <= NOT \move_clock:loopcount[15]~q\;
\ALT_INV_move_clock:loopcount[16]~q\ <= NOT \move_clock:loopcount[16]~q\;
\VGA|ALT_INV_Add0~37_sumout\ <= NOT \VGA|Add0~37_sumout\;
\VGA|ALT_INV_Add0~33_sumout\ <= NOT \VGA|Add0~33_sumout\;
\VGA|ALT_INV_Add0~29_sumout\ <= NOT \VGA|Add0~29_sumout\;
\VGA|ALT_INV_Add0~25_sumout\ <= NOT \VGA|Add0~25_sumout\;
\VGA|ALT_INV_Add0~21_sumout\ <= NOT \VGA|Add0~21_sumout\;
\VGA|ALT_INV_Add0~17_sumout\ <= NOT \VGA|Add0~17_sumout\;
\VGA|ALT_INV_Add0~13_sumout\ <= NOT \VGA|Add0~13_sumout\;
\VGA|ALT_INV_Add0~9_sumout\ <= NOT \VGA|Add0~9_sumout\;
\VGA|ALT_INV_Add0~5_sumout\ <= NOT \VGA|Add0~5_sumout\;
\VGA|ALT_INV_Add0~1_sumout\ <= NOT \VGA|Add0~1_sumout\;
\VGA|ALT_INV_Add1~37_sumout\ <= NOT \VGA|Add1~37_sumout\;
\VGA|ALT_INV_Add1~33_sumout\ <= NOT \VGA|Add1~33_sumout\;
\VGA|ALT_INV_Add1~29_sumout\ <= NOT \VGA|Add1~29_sumout\;
\VGA|ALT_INV_Add1~25_sumout\ <= NOT \VGA|Add1~25_sumout\;
\VGA|ALT_INV_Add1~21_sumout\ <= NOT \VGA|Add1~21_sumout\;
\VGA|ALT_INV_Add1~17_sumout\ <= NOT \VGA|Add1~17_sumout\;
\VGA|ALT_INV_Add1~13_sumout\ <= NOT \VGA|Add1~13_sumout\;
\VGA|ALT_INV_Add1~9_sumout\ <= NOT \VGA|Add1~9_sumout\;
\VGA|ALT_INV_Add1~5_sumout\ <= NOT \VGA|Add1~5_sumout\;
\VGA|ALT_INV_Add1~1_sumout\ <= NOT \VGA|Add1~1_sumout\;
\ALT_INV_Add5~25_sumout\ <= NOT \Add5~25_sumout\;
\ALT_INV_Add5~21_sumout\ <= NOT \Add5~21_sumout\;
\ALT_INV_Add5~17_sumout\ <= NOT \Add5~17_sumout\;
\ALT_INV_Add5~13_sumout\ <= NOT \Add5~13_sumout\;
\ALT_INV_Add5~9_sumout\ <= NOT \Add5~9_sumout\;
\ALT_INV_Add5~5_sumout\ <= NOT \Add5~5_sumout\;
\ALT_INV_Add5~1_sumout\ <= NOT \Add5~1_sumout\;
\ALT_INV_Add4~29_sumout\ <= NOT \Add4~29_sumout\;
\ALT_INV_Add4~25_sumout\ <= NOT \Add4~25_sumout\;
\ALT_INV_Add4~21_sumout\ <= NOT \Add4~21_sumout\;
\ALT_INV_Add4~17_sumout\ <= NOT \Add4~17_sumout\;
\ALT_INV_Add4~13_sumout\ <= NOT \Add4~13_sumout\;
\ALT_INV_Add4~9_sumout\ <= NOT \Add4~9_sumout\;
\ALT_INV_Add4~5_sumout\ <= NOT \Add4~5_sumout\;
\ALT_INV_Add4~1_sumout\ <= NOT \Add4~1_sumout\;
ALT_INV_mx(9) <= NOT mx(9);
ALT_INV_mx(8) <= NOT mx(8);
ALT_INV_mx(1) <= NOT mx(1);
ALT_INV_mx(0) <= NOT mx(0);
ALT_INV_mx(3) <= NOT mx(3);
ALT_INV_mx(2) <= NOT mx(2);
ALT_INV_mx(7) <= NOT mx(7);
ALT_INV_mx(6) <= NOT mx(6);
ALT_INV_mx(5) <= NOT mx(5);
ALT_INV_mx(4) <= NOT mx(4);
\ALT_INV_Add0~33_sumout\ <= NOT \Add0~33_sumout\;
\ALT_INV_Add0~29_sumout\ <= NOT \Add0~29_sumout\;
\ALT_INV_Add0~25_sumout\ <= NOT \Add0~25_sumout\;
ALT_INV_my(1) <= NOT my(1);
ALT_INV_my(0) <= NOT my(0);
ALT_INV_my(3) <= NOT my(3);
ALT_INV_my(2) <= NOT my(2);
ALT_INV_my(5) <= NOT my(5);
ALT_INV_my(4) <= NOT my(4);
ALT_INV_my(8) <= NOT my(8);
ALT_INV_my(7) <= NOT my(7);
ALT_INV_my(6) <= NOT my(6);
\ALT_INV_Add0~21_sumout\ <= NOT \Add0~21_sumout\;
\ALT_INV_Add0~17_sumout\ <= NOT \Add0~17_sumout\;
\ALT_INV_Add0~13_sumout\ <= NOT \Add0~13_sumout\;
\ALT_INV_Add0~9_sumout\ <= NOT \Add0~9_sumout\;
\ALT_INV_Add0~5_sumout\ <= NOT \Add0~5_sumout\;
\ALT_INV_Add0~1_sumout\ <= NOT \Add0~1_sumout\;
\ALT_INV_Add1~37_sumout\ <= NOT \Add1~37_sumout\;
\ALT_INV_Add1~33_sumout\ <= NOT \Add1~33_sumout\;
\ALT_INV_Add1~29_sumout\ <= NOT \Add1~29_sumout\;
\ALT_INV_Add1~25_sumout\ <= NOT \Add1~25_sumout\;
\ALT_INV_Add1~21_sumout\ <= NOT \Add1~21_sumout\;
\ALT_INV_Add1~17_sumout\ <= NOT \Add1~17_sumout\;
\ALT_INV_Add1~13_sumout\ <= NOT \Add1~13_sumout\;
\ALT_INV_Add1~9_sumout\ <= NOT \Add1~9_sumout\;
\ALT_INV_Add1~5_sumout\ <= NOT \Add1~5_sumout\;
\ALT_INV_Add1~1_sumout\ <= NOT \Add1~1_sumout\;
\ALT_INV_Add3~33_sumout\ <= NOT \Add3~33_sumout\;
\ALT_INV_Add3~29_sumout\ <= NOT \Add3~29_sumout\;
\ALT_INV_Add3~25_sumout\ <= NOT \Add3~25_sumout\;
\ALT_INV_Add3~21_sumout\ <= NOT \Add3~21_sumout\;
\ALT_INV_Add3~17_sumout\ <= NOT \Add3~17_sumout\;
\ALT_INV_Add3~13_sumout\ <= NOT \Add3~13_sumout\;
\ALT_INV_Add3~9_sumout\ <= NOT \Add3~9_sumout\;
\ALT_INV_Add3~5_sumout\ <= NOT \Add3~5_sumout\;
\ALT_INV_Add3~1_sumout\ <= NOT \Add3~1_sumout\;
\ALT_INV_Add2~37_sumout\ <= NOT \Add2~37_sumout\;
\ALT_INV_Add2~33_sumout\ <= NOT \Add2~33_sumout\;
\ALT_INV_Add2~29_sumout\ <= NOT \Add2~29_sumout\;
\ALT_INV_Add2~25_sumout\ <= NOT \Add2~25_sumout\;
\ALT_INV_Add2~21_sumout\ <= NOT \Add2~21_sumout\;
\ALT_INV_Add2~17_sumout\ <= NOT \Add2~17_sumout\;
\ALT_INV_Add2~13_sumout\ <= NOT \Add2~13_sumout\;
\ALT_INV_Add2~9_sumout\ <= NOT \Add2~9_sumout\;
\ALT_INV_Add2~5_sumout\ <= NOT \Add2~5_sumout\;
\ALT_INV_Add2~1_sumout\ <= NOT \Add2~1_sumout\;
\VGA|ALT_INV_vcount[7]~DUPLICATE_q\ <= NOT \VGA|vcount[7]~DUPLICATE_q\;
\VGA|ALT_INV_vcount[8]~DUPLICATE_q\ <= NOT \VGA|vcount[8]~DUPLICATE_q\;
\ALT_INV_move_clock:loopcount[13]~DUPLICATE_q\ <= NOT \move_clock:loopcount[13]~DUPLICATE_q\;
\ALT_INV_mx[5]~DUPLICATE_q\ <= NOT \mx[5]~DUPLICATE_q\;
\ALT_INV_my[0]~DUPLICATE_q\ <= NOT \my[0]~DUPLICATE_q\;
\ALT_INV_my[5]~DUPLICATE_q\ <= NOT \my[5]~DUPLICATE_q\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_LessThan4~4_combout\ <= NOT \LessThan4~4_combout\;
\ALT_INV_mclock~0_combout\ <= NOT \mclock~0_combout\;
\ALT_INV_LessThan4~2_combout\ <= NOT \LessThan4~2_combout\;
\ALT_INV_LessThan4~1_combout\ <= NOT \LessThan4~1_combout\;
\ALT_INV_LessThan4~0_combout\ <= NOT \LessThan4~0_combout\;
\VGA|ALT_INV_Equal4~2_combout\ <= NOT \VGA|Equal4~2_combout\;
\VGA|ALT_INV_vcount~6_combout\ <= NOT \VGA|vcount~6_combout\;
\VGA|ALT_INV_Equal4~1_combout\ <= NOT \VGA|Equal4~1_combout\;
\VGA|ALT_INV_vcount~5_combout\ <= NOT \VGA|vcount~5_combout\;
\VGA|ALT_INV_Equal4~0_combout\ <= NOT \VGA|Equal4~0_combout\;
\VGA|ALT_INV_vcount~4_combout\ <= NOT \VGA|vcount~4_combout\;
\VGA|ALT_INV_Equal0~2_combout\ <= NOT \VGA|Equal0~2_combout\;
\VGA|ALT_INV_vcount~3_combout\ <= NOT \VGA|vcount~3_combout\;
\VGA|ALT_INV_vcount~2_combout\ <= NOT \VGA|vcount~2_combout\;
\VGA|ALT_INV_vcount~1_combout\ <= NOT \VGA|vcount~1_combout\;
\VGA|ALT_INV_vcount~0_combout\ <= NOT \VGA|vcount~0_combout\;
\VGA|ALT_INV_Equal2~0_combout\ <= NOT \VGA|Equal2~0_combout\;
\VGA|ALT_INV_hcount~2_combout\ <= NOT \VGA|hcount~2_combout\;
\VGA|ALT_INV_hcount~1_combout\ <= NOT \VGA|hcount~1_combout\;
\VGA|ALT_INV_hcount~0_combout\ <= NOT \VGA|hcount~0_combout\;
\VGA|ALT_INV_Equal0~1_combout\ <= NOT \VGA|Equal0~1_combout\;
\VGA|ALT_INV_Equal0~0_combout\ <= NOT \VGA|Equal0~0_combout\;
\ALT_INV_Equal8~1_combout\ <= NOT \Equal8~1_combout\;
\ALT_INV_Equal8~0_combout\ <= NOT \Equal8~0_combout\;
\ALT_INV_Equal9~0_combout\ <= NOT \Equal9~0_combout\;
\ALT_INV_mclock~q\ <= NOT \mclock~q\;
\VGA|ALT_INV_vcount\(4) <= NOT \VGA|vcount\(4);
\VGA|ALT_INV_vcount\(3) <= NOT \VGA|vcount\(3);
\VGA|ALT_INV_vcount\(2) <= NOT \VGA|vcount\(2);
\VGA|ALT_INV_vcount\(1) <= NOT \VGA|vcount\(1);
\VGA|ALT_INV_vcount\(0) <= NOT \VGA|vcount\(0);
\VGA|ALT_INV_hcount\(1) <= NOT \VGA|hcount\(1);
\VGA|ALT_INV_hcount\(0) <= NOT \VGA|hcount\(0);
\VGA|ALT_INV_hcount\(2) <= NOT \VGA|hcount\(2);
\VGA|ALT_INV_hcount\(5) <= NOT \VGA|hcount\(5);
\VGA|ALT_INV_hcount\(4) <= NOT \VGA|hcount\(4);
\VGA|ALT_INV_hcount\(3) <= NOT \VGA|hcount\(3);
\VGA|ALT_INV_LessThan3~0_combout\ <= NOT \VGA|LessThan3~0_combout\;
\VGA|ALT_INV_vcount\(5) <= NOT \VGA|vcount\(5);
\VGA|ALT_INV_vcount\(6) <= NOT \VGA|vcount\(6);
\VGA|ALT_INV_vcount\(7) <= NOT \VGA|vcount\(7);
\VGA|ALT_INV_vcount\(8) <= NOT \VGA|vcount\(8);
\VGA|ALT_INV_hcount\(7) <= NOT \VGA|hcount\(7);
\VGA|ALT_INV_hcount\(8) <= NOT \VGA|hcount\(8);
\VGA|ALT_INV_hcount\(9) <= NOT \VGA|hcount\(9);
\VGA|ALT_INV_vcount\(9) <= NOT \VGA|vcount\(9);
\VGA|ALT_INV_hcount\(6) <= NOT \VGA|hcount\(6);
\VGA|ALT_INV_VGA_VS~q\ <= NOT \VGA|VGA_VS~q\;
\VGA|ALT_INV_VGA_HS~q\ <= NOT \VGA|VGA_HS~q\;
\ALT_INV_VGA_G~1_combout\ <= NOT \VGA_G~1_combout\;
\ALT_INV_Equal7~3_combout\ <= NOT \Equal7~3_combout\;
\ALT_INV_Equal7~2_combout\ <= NOT \Equal7~2_combout\;
\ALT_INV_Equal7~1_combout\ <= NOT \Equal7~1_combout\;
\ALT_INV_Equal7~0_combout\ <= NOT \Equal7~0_combout\;
\ALT_INV_VGA_G~0_combout\ <= NOT \VGA_G~0_combout\;
\ALT_INV_Equal6~3_combout\ <= NOT \Equal6~3_combout\;
\ALT_INV_Equal6~2_combout\ <= NOT \Equal6~2_combout\;
\ALT_INV_Equal6~1_combout\ <= NOT \Equal6~1_combout\;
\ALT_INV_Equal6~0_combout\ <= NOT \Equal6~0_combout\;
\ALT_INV_VGA_R~18_combout\ <= NOT \VGA_R~18_combout\;
\ALT_INV_VGA_R~17_combout\ <= NOT \VGA_R~17_combout\;
\ALT_INV_LessThan0~8_combout\ <= NOT \LessThan0~8_combout\;
\ALT_INV_VGA_R~15_combout\ <= NOT \VGA_R~15_combout\;
\ALT_INV_LessThan2~6_combout\ <= NOT \LessThan2~6_combout\;
\ALT_INV_LessThan2~5_combout\ <= NOT \LessThan2~5_combout\;
\ALT_INV_LessThan2~4_combout\ <= NOT \LessThan2~4_combout\;
\ALT_INV_LessThan2~3_combout\ <= NOT \LessThan2~3_combout\;
\ALT_INV_LessThan2~2_combout\ <= NOT \LessThan2~2_combout\;
\ALT_INV_LessThan2~1_combout\ <= NOT \LessThan2~1_combout\;
\ALT_INV_VGA_R~14_combout\ <= NOT \VGA_R~14_combout\;
\ALT_INV_VGA_R~13_combout\ <= NOT \VGA_R~13_combout\;
\ALT_INV_VGA_R~12_combout\ <= NOT \VGA_R~12_combout\;
\ALT_INV_VGA_R~11_combout\ <= NOT \VGA_R~11_combout\;
\ALT_INV_LessThan0~7_combout\ <= NOT \LessThan0~7_combout\;
\ALT_INV_LessThan3~3_combout\ <= NOT \LessThan3~3_combout\;
\ALT_INV_LessThan3~2_combout\ <= NOT \LessThan3~2_combout\;
\ALT_INV_LessThan3~1_combout\ <= NOT \LessThan3~1_combout\;
\ALT_INV_LessThan3~0_combout\ <= NOT \LessThan3~0_combout\;
\ALT_INV_VGA_R~10_combout\ <= NOT \VGA_R~10_combout\;
\ALT_INV_VGA_R~9_combout\ <= NOT \VGA_R~9_combout\;
\ALT_INV_LessThan0~6_combout\ <= NOT \LessThan0~6_combout\;
\ALT_INV_LessThan0~5_combout\ <= NOT \LessThan0~5_combout\;
\ALT_INV_LessThan0~4_combout\ <= NOT \LessThan0~4_combout\;
\ALT_INV_LessThan0~3_combout\ <= NOT \LessThan0~3_combout\;
\ALT_INV_LessThan0~2_combout\ <= NOT \LessThan0~2_combout\;
\ALT_INV_LessThan0~1_combout\ <= NOT \LessThan0~1_combout\;
\ALT_INV_LessThan0~0_combout\ <= NOT \LessThan0~0_combout\;
\ALT_INV_VGA_R~8_combout\ <= NOT \VGA_R~8_combout\;
\ALT_INV_VGA_R~7_combout\ <= NOT \VGA_R~7_combout\;
\ALT_INV_VGA_R~6_combout\ <= NOT \VGA_R~6_combout\;
\ALT_INV_VGA_R~5_combout\ <= NOT \VGA_R~5_combout\;
\ALT_INV_VGA_R~4_combout\ <= NOT \VGA_R~4_combout\;
\ALT_INV_VGA_R~3_combout\ <= NOT \VGA_R~3_combout\;
\ALT_INV_LessThan2~0_combout\ <= NOT \LessThan2~0_combout\;
\ALT_INV_VGA_R~2_combout\ <= NOT \VGA_R~2_combout\;
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ALT_INV_VGA_R~1_combout\ <= NOT \VGA_R~1_combout\;
\ALT_INV_LessThan1~6_combout\ <= NOT \LessThan1~6_combout\;
\ALT_INV_LessThan1~5_combout\ <= NOT \LessThan1~5_combout\;
\ALT_INV_LessThan1~4_combout\ <= NOT \LessThan1~4_combout\;
\ALT_INV_LessThan1~3_combout\ <= NOT \LessThan1~3_combout\;
\ALT_INV_LessThan1~2_combout\ <= NOT \LessThan1~2_combout\;
\ALT_INV_LessThan1~1_combout\ <= NOT \LessThan1~1_combout\;
\ALT_INV_LessThan1~0_combout\ <= NOT \LessThan1~0_combout\;
\ALT_INV_VGA_R~0_combout\ <= NOT \VGA_R~0_combout\;
\ALT_INV_Equal5~2_combout\ <= NOT \Equal5~2_combout\;
\VGA|ALT_INV_Y\(5) <= NOT \VGA|Y\(5);
\VGA|ALT_INV_Y\(4) <= NOT \VGA|Y\(4);
\VGA|ALT_INV_Y\(3) <= NOT \VGA|Y\(3);
\ALT_INV_Equal5~1_combout\ <= NOT \Equal5~1_combout\;
\VGA|ALT_INV_Y\(2) <= NOT \VGA|Y\(2);
\VGA|ALT_INV_Y\(1) <= NOT \VGA|Y\(1);
\VGA|ALT_INV_Y\(0) <= NOT \VGA|Y\(0);
\ALT_INV_Equal5~0_combout\ <= NOT \Equal5~0_combout\;
\VGA|ALT_INV_Y\(8) <= NOT \VGA|Y\(8);
\VGA|ALT_INV_Y\(7) <= NOT \VGA|Y\(7);
\VGA|ALT_INV_Y\(6) <= NOT \VGA|Y\(6);
\ALT_INV_Equal4~3_combout\ <= NOT \Equal4~3_combout\;
\ALT_INV_Equal4~2_combout\ <= NOT \Equal4~2_combout\;
\VGA|ALT_INV_X\(1) <= NOT \VGA|X\(1);
\VGA|ALT_INV_X\(0) <= NOT \VGA|X\(0);
\VGA|ALT_INV_X\(9) <= NOT \VGA|X\(9);
\VGA|ALT_INV_X\(2) <= NOT \VGA|X\(2);
\ALT_INV_Equal4~1_combout\ <= NOT \Equal4~1_combout\;
\VGA|ALT_INV_X\(5) <= NOT \VGA|X\(5);
\VGA|ALT_INV_X\(4) <= NOT \VGA|X\(4);
\VGA|ALT_INV_X\(3) <= NOT \VGA|X\(3);
\ALT_INV_Equal4~0_combout\ <= NOT \Equal4~0_combout\;
\VGA|ALT_INV_X\(8) <= NOT \VGA|X\(8);
\VGA|ALT_INV_X\(7) <= NOT \VGA|X\(7);
\VGA|ALT_INV_X\(6) <= NOT \VGA|X\(6);

-- Location: IOOBUF_X82_Y0_N93
\VGA_R[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_R~16_combout\,
	devoe => ww_devoe,
	o => ww_VGA_R(0));

-- Location: IOOBUF_X82_Y0_N76
\VGA_R[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_R~16_combout\,
	devoe => ww_devoe,
	o => ww_VGA_R(1));

-- Location: IOOBUF_X80_Y0_N53
\VGA_R[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_R~16_combout\,
	devoe => ww_devoe,
	o => ww_VGA_R(2));

-- Location: IOOBUF_X80_Y0_N36
\VGA_R[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_R~16_combout\,
	devoe => ww_devoe,
	o => ww_VGA_R(3));

-- Location: IOOBUF_X84_Y0_N53
\VGA_R[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_R~16_combout\,
	devoe => ww_devoe,
	o => ww_VGA_R(4));

-- Location: IOOBUF_X86_Y0_N53
\VGA_R[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_R~16_combout\,
	devoe => ww_devoe,
	o => ww_VGA_R(5));

-- Location: IOOBUF_X84_Y0_N36
\VGA_R[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_R~16_combout\,
	devoe => ww_devoe,
	o => ww_VGA_R(6));

-- Location: IOOBUF_X76_Y0_N36
\VGA_R[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_R~16_combout\,
	devoe => ww_devoe,
	o => ww_VGA_R(7));

-- Location: IOOBUF_X76_Y0_N53
\VGA_G[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_G~2_combout\,
	devoe => ww_devoe,
	o => ww_VGA_G(0));

-- Location: IOOBUF_X74_Y0_N93
\VGA_G[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_G~2_combout\,
	devoe => ww_devoe,
	o => ww_VGA_G(1));

-- Location: IOOBUF_X78_Y0_N53
\VGA_G[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_G~2_combout\,
	devoe => ww_devoe,
	o => ww_VGA_G(2));

-- Location: IOOBUF_X72_Y0_N53
\VGA_G[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_G~2_combout\,
	devoe => ww_devoe,
	o => ww_VGA_G(3));

-- Location: IOOBUF_X74_Y0_N76
\VGA_G[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_G~2_combout\,
	devoe => ww_devoe,
	o => ww_VGA_G(4));

-- Location: IOOBUF_X64_Y0_N53
\VGA_G[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_G~2_combout\,
	devoe => ww_devoe,
	o => ww_VGA_G(5));

-- Location: IOOBUF_X72_Y0_N36
\VGA_G[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_G~2_combout\,
	devoe => ww_devoe,
	o => ww_VGA_G(6));

-- Location: IOOBUF_X70_Y0_N36
\VGA_G[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_G~2_combout\,
	devoe => ww_devoe,
	o => ww_VGA_G(7));

-- Location: IOOBUF_X62_Y0_N53
\VGA_B[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_B~0_combout\,
	devoe => ww_devoe,
	o => ww_VGA_B(0));

-- Location: IOOBUF_X62_Y0_N36
\VGA_B[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_B~0_combout\,
	devoe => ww_devoe,
	o => ww_VGA_B(1));

-- Location: IOOBUF_X54_Y0_N19
\VGA_B[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_B~0_combout\,
	devoe => ww_devoe,
	o => ww_VGA_B(2));

-- Location: IOOBUF_X60_Y0_N36
\VGA_B[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_B~0_combout\,
	devoe => ww_devoe,
	o => ww_VGA_B(3));

-- Location: IOOBUF_X58_Y0_N93
\VGA_B[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_B~0_combout\,
	devoe => ww_devoe,
	o => ww_VGA_B(4));

-- Location: IOOBUF_X58_Y0_N42
\VGA_B[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_B~0_combout\,
	devoe => ww_devoe,
	o => ww_VGA_B(5));

-- Location: IOOBUF_X54_Y0_N36
\VGA_B[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_B~0_combout\,
	devoe => ww_devoe,
	o => ww_VGA_B(6));

-- Location: IOOBUF_X54_Y0_N53
\VGA_B[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_B~0_combout\,
	devoe => ww_devoe,
	o => ww_VGA_B(7));

-- Location: IOOBUF_X68_Y0_N36
\VGA_CLK~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	devoe => ww_devoe,
	o => ww_VGA_CLK);

-- Location: IOOBUF_X68_Y0_N53
\VGA_BLANK_N~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA|BLANK~q\,
	devoe => ww_devoe,
	o => ww_VGA_BLANK_N);

-- Location: IOOBUF_X60_Y0_N53
\VGA_HS~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA|ALT_INV_VGA_HS~q\,
	devoe => ww_devoe,
	o => ww_VGA_HS);

-- Location: IOOBUF_X58_Y0_N59
\VGA_VS~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA|ALT_INV_VGA_VS~q\,
	devoe => ww_devoe,
	o => ww_VGA_VS);

-- Location: IOIBUF_X32_Y0_N1
\CLOCK_50M~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLOCK_50M,
	o => \CLOCK_50M~input_o\);

-- Location: PLLREFCLKSELECT_X0_Y21_N0
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT\ : cyclonev_pll_refclk_select
-- pragma translate_off
GENERIC MAP (
	pll_auto_clk_sw_en => "false",
	pll_clk_loss_edge => "both_edges",
	pll_clk_loss_sw_en => "false",
	pll_clk_sw_dly => 0,
	pll_clkin_0_src => "clk_0",
	pll_clkin_1_src => "ref_clk1",
	pll_manu_clk_sw_en => "false",
	pll_sw_refclk_src => "clk_0")
-- pragma translate_on
PORT MAP (
	clkin => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\,
	clkout => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	extswitchbuf => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\);

-- Location: IOIBUF_X22_Y0_N35
\KEY[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(0),
	o => \KEY[0]~input_o\);

-- Location: FRACTIONALPLL_X0_Y15_N0
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL\ : cyclonev_fractional_pll
-- pragma translate_off
GENERIC MAP (
	dsm_accumulator_reset_value => 0,
	forcelock => "false",
	mimic_fbclk_type => "none",
	nreset_invert => "true",
	output_clock_frequency => "630.0 mhz",
	pll_atb => 0,
	pll_bwctrl => 6000,
	pll_cmp_buf_dly => "0 ps",
	pll_cp_comp => "true",
	pll_cp_current => 20,
	pll_ctrl_override_setting => "false",
	pll_dsm_dither => "disable",
	pll_dsm_out_sel => "disable",
	pll_dsm_reset => "false",
	pll_ecn_bypass => "false",
	pll_ecn_test_en => "false",
	pll_enable => "true",
	pll_fbclk_mux_1 => "glb",
	pll_fbclk_mux_2 => "m_cnt",
	pll_fractional_carry_out => 32,
	pll_fractional_division => 1,
	pll_fractional_division_string => "'0'",
	pll_fractional_value_ready => "true",
	pll_lf_testen => "false",
	pll_lock_fltr_cfg => 25,
	pll_lock_fltr_test => "false",
	pll_m_cnt_bypass_en => "false",
	pll_m_cnt_coarse_dly => "0 ps",
	pll_m_cnt_fine_dly => "0 ps",
	pll_m_cnt_hi_div => 32,
	pll_m_cnt_in_src => "ph_mux_clk",
	pll_m_cnt_lo_div => 31,
	pll_m_cnt_odd_div_duty_en => "true",
	pll_m_cnt_ph_mux_prst => 2,
	pll_m_cnt_prst => 7,
	pll_n_cnt_bypass_en => "false",
	pll_n_cnt_coarse_dly => "0 ps",
	pll_n_cnt_fine_dly => "0 ps",
	pll_n_cnt_hi_div => 3,
	pll_n_cnt_lo_div => 2,
	pll_n_cnt_odd_div_duty_en => "false",
	pll_ref_buf_dly => "0 ps",
	pll_reg_boost => 0,
	pll_regulator_bypass => "false",
	pll_ripplecap_ctrl => 0,
	pll_slf_rst => "false",
	pll_tclk_mux_en => "false",
	pll_tclk_sel => "n_src",
	pll_test_enable => "false",
	pll_testdn_enable => "false",
	pll_testup_enable => "false",
	pll_unlock_fltr_cfg => 2,
	pll_vco_div => 1,
	pll_vco_ph0_en => "true",
	pll_vco_ph1_en => "true",
	pll_vco_ph2_en => "true",
	pll_vco_ph3_en => "true",
	pll_vco_ph4_en => "true",
	pll_vco_ph5_en => "true",
	pll_vco_ph6_en => "true",
	pll_vco_ph7_en => "true",
	pll_vctrl_test_voltage => 750,
	reference_clock_frequency => "50.0 mhz",
	vccd0g_atb => "disable",
	vccd0g_output => 0,
	vccd1g_atb => "disable",
	vccd1g_output => 0,
	vccm1g_tap => 2,
	vccr_pd => "false",
	vcodiv_override => "false",
  fractional_pll_index => 0)
-- pragma translate_on
PORT MAP (
	coreclkfb => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|fboutclk_wire\(0),
	ecnc1test => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\,
	nresync => \ALT_INV_KEY[0]~input_o\,
	refclkin => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	shift => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftdonein => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	cntnen => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	fbclk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|fboutclk_wire\(0),
	tclk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	vcoph => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\,
	mhi => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\);

-- Location: PLLRECONFIG_X0_Y19_N0
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG\ : cyclonev_pll_reconfig
-- pragma translate_off
GENERIC MAP (
  fractional_pll_index => 0)
-- pragma translate_on
PORT MAP (
	cntnen => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	mhi => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\,
	shift => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftenm => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	shiften => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\);

-- Location: PLLOUTPUTCOUNTER_X0_Y20_N1
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER\ : cyclonev_pll_output_counter
-- pragma translate_off
GENERIC MAP (
	c_cnt_coarse_dly => "0 ps",
	c_cnt_fine_dly => "0 ps",
	c_cnt_in_src => "ph_mux_clk",
	c_cnt_ph_mux_prst => 0,
	c_cnt_prst => 1,
	cnt_fpll_src => "fpll_0",
	dprio0_cnt_bypass_en => "false",
	dprio0_cnt_hi_div => 13,
	dprio0_cnt_lo_div => 12,
	dprio0_cnt_odd_div_even_duty_en => "true",
	duty_cycle => 50,
	output_clock_frequency => "25.2 mhz",
	phase_shift => "0 ps",
  fractional_pll_index => 0,
  output_counter_index => 6)
-- pragma translate_on
PORT MAP (
	nen0 => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	shift0 => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\,
	tclk0 => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	up0 => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	vco0ph => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\,
	divclk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire\(0));

-- Location: CLKCTRL_G7
\VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire\(0),
	outclk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\);

-- Location: LABCELL_X48_Y3_N48
\VGA|Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~5_sumout\ = SUM(( \VGA|hcount\(6) ) + ( GND ) + ( \VGA|Add1~2\ ))
-- \VGA|Add1~6\ = CARRY(( \VGA|hcount\(6) ) + ( GND ) + ( \VGA|Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA|ALT_INV_hcount\(6),
	cin => \VGA|Add1~2\,
	sumout => \VGA|Add1~5_sumout\,
	cout => \VGA|Add1~6\);

-- Location: LABCELL_X48_Y3_N51
\VGA|Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~37_sumout\ = SUM(( \VGA|hcount\(7) ) + ( GND ) + ( \VGA|Add1~6\ ))
-- \VGA|Add1~38\ = CARRY(( \VGA|hcount\(7) ) + ( GND ) + ( \VGA|Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA|ALT_INV_hcount\(7),
	cin => \VGA|Add1~6\,
	sumout => \VGA|Add1~37_sumout\,
	cout => \VGA|Add1~38\);

-- Location: FF_X48_Y3_N53
\VGA|hcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|Add1~37_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(7));

-- Location: LABCELL_X48_Y3_N30
\VGA|Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~17_sumout\ = SUM(( \VGA|hcount\(0) ) + ( VCC ) + ( !VCC ))
-- \VGA|Add1~18\ = CARRY(( \VGA|hcount\(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA|ALT_INV_hcount\(0),
	cin => GND,
	sumout => \VGA|Add1~17_sumout\,
	cout => \VGA|Add1~18\);

-- Location: FF_X48_Y3_N32
\VGA|hcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|Add1~17_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(0));

-- Location: LABCELL_X48_Y3_N33
\VGA|Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~21_sumout\ = SUM(( \VGA|hcount\(1) ) + ( GND ) + ( \VGA|Add1~18\ ))
-- \VGA|Add1~22\ = CARRY(( \VGA|hcount\(1) ) + ( GND ) + ( \VGA|Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA|ALT_INV_hcount\(1),
	cin => \VGA|Add1~18\,
	sumout => \VGA|Add1~21_sumout\,
	cout => \VGA|Add1~22\);

-- Location: FF_X48_Y3_N35
\VGA|hcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|Add1~21_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(1));

-- Location: LABCELL_X48_Y3_N36
\VGA|Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~25_sumout\ = SUM(( \VGA|hcount\(2) ) + ( GND ) + ( \VGA|Add1~22\ ))
-- \VGA|Add1~26\ = CARRY(( \VGA|hcount\(2) ) + ( GND ) + ( \VGA|Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA|ALT_INV_hcount\(2),
	cin => \VGA|Add1~22\,
	sumout => \VGA|Add1~25_sumout\,
	cout => \VGA|Add1~26\);

-- Location: FF_X48_Y3_N38
\VGA|hcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|Add1~25_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(2));

-- Location: LABCELL_X48_Y3_N39
\VGA|Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~29_sumout\ = SUM(( \VGA|hcount\(3) ) + ( GND ) + ( \VGA|Add1~26\ ))
-- \VGA|Add1~30\ = CARRY(( \VGA|hcount\(3) ) + ( GND ) + ( \VGA|Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA|ALT_INV_hcount\(3),
	cin => \VGA|Add1~26\,
	sumout => \VGA|Add1~29_sumout\,
	cout => \VGA|Add1~30\);

-- Location: FF_X48_Y3_N41
\VGA|hcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|Add1~29_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(3));

-- Location: LABCELL_X48_Y3_N42
\VGA|Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~33_sumout\ = SUM(( \VGA|hcount\(4) ) + ( GND ) + ( \VGA|Add1~30\ ))
-- \VGA|Add1~34\ = CARRY(( \VGA|hcount\(4) ) + ( GND ) + ( \VGA|Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA|ALT_INV_hcount\(4),
	cin => \VGA|Add1~30\,
	sumout => \VGA|Add1~33_sumout\,
	cout => \VGA|Add1~34\);

-- Location: FF_X48_Y3_N44
\VGA|hcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|Add1~33_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(4));

-- Location: LABCELL_X48_Y3_N54
\VGA|Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~13_sumout\ = SUM(( \VGA|hcount\(8) ) + ( GND ) + ( \VGA|Add1~38\ ))
-- \VGA|Add1~14\ = CARRY(( \VGA|hcount\(8) ) + ( GND ) + ( \VGA|Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_hcount\(8),
	cin => \VGA|Add1~38\,
	sumout => \VGA|Add1~13_sumout\,
	cout => \VGA|Add1~14\);

-- Location: LABCELL_X48_Y3_N6
\VGA|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal0~1_combout\ = ( \VGA|hcount\(1) & ( (\VGA|hcount\(0) & (\VGA|hcount\(2) & \VGA|hcount\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_hcount\(0),
	datac => \VGA|ALT_INV_hcount\(2),
	datad => \VGA|ALT_INV_hcount\(3),
	dataf => \VGA|ALT_INV_hcount\(1),
	combout => \VGA|Equal0~1_combout\);

-- Location: LABCELL_X48_Y3_N9
\VGA|hcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|hcount~2_combout\ = ( \VGA|Equal0~0_combout\ & ( (\VGA|Add1~13_sumout\ & !\VGA|Equal0~1_combout\) ) ) # ( !\VGA|Equal0~0_combout\ & ( \VGA|Add1~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Add1~13_sumout\,
	datac => \VGA|ALT_INV_Equal0~1_combout\,
	dataf => \VGA|ALT_INV_Equal0~0_combout\,
	combout => \VGA|hcount~2_combout\);

-- Location: FF_X48_Y3_N11
\VGA|hcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|hcount~2_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(8));

-- Location: LABCELL_X48_Y3_N57
\VGA|Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~9_sumout\ = SUM(( \VGA|hcount\(9) ) + ( GND ) + ( \VGA|Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_hcount\(9),
	cin => \VGA|Add1~14\,
	sumout => \VGA|Add1~9_sumout\);

-- Location: LABCELL_X51_Y2_N15
\VGA|hcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|hcount~1_combout\ = ( \VGA|Equal0~0_combout\ & ( (\VGA|Add1~9_sumout\ & !\VGA|Equal0~1_combout\) ) ) # ( !\VGA|Equal0~0_combout\ & ( \VGA|Add1~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_Add1~9_sumout\,
	datad => \VGA|ALT_INV_Equal0~1_combout\,
	dataf => \VGA|ALT_INV_Equal0~0_combout\,
	combout => \VGA|hcount~1_combout\);

-- Location: FF_X51_Y2_N17
\VGA|hcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|hcount~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(9));

-- Location: LABCELL_X48_Y3_N18
\VGA|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal0~0_combout\ = ( \VGA|hcount\(9) & ( \VGA|hcount\(8) & ( (!\VGA|hcount\(7) & (!\VGA|hcount\(5) & (!\VGA|hcount\(6) & \VGA|hcount\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_hcount\(7),
	datab => \VGA|ALT_INV_hcount\(5),
	datac => \VGA|ALT_INV_hcount\(6),
	datad => \VGA|ALT_INV_hcount\(4),
	datae => \VGA|ALT_INV_hcount\(9),
	dataf => \VGA|ALT_INV_hcount\(8),
	combout => \VGA|Equal0~0_combout\);

-- Location: LABCELL_X48_Y3_N45
\VGA|Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~1_sumout\ = SUM(( \VGA|hcount\(5) ) + ( GND ) + ( \VGA|Add1~34\ ))
-- \VGA|Add1~2\ = CARRY(( \VGA|hcount\(5) ) + ( GND ) + ( \VGA|Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_hcount\(5),
	cin => \VGA|Add1~34\,
	sumout => \VGA|Add1~1_sumout\,
	cout => \VGA|Add1~2\);

-- Location: LABCELL_X48_Y3_N12
\VGA|hcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|hcount~0_combout\ = ( \VGA|Add1~1_sumout\ & ( \VGA|Equal0~1_combout\ & ( !\VGA|Equal0~0_combout\ ) ) ) # ( \VGA|Add1~1_sumout\ & ( !\VGA|Equal0~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datae => \VGA|ALT_INV_Add1~1_sumout\,
	dataf => \VGA|ALT_INV_Equal0~1_combout\,
	combout => \VGA|hcount~0_combout\);

-- Location: FF_X48_Y3_N14
\VGA|hcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|hcount~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(5));

-- Location: FF_X48_Y3_N50
\VGA|hcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|Add1~5_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(6));

-- Location: LABCELL_X50_Y3_N30
\VGA|X[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|X[6]~feeder_combout\ = ( \VGA|hcount\(6) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \VGA|ALT_INV_hcount\(6),
	combout => \VGA|X[6]~feeder_combout\);

-- Location: FF_X52_Y2_N8
\VGA|vcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~8_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(8));

-- Location: FF_X51_Y2_N50
\VGA|vcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~9_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(7));

-- Location: MLABCELL_X52_Y2_N30
\VGA|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~25_sumout\ = SUM(( \VGA|vcount\(0) ) + ( VCC ) + ( !VCC ))
-- \VGA|Add0~26\ = CARRY(( \VGA|vcount\(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_vcount\(0),
	cin => GND,
	sumout => \VGA|Add0~25_sumout\,
	cout => \VGA|Add0~26\);

-- Location: MLABCELL_X52_Y2_N12
\VGA|vcount~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~5_combout\ = ( \VGA|vcount\(0) & ( \VGA|Add0~25_sumout\ & ( (!\VGA|vcount~1_combout\) # ((!\VGA|Equal0~1_combout\) # ((!\VGA|vcount~2_combout\) # (!\VGA|Equal0~0_combout\))) ) ) ) # ( !\VGA|vcount\(0) & ( \VGA|Add0~25_sumout\ & ( 
-- (\VGA|Equal0~1_combout\ & (\VGA|Equal0~0_combout\ & ((!\VGA|vcount~1_combout\) # (!\VGA|vcount~2_combout\)))) ) ) ) # ( \VGA|vcount\(0) & ( !\VGA|Add0~25_sumout\ & ( (!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111100110000000000001100101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount~1_combout\,
	datab => \VGA|ALT_INV_Equal0~1_combout\,
	datac => \VGA|ALT_INV_vcount~2_combout\,
	datad => \VGA|ALT_INV_Equal0~0_combout\,
	datae => \VGA|ALT_INV_vcount\(0),
	dataf => \VGA|ALT_INV_Add0~25_sumout\,
	combout => \VGA|vcount~5_combout\);

-- Location: FF_X52_Y2_N14
\VGA|vcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~5_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(0));

-- Location: MLABCELL_X52_Y2_N33
\VGA|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~1_sumout\ = SUM(( \VGA|vcount\(1) ) + ( GND ) + ( \VGA|Add0~26\ ))
-- \VGA|Add0~2\ = CARRY(( \VGA|vcount\(1) ) + ( GND ) + ( \VGA|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_vcount\(1),
	cin => \VGA|Add0~26\,
	sumout => \VGA|Add0~1_sumout\,
	cout => \VGA|Add0~2\);

-- Location: LABCELL_X51_Y2_N57
\VGA|vcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~0_combout\ = ( \VGA|Add0~1_sumout\ & ( ((\VGA|Equal0~1_combout\ & \VGA|Equal0~0_combout\)) # (\VGA|vcount\(1)) ) ) # ( !\VGA|Add0~1_sumout\ & ( (\VGA|vcount\(1) & ((!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111010000000001111101000000101111111110000010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~1_combout\,
	datac => \VGA|ALT_INV_Equal0~0_combout\,
	datad => \VGA|ALT_INV_vcount\(1),
	dataf => \VGA|ALT_INV_Add0~1_sumout\,
	combout => \VGA|vcount~0_combout\);

-- Location: FF_X51_Y2_N59
\VGA|vcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(1));

-- Location: MLABCELL_X52_Y2_N36
\VGA|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~5_sumout\ = SUM(( \VGA|vcount\(2) ) + ( GND ) + ( \VGA|Add0~2\ ))
-- \VGA|Add0~6\ = CARRY(( \VGA|vcount\(2) ) + ( GND ) + ( \VGA|Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_vcount\(2),
	cin => \VGA|Add0~2\,
	sumout => \VGA|Add0~5_sumout\,
	cout => \VGA|Add0~6\);

-- Location: MLABCELL_X52_Y2_N3
\VGA|vcount~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~3_combout\ = ( \VGA|vcount\(2) & ( \VGA|Add0~5_sumout\ & ( (!\VGA|vcount~1_combout\) # ((!\VGA|Equal0~1_combout\) # ((!\VGA|Equal0~0_combout\) # (!\VGA|vcount~2_combout\))) ) ) ) # ( !\VGA|vcount\(2) & ( \VGA|Add0~5_sumout\ & ( 
-- (\VGA|Equal0~1_combout\ & (\VGA|Equal0~0_combout\ & ((!\VGA|vcount~1_combout\) # (!\VGA|vcount~2_combout\)))) ) ) ) # ( \VGA|vcount\(2) & ( !\VGA|Add0~5_sumout\ & ( (!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111001111110000000011000000101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount~1_combout\,
	datab => \VGA|ALT_INV_Equal0~1_combout\,
	datac => \VGA|ALT_INV_Equal0~0_combout\,
	datad => \VGA|ALT_INV_vcount~2_combout\,
	datae => \VGA|ALT_INV_vcount\(2),
	dataf => \VGA|ALT_INV_Add0~5_sumout\,
	combout => \VGA|vcount~3_combout\);

-- Location: FF_X52_Y2_N5
\VGA|vcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~3_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(2));

-- Location: MLABCELL_X52_Y2_N24
\VGA|vcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~2_combout\ = ( !\VGA|vcount\(0) & ( (\VGA|vcount\(3) & (\VGA|vcount\(2) & !\VGA|vcount\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000000000000110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_vcount\(3),
	datac => \VGA|ALT_INV_vcount\(2),
	datad => \VGA|ALT_INV_vcount\(1),
	dataf => \VGA|ALT_INV_vcount\(0),
	combout => \VGA|vcount~2_combout\);

-- Location: MLABCELL_X52_Y2_N54
\VGA|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~9_sumout\ = SUM(( \VGA|vcount\(8) ) + ( GND ) + ( \VGA|Add0~30\ ))
-- \VGA|Add0~10\ = CARRY(( \VGA|vcount\(8) ) + ( GND ) + ( \VGA|Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_vcount\(8),
	cin => \VGA|Add0~30\,
	sumout => \VGA|Add0~9_sumout\,
	cout => \VGA|Add0~10\);

-- Location: MLABCELL_X52_Y2_N57
\VGA|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~13_sumout\ = SUM(( \VGA|vcount\(9) ) + ( GND ) + ( \VGA|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount\(9),
	cin => \VGA|Add0~10\,
	sumout => \VGA|Add0~13_sumout\);

-- Location: MLABCELL_X52_Y2_N0
\VGA|vcount~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~7_combout\ = ( \VGA|vcount\(9) & ( \VGA|Add0~13_sumout\ & ( (!\VGA|vcount~1_combout\) # ((!\VGA|Equal0~1_combout\) # ((!\VGA|vcount~2_combout\) # (!\VGA|Equal0~0_combout\))) ) ) ) # ( !\VGA|vcount\(9) & ( \VGA|Add0~13_sumout\ & ( 
-- (\VGA|Equal0~1_combout\ & (\VGA|Equal0~0_combout\ & ((!\VGA|vcount~1_combout\) # (!\VGA|vcount~2_combout\)))) ) ) ) # ( \VGA|vcount\(9) & ( !\VGA|Add0~13_sumout\ & ( (!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111100110000000000001100101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount~1_combout\,
	datab => \VGA|ALT_INV_Equal0~1_combout\,
	datac => \VGA|ALT_INV_vcount~2_combout\,
	datad => \VGA|ALT_INV_Equal0~0_combout\,
	datae => \VGA|ALT_INV_vcount\(9),
	dataf => \VGA|ALT_INV_Add0~13_sumout\,
	combout => \VGA|vcount~7_combout\);

-- Location: FF_X52_Y2_N1
\VGA|vcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~7_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(9));

-- Location: MLABCELL_X52_Y2_N18
\VGA|vcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~1_combout\ = ( !\VGA|vcount\(5) & ( !\VGA|vcount\(6) & ( (\VGA|vcount\(9) & (!\VGA|vcount[7]~DUPLICATE_q\ & (!\VGA|vcount\(4) & !\VGA|vcount\(8)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount\(9),
	datab => \VGA|ALT_INV_vcount[7]~DUPLICATE_q\,
	datac => \VGA|ALT_INV_vcount\(4),
	datad => \VGA|ALT_INV_vcount\(8),
	datae => \VGA|ALT_INV_vcount\(5),
	dataf => \VGA|ALT_INV_vcount\(6),
	combout => \VGA|vcount~1_combout\);

-- Location: MLABCELL_X52_Y2_N39
\VGA|Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~37_sumout\ = SUM(( \VGA|vcount\(3) ) + ( GND ) + ( \VGA|Add0~6\ ))
-- \VGA|Add0~38\ = CARRY(( \VGA|vcount\(3) ) + ( GND ) + ( \VGA|Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_vcount\(3),
	cin => \VGA|Add0~6\,
	sumout => \VGA|Add0~37_sumout\,
	cout => \VGA|Add0~38\);

-- Location: MLABCELL_X52_Y2_N15
\VGA|vcount~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~6_combout\ = ( \VGA|vcount\(3) & ( \VGA|Add0~37_sumout\ & ( (!\VGA|vcount~1_combout\) # ((!\VGA|Equal0~1_combout\) # ((!\VGA|Equal0~0_combout\) # (!\VGA|vcount~2_combout\))) ) ) ) # ( !\VGA|vcount\(3) & ( \VGA|Add0~37_sumout\ & ( 
-- (\VGA|Equal0~1_combout\ & (\VGA|Equal0~0_combout\ & ((!\VGA|vcount~1_combout\) # (!\VGA|vcount~2_combout\)))) ) ) ) # ( \VGA|vcount\(3) & ( !\VGA|Add0~37_sumout\ & ( (!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111001111110000000011000000101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount~1_combout\,
	datab => \VGA|ALT_INV_Equal0~1_combout\,
	datac => \VGA|ALT_INV_Equal0~0_combout\,
	datad => \VGA|ALT_INV_vcount~2_combout\,
	datae => \VGA|ALT_INV_vcount\(3),
	dataf => \VGA|ALT_INV_Add0~37_sumout\,
	combout => \VGA|vcount~6_combout\);

-- Location: FF_X52_Y2_N17
\VGA|vcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~6_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(3));

-- Location: MLABCELL_X52_Y2_N42
\VGA|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~21_sumout\ = SUM(( \VGA|vcount\(4) ) + ( GND ) + ( \VGA|Add0~38\ ))
-- \VGA|Add0~22\ = CARRY(( \VGA|vcount\(4) ) + ( GND ) + ( \VGA|Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_vcount\(4),
	cin => \VGA|Add0~38\,
	sumout => \VGA|Add0~21_sumout\,
	cout => \VGA|Add0~22\);

-- Location: LABCELL_X51_Y2_N6
\VGA|vcount~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~12_combout\ = ( \VGA|vcount\(4) & ( (!\VGA|Equal0~0_combout\) # ((!\VGA|Equal0~1_combout\) # (\VGA|Add0~21_sumout\)) ) ) # ( !\VGA|vcount\(4) & ( (\VGA|Equal0~0_combout\ & (\VGA|Equal0~1_combout\ & \VGA|Add0~21_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011111111001111111100000000000000111111110011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datac => \VGA|ALT_INV_Equal0~1_combout\,
	datad => \VGA|ALT_INV_Add0~21_sumout\,
	datae => \VGA|ALT_INV_vcount\(4),
	combout => \VGA|vcount~12_combout\);

-- Location: FF_X51_Y2_N8
\VGA|vcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~12_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(4));

-- Location: MLABCELL_X52_Y2_N45
\VGA|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~17_sumout\ = SUM(( \VGA|vcount\(5) ) + ( GND ) + ( \VGA|Add0~22\ ))
-- \VGA|Add0~18\ = CARRY(( \VGA|vcount\(5) ) + ( GND ) + ( \VGA|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA|ALT_INV_vcount\(5),
	cin => \VGA|Add0~22\,
	sumout => \VGA|Add0~17_sumout\,
	cout => \VGA|Add0~18\);

-- Location: LABCELL_X51_Y2_N0
\VGA|vcount~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~11_combout\ = ( \VGA|vcount\(5) & ( (!\VGA|Equal0~1_combout\) # ((!\VGA|Equal0~0_combout\) # (\VGA|Add0~17_sumout\)) ) ) # ( !\VGA|vcount\(5) & ( (\VGA|Equal0~1_combout\ & (\VGA|Equal0~0_combout\ & \VGA|Add0~17_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000001000000010000000111101111111011111110111111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~1_combout\,
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datac => \VGA|ALT_INV_Add0~17_sumout\,
	dataf => \VGA|ALT_INV_vcount\(5),
	combout => \VGA|vcount~11_combout\);

-- Location: FF_X52_Y2_N47
\VGA|vcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount~11_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(5));

-- Location: MLABCELL_X52_Y2_N48
\VGA|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~33_sumout\ = SUM(( \VGA|vcount\(6) ) + ( GND ) + ( \VGA|Add0~18\ ))
-- \VGA|Add0~34\ = CARRY(( \VGA|vcount\(6) ) + ( GND ) + ( \VGA|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_vcount\(6),
	cin => \VGA|Add0~18\,
	sumout => \VGA|Add0~33_sumout\,
	cout => \VGA|Add0~34\);

-- Location: MLABCELL_X52_Y2_N9
\VGA|vcount~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~10_combout\ = ( \VGA|Add0~33_sumout\ & ( ((\VGA|Equal0~1_combout\ & \VGA|Equal0~0_combout\)) # (\VGA|vcount\(6)) ) ) # ( !\VGA|Add0~33_sumout\ & ( (\VGA|vcount\(6) & ((!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111010000000001111101000000101111111110000010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~1_combout\,
	datac => \VGA|ALT_INV_Equal0~0_combout\,
	datad => \VGA|ALT_INV_vcount\(6),
	dataf => \VGA|ALT_INV_Add0~33_sumout\,
	combout => \VGA|vcount~10_combout\);

-- Location: FF_X52_Y2_N11
\VGA|vcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~10_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(6));

-- Location: MLABCELL_X52_Y2_N51
\VGA|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~29_sumout\ = SUM(( \VGA|vcount[7]~DUPLICATE_q\ ) + ( GND ) + ( \VGA|Add0~34\ ))
-- \VGA|Add0~30\ = CARRY(( \VGA|vcount[7]~DUPLICATE_q\ ) + ( GND ) + ( \VGA|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_vcount[7]~DUPLICATE_q\,
	cin => \VGA|Add0~34\,
	sumout => \VGA|Add0~29_sumout\,
	cout => \VGA|Add0~30\);

-- Location: LABCELL_X51_Y2_N48
\VGA|vcount~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~9_combout\ = ( \VGA|vcount\(7) & ( \VGA|Add0~29_sumout\ ) ) # ( !\VGA|vcount\(7) & ( \VGA|Add0~29_sumout\ & ( (\VGA|Equal0~0_combout\ & \VGA|Equal0~1_combout\) ) ) ) # ( \VGA|vcount\(7) & ( !\VGA|Add0~29_sumout\ & ( (!\VGA|Equal0~0_combout\) # 
-- (!\VGA|Equal0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111001111110000000011000000111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datac => \VGA|ALT_INV_Equal0~1_combout\,
	datae => \VGA|ALT_INV_vcount\(7),
	dataf => \VGA|ALT_INV_Add0~29_sumout\,
	combout => \VGA|vcount~9_combout\);

-- Location: FF_X51_Y2_N49
\VGA|vcount[7]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~9_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount[7]~DUPLICATE_q\);

-- Location: MLABCELL_X52_Y2_N6
\VGA|vcount~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~8_combout\ = (!\VGA|Equal0~1_combout\ & (((\VGA|vcount\(8))))) # (\VGA|Equal0~1_combout\ & ((!\VGA|Equal0~0_combout\ & ((\VGA|vcount\(8)))) # (\VGA|Equal0~0_combout\ & (\VGA|Add0~9_sumout\))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000111101111000000011110111100000001111011110000000111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~1_combout\,
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datac => \VGA|ALT_INV_Add0~9_sumout\,
	datad => \VGA|ALT_INV_vcount\(8),
	combout => \VGA|vcount~8_combout\);

-- Location: FF_X52_Y2_N7
\VGA|vcount[8]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~8_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount[8]~DUPLICATE_q\);

-- Location: LABCELL_X51_Y2_N54
\VGA|LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|LessThan3~0_combout\ = ( \VGA|vcount\(7) & ( (\VGA|vcount[8]~DUPLICATE_q\ & (\VGA|vcount\(6) & \VGA|vcount\(5))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_vcount[8]~DUPLICATE_q\,
	datac => \VGA|ALT_INV_vcount\(6),
	datad => \VGA|ALT_INV_vcount\(5),
	dataf => \VGA|ALT_INV_vcount\(7),
	combout => \VGA|LessThan3~0_combout\);

-- Location: LABCELL_X51_Y2_N30
\VGA|Y[8]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Y[8]~0_combout\ = ( \KEY[0]~input_o\ & ( !\VGA|vcount\(9) & ( (!\VGA|LessThan3~0_combout\ & ((!\VGA|hcount\(9)) # ((!\VGA|hcount\(8) & !\VGA|hcount\(7))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111000001100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_hcount\(8),
	datab => \VGA|ALT_INV_hcount\(9),
	datac => \VGA|ALT_INV_LessThan3~0_combout\,
	datad => \VGA|ALT_INV_hcount\(7),
	datae => \ALT_INV_KEY[0]~input_o\,
	dataf => \VGA|ALT_INV_vcount\(9),
	combout => \VGA|Y[8]~0_combout\);

-- Location: FF_X50_Y3_N32
\VGA|X[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|X[6]~feeder_combout\,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(6));

-- Location: FF_X50_Y3_N44
\VGA|X[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount\(5),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(5));

-- Location: CLKCTRL_G6
\CLOCK_50M~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \CLOCK_50M~input_o\,
	outclk => \CLOCK_50M~inputCLKENA0_outclk\);

-- Location: LABCELL_X51_Y4_N30
\Add6~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~21_sumout\ = SUM(( \move_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add6~22\ = CARRY(( \move_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[0]~q\,
	cin => GND,
	sumout => \Add6~21_sumout\,
	cout => \Add6~22\);

-- Location: FF_X51_Y3_N10
\move_clock:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~61_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[13]~q\);

-- Location: LABCELL_X51_Y3_N57
\LessThan4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~1_combout\ = ( !\move_clock:loopcount[12]~q\ & ( (!\move_clock:loopcount[11]~q\ & (!\move_clock:loopcount[14]~q\ & !\move_clock:loopcount[13]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[11]~q\,
	datac => \ALT_INV_move_clock:loopcount[14]~q\,
	datad => \ALT_INV_move_clock:loopcount[13]~q\,
	dataf => \ALT_INV_move_clock:loopcount[12]~q\,
	combout => \LessThan4~1_combout\);

-- Location: LABCELL_X51_Y4_N6
\LessThan4~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~4_combout\ = ( \move_clock:loopcount[2]~q\ & ( \move_clock:loopcount[0]~q\ & ( (\move_clock:loopcount[6]~q\ & (\move_clock:loopcount[3]~q\ & (\move_clock:loopcount[1]~q\ & \move_clock:loopcount[4]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[6]~q\,
	datab => \ALT_INV_move_clock:loopcount[3]~q\,
	datac => \ALT_INV_move_clock:loopcount[1]~q\,
	datad => \ALT_INV_move_clock:loopcount[4]~q\,
	datae => \ALT_INV_move_clock:loopcount[2]~q\,
	dataf => \ALT_INV_move_clock:loopcount[0]~q\,
	combout => \LessThan4~4_combout\);

-- Location: LABCELL_X51_Y4_N0
\LessThan4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~0_combout\ = ( \move_clock:loopcount[5]~q\ & ( \move_clock:loopcount[7]~q\ & ( \move_clock:loopcount[10]~q\ ) ) ) # ( !\move_clock:loopcount[5]~q\ & ( \move_clock:loopcount[7]~q\ & ( \move_clock:loopcount[10]~q\ ) ) ) # ( 
-- \move_clock:loopcount[5]~q\ & ( !\move_clock:loopcount[7]~q\ & ( (\move_clock:loopcount[10]~q\ & (((\LessThan4~4_combout\) # (\move_clock:loopcount[9]~q\)) # (\move_clock:loopcount[8]~q\))) ) ) ) # ( !\move_clock:loopcount[5]~q\ & ( 
-- !\move_clock:loopcount[7]~q\ & ( (\move_clock:loopcount[10]~q\ & ((\move_clock:loopcount[9]~q\) # (\move_clock:loopcount[8]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000011100000111000001110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[8]~q\,
	datab => \ALT_INV_move_clock:loopcount[9]~q\,
	datac => \ALT_INV_move_clock:loopcount[10]~q\,
	datad => \ALT_INV_LessThan4~4_combout\,
	datae => \ALT_INV_move_clock:loopcount[5]~q\,
	dataf => \ALT_INV_move_clock:loopcount[7]~q\,
	combout => \LessThan4~0_combout\);

-- Location: LABCELL_X51_Y3_N51
\LessThan4~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~3_combout\ = ( \LessThan4~1_combout\ & ( \LessThan4~0_combout\ & ( (\LessThan4~2_combout\ & ((\move_clock:loopcount[15]~q\) # (\move_clock:loopcount[16]~q\))) ) ) ) # ( !\LessThan4~1_combout\ & ( \LessThan4~0_combout\ & ( (\LessThan4~2_combout\ 
-- & ((\move_clock:loopcount[15]~q\) # (\move_clock:loopcount[16]~q\))) ) ) ) # ( \LessThan4~1_combout\ & ( !\LessThan4~0_combout\ & ( (\move_clock:loopcount[16]~q\ & \LessThan4~2_combout\) ) ) ) # ( !\LessThan4~1_combout\ & ( !\LessThan4~0_combout\ & ( 
-- (\LessThan4~2_combout\ & ((\move_clock:loopcount[15]~q\) # (\move_clock:loopcount[16]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001001100010011000100010001000100010011000100110001001100010011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[16]~q\,
	datab => \ALT_INV_LessThan4~2_combout\,
	datac => \ALT_INV_move_clock:loopcount[15]~q\,
	datae => \ALT_INV_LessThan4~1_combout\,
	dataf => \ALT_INV_LessThan4~0_combout\,
	combout => \LessThan4~3_combout\);

-- Location: FF_X51_Y4_N32
\move_clock:loopcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[0]~q\);

-- Location: LABCELL_X51_Y4_N33
\Add6~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~25_sumout\ = SUM(( \move_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add6~22\ ))
-- \Add6~26\ = CARRY(( \move_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add6~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[1]~q\,
	cin => \Add6~22\,
	sumout => \Add6~25_sumout\,
	cout => \Add6~26\);

-- Location: FF_X51_Y4_N35
\move_clock:loopcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[1]~q\);

-- Location: LABCELL_X51_Y4_N36
\Add6~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~29_sumout\ = SUM(( \move_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add6~26\ ))
-- \Add6~30\ = CARRY(( \move_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add6~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[2]~q\,
	cin => \Add6~26\,
	sumout => \Add6~29_sumout\,
	cout => \Add6~30\);

-- Location: FF_X51_Y4_N38
\move_clock:loopcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[2]~q\);

-- Location: LABCELL_X51_Y4_N39
\Add6~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~33_sumout\ = SUM(( \move_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add6~30\ ))
-- \Add6~34\ = CARRY(( \move_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add6~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[3]~q\,
	cin => \Add6~30\,
	sumout => \Add6~33_sumout\,
	cout => \Add6~34\);

-- Location: FF_X51_Y4_N41
\move_clock:loopcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[3]~q\);

-- Location: LABCELL_X51_Y4_N42
\Add6~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~37_sumout\ = SUM(( \move_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add6~34\ ))
-- \Add6~38\ = CARRY(( \move_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add6~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[4]~q\,
	cin => \Add6~34\,
	sumout => \Add6~37_sumout\,
	cout => \Add6~38\);

-- Location: FF_X51_Y4_N44
\move_clock:loopcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[4]~q\);

-- Location: LABCELL_X51_Y4_N45
\Add6~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~13_sumout\ = SUM(( \move_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add6~38\ ))
-- \Add6~14\ = CARRY(( \move_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add6~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[5]~q\,
	cin => \Add6~38\,
	sumout => \Add6~13_sumout\,
	cout => \Add6~14\);

-- Location: FF_X51_Y4_N47
\move_clock:loopcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[5]~q\);

-- Location: LABCELL_X51_Y4_N48
\Add6~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~17_sumout\ = SUM(( \move_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add6~14\ ))
-- \Add6~18\ = CARRY(( \move_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add6~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[6]~q\,
	cin => \Add6~14\,
	sumout => \Add6~17_sumout\,
	cout => \Add6~18\);

-- Location: FF_X51_Y4_N50
\move_clock:loopcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[6]~q\);

-- Location: LABCELL_X51_Y4_N51
\Add6~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~41_sumout\ = SUM(( \move_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add6~18\ ))
-- \Add6~42\ = CARRY(( \move_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add6~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[7]~q\,
	cin => \Add6~18\,
	sumout => \Add6~41_sumout\,
	cout => \Add6~42\);

-- Location: FF_X51_Y4_N53
\move_clock:loopcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~41_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[7]~q\);

-- Location: LABCELL_X51_Y4_N54
\Add6~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~45_sumout\ = SUM(( \move_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add6~42\ ))
-- \Add6~46\ = CARRY(( \move_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add6~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[8]~q\,
	cin => \Add6~42\,
	sumout => \Add6~45_sumout\,
	cout => \Add6~46\);

-- Location: FF_X51_Y4_N56
\move_clock:loopcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~45_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[8]~q\);

-- Location: LABCELL_X51_Y4_N57
\Add6~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~49_sumout\ = SUM(( \move_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add6~46\ ))
-- \Add6~50\ = CARRY(( \move_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add6~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[9]~q\,
	cin => \Add6~46\,
	sumout => \Add6~49_sumout\,
	cout => \Add6~50\);

-- Location: FF_X51_Y4_N59
\move_clock:loopcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~49_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[9]~q\);

-- Location: LABCELL_X51_Y3_N0
\Add6~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~9_sumout\ = SUM(( \move_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add6~50\ ))
-- \Add6~10\ = CARRY(( \move_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add6~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[10]~q\,
	cin => \Add6~50\,
	sumout => \Add6~9_sumout\,
	cout => \Add6~10\);

-- Location: FF_X51_Y3_N2
\move_clock:loopcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[10]~q\);

-- Location: LABCELL_X51_Y3_N3
\Add6~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~53_sumout\ = SUM(( \move_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add6~10\ ))
-- \Add6~54\ = CARRY(( \move_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add6~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[11]~q\,
	cin => \Add6~10\,
	sumout => \Add6~53_sumout\,
	cout => \Add6~54\);

-- Location: FF_X51_Y3_N5
\move_clock:loopcount[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~53_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[11]~q\);

-- Location: LABCELL_X51_Y3_N6
\Add6~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~57_sumout\ = SUM(( \move_clock:loopcount[12]~q\ ) + ( GND ) + ( \Add6~54\ ))
-- \Add6~58\ = CARRY(( \move_clock:loopcount[12]~q\ ) + ( GND ) + ( \Add6~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[12]~q\,
	cin => \Add6~54\,
	sumout => \Add6~57_sumout\,
	cout => \Add6~58\);

-- Location: FF_X51_Y3_N8
\move_clock:loopcount[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~57_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[12]~q\);

-- Location: LABCELL_X51_Y3_N9
\Add6~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~61_sumout\ = SUM(( \move_clock:loopcount[13]~DUPLICATE_q\ ) + ( GND ) + ( \Add6~58\ ))
-- \Add6~62\ = CARRY(( \move_clock:loopcount[13]~DUPLICATE_q\ ) + ( GND ) + ( \Add6~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[13]~DUPLICATE_q\,
	cin => \Add6~58\,
	sumout => \Add6~61_sumout\,
	cout => \Add6~62\);

-- Location: FF_X51_Y3_N11
\move_clock:loopcount[13]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~61_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[13]~DUPLICATE_q\);

-- Location: LABCELL_X51_Y3_N12
\Add6~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~65_sumout\ = SUM(( \move_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add6~62\ ))
-- \Add6~66\ = CARRY(( \move_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add6~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[14]~q\,
	cin => \Add6~62\,
	sumout => \Add6~65_sumout\,
	cout => \Add6~66\);

-- Location: FF_X51_Y3_N14
\move_clock:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~65_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[14]~q\);

-- Location: LABCELL_X51_Y3_N15
\Add6~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~5_sumout\ = SUM(( \move_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add6~66\ ))
-- \Add6~6\ = CARRY(( \move_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add6~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[15]~q\,
	cin => \Add6~66\,
	sumout => \Add6~5_sumout\,
	cout => \Add6~6\);

-- Location: FF_X51_Y3_N16
\move_clock:loopcount[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[15]~q\);

-- Location: LABCELL_X51_Y3_N18
\Add6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~1_sumout\ = SUM(( \move_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add6~6\ ))
-- \Add6~2\ = CARRY(( \move_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add6~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[16]~q\,
	cin => \Add6~6\,
	sumout => \Add6~1_sumout\,
	cout => \Add6~2\);

-- Location: FF_X51_Y3_N20
\move_clock:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[16]~q\);

-- Location: LABCELL_X51_Y3_N21
\Add6~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~69_sumout\ = SUM(( \move_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add6~2\ ))
-- \Add6~70\ = CARRY(( \move_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add6~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[17]~q\,
	cin => \Add6~2\,
	sumout => \Add6~69_sumout\,
	cout => \Add6~70\);

-- Location: FF_X51_Y3_N23
\move_clock:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~69_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[17]~q\);

-- Location: LABCELL_X51_Y3_N24
\Add6~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~73_sumout\ = SUM(( \move_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add6~70\ ))
-- \Add6~74\ = CARRY(( \move_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add6~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[18]~q\,
	cin => \Add6~70\,
	sumout => \Add6~73_sumout\,
	cout => \Add6~74\);

-- Location: FF_X51_Y3_N26
\move_clock:loopcount[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~73_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[18]~q\);

-- Location: LABCELL_X51_Y3_N27
\Add6~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~77_sumout\ = SUM(( \move_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add6~74\ ))
-- \Add6~78\ = CARRY(( \move_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add6~74\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[19]~q\,
	cin => \Add6~74\,
	sumout => \Add6~77_sumout\,
	cout => \Add6~78\);

-- Location: FF_X51_Y3_N29
\move_clock:loopcount[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~77_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[19]~q\);

-- Location: LABCELL_X51_Y3_N30
\Add6~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~81_sumout\ = SUM(( \move_clock:loopcount[20]~q\ ) + ( GND ) + ( \Add6~78\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[20]~q\,
	cin => \Add6~78\,
	sumout => \Add6~81_sumout\);

-- Location: FF_X51_Y3_N32
\move_clock:loopcount[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~81_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[20]~q\);

-- Location: LABCELL_X51_Y3_N54
\LessThan4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~2_combout\ = ( \move_clock:loopcount[18]~q\ & ( (\move_clock:loopcount[20]~q\ & (\move_clock:loopcount[19]~q\ & \move_clock:loopcount[17]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[20]~q\,
	datac => \ALT_INV_move_clock:loopcount[19]~q\,
	datad => \ALT_INV_move_clock:loopcount[17]~q\,
	dataf => \ALT_INV_move_clock:loopcount[18]~q\,
	combout => \LessThan4~2_combout\);

-- Location: LABCELL_X51_Y3_N36
\mclock~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \mclock~0_combout\ = ( \LessThan4~1_combout\ & ( \LessThan4~0_combout\ & ( !\mclock~q\ $ (((!\LessThan4~2_combout\) # ((!\move_clock:loopcount[16]~q\ & !\move_clock:loopcount[15]~q\)))) ) ) ) # ( !\LessThan4~1_combout\ & ( \LessThan4~0_combout\ & ( 
-- !\mclock~q\ $ (((!\LessThan4~2_combout\) # ((!\move_clock:loopcount[16]~q\ & !\move_clock:loopcount[15]~q\)))) ) ) ) # ( \LessThan4~1_combout\ & ( !\LessThan4~0_combout\ & ( !\mclock~q\ $ (((!\LessThan4~2_combout\) # (!\move_clock:loopcount[16]~q\))) ) ) 
-- ) # ( !\LessThan4~1_combout\ & ( !\LessThan4~0_combout\ & ( !\mclock~q\ $ (((!\LessThan4~2_combout\) # ((!\move_clock:loopcount[16]~q\ & !\move_clock:loopcount[15]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101011001100110010101100101011001010110011001100101011001100110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_mclock~q\,
	datab => \ALT_INV_LessThan4~2_combout\,
	datac => \ALT_INV_move_clock:loopcount[16]~q\,
	datad => \ALT_INV_move_clock:loopcount[15]~q\,
	datae => \ALT_INV_LessThan4~1_combout\,
	dataf => \ALT_INV_LessThan4~0_combout\,
	combout => \mclock~0_combout\);

-- Location: LABCELL_X51_Y3_N45
\mclock~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \mclock~feeder_combout\ = \mclock~0_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_mclock~0_combout\,
	combout => \mclock~feeder_combout\);

-- Location: FF_X51_Y3_N47
mclock : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~input_o\,
	d => \mclock~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \mclock~q\);

-- Location: MLABCELL_X52_Y3_N0
\Add2~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~33_sumout\ = SUM(( mx(0) ) + ( VCC ) + ( !VCC ))
-- \Add2~34\ = CARRY(( mx(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(0),
	cin => GND,
	sumout => \Add2~33_sumout\,
	cout => \Add2~34\);

-- Location: MLABCELL_X52_Y3_N18
\Add2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~1_sumout\ = SUM(( mx(6) ) + ( GND ) + ( \Add2~22\ ))
-- \Add2~2\ = CARRY(( mx(6) ) + ( GND ) + ( \Add2~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(6),
	cin => \Add2~22\,
	sumout => \Add2~1_sumout\,
	cout => \Add2~2\);

-- Location: MLABCELL_X52_Y3_N21
\Add2~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~5_sumout\ = SUM(( mx(7) ) + ( GND ) + ( \Add2~2\ ))
-- \Add2~6\ = CARRY(( mx(7) ) + ( GND ) + ( \Add2~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(7),
	cin => \Add2~2\,
	sumout => \Add2~5_sumout\,
	cout => \Add2~6\);

-- Location: FF_X52_Y3_N40
\mx[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(7));

-- Location: MLABCELL_X52_Y3_N24
\Add2~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~9_sumout\ = SUM(( mx(8) ) + ( GND ) + ( \Add2~6\ ))
-- \Add2~10\ = CARRY(( mx(8) ) + ( GND ) + ( \Add2~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(8),
	cin => \Add2~6\,
	sumout => \Add2~9_sumout\,
	cout => \Add2~10\);

-- Location: FF_X52_Y3_N38
\mx[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(8));

-- Location: MLABCELL_X52_Y3_N27
\Add2~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~29_sumout\ = SUM(( mx(9) ) + ( GND ) + ( \Add2~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(9),
	cin => \Add2~10\,
	sumout => \Add2~29_sumout\);

-- Location: FF_X52_Y3_N44
\mx[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(9));

-- Location: MLABCELL_X52_Y3_N42
\Equal8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal8~0_combout\ = ( mx(0) & ( (mx(1) & (!mx(8) & mx(9))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000001100000000000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(1),
	datac => ALT_INV_mx(8),
	datad => ALT_INV_mx(9),
	dataf => ALT_INV_mx(0),
	combout => \Equal8~0_combout\);

-- Location: MLABCELL_X52_Y3_N54
\Equal8~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal8~1_combout\ = ( mx(4) & ( (\mx[5]~DUPLICATE_q\ & (mx(6) & !mx(7))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000011000000000000001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_mx[5]~DUPLICATE_q\,
	datac => ALT_INV_mx(6),
	datad => ALT_INV_mx(7),
	dataf => ALT_INV_mx(4),
	combout => \Equal8~1_combout\);

-- Location: MLABCELL_X52_Y3_N57
\Equal8~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal8~2_combout\ = ( mx(2) & ( (mx(3) & (\Equal8~0_combout\ & \Equal8~1_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(3),
	datac => \ALT_INV_Equal8~0_combout\,
	datad => \ALT_INV_Equal8~1_combout\,
	dataf => ALT_INV_mx(2),
	combout => \Equal8~2_combout\);

-- Location: FF_X52_Y3_N14
\mx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(0));

-- Location: MLABCELL_X52_Y3_N3
\Add2~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~37_sumout\ = SUM(( mx(1) ) + ( GND ) + ( \Add2~34\ ))
-- \Add2~38\ = CARRY(( mx(1) ) + ( GND ) + ( \Add2~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(1),
	cin => \Add2~34\,
	sumout => \Add2~37_sumout\,
	cout => \Add2~38\);

-- Location: FF_X52_Y3_N17
\mx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(1));

-- Location: MLABCELL_X52_Y3_N6
\Add2~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~25_sumout\ = SUM(( mx(2) ) + ( GND ) + ( \Add2~38\ ))
-- \Add2~26\ = CARRY(( mx(2) ) + ( GND ) + ( \Add2~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(2),
	cin => \Add2~38\,
	sumout => \Add2~25_sumout\,
	cout => \Add2~26\);

-- Location: FF_X52_Y3_N11
\mx[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(2));

-- Location: MLABCELL_X52_Y3_N9
\Add2~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~13_sumout\ = SUM(( mx(3) ) + ( GND ) + ( \Add2~26\ ))
-- \Add2~14\ = CARRY(( mx(3) ) + ( GND ) + ( \Add2~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(3),
	cin => \Add2~26\,
	sumout => \Add2~13_sumout\,
	cout => \Add2~14\);

-- Location: FF_X50_Y3_N20
\mx[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(3));

-- Location: MLABCELL_X52_Y3_N12
\Add2~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~17_sumout\ = SUM(( mx(4) ) + ( GND ) + ( \Add2~14\ ))
-- \Add2~18\ = CARRY(( mx(4) ) + ( GND ) + ( \Add2~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(4),
	cin => \Add2~14\,
	sumout => \Add2~17_sumout\,
	cout => \Add2~18\);

-- Location: FF_X52_Y3_N32
\mx[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(4));

-- Location: MLABCELL_X52_Y3_N15
\Add2~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~21_sumout\ = SUM(( \mx[5]~DUPLICATE_q\ ) + ( GND ) + ( \Add2~18\ ))
-- \Add2~22\ = CARRY(( \mx[5]~DUPLICATE_q\ ) + ( GND ) + ( \Add2~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_mx[5]~DUPLICATE_q\,
	cin => \Add2~18\,
	sumout => \Add2~21_sumout\,
	cout => \Add2~22\);

-- Location: FF_X50_Y3_N28
\mx[5]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \mx[5]~DUPLICATE_q\);

-- Location: FF_X52_Y3_N8
\mx[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(6));

-- Location: LABCELL_X55_Y3_N30
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( mx(0) ) + ( VCC ) + ( !VCC ))
-- \Add1~6\ = CARRY(( mx(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(0),
	cin => GND,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: LABCELL_X55_Y3_N33
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( mx(1) ) + ( VCC ) + ( \Add1~6\ ))
-- \Add1~2\ = CARRY(( mx(1) ) + ( VCC ) + ( \Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(1),
	cin => \Add1~6\,
	sumout => \Add1~1_sumout\,
	cout => \Add1~2\);

-- Location: LABCELL_X55_Y3_N36
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( mx(2) ) + ( GND ) + ( \Add1~2\ ))
-- \Add1~18\ = CARRY(( mx(2) ) + ( GND ) + ( \Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(2),
	cin => \Add1~2\,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: LABCELL_X55_Y3_N39
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( mx(3) ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~14\ = CARRY(( mx(3) ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(3),
	cin => \Add1~18\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\);

-- Location: LABCELL_X55_Y3_N42
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( mx(4) ) + ( GND ) + ( \Add1~14\ ))
-- \Add1~10\ = CARRY(( mx(4) ) + ( GND ) + ( \Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(4),
	cin => \Add1~14\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: LABCELL_X55_Y3_N45
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( \mx[5]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~30\ = CARRY(( \mx[5]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_mx[5]~DUPLICATE_q\,
	cin => \Add1~10\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: LABCELL_X55_Y3_N48
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( mx(6) ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~26\ = CARRY(( mx(6) ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(6),
	cin => \Add1~30\,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: FF_X50_Y3_N38
\VGA|X[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount\(7),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(7));

-- Location: LABCELL_X55_Y3_N51
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( mx(7) ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~22\ = CARRY(( mx(7) ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(7),
	cin => \Add1~26\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: LABCELL_X55_Y3_N6
\LessThan1~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~2_combout\ = ( \Add1~29_sumout\ & ( \Add1~21_sumout\ & ( (\VGA|X\(5) & (\VGA|X\(7) & (!\VGA|X\(6) $ (\Add1~25_sumout\)))) ) ) ) # ( !\Add1~29_sumout\ & ( \Add1~21_sumout\ & ( (!\VGA|X\(5) & (\VGA|X\(7) & (!\VGA|X\(6) $ (\Add1~25_sumout\)))) ) ) 
-- ) # ( \Add1~29_sumout\ & ( !\Add1~21_sumout\ & ( (\VGA|X\(5) & (!\VGA|X\(7) & (!\VGA|X\(6) $ (\Add1~25_sumout\)))) ) ) ) # ( !\Add1~29_sumout\ & ( !\Add1~21_sumout\ & ( (!\VGA|X\(5) & (!\VGA|X\(7) & (!\VGA|X\(6) $ (\Add1~25_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000010000000000001000010000000000000000100001000000000000100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_X\(6),
	datab => \VGA|ALT_INV_X\(5),
	datac => \ALT_INV_Add1~25_sumout\,
	datad => \VGA|ALT_INV_X\(7),
	datae => \ALT_INV_Add1~29_sumout\,
	dataf => \ALT_INV_Add1~21_sumout\,
	combout => \LessThan1~2_combout\);

-- Location: FF_X51_Y2_N38
\VGA|Y[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount\(7),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(7));

-- Location: LABCELL_X51_Y1_N0
\Add3~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~13_sumout\ = SUM(( my(0) ) + ( VCC ) + ( !VCC ))
-- \Add3~14\ = CARRY(( my(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(0),
	cin => GND,
	sumout => \Add3~13_sumout\,
	cout => \Add3~14\);

-- Location: LABCELL_X51_Y1_N18
\Add3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~1_sumout\ = SUM(( my(6) ) + ( GND ) + ( \Add3~34\ ))
-- \Add3~2\ = CARRY(( my(6) ) + ( GND ) + ( \Add3~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(6),
	cin => \Add3~34\,
	sumout => \Add3~1_sumout\,
	cout => \Add3~2\);

-- Location: LABCELL_X51_Y1_N21
\Add3~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~5_sumout\ = SUM(( my(7) ) + ( GND ) + ( \Add3~2\ ))
-- \Add3~6\ = CARRY(( my(7) ) + ( GND ) + ( \Add3~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(7),
	cin => \Add3~2\,
	sumout => \Add3~5_sumout\,
	cout => \Add3~6\);

-- Location: FF_X50_Y2_N47
\my[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(7));

-- Location: LABCELL_X51_Y1_N24
\Add3~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~9_sumout\ = SUM(( my(8) ) + ( GND ) + ( \Add3~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(8),
	cin => \Add3~6\,
	sumout => \Add3~9_sumout\);

-- Location: FF_X50_Y2_N1
\my[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(8));

-- Location: LABCELL_X51_Y1_N36
\Equal9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal9~0_combout\ = ( my(8) & ( (my(7) & (my(4) & (!my(5) & my(6)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000001000000000000000000000000000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(7),
	datab => ALT_INV_my(4),
	datac => ALT_INV_my(5),
	datad => ALT_INV_my(6),
	datae => ALT_INV_my(8),
	combout => \Equal9~0_combout\);

-- Location: LABCELL_X51_Y1_N42
\Equal9~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal9~1_combout\ = ( my(1) & ( (my(0) & (my(2) & (\Equal9~0_combout\ & my(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000100000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(0),
	datab => ALT_INV_my(2),
	datac => \ALT_INV_Equal9~0_combout\,
	datad => ALT_INV_my(3),
	datae => ALT_INV_my(1),
	combout => \Equal9~1_combout\);

-- Location: FF_X51_Y1_N53
\my[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(0));

-- Location: LABCELL_X51_Y1_N3
\Add3~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~17_sumout\ = SUM(( my(1) ) + ( GND ) + ( \Add3~14\ ))
-- \Add3~18\ = CARRY(( my(1) ) + ( GND ) + ( \Add3~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(1),
	cin => \Add3~14\,
	sumout => \Add3~17_sumout\,
	cout => \Add3~18\);

-- Location: FF_X51_Y1_N44
\my[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(1));

-- Location: LABCELL_X51_Y1_N6
\Add3~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~21_sumout\ = SUM(( my(2) ) + ( GND ) + ( \Add3~18\ ))
-- \Add3~22\ = CARRY(( my(2) ) + ( GND ) + ( \Add3~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(2),
	cin => \Add3~18\,
	sumout => \Add3~21_sumout\,
	cout => \Add3~22\);

-- Location: FF_X51_Y1_N40
\my[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(2));

-- Location: LABCELL_X51_Y1_N9
\Add3~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~25_sumout\ = SUM(( my(3) ) + ( GND ) + ( \Add3~22\ ))
-- \Add3~26\ = CARRY(( my(3) ) + ( GND ) + ( \Add3~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(3),
	cin => \Add3~22\,
	sumout => \Add3~25_sumout\,
	cout => \Add3~26\);

-- Location: FF_X51_Y1_N47
\my[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(3));

-- Location: LABCELL_X51_Y1_N12
\Add3~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~29_sumout\ = SUM(( my(4) ) + ( GND ) + ( \Add3~26\ ))
-- \Add3~30\ = CARRY(( my(4) ) + ( GND ) + ( \Add3~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(4),
	cin => \Add3~26\,
	sumout => \Add3~29_sumout\,
	cout => \Add3~30\);

-- Location: FF_X51_Y1_N28
\my[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(4));

-- Location: LABCELL_X51_Y1_N15
\Add3~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~33_sumout\ = SUM(( my(5) ) + ( GND ) + ( \Add3~30\ ))
-- \Add3~34\ = CARRY(( my(5) ) + ( GND ) + ( \Add3~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(5),
	cin => \Add3~30\,
	sumout => \Add3~33_sumout\,
	cout => \Add3~34\);

-- Location: FF_X51_Y1_N35
\my[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(5));

-- Location: FF_X50_Y2_N52
\my[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(6));

-- Location: FF_X51_Y2_N2
\VGA|Y[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount\(6),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(6));

-- Location: FF_X50_Y2_N32
\VGA|Y[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount[8]~DUPLICATE_q\,
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(8));

-- Location: LABCELL_X50_Y2_N3
\LessThan2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~0_combout\ = ( \VGA|Y\(6) & ( \VGA|Y\(8) & ( (my(6) & (my(8) & (!\VGA|Y\(7) $ (my(7))))) ) ) ) # ( !\VGA|Y\(6) & ( \VGA|Y\(8) & ( (!my(6) & (my(8) & (!\VGA|Y\(7) $ (my(7))))) ) ) ) # ( \VGA|Y\(6) & ( !\VGA|Y\(8) & ( (my(6) & (!my(8) & 
-- (!\VGA|Y\(7) $ (my(7))))) ) ) ) # ( !\VGA|Y\(6) & ( !\VGA|Y\(8) & ( (!my(6) & (!my(8) & (!\VGA|Y\(7) $ (my(7))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000001000000001000000001000000001000000001000000001000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(7),
	datab => ALT_INV_my(6),
	datac => ALT_INV_my(8),
	datad => ALT_INV_my(7),
	datae => \VGA|ALT_INV_Y\(6),
	dataf => \VGA|ALT_INV_Y\(8),
	combout => \LessThan2~0_combout\);

-- Location: FF_X50_Y2_N11
\VGA|Y[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount\(5),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(5));

-- Location: FF_X51_Y1_N34
\my[5]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \my[5]~DUPLICATE_q\);

-- Location: FF_X53_Y2_N44
\VGA|Y[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount\(4),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(4));

-- Location: LABCELL_X50_Y2_N12
\VGA_R~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~3_combout\ = ( \VGA|Y\(4) & ( (my(4) & (!\VGA|Y\(5) $ (\my[5]~DUPLICATE_q\))) ) ) # ( !\VGA|Y\(4) & ( (!my(4) & (!\VGA|Y\(5) $ (\my[5]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000001100110000000000110000110000000000110011000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(4),
	datac => \VGA|ALT_INV_Y\(5),
	datad => \ALT_INV_my[5]~DUPLICATE_q\,
	dataf => \VGA|ALT_INV_Y\(4),
	combout => \VGA_R~3_combout\);

-- Location: LABCELL_X50_Y2_N18
\LessThan2~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~5_combout\ = ( \VGA|Y\(6) & ( \VGA|Y\(8) & ( (!my(8)) # ((!\VGA|Y\(7) & (!my(7) & !my(6))) # (\VGA|Y\(7) & ((!my(7)) # (!my(6))))) ) ) ) # ( !\VGA|Y\(6) & ( \VGA|Y\(8) & ( (!my(8)) # ((\VGA|Y\(7) & !my(7))) ) ) ) # ( \VGA|Y\(6) & ( !\VGA|Y\(8) 
-- & ( (!my(8) & ((!\VGA|Y\(7) & (!my(7) & !my(6))) # (\VGA|Y\(7) & ((!my(7)) # (!my(6)))))) ) ) ) # ( !\VGA|Y\(6) & ( !\VGA|Y\(8) & ( (\VGA|Y\(7) & (!my(8) & !my(7))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000001000000110001000100000011011100110111001111110111011100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(7),
	datab => ALT_INV_my(8),
	datac => ALT_INV_my(7),
	datad => ALT_INV_my(6),
	datae => \VGA|ALT_INV_Y\(6),
	dataf => \VGA|ALT_INV_Y\(8),
	combout => \LessThan2~5_combout\);

-- Location: LABCELL_X53_Y2_N30
\LessThan2~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~3_combout\ = ( \my[5]~DUPLICATE_q\ & ( (\VGA|Y\(4) & (\VGA|Y\(5) & !my(4))) ) ) # ( !\my[5]~DUPLICATE_q\ & ( ((\VGA|Y\(4) & !my(4))) # (\VGA|Y\(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111100001111010111110000111100000101000000000000010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(4),
	datac => \VGA|ALT_INV_Y\(5),
	datad => ALT_INV_my(4),
	dataf => \ALT_INV_my[5]~DUPLICATE_q\,
	combout => \LessThan2~3_combout\);

-- Location: FF_X53_Y2_N38
\VGA|Y[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount\(3),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(3));

-- Location: FF_X53_Y2_N2
\VGA|Y[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount\(2),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(2));

-- Location: LABCELL_X53_Y2_N21
\LessThan2~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~4_combout\ = ( \VGA|Y\(2) & ( (!\VGA|Y\(3) & (!my(3) & !my(2))) # (\VGA|Y\(3) & ((!my(3)) # (!my(2)))) ) ) # ( !\VGA|Y\(2) & ( (\VGA|Y\(3) & !my(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000010100000101000011110101010100001111010101010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(3),
	datac => ALT_INV_my(3),
	datad => ALT_INV_my(2),
	dataf => \VGA|ALT_INV_Y\(2),
	combout => \LessThan2~4_combout\);

-- Location: LABCELL_X53_Y2_N15
\LessThan2~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~6_combout\ = ( \LessThan2~4_combout\ & ( (!\LessThan2~5_combout\ & ((!\LessThan2~0_combout\) # ((!\VGA_R~3_combout\ & !\LessThan2~3_combout\)))) ) ) # ( !\LessThan2~4_combout\ & ( (!\LessThan2~5_combout\ & ((!\LessThan2~0_combout\) # 
-- (!\LessThan2~3_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000010100000111100001010000011100000101000001110000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan2~0_combout\,
	datab => \ALT_INV_VGA_R~3_combout\,
	datac => \ALT_INV_LessThan2~5_combout\,
	datad => \ALT_INV_LessThan2~3_combout\,
	dataf => \ALT_INV_LessThan2~4_combout\,
	combout => \LessThan2~6_combout\);

-- Location: LABCELL_X55_Y3_N54
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( mx(8) ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~38\ = CARRY(( mx(8) ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(8),
	cin => \Add1~22\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: LABCELL_X55_Y3_N57
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( mx(9) ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(9),
	cin => \Add1~38\,
	sumout => \Add1~33_sumout\);

-- Location: FF_X50_Y3_N2
\VGA|X[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount\(8),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(8));

-- Location: FF_X50_Y3_N56
\VGA|X[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount\(9),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(9));

-- Location: FF_X53_Y3_N8
\VGA|X[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount\(0),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(0));

-- Location: FF_X53_Y3_N17
\VGA|X[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount\(1),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(1));

-- Location: LABCELL_X53_Y3_N6
\VGA_R~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~13_combout\ = ( \VGA|X\(1) & ( (\Add1~1_sumout\ & (!\Add1~5_sumout\ $ (\VGA|X\(0)))) ) ) # ( !\VGA|X\(1) & ( (!\Add1~1_sumout\ & (!\Add1~5_sumout\ $ (\VGA|X\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000001010101000000000101001010000000001010101000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~1_sumout\,
	datac => \ALT_INV_Add1~5_sumout\,
	datad => \VGA|ALT_INV_X\(0),
	dataf => \VGA|ALT_INV_X\(1),
	combout => \VGA_R~13_combout\);

-- Location: MLABCELL_X52_Y3_N30
\VGA_R~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~14_combout\ = ( \Add1~37_sumout\ & ( (\VGA|X\(8) & (\VGA_R~13_combout\ & (!\Add1~33_sumout\ $ (\VGA|X\(9))))) ) ) # ( !\Add1~37_sumout\ & ( (!\VGA|X\(8) & (\VGA_R~13_combout\ & (!\Add1~33_sumout\ $ (\VGA|X\(9))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010000100000000001000010000000000001000010000000000100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~33_sumout\,
	datab => \VGA|ALT_INV_X\(8),
	datac => \VGA|ALT_INV_X\(9),
	datad => \ALT_INV_VGA_R~13_combout\,
	dataf => \ALT_INV_Add1~37_sumout\,
	combout => \VGA_R~14_combout\);

-- Location: FF_X48_Y2_N5
\VGA|Y[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount\(0),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(0));

-- Location: FF_X48_Y2_N11
\VGA|Y[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount\(1),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(1));

-- Location: FF_X51_Y1_N52
\my[0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add3~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal9~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \my[0]~DUPLICATE_q\);

-- Location: LABCELL_X48_Y2_N24
\LessThan2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~1_combout\ = ( \my[0]~DUPLICATE_q\ & ( (\VGA|Y\(1) & !my(1)) ) ) # ( !\my[0]~DUPLICATE_q\ & ( (!\VGA|Y\(0) & (\VGA|Y\(1) & !my(1))) # (\VGA|Y\(0) & ((!my(1)) # (\VGA|Y\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111011100010001011101110001000100110011000000000011001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(0),
	datab => \VGA|ALT_INV_Y\(1),
	datad => ALT_INV_my(1),
	dataf => \ALT_INV_my[0]~DUPLICATE_q\,
	combout => \LessThan2~1_combout\);

-- Location: LABCELL_X53_Y2_N42
\VGA_R~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~4_combout\ = ( my(2) & ( \VGA|Y\(2) & ( !my(3) $ (\VGA|Y\(3)) ) ) ) # ( !my(2) & ( !\VGA|Y\(2) & ( !my(3) $ (\VGA|Y\(3)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001111000011000000000000000000000000000000001100001111000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(3),
	datac => \VGA|ALT_INV_Y\(3),
	datae => ALT_INV_my(2),
	dataf => \VGA|ALT_INV_Y\(2),
	combout => \VGA_R~4_combout\);

-- Location: LABCELL_X53_Y2_N12
\LessThan2~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~2_combout\ = ( \VGA_R~4_combout\ & ( (\LessThan2~0_combout\ & (\VGA_R~3_combout\ & \LessThan2~1_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000100010000000000010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan2~0_combout\,
	datab => \ALT_INV_VGA_R~3_combout\,
	datad => \ALT_INV_LessThan2~1_combout\,
	dataf => \ALT_INV_VGA_R~4_combout\,
	combout => \LessThan2~2_combout\);

-- Location: FF_X50_Y3_N8
\VGA|X[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount\(4),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(4));

-- Location: FF_X50_Y3_N29
\mx[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal8~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(5));

-- Location: LABCELL_X50_Y3_N45
\LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ( \VGA|X\(7) & ( mx(6) & ( (\VGA|X\(6) & (mx(7) & (!mx(5) $ (\VGA|X\(5))))) ) ) ) # ( !\VGA|X\(7) & ( mx(6) & ( (\VGA|X\(6) & (!mx(7) & (!mx(5) $ (\VGA|X\(5))))) ) ) ) # ( \VGA|X\(7) & ( !mx(6) & ( (!\VGA|X\(6) & (mx(7) & (!mx(5) $ 
-- (\VGA|X\(5))))) ) ) ) # ( !\VGA|X\(7) & ( !mx(6) & ( (!\VGA|X\(6) & (!mx(7) & (!mx(5) $ (\VGA|X\(5))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000010000000000000000001000010000100001000000000000000000100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(5),
	datab => \VGA|ALT_INV_X\(6),
	datac => \VGA|ALT_INV_X\(5),
	datad => ALT_INV_mx(7),
	datae => \VGA|ALT_INV_X\(7),
	dataf => ALT_INV_mx(6),
	combout => \LessThan0~0_combout\);

-- Location: MLABCELL_X52_Y3_N45
\LessThan0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~4_combout\ = ( mx(9) & ( (\VGA|X\(9) & (!mx(8) $ (\VGA|X\(8)))) ) ) # ( !mx(9) & ( (!\VGA|X\(9) & (!mx(8) $ (\VGA|X\(8)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010010100000000101001010000000000000000101001010000000010100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(8),
	datac => \VGA|ALT_INV_X\(8),
	datad => \VGA|ALT_INV_X\(9),
	dataf => ALT_INV_mx(9),
	combout => \LessThan0~4_combout\);

-- Location: LABCELL_X53_Y3_N21
\VGA_R~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~11_combout\ = ( \VGA|X\(0) & ( (mx(0) & (!mx(1) $ (\VGA|X\(1)))) ) ) # ( !\VGA|X\(0) & ( (!mx(0) & (!mx(1) $ (\VGA|X\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001010000010100000101000001001000001010000010100000101000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(0),
	datab => ALT_INV_mx(1),
	datac => \VGA|ALT_INV_X\(1),
	dataf => \VGA|ALT_INV_X\(0),
	combout => \VGA_R~11_combout\);

-- Location: FF_X50_Y3_N11
\VGA|X[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount\(3),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(3));

-- Location: FF_X53_Y3_N32
\VGA|X[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount\(2),
	sload => VCC,
	ena => \VGA|Y[8]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(2));

-- Location: LABCELL_X53_Y3_N33
\LessThan0~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~7_combout\ = ( \VGA|X\(2) & ( (mx(2) & (!\VGA|X\(3) $ (mx(3)))) ) ) # ( !\VGA|X\(2) & ( (!mx(2) & (!\VGA|X\(3) $ (mx(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000110000110000000011000000001100000000110000110000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_X\(3),
	datac => ALT_INV_mx(2),
	datad => ALT_INV_mx(3),
	dataf => \VGA|ALT_INV_X\(2),
	combout => \LessThan0~7_combout\);

-- Location: LABCELL_X53_Y3_N57
\VGA_R~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~12_combout\ = ( \VGA_R~11_combout\ & ( \LessThan0~7_combout\ & ( (\LessThan0~0_combout\ & (\LessThan0~4_combout\ & (!mx(4) $ (\VGA|X\(4))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(4),
	datab => \VGA|ALT_INV_X\(4),
	datac => \ALT_INV_LessThan0~0_combout\,
	datad => \ALT_INV_LessThan0~4_combout\,
	datae => \ALT_INV_VGA_R~11_combout\,
	dataf => \ALT_INV_LessThan0~7_combout\,
	combout => \VGA_R~12_combout\);

-- Location: LABCELL_X55_Y3_N0
\LessThan1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~1_combout\ = ( \Add1~17_sumout\ & ( \Add1~9_sumout\ & ( (\VGA|X\(4) & (\VGA|X\(2) & (!\Add1~13_sumout\ $ (\VGA|X\(3))))) ) ) ) # ( !\Add1~17_sumout\ & ( \Add1~9_sumout\ & ( (\VGA|X\(4) & (!\VGA|X\(2) & (!\Add1~13_sumout\ $ (\VGA|X\(3))))) ) ) ) 
-- # ( \Add1~17_sumout\ & ( !\Add1~9_sumout\ & ( (!\VGA|X\(4) & (\VGA|X\(2) & (!\Add1~13_sumout\ $ (\VGA|X\(3))))) ) ) ) # ( !\Add1~17_sumout\ & ( !\Add1~9_sumout\ & ( (!\VGA|X\(4) & (!\VGA|X\(2) & (!\Add1~13_sumout\ $ (\VGA|X\(3))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000100000000010000000001001000000000100000000010000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_X\(4),
	datab => \ALT_INV_Add1~13_sumout\,
	datac => \VGA|ALT_INV_X\(2),
	datad => \VGA|ALT_INV_X\(3),
	datae => \ALT_INV_Add1~17_sumout\,
	dataf => \ALT_INV_Add1~9_sumout\,
	combout => \LessThan1~1_combout\);

-- Location: LABCELL_X53_Y2_N36
\VGA_R~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~15_combout\ = ( \VGA_R~12_combout\ & ( \LessThan1~1_combout\ & ( (!\LessThan2~6_combout\) # (\LessThan2~2_combout\) ) ) ) # ( !\VGA_R~12_combout\ & ( \LessThan1~1_combout\ & ( (\LessThan1~2_combout\ & (\VGA_R~14_combout\ & ((!\LessThan2~6_combout\) 
-- # (\LessThan2~2_combout\)))) ) ) ) # ( \VGA_R~12_combout\ & ( !\LessThan1~1_combout\ & ( (!\LessThan2~6_combout\) # (\LessThan2~2_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110011001111111100000100000001011100110011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~2_combout\,
	datab => \ALT_INV_LessThan2~6_combout\,
	datac => \ALT_INV_VGA_R~14_combout\,
	datad => \ALT_INV_LessThan2~2_combout\,
	datae => \ALT_INV_VGA_R~12_combout\,
	dataf => \ALT_INV_LessThan1~1_combout\,
	combout => \VGA_R~15_combout\);

-- Location: LABCELL_X50_Y3_N24
\LessThan0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~5_combout\ = ( \VGA|X\(7) & ( mx(6) & ( (mx(7) & ((!\VGA|X\(6)) # ((!\VGA|X\(5) & mx(5))))) ) ) ) # ( !\VGA|X\(7) & ( mx(6) & ( ((!\VGA|X\(6)) # ((!\VGA|X\(5) & mx(5)))) # (mx(7)) ) ) ) # ( \VGA|X\(7) & ( !mx(6) & ( (mx(7) & (!\VGA|X\(5) & 
-- (mx(5) & !\VGA|X\(6)))) ) ) ) # ( !\VGA|X\(7) & ( !mx(6) & ( ((!\VGA|X\(5) & (mx(5) & !\VGA|X\(6)))) # (mx(7)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101110101010101000001000000000011111111010111010101010100000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(7),
	datab => \VGA|ALT_INV_X\(5),
	datac => ALT_INV_mx(5),
	datad => \VGA|ALT_INV_X\(6),
	datae => \VGA|ALT_INV_X\(7),
	dataf => ALT_INV_mx(6),
	combout => \LessThan0~5_combout\);

-- Location: LABCELL_X53_Y3_N24
\LessThan0~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~6_combout\ = ( mx(4) & ( (!\LessThan0~5_combout\ & ((!\LessThan0~0_combout\) # (\VGA|X\(4)))) ) ) # ( !mx(4) & ( !\LessThan0~5_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000010100000111100001010000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~0_combout\,
	datac => \ALT_INV_LessThan0~5_combout\,
	datad => \VGA|ALT_INV_X\(4),
	dataf => ALT_INV_mx(4),
	combout => \LessThan0~6_combout\);

-- Location: LABCELL_X53_Y3_N3
\LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = ( \VGA|X\(0) & ( (mx(1) & !\VGA|X\(1)) ) ) # ( !\VGA|X\(0) & ( (!mx(0) & (mx(1) & !\VGA|X\(1))) # (mx(0) & ((!\VGA|X\(1)) # (mx(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111000101110001011100010111000100110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(0),
	datab => ALT_INV_mx(1),
	datac => \VGA|ALT_INV_X\(1),
	dataf => \VGA|ALT_INV_X\(0),
	combout => \LessThan0~2_combout\);

-- Location: LABCELL_X53_Y3_N39
\LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = ( mx(3) & ( \VGA|X\(2) & ( (!\VGA|X\(3)) # ((mx(2) & \LessThan0~2_combout\)) ) ) ) # ( !mx(3) & ( \VGA|X\(2) & ( (mx(2) & (!\VGA|X\(3) & \LessThan0~2_combout\)) ) ) ) # ( mx(3) & ( !\VGA|X\(2) & ( ((!\VGA|X\(3)) # 
-- (\LessThan0~2_combout\)) # (mx(2)) ) ) ) # ( !mx(3) & ( !\VGA|X\(2) & ( (!\VGA|X\(3) & ((\LessThan0~2_combout\) # (mx(2)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000011110000111101011111111100000000010100001111000011110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(2),
	datac => \VGA|ALT_INV_X\(3),
	datad => \ALT_INV_LessThan0~2_combout\,
	datae => ALT_INV_mx(3),
	dataf => \VGA|ALT_INV_X\(2),
	combout => \LessThan0~3_combout\);

-- Location: MLABCELL_X52_Y3_N36
\VGA_R~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~9_combout\ = ( mx(8) & ( mx(9) & ( (\Add1~33_sumout\ & (\VGA|X\(8) & (\VGA|X\(9) & \Add1~37_sumout\))) ) ) ) # ( !mx(8) & ( mx(9) & ( (\Add1~33_sumout\ & (\VGA|X\(9) & ((!\VGA|X\(8)) # (\Add1~37_sumout\)))) ) ) ) # ( mx(8) & ( !mx(9) & ( 
-- (!\VGA|X\(9) & (\VGA|X\(8) & ((\Add1~37_sumout\) # (\Add1~33_sumout\)))) # (\VGA|X\(9) & (\Add1~33_sumout\ & ((!\VGA|X\(8)) # (\Add1~37_sumout\)))) ) ) ) # ( !mx(8) & ( !mx(9) & ( (!\Add1~33_sumout\ & (!\VGA|X\(9) & ((!\VGA|X\(8)) # (\Add1~37_sumout\)))) 
-- # (\Add1~33_sumout\ & ((!\VGA|X\(8)) # ((!\VGA|X\(9)) # (\Add1~37_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010011110101000101000011010100000100000001010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~33_sumout\,
	datab => \VGA|ALT_INV_X\(8),
	datac => \VGA|ALT_INV_X\(9),
	datad => \ALT_INV_Add1~37_sumout\,
	datae => ALT_INV_mx(8),
	dataf => ALT_INV_mx(9),
	combout => \VGA_R~9_combout\);

-- Location: LABCELL_X53_Y3_N27
\LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = ( mx(4) & ( (\LessThan0~0_combout\ & \VGA|X\(4)) ) ) # ( !mx(4) & ( (\LessThan0~0_combout\ & !\VGA|X\(4)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100000000010101010000000000000000010101010000000001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~0_combout\,
	datad => \VGA|ALT_INV_X\(4),
	dataf => ALT_INV_mx(4),
	combout => \LessThan0~1_combout\);

-- Location: LABCELL_X53_Y3_N42
\VGA_R~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~10_combout\ = ( \LessThan0~4_combout\ & ( (\LessThan0~6_combout\ & (\VGA_R~9_combout\ & ((!\LessThan0~3_combout\) # (!\LessThan0~1_combout\)))) ) ) # ( !\LessThan0~4_combout\ & ( \VGA_R~9_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000101000001000000010100000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~6_combout\,
	datab => \ALT_INV_LessThan0~3_combout\,
	datac => \ALT_INV_VGA_R~9_combout\,
	datad => \ALT_INV_LessThan0~1_combout\,
	dataf => \ALT_INV_LessThan0~4_combout\,
	combout => \VGA_R~10_combout\);

-- Location: LABCELL_X48_Y2_N30
\Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~25_sumout\ = SUM(( \my[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))
-- \Add0~26\ = CARRY(( \my[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_my[0]~DUPLICATE_q\,
	cin => GND,
	sumout => \Add0~25_sumout\,
	cout => \Add0~26\);

-- Location: LABCELL_X48_Y2_N33
\Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~29_sumout\ = SUM(( my(1) ) + ( VCC ) + ( \Add0~26\ ))
-- \Add0~30\ = CARRY(( my(1) ) + ( VCC ) + ( \Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(1),
	cin => \Add0~26\,
	sumout => \Add0~29_sumout\,
	cout => \Add0~30\);

-- Location: LABCELL_X48_Y2_N36
\Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~33_sumout\ = SUM(( my(2) ) + ( GND ) + ( \Add0~30\ ))
-- \Add0~34\ = CARRY(( my(2) ) + ( GND ) + ( \Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(2),
	cin => \Add0~30\,
	sumout => \Add0~33_sumout\,
	cout => \Add0~34\);

-- Location: LABCELL_X48_Y2_N39
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_sumout\ = SUM(( my(3) ) + ( GND ) + ( \Add0~34\ ))
-- \Add0~2\ = CARRY(( my(3) ) + ( GND ) + ( \Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(3),
	cin => \Add0~34\,
	sumout => \Add0~1_sumout\,
	cout => \Add0~2\);

-- Location: LABCELL_X48_Y2_N42
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_sumout\ = SUM(( my(4) ) + ( GND ) + ( \Add0~2\ ))
-- \Add0~6\ = CARRY(( my(4) ) + ( GND ) + ( \Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(4),
	cin => \Add0~2\,
	sumout => \Add0~5_sumout\,
	cout => \Add0~6\);

-- Location: LABCELL_X48_Y2_N45
\Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~9_sumout\ = SUM(( \my[5]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~6\ ))
-- \Add0~10\ = CARRY(( \my[5]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_my[5]~DUPLICATE_q\,
	cin => \Add0~6\,
	sumout => \Add0~9_sumout\,
	cout => \Add0~10\);

-- Location: LABCELL_X48_Y2_N48
\Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~13_sumout\ = SUM(( my(6) ) + ( GND ) + ( \Add0~10\ ))
-- \Add0~14\ = CARRY(( my(6) ) + ( GND ) + ( \Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(6),
	cin => \Add0~10\,
	sumout => \Add0~13_sumout\,
	cout => \Add0~14\);

-- Location: LABCELL_X48_Y2_N51
\Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~17_sumout\ = SUM(( my(7) ) + ( GND ) + ( \Add0~14\ ))
-- \Add0~18\ = CARRY(( my(7) ) + ( GND ) + ( \Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(7),
	cin => \Add0~14\,
	sumout => \Add0~17_sumout\,
	cout => \Add0~18\);

-- Location: LABCELL_X48_Y2_N54
\Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~21_sumout\ = SUM(( my(8) ) + ( GND ) + ( \Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(8),
	cin => \Add0~18\,
	sumout => \Add0~21_sumout\);

-- Location: LABCELL_X48_Y2_N21
\LessThan3~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~2_combout\ = ( \Add0~21_sumout\ & ( \VGA|Y\(6) & ( (!\VGA|Y\(8)) # ((!\VGA|Y\(7) & \Add0~17_sumout\)) ) ) ) # ( !\Add0~21_sumout\ & ( \VGA|Y\(6) & ( (!\VGA|Y\(7) & (!\VGA|Y\(8) & \Add0~17_sumout\)) ) ) ) # ( \Add0~21_sumout\ & ( !\VGA|Y\(6) & ( 
-- (!\VGA|Y\(8)) # ((!\Add0~13_sumout\ & (!\VGA|Y\(7) & \Add0~17_sumout\)) # (\Add0~13_sumout\ & ((!\VGA|Y\(7)) # (\Add0~17_sumout\)))) ) ) ) # ( !\Add0~21_sumout\ & ( !\VGA|Y\(6) & ( (!\VGA|Y\(8) & ((!\Add0~13_sumout\ & (!\VGA|Y\(7) & \Add0~17_sumout\)) # 
-- (\Add0~13_sumout\ & ((!\VGA|Y\(7)) # (\Add0~17_sumout\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000011010000111101001111110100000000110000001111000011111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~13_sumout\,
	datab => \VGA|ALT_INV_Y\(7),
	datac => \VGA|ALT_INV_Y\(8),
	datad => \ALT_INV_Add0~17_sumout\,
	datae => \ALT_INV_Add0~21_sumout\,
	dataf => \VGA|ALT_INV_Y\(6),
	combout => \LessThan3~2_combout\);

-- Location: LABCELL_X48_Y2_N0
\VGA_R~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~2_combout\ = ( \Add0~21_sumout\ & ( \VGA|Y\(6) & ( (\VGA|Y\(8) & (\Add0~13_sumout\ & (!\Add0~17_sumout\ $ (\VGA|Y\(7))))) ) ) ) # ( !\Add0~21_sumout\ & ( \VGA|Y\(6) & ( (!\VGA|Y\(8) & (\Add0~13_sumout\ & (!\Add0~17_sumout\ $ (\VGA|Y\(7))))) ) ) ) # 
-- ( \Add0~21_sumout\ & ( !\VGA|Y\(6) & ( (\VGA|Y\(8) & (!\Add0~13_sumout\ & (!\Add0~17_sumout\ $ (\VGA|Y\(7))))) ) ) ) # ( !\Add0~21_sumout\ & ( !\VGA|Y\(6) & ( (!\VGA|Y\(8) & (!\Add0~13_sumout\ & (!\Add0~17_sumout\ $ (\VGA|Y\(7))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000001000000001000000001000000001000000001000000001000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~17_sumout\,
	datab => \VGA|ALT_INV_Y\(8),
	datac => \ALT_INV_Add0~13_sumout\,
	datad => \VGA|ALT_INV_Y\(7),
	datae => \ALT_INV_Add0~21_sumout\,
	dataf => \VGA|ALT_INV_Y\(6),
	combout => \VGA_R~2_combout\);

-- Location: LABCELL_X48_Y2_N12
\LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~0_combout\ = ( \Add0~33_sumout\ & ( \VGA|Y\(2) & ( (!\Add0~29_sumout\ & (!\VGA|Y\(0) & (\Add0~25_sumout\ & !\VGA|Y\(1)))) # (\Add0~29_sumout\ & ((!\VGA|Y\(1)) # ((!\VGA|Y\(0) & \Add0~25_sumout\)))) ) ) ) # ( \Add0~33_sumout\ & ( !\VGA|Y\(2) ) ) 
-- # ( !\Add0~33_sumout\ & ( !\VGA|Y\(2) & ( (!\Add0~29_sumout\ & (!\VGA|Y\(0) & (\Add0~25_sumout\ & !\VGA|Y\(1)))) # (\Add0~29_sumout\ & ((!\VGA|Y\(1)) # ((!\VGA|Y\(0) & \Add0~25_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010111100000010111111111111111100000000000000000010111100000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(0),
	datab => \ALT_INV_Add0~25_sumout\,
	datac => \ALT_INV_Add0~29_sumout\,
	datad => \VGA|ALT_INV_Y\(1),
	datae => \ALT_INV_Add0~33_sumout\,
	dataf => \VGA|ALT_INV_Y\(2),
	combout => \LessThan3~0_combout\);

-- Location: LABCELL_X53_Y2_N33
\LessThan3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~1_combout\ = ( \Add0~5_sumout\ & ( (!\VGA|Y\(4)) # ((!\Add0~1_sumout\ & (\LessThan3~0_combout\ & !\VGA|Y\(3))) # (\Add0~1_sumout\ & ((!\VGA|Y\(3)) # (\LessThan3~0_combout\)))) ) ) # ( !\Add0~5_sumout\ & ( (!\VGA|Y\(4) & ((!\Add0~1_sumout\ & 
-- (\LessThan3~0_combout\ & !\VGA|Y\(3))) # (\Add0~1_sumout\ & ((!\VGA|Y\(3)) # (\LessThan3~0_combout\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010101000000010001010100000001010111111101010111011111110101011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(4),
	datab => \ALT_INV_Add0~1_sumout\,
	datac => \ALT_INV_LessThan3~0_combout\,
	datad => \VGA|ALT_INV_Y\(3),
	dataf => \ALT_INV_Add0~5_sumout\,
	combout => \LessThan3~1_combout\);

-- Location: LABCELL_X53_Y2_N6
\LessThan3~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~3_combout\ = ( \Add0~9_sumout\ & ( \LessThan3~1_combout\ & ( (!\LessThan3~2_combout\ & !\VGA_R~2_combout\) ) ) ) # ( !\Add0~9_sumout\ & ( \LessThan3~1_combout\ & ( (!\LessThan3~2_combout\ & ((!\VGA_R~2_combout\) # (\VGA|Y\(5)))) ) ) ) # ( 
-- \Add0~9_sumout\ & ( !\LessThan3~1_combout\ & ( (!\LessThan3~2_combout\ & ((!\VGA_R~2_combout\) # (\VGA|Y\(5)))) ) ) ) # ( !\Add0~9_sumout\ & ( !\LessThan3~1_combout\ & ( !\LessThan3~2_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110001001100010011000100110001001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(5),
	datab => \ALT_INV_LessThan3~2_combout\,
	datac => \ALT_INV_VGA_R~2_combout\,
	datae => \ALT_INV_Add0~9_sumout\,
	dataf => \ALT_INV_LessThan3~1_combout\,
	combout => \LessThan3~3_combout\);

-- Location: LABCELL_X55_Y3_N18
\LessThan1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~5_combout\ = ( \Add1~29_sumout\ & ( \Add1~21_sumout\ & ( (\VGA|X\(6) & (!\Add1~25_sumout\ & \VGA|X\(7))) ) ) ) # ( !\Add1~29_sumout\ & ( \Add1~21_sumout\ & ( (\VGA|X\(7) & ((!\VGA|X\(6) & (\VGA|X\(5) & !\Add1~25_sumout\)) # (\VGA|X\(6) & 
-- ((!\Add1~25_sumout\) # (\VGA|X\(5)))))) ) ) ) # ( \Add1~29_sumout\ & ( !\Add1~21_sumout\ & ( ((\VGA|X\(6) & !\Add1~25_sumout\)) # (\VGA|X\(7)) ) ) ) # ( !\Add1~29_sumout\ & ( !\Add1~21_sumout\ & ( ((!\VGA|X\(6) & (\VGA|X\(5) & !\Add1~25_sumout\)) # 
-- (\VGA|X\(6) & ((!\Add1~25_sumout\) # (\VGA|X\(5))))) # (\VGA|X\(7)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111000111111111010100001111111100000000011100010000000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_X\(6),
	datab => \VGA|ALT_INV_X\(5),
	datac => \ALT_INV_Add1~25_sumout\,
	datad => \VGA|ALT_INV_X\(7),
	datae => \ALT_INV_Add1~29_sumout\,
	dataf => \ALT_INV_Add1~21_sumout\,
	combout => \LessThan1~5_combout\);

-- Location: LABCELL_X53_Y3_N9
\LessThan1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = (!\Add1~1_sumout\ & (((\VGA|X\(0) & !\Add1~5_sumout\)) # (\VGA|X\(1)))) # (\Add1~1_sumout\ & (\VGA|X\(1) & (\VGA|X\(0) & !\Add1~5_sumout\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010101100100010001010110010001000101011001000100010101100100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~1_sumout\,
	datab => \VGA|ALT_INV_X\(1),
	datac => \VGA|ALT_INV_X\(0),
	datad => \ALT_INV_Add1~5_sumout\,
	combout => \LessThan1~0_combout\);

-- Location: MLABCELL_X52_Y3_N33
\LessThan1~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~4_combout\ = (!\Add1~33_sumout\ & (!\VGA|X\(9) & (!\VGA|X\(8) $ (\Add1~37_sumout\)))) # (\Add1~33_sumout\ & (\VGA|X\(9) & (!\VGA|X\(8) $ (\Add1~37_sumout\))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001001000001100000100100000110000010010000011000001001000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~33_sumout\,
	datab => \VGA|ALT_INV_X\(8),
	datac => \ALT_INV_Add1~37_sumout\,
	datad => \VGA|ALT_INV_X\(9),
	combout => \LessThan1~4_combout\);

-- Location: LABCELL_X55_Y3_N12
\LessThan1~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~3_combout\ = ( \Add1~17_sumout\ & ( \Add1~9_sumout\ & ( (\VGA|X\(4) & (!\Add1~13_sumout\ & \VGA|X\(3))) ) ) ) # ( !\Add1~17_sumout\ & ( \Add1~9_sumout\ & ( (\VGA|X\(4) & ((!\Add1~13_sumout\ & ((\VGA|X\(3)) # (\VGA|X\(2)))) # (\Add1~13_sumout\ & 
-- (\VGA|X\(2) & \VGA|X\(3))))) ) ) ) # ( \Add1~17_sumout\ & ( !\Add1~9_sumout\ & ( ((!\Add1~13_sumout\ & \VGA|X\(3))) # (\VGA|X\(4)) ) ) ) # ( !\Add1~17_sumout\ & ( !\Add1~9_sumout\ & ( ((!\Add1~13_sumout\ & ((\VGA|X\(3)) # (\VGA|X\(2)))) # 
-- (\Add1~13_sumout\ & (\VGA|X\(2) & \VGA|X\(3)))) # (\VGA|X\(4)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101110111011111010101011101110100000100010001010000000001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_X\(4),
	datab => \ALT_INV_Add1~13_sumout\,
	datac => \VGA|ALT_INV_X\(2),
	datad => \VGA|ALT_INV_X\(3),
	datae => \ALT_INV_Add1~17_sumout\,
	dataf => \ALT_INV_Add1~9_sumout\,
	combout => \LessThan1~3_combout\);

-- Location: LABCELL_X55_Y3_N24
\LessThan1~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~6_combout\ = ( \LessThan1~1_combout\ & ( \LessThan1~2_combout\ & ( (\LessThan1~4_combout\ & (((\LessThan1~3_combout\) # (\LessThan1~0_combout\)) # (\LessThan1~5_combout\))) ) ) ) # ( !\LessThan1~1_combout\ & ( \LessThan1~2_combout\ & ( 
-- (\LessThan1~4_combout\ & ((\LessThan1~3_combout\) # (\LessThan1~5_combout\))) ) ) ) # ( \LessThan1~1_combout\ & ( !\LessThan1~2_combout\ & ( (\LessThan1~5_combout\ & \LessThan1~4_combout\) ) ) ) # ( !\LessThan1~1_combout\ & ( !\LessThan1~2_combout\ & ( 
-- (\LessThan1~5_combout\ & \LessThan1~4_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010100000101000011110000011100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~5_combout\,
	datab => \ALT_INV_LessThan1~0_combout\,
	datac => \ALT_INV_LessThan1~4_combout\,
	datad => \ALT_INV_LessThan1~3_combout\,
	datae => \ALT_INV_LessThan1~1_combout\,
	dataf => \ALT_INV_LessThan1~2_combout\,
	combout => \LessThan1~6_combout\);

-- Location: LABCELL_X48_Y2_N6
\VGA_R~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~7_combout\ = ( \Add0~33_sumout\ & ( \VGA|Y\(2) & ( (!\VGA|Y\(0) & (!\Add0~25_sumout\ & (!\Add0~29_sumout\ $ (\VGA|Y\(1))))) # (\VGA|Y\(0) & (\Add0~25_sumout\ & (!\Add0~29_sumout\ $ (\VGA|Y\(1))))) ) ) ) # ( !\Add0~33_sumout\ & ( !\VGA|Y\(2) & ( 
-- (!\VGA|Y\(0) & (!\Add0~25_sumout\ & (!\Add0~29_sumout\ $ (\VGA|Y\(1))))) # (\VGA|Y\(0) & (\Add0~25_sumout\ & (!\Add0~29_sumout\ $ (\VGA|Y\(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001000000001001000000000000000000000000000000001001000000001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(0),
	datab => \ALT_INV_Add0~25_sumout\,
	datac => \ALT_INV_Add0~29_sumout\,
	datad => \VGA|ALT_INV_Y\(1),
	datae => \ALT_INV_Add0~33_sumout\,
	dataf => \VGA|ALT_INV_Y\(2),
	combout => \VGA_R~7_combout\);

-- Location: LABCELL_X51_Y1_N57
\VGA_R~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~5_combout\ = ( \VGA|Y\(1) & ( my(0) & ( (\VGA|Y\(0) & my(1)) ) ) ) # ( !\VGA|Y\(1) & ( my(0) & ( (\VGA|Y\(0) & !my(1)) ) ) ) # ( \VGA|Y\(1) & ( !my(0) & ( (!\VGA|Y\(0) & my(1)) ) ) ) # ( !\VGA|Y\(1) & ( !my(0) & ( (!\VGA|Y\(0) & !my(1)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000000010100000101001010000010100000000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(0),
	datac => ALT_INV_my(1),
	datae => \VGA|ALT_INV_Y\(1),
	dataf => ALT_INV_my(0),
	combout => \VGA_R~5_combout\);

-- Location: LABCELL_X53_Y2_N48
\VGA_R~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~6_combout\ = ( \VGA_R~4_combout\ & ( (\VGA_R~3_combout\ & (\LessThan2~0_combout\ & \VGA_R~5_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_VGA_R~3_combout\,
	datac => \ALT_INV_LessThan2~0_combout\,
	datad => \ALT_INV_VGA_R~5_combout\,
	dataf => \ALT_INV_VGA_R~4_combout\,
	combout => \VGA_R~6_combout\);

-- Location: LABCELL_X53_Y2_N27
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = !\Add0~9_sumout\ $ (!\VGA|Y\(5))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111110000000011111111000000001111111100000000111111110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add0~9_sumout\,
	datad => \VGA|ALT_INV_Y\(5),
	combout => \Equal1~0_combout\);

-- Location: LABCELL_X53_Y2_N51
\VGA_R~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~1_combout\ = ( \Add0~5_sumout\ & ( (\VGA|Y\(4) & (!\Add0~1_sumout\ $ (\VGA|Y\(3)))) ) ) # ( !\Add0~5_sumout\ & ( (!\VGA|Y\(4) & (!\Add0~1_sumout\ $ (\VGA|Y\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000001010101000000000101001010000000001010101000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(4),
	datac => \ALT_INV_Add0~1_sumout\,
	datad => \VGA|ALT_INV_Y\(3),
	dataf => \ALT_INV_Add0~5_sumout\,
	combout => \VGA_R~1_combout\);

-- Location: LABCELL_X53_Y2_N24
\VGA_R~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~8_combout\ = ( \VGA_R~1_combout\ & ( (!\VGA_R~6_combout\ & ((!\VGA_R~2_combout\) # ((!\VGA_R~7_combout\) # (\Equal1~0_combout\)))) ) ) # ( !\VGA_R~1_combout\ & ( !\VGA_R~6_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011100000111100001110000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_VGA_R~2_combout\,
	datab => \ALT_INV_VGA_R~7_combout\,
	datac => \ALT_INV_VGA_R~6_combout\,
	datad => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_VGA_R~1_combout\,
	combout => \VGA_R~8_combout\);

-- Location: LABCELL_X51_Y1_N48
\Equal5~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal5~1_combout\ = ( \Add3~13_sumout\ & ( \VGA|Y\(2) & ( (\VGA|Y\(0) & (\Add3~21_sumout\ & (!\Add3~17_sumout\ $ (\VGA|Y\(1))))) ) ) ) # ( !\Add3~13_sumout\ & ( \VGA|Y\(2) & ( (!\VGA|Y\(0) & (\Add3~21_sumout\ & (!\Add3~17_sumout\ $ (\VGA|Y\(1))))) ) ) ) 
-- # ( \Add3~13_sumout\ & ( !\VGA|Y\(2) & ( (\VGA|Y\(0) & (!\Add3~21_sumout\ & (!\Add3~17_sumout\ $ (\VGA|Y\(1))))) ) ) ) # ( !\Add3~13_sumout\ & ( !\VGA|Y\(2) & ( (!\VGA|Y\(0) & (!\Add3~21_sumout\ & (!\Add3~17_sumout\ $ (\VGA|Y\(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000001000010000000000010000100000000000100001000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(0),
	datab => \ALT_INV_Add3~21_sumout\,
	datac => \ALT_INV_Add3~17_sumout\,
	datad => \VGA|ALT_INV_Y\(1),
	datae => \ALT_INV_Add3~13_sumout\,
	dataf => \VGA|ALT_INV_Y\(2),
	combout => \Equal5~1_combout\);

-- Location: LABCELL_X50_Y3_N48
\Equal4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~1_combout\ = ( \Add2~21_sumout\ & ( \Add2~13_sumout\ & ( (\VGA|X\(5) & (\VGA|X\(3) & (!\Add2~17_sumout\ $ (\VGA|X\(4))))) ) ) ) # ( !\Add2~21_sumout\ & ( \Add2~13_sumout\ & ( (!\VGA|X\(5) & (\VGA|X\(3) & (!\Add2~17_sumout\ $ (\VGA|X\(4))))) ) ) ) 
-- # ( \Add2~21_sumout\ & ( !\Add2~13_sumout\ & ( (\VGA|X\(5) & (!\VGA|X\(3) & (!\Add2~17_sumout\ $ (\VGA|X\(4))))) ) ) ) # ( !\Add2~21_sumout\ & ( !\Add2~13_sumout\ & ( (!\VGA|X\(5) & (!\VGA|X\(3) & (!\Add2~17_sumout\ $ (\VGA|X\(4))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000001000000001000000001000000001000000001000000001000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add2~17_sumout\,
	datab => \VGA|ALT_INV_X\(5),
	datac => \VGA|ALT_INV_X\(3),
	datad => \VGA|ALT_INV_X\(4),
	datae => \ALT_INV_Add2~21_sumout\,
	dataf => \ALT_INV_Add2~13_sumout\,
	combout => \Equal4~1_combout\);

-- Location: LABCELL_X50_Y2_N6
\Equal5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal5~0_combout\ = ( \VGA|Y\(6) & ( \Add3~5_sumout\ & ( (\Add3~1_sumout\ & (\VGA|Y\(7) & (!\VGA|Y\(8) $ (\Add3~9_sumout\)))) ) ) ) # ( !\VGA|Y\(6) & ( \Add3~5_sumout\ & ( (!\Add3~1_sumout\ & (\VGA|Y\(7) & (!\VGA|Y\(8) $ (\Add3~9_sumout\)))) ) ) ) # ( 
-- \VGA|Y\(6) & ( !\Add3~5_sumout\ & ( (\Add3~1_sumout\ & (!\VGA|Y\(7) & (!\VGA|Y\(8) $ (\Add3~9_sumout\)))) ) ) ) # ( !\VGA|Y\(6) & ( !\Add3~5_sumout\ & ( (!\Add3~1_sumout\ & (!\VGA|Y\(7) & (!\VGA|Y\(8) $ (\Add3~9_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000100000010000000001000000001000000000100000010000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add3~1_sumout\,
	datab => \VGA|ALT_INV_Y\(8),
	datac => \VGA|ALT_INV_Y\(7),
	datad => \ALT_INV_Add3~9_sumout\,
	datae => \VGA|ALT_INV_Y\(6),
	dataf => \ALT_INV_Add3~5_sumout\,
	combout => \Equal5~0_combout\);

-- Location: LABCELL_X53_Y3_N12
\Equal4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~2_combout\ = ( \VGA|X\(1) & ( (\Add2~37_sumout\ & (!\VGA|X\(0) $ (\Add2~33_sumout\))) ) ) # ( !\VGA|X\(1) & ( (!\Add2~37_sumout\ & (!\VGA|X\(0) $ (\Add2~33_sumout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001100000000110000110000000000000000110000110000000011000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_X\(0),
	datac => \ALT_INV_Add2~33_sumout\,
	datad => \ALT_INV_Add2~37_sumout\,
	dataf => \VGA|ALT_INV_X\(1),
	combout => \Equal4~2_combout\);

-- Location: LABCELL_X53_Y3_N48
\Equal4~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~3_combout\ = ( \Add2~25_sumout\ & ( \VGA|X\(2) & ( (\Equal4~2_combout\ & (!\Add2~29_sumout\ $ (\VGA|X\(9)))) ) ) ) # ( !\Add2~25_sumout\ & ( !\VGA|X\(2) & ( (\Equal4~2_combout\ & (!\Add2~29_sumout\ $ (\VGA|X\(9)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000100100001000000000000000000000000000000000010000100100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add2~29_sumout\,
	datab => \ALT_INV_Equal4~2_combout\,
	datac => \VGA|ALT_INV_X\(9),
	datae => \ALT_INV_Add2~25_sumout\,
	dataf => \VGA|ALT_INV_X\(2),
	combout => \Equal4~3_combout\);

-- Location: LABCELL_X51_Y1_N30
\Equal5~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal5~2_combout\ = ( \VGA|Y\(5) & ( \Add3~33_sumout\ & ( (!\VGA|Y\(4) & (!\Add3~29_sumout\ & (!\VGA|Y\(3) $ (\Add3~25_sumout\)))) # (\VGA|Y\(4) & (\Add3~29_sumout\ & (!\VGA|Y\(3) $ (\Add3~25_sumout\)))) ) ) ) # ( !\VGA|Y\(5) & ( !\Add3~33_sumout\ & ( 
-- (!\VGA|Y\(4) & (!\Add3~29_sumout\ & (!\VGA|Y\(3) $ (\Add3~25_sumout\)))) # (\VGA|Y\(4) & (\Add3~29_sumout\ & (!\VGA|Y\(3) $ (\Add3~25_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001000000001001000000000000000000000000000000001001000000001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(4),
	datab => \ALT_INV_Add3~29_sumout\,
	datac => \VGA|ALT_INV_Y\(3),
	datad => \ALT_INV_Add3~25_sumout\,
	datae => \VGA|ALT_INV_Y\(5),
	dataf => \ALT_INV_Add3~33_sumout\,
	combout => \Equal5~2_combout\);

-- Location: MLABCELL_X52_Y3_N48
\Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~0_combout\ = ( \Add2~5_sumout\ & ( \Add2~1_sumout\ & ( (\VGA|X\(6) & (\VGA|X\(7) & (!\VGA|X\(8) $ (\Add2~9_sumout\)))) ) ) ) # ( !\Add2~5_sumout\ & ( \Add2~1_sumout\ & ( (\VGA|X\(6) & (!\VGA|X\(7) & (!\VGA|X\(8) $ (\Add2~9_sumout\)))) ) ) ) # ( 
-- \Add2~5_sumout\ & ( !\Add2~1_sumout\ & ( (!\VGA|X\(6) & (\VGA|X\(7) & (!\VGA|X\(8) $ (\Add2~9_sumout\)))) ) ) ) # ( !\Add2~5_sumout\ & ( !\Add2~1_sumout\ & ( (!\VGA|X\(6) & (!\VGA|X\(7) & (!\VGA|X\(8) $ (\Add2~9_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001000000000000000001000001001000001000000000000000001000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_X\(6),
	datab => \VGA|ALT_INV_X\(8),
	datac => \ALT_INV_Add2~9_sumout\,
	datad => \VGA|ALT_INV_X\(7),
	datae => \ALT_INV_Add2~5_sumout\,
	dataf => \ALT_INV_Add2~1_sumout\,
	combout => \Equal4~0_combout\);

-- Location: LABCELL_X56_Y3_N0
\VGA_R~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~0_combout\ = ( \Equal5~2_combout\ & ( \Equal4~0_combout\ & ( (\Equal5~1_combout\ & (\Equal4~1_combout\ & (\Equal5~0_combout\ & \Equal4~3_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal5~1_combout\,
	datab => \ALT_INV_Equal4~1_combout\,
	datac => \ALT_INV_Equal5~0_combout\,
	datad => \ALT_INV_Equal4~3_combout\,
	datae => \ALT_INV_Equal5~2_combout\,
	dataf => \ALT_INV_Equal4~0_combout\,
	combout => \VGA_R~0_combout\);

-- Location: LABCELL_X56_Y2_N30
\VGA_R~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~16_combout\ = ( \VGA_R~8_combout\ & ( \VGA_R~0_combout\ ) ) # ( !\VGA_R~8_combout\ & ( \VGA_R~0_combout\ ) ) # ( \VGA_R~8_combout\ & ( !\VGA_R~0_combout\ & ( (\VGA_R~15_combout\ & !\LessThan3~3_combout\) ) ) ) # ( !\VGA_R~8_combout\ & ( 
-- !\VGA_R~0_combout\ & ( (!\VGA_R~15_combout\ & (\VGA_R~10_combout\ & ((!\LessThan1~6_combout\)))) # (\VGA_R~15_combout\ & ((!\LessThan3~3_combout\) # ((\VGA_R~10_combout\ & !\LessThan1~6_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111001101010000010100000101000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_VGA_R~15_combout\,
	datab => \ALT_INV_VGA_R~10_combout\,
	datac => \ALT_INV_LessThan3~3_combout\,
	datad => \ALT_INV_LessThan1~6_combout\,
	datae => \ALT_INV_VGA_R~8_combout\,
	dataf => \ALT_INV_VGA_R~0_combout\,
	combout => \VGA_R~16_combout\);

-- Location: LABCELL_X53_Y2_N3
\VGA_R~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~17_combout\ = ( \Add0~1_sumout\ & ( \Add0~5_sumout\ & ( (\VGA|Y\(4) & (\VGA_R~7_combout\ & \VGA|Y\(3))) ) ) ) # ( !\Add0~1_sumout\ & ( \Add0~5_sumout\ & ( (\VGA|Y\(4) & (\VGA_R~7_combout\ & !\VGA|Y\(3))) ) ) ) # ( \Add0~1_sumout\ & ( 
-- !\Add0~5_sumout\ & ( (!\VGA|Y\(4) & (\VGA_R~7_combout\ & \VGA|Y\(3))) ) ) ) # ( !\Add0~1_sumout\ & ( !\Add0~5_sumout\ & ( (!\VGA|Y\(4) & (\VGA_R~7_combout\ & !\VGA|Y\(3))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000000000000000000000101000000101000000000000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(4),
	datac => \ALT_INV_VGA_R~7_combout\,
	datad => \VGA|ALT_INV_Y\(3),
	datae => \ALT_INV_Add0~1_sumout\,
	dataf => \ALT_INV_Add0~5_sumout\,
	combout => \VGA_R~17_combout\);

-- Location: LABCELL_X53_Y3_N45
\LessThan0~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~8_combout\ = ( \LessThan0~4_combout\ & ( (!\LessThan0~6_combout\) # ((\LessThan0~3_combout\ & \LessThan0~1_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010101010101110111010101010111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~6_combout\,
	datab => \ALT_INV_LessThan0~3_combout\,
	datad => \ALT_INV_LessThan0~1_combout\,
	dataf => \ALT_INV_LessThan0~4_combout\,
	combout => \LessThan0~8_combout\);

-- Location: LABCELL_X53_Y2_N54
\VGA_R~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~18_combout\ = ( \VGA_R~2_combout\ & ( !\LessThan0~8_combout\ & ( (\VGA_R~9_combout\ & (((!\Equal1~0_combout\ & \VGA_R~17_combout\)) # (\VGA_R~6_combout\))) ) ) ) # ( !\VGA_R~2_combout\ & ( !\LessThan0~8_combout\ & ( (\VGA_R~6_combout\ & 
-- \VGA_R~9_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010011000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_VGA_R~6_combout\,
	datab => \ALT_INV_VGA_R~9_combout\,
	datac => \ALT_INV_Equal1~0_combout\,
	datad => \ALT_INV_VGA_R~17_combout\,
	datae => \ALT_INV_VGA_R~2_combout\,
	dataf => \ALT_INV_LessThan0~8_combout\,
	combout => \VGA_R~18_combout\);

-- Location: LABCELL_X50_Y2_N30
\Add5~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add5~13_sumout\ = SUM(( my(1) ) + ( my(2) ) + ( !VCC ))
-- \Add5~14\ = CARRY(( my(1) ) + ( my(2) ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010101010101000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(2),
	datac => ALT_INV_my(1),
	cin => GND,
	sumout => \Add5~13_sumout\,
	cout => \Add5~14\);

-- Location: LABCELL_X50_Y2_N33
\Add5~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add5~17_sumout\ = SUM(( my(3) ) + ( GND ) + ( \Add5~14\ ))
-- \Add5~18\ = CARRY(( my(3) ) + ( GND ) + ( \Add5~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(3),
	cin => \Add5~14\,
	sumout => \Add5~17_sumout\,
	cout => \Add5~18\);

-- Location: LABCELL_X48_Y2_N27
\Equal7~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal7~1_combout\ = ( \my[0]~DUPLICATE_q\ & ( (\VGA|Y\(0) & (!\VGA|Y\(1) $ (!my(1)))) ) ) # ( !\my[0]~DUPLICATE_q\ & ( (!\VGA|Y\(0) & (!\VGA|Y\(1) $ (!my(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101010100000000010101010000000000101010100000000010101010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(0),
	datac => \VGA|ALT_INV_Y\(1),
	datad => ALT_INV_my(1),
	dataf => \ALT_INV_my[0]~DUPLICATE_q\,
	combout => \Equal7~1_combout\);

-- Location: LABCELL_X53_Y2_N18
\Equal7~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal7~2_combout\ = ( \Add5~13_sumout\ & ( (\VGA|Y\(2) & (\Equal7~1_combout\ & (!\VGA|Y\(3) $ (\Add5~17_sumout\)))) ) ) # ( !\Add5~13_sumout\ & ( (!\VGA|Y\(2) & (\Equal7~1_combout\ & (!\VGA|Y\(3) $ (\Add5~17_sumout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010000100000000001000010000000000001000010000000000100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(3),
	datab => \VGA|ALT_INV_Y\(2),
	datac => \ALT_INV_Add5~17_sumout\,
	datad => \ALT_INV_Equal7~1_combout\,
	dataf => \ALT_INV_Add5~13_sumout\,
	combout => \Equal7~2_combout\);

-- Location: LABCELL_X50_Y2_N36
\Add5~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add5~1_sumout\ = SUM(( my(4) ) + ( GND ) + ( \Add5~18\ ))
-- \Add5~2\ = CARRY(( my(4) ) + ( GND ) + ( \Add5~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(4),
	cin => \Add5~18\,
	sumout => \Add5~1_sumout\,
	cout => \Add5~2\);

-- Location: LABCELL_X50_Y2_N39
\Add5~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add5~5_sumout\ = SUM(( \my[5]~DUPLICATE_q\ ) + ( GND ) + ( \Add5~2\ ))
-- \Add5~6\ = CARRY(( \my[5]~DUPLICATE_q\ ) + ( GND ) + ( \Add5~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_my[5]~DUPLICATE_q\,
	cin => \Add5~2\,
	sumout => \Add5~5_sumout\,
	cout => \Add5~6\);

-- Location: LABCELL_X50_Y2_N42
\Add5~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add5~9_sumout\ = SUM(( my(6) ) + ( GND ) + ( \Add5~6\ ))
-- \Add5~10\ = CARRY(( my(6) ) + ( GND ) + ( \Add5~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(6),
	cin => \Add5~6\,
	sumout => \Add5~9_sumout\,
	cout => \Add5~10\);

-- Location: LABCELL_X50_Y2_N24
\Equal7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal7~0_combout\ = ( \Add5~1_sumout\ & ( \VGA|Y\(4) & ( (!\VGA|Y\(6) & (!\Add5~9_sumout\ & (!\Add5~5_sumout\ $ (\VGA|Y\(5))))) # (\VGA|Y\(6) & (\Add5~9_sumout\ & (!\Add5~5_sumout\ $ (\VGA|Y\(5))))) ) ) ) # ( !\Add5~1_sumout\ & ( !\VGA|Y\(4) & ( 
-- (!\VGA|Y\(6) & (!\Add5~9_sumout\ & (!\Add5~5_sumout\ $ (\VGA|Y\(5))))) # (\VGA|Y\(6) & (\Add5~9_sumout\ & (!\Add5~5_sumout\ $ (\VGA|Y\(5))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001001000001000000000000000000000000000000001000001001000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(6),
	datab => \ALT_INV_Add5~5_sumout\,
	datac => \VGA|ALT_INV_Y\(5),
	datad => \ALT_INV_Add5~9_sumout\,
	datae => \ALT_INV_Add5~1_sumout\,
	dataf => \VGA|ALT_INV_Y\(4),
	combout => \Equal7~0_combout\);

-- Location: LABCELL_X50_Y2_N45
\Add5~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add5~21_sumout\ = SUM(( my(7) ) + ( GND ) + ( \Add5~10\ ))
-- \Add5~22\ = CARRY(( my(7) ) + ( GND ) + ( \Add5~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_my(7),
	cin => \Add5~10\,
	sumout => \Add5~21_sumout\,
	cout => \Add5~22\);

-- Location: LABCELL_X50_Y2_N48
\Add5~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add5~25_sumout\ = SUM(( my(8) ) + ( GND ) + ( \Add5~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(8),
	cin => \Add5~22\,
	sumout => \Add5~25_sumout\);

-- Location: LABCELL_X50_Y2_N15
\Equal7~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal7~3_combout\ = ( \VGA|Y\(7) & ( (\Add5~21_sumout\ & (!\Add5~25_sumout\ $ (\VGA|Y\(8)))) ) ) # ( !\VGA|Y\(7) & ( (!\Add5~21_sumout\ & (!\Add5~25_sumout\ $ (\VGA|Y\(8)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010010100000000101001010000000000000000101001010000000010100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add5~25_sumout\,
	datac => \VGA|ALT_INV_Y\(8),
	datad => \ALT_INV_Add5~21_sumout\,
	dataf => \VGA|ALT_INV_Y\(7),
	combout => \Equal7~3_combout\);

-- Location: LABCELL_X56_Y3_N42
\VGA_G~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_G~1_combout\ = ( \Equal7~3_combout\ & ( \Equal4~3_combout\ & ( (\Equal7~2_combout\ & (\Equal7~0_combout\ & (\Equal4~0_combout\ & \Equal4~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal7~2_combout\,
	datab => \ALT_INV_Equal7~0_combout\,
	datac => \ALT_INV_Equal4~0_combout\,
	datad => \ALT_INV_Equal4~1_combout\,
	datae => \ALT_INV_Equal7~3_combout\,
	dataf => \ALT_INV_Equal4~3_combout\,
	combout => \VGA_G~1_combout\);

-- Location: LABCELL_X50_Y3_N0
\Add4~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~13_sumout\ = SUM(( mx(2) ) + ( mx(1) ) + ( !VCC ))
-- \Add4~14\ = CARRY(( mx(2) ) + ( mx(1) ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(1),
	datad => ALT_INV_mx(2),
	cin => GND,
	sumout => \Add4~13_sumout\,
	cout => \Add4~14\);

-- Location: LABCELL_X50_Y3_N3
\Add4~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~17_sumout\ = SUM(( mx(3) ) + ( GND ) + ( \Add4~14\ ))
-- \Add4~18\ = CARRY(( mx(3) ) + ( GND ) + ( \Add4~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(3),
	cin => \Add4~14\,
	sumout => \Add4~17_sumout\,
	cout => \Add4~18\);

-- Location: LABCELL_X50_Y3_N6
\Add4~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~21_sumout\ = SUM(( mx(4) ) + ( GND ) + ( \Add4~18\ ))
-- \Add4~22\ = CARRY(( mx(4) ) + ( GND ) + ( \Add4~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(4),
	cin => \Add4~18\,
	sumout => \Add4~21_sumout\,
	cout => \Add4~22\);

-- Location: LABCELL_X50_Y3_N9
\Add4~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~25_sumout\ = SUM(( mx(5) ) + ( GND ) + ( \Add4~22\ ))
-- \Add4~26\ = CARRY(( mx(5) ) + ( GND ) + ( \Add4~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(5),
	cin => \Add4~22\,
	sumout => \Add4~25_sumout\,
	cout => \Add4~26\);

-- Location: LABCELL_X50_Y3_N12
\Add4~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~29_sumout\ = SUM(( mx(6) ) + ( GND ) + ( \Add4~26\ ))
-- \Add4~30\ = CARRY(( mx(6) ) + ( GND ) + ( \Add4~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(6),
	cin => \Add4~26\,
	sumout => \Add4~29_sumout\,
	cout => \Add4~30\);

-- Location: LABCELL_X50_Y3_N15
\Add4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~1_sumout\ = SUM(( mx(7) ) + ( GND ) + ( \Add4~30\ ))
-- \Add4~2\ = CARRY(( mx(7) ) + ( GND ) + ( \Add4~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(7),
	cin => \Add4~30\,
	sumout => \Add4~1_sumout\,
	cout => \Add4~2\);

-- Location: LABCELL_X50_Y3_N18
\Add4~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~5_sumout\ = SUM(( mx(8) ) + ( GND ) + ( \Add4~2\ ))
-- \Add4~6\ = CARRY(( mx(8) ) + ( GND ) + ( \Add4~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(8),
	cin => \Add4~2\,
	sumout => \Add4~5_sumout\,
	cout => \Add4~6\);

-- Location: LABCELL_X50_Y3_N21
\Add4~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~9_sumout\ = SUM(( mx(9) ) + ( GND ) + ( \Add4~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(9),
	cin => \Add4~6\,
	sumout => \Add4~9_sumout\);

-- Location: LABCELL_X50_Y3_N57
\Equal6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~0_combout\ = ( \VGA|X\(7) & ( \VGA|X\(8) & ( (\Add4~5_sumout\ & (\Add4~1_sumout\ & (!\VGA|X\(9) $ (\Add4~9_sumout\)))) ) ) ) # ( !\VGA|X\(7) & ( \VGA|X\(8) & ( (\Add4~5_sumout\ & (!\Add4~1_sumout\ & (!\VGA|X\(9) $ (\Add4~9_sumout\)))) ) ) ) # ( 
-- \VGA|X\(7) & ( !\VGA|X\(8) & ( (!\Add4~5_sumout\ & (\Add4~1_sumout\ & (!\VGA|X\(9) $ (\Add4~9_sumout\)))) ) ) ) # ( !\VGA|X\(7) & ( !\VGA|X\(8) & ( (!\Add4~5_sumout\ & (!\Add4~1_sumout\ & (!\VGA|X\(9) $ (\Add4~9_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000100000000010000000001001000000000100000000010000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add4~5_sumout\,
	datab => \VGA|ALT_INV_X\(9),
	datac => \ALT_INV_Add4~1_sumout\,
	datad => \ALT_INV_Add4~9_sumout\,
	datae => \VGA|ALT_INV_X\(7),
	dataf => \VGA|ALT_INV_X\(8),
	combout => \Equal6~0_combout\);

-- Location: LABCELL_X53_Y3_N15
\Equal6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~1_combout\ = ( mx(1) & ( (!\VGA|X\(1) & (!\VGA|X\(0) $ (mx(0)))) ) ) # ( !mx(1) & ( (\VGA|X\(1) & (!\VGA|X\(0) $ (mx(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011000011000000001100001111000011000000001100001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_X\(0),
	datac => ALT_INV_mx(0),
	datad => \VGA|ALT_INV_X\(1),
	dataf => ALT_INV_mx(1),
	combout => \Equal6~1_combout\);

-- Location: LABCELL_X53_Y3_N30
\Equal6~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~2_combout\ = ( \Equal6~1_combout\ & ( (!\Add4~17_sumout\ & (!\VGA|X\(3) & (!\Add4~13_sumout\ $ (\VGA|X\(2))))) # (\Add4~17_sumout\ & (\VGA|X\(3) & (!\Add4~13_sumout\ $ (\VGA|X\(2))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010010000000010011001000000001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add4~17_sumout\,
	datab => \VGA|ALT_INV_X\(3),
	datac => \ALT_INV_Add4~13_sumout\,
	datad => \VGA|ALT_INV_X\(2),
	dataf => \ALT_INV_Equal6~1_combout\,
	combout => \Equal6~2_combout\);

-- Location: LABCELL_X50_Y3_N39
\Equal6~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~3_combout\ = ( \Add4~21_sumout\ & ( \VGA|X\(6) & ( (\VGA|X\(4) & (\Add4~29_sumout\ & (!\VGA|X\(5) $ (\Add4~25_sumout\)))) ) ) ) # ( !\Add4~21_sumout\ & ( \VGA|X\(6) & ( (!\VGA|X\(4) & (\Add4~29_sumout\ & (!\VGA|X\(5) $ (\Add4~25_sumout\)))) ) ) ) 
-- # ( \Add4~21_sumout\ & ( !\VGA|X\(6) & ( (\VGA|X\(4) & (!\Add4~29_sumout\ & (!\VGA|X\(5) $ (\Add4~25_sumout\)))) ) ) ) # ( !\Add4~21_sumout\ & ( !\VGA|X\(6) & ( (!\VGA|X\(4) & (!\Add4~29_sumout\ & (!\VGA|X\(5) $ (\Add4~25_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000001000010000000000010000100000000000100001000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_X\(4),
	datab => \ALT_INV_Add4~29_sumout\,
	datac => \VGA|ALT_INV_X\(5),
	datad => \ALT_INV_Add4~25_sumout\,
	datae => \ALT_INV_Add4~21_sumout\,
	dataf => \VGA|ALT_INV_X\(6),
	combout => \Equal6~3_combout\);

-- Location: LABCELL_X56_Y3_N6
\VGA_G~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_G~0_combout\ = ( \Equal5~2_combout\ & ( \Equal5~1_combout\ & ( (\Equal6~0_combout\ & (\Equal6~2_combout\ & (\Equal5~0_combout\ & \Equal6~3_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal6~0_combout\,
	datab => \ALT_INV_Equal6~2_combout\,
	datac => \ALT_INV_Equal5~0_combout\,
	datad => \ALT_INV_Equal6~3_combout\,
	datae => \ALT_INV_Equal5~2_combout\,
	dataf => \ALT_INV_Equal5~1_combout\,
	combout => \VGA_G~0_combout\);

-- Location: LABCELL_X56_Y2_N36
\VGA_G~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_G~2_combout\ = ( \LessThan3~3_combout\ & ( \VGA_G~0_combout\ ) ) # ( !\LessThan3~3_combout\ & ( \VGA_G~0_combout\ ) ) # ( \LessThan3~3_combout\ & ( !\VGA_G~0_combout\ & ( ((\VGA_R~18_combout\ & !\LessThan1~6_combout\)) # (\VGA_G~1_combout\) ) ) ) # ( 
-- !\LessThan3~3_combout\ & ( !\VGA_G~0_combout\ & ( (((\VGA_R~18_combout\ & !\LessThan1~6_combout\)) # (\VGA_G~1_combout\)) # (\VGA_R~15_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100111111111111010001001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_VGA_R~18_combout\,
	datab => \ALT_INV_LessThan1~6_combout\,
	datac => \ALT_INV_VGA_R~15_combout\,
	datad => \ALT_INV_VGA_G~1_combout\,
	datae => \ALT_INV_LessThan3~3_combout\,
	dataf => \ALT_INV_VGA_G~0_combout\,
	combout => \VGA_G~2_combout\);

-- Location: LABCELL_X56_Y3_N48
\VGA_B~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_B~0_combout\ = ( \Equal6~2_combout\ & ( \Equal6~0_combout\ & ( (\Equal7~2_combout\ & (\Equal7~0_combout\ & (\Equal7~3_combout\ & \Equal6~3_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal7~2_combout\,
	datab => \ALT_INV_Equal7~0_combout\,
	datac => \ALT_INV_Equal7~3_combout\,
	datad => \ALT_INV_Equal6~3_combout\,
	datae => \ALT_INV_Equal6~2_combout\,
	dataf => \ALT_INV_Equal6~0_combout\,
	combout => \VGA_B~0_combout\);

-- Location: LABCELL_X51_Y2_N12
\VGA|process_0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|process_0~0_combout\ = ( !\VGA|vcount\(9) & ( (!\VGA|LessThan3~0_combout\ & ((!\VGA|hcount\(9)) # ((!\VGA|hcount\(7) & !\VGA|hcount\(8))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110000011000000111000001100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_hcount\(7),
	datab => \VGA|ALT_INV_hcount\(9),
	datac => \VGA|ALT_INV_LessThan3~0_combout\,
	datad => \VGA|ALT_INV_hcount\(8),
	dataf => \VGA|ALT_INV_vcount\(9),
	combout => \VGA|process_0~0_combout\);

-- Location: FF_X51_Y2_N13
\VGA|BLANK\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|process_0~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|BLANK~q\);

-- Location: LABCELL_X48_Y3_N24
\VGA|Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal2~0_combout\ = ( \VGA|Add1~33_sumout\ & ( !\VGA|Add1~17_sumout\ & ( (!\VGA|Add1~25_sumout\ & (\VGA|Add1~37_sumout\ & (!\VGA|Add1~21_sumout\ & !\VGA|Add1~29_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Add1~25_sumout\,
	datab => \VGA|ALT_INV_Add1~37_sumout\,
	datac => \VGA|ALT_INV_Add1~21_sumout\,
	datad => \VGA|ALT_INV_Add1~29_sumout\,
	datae => \VGA|ALT_INV_Add1~33_sumout\,
	dataf => \VGA|ALT_INV_Add1~17_sumout\,
	combout => \VGA|Equal2~0_combout\);

-- Location: LABCELL_X48_Y3_N0
\VGA|VGA_HS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|VGA_HS~0_combout\ = ( \VGA|VGA_HS~q\ & ( \VGA|hcount~1_combout\ & ( (!\VGA|Add1~5_sumout\) # ((!\VGA|hcount~0_combout\) # ((!\VGA|Equal2~0_combout\) # (\VGA|hcount~2_combout\))) ) ) ) # ( !\VGA|VGA_HS~q\ & ( \VGA|hcount~1_combout\ & ( 
-- (!\VGA|Add1~5_sumout\ & (!\VGA|hcount~0_combout\ & (!\VGA|hcount~2_combout\ & \VGA|Equal2~0_combout\))) ) ) ) # ( \VGA|VGA_HS~q\ & ( !\VGA|hcount~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000100000001111111111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Add1~5_sumout\,
	datab => \VGA|ALT_INV_hcount~0_combout\,
	datac => \VGA|ALT_INV_hcount~2_combout\,
	datad => \VGA|ALT_INV_Equal2~0_combout\,
	datae => \VGA|ALT_INV_VGA_HS~q\,
	dataf => \VGA|ALT_INV_hcount~1_combout\,
	combout => \VGA|VGA_HS~0_combout\);

-- Location: FF_X48_Y3_N1
\VGA|VGA_HS\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|VGA_HS~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|VGA_HS~q\);

-- Location: LABCELL_X51_Y2_N3
\VGA|Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal0~2_combout\ = (\VGA|Equal0~1_combout\ & \VGA|Equal0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000100010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~1_combout\,
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	combout => \VGA|Equal0~2_combout\);

-- Location: LABCELL_X51_Y2_N39
\VGA|Equal4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal4~2_combout\ = ( \VGA|Equal0~2_combout\ & ( \VGA|vcount\(7) & ( (\VGA|Add0~29_sumout\ & (\VGA|vcount~6_combout\ & \VGA|Add0~33_sumout\)) ) ) ) # ( !\VGA|Equal0~2_combout\ & ( \VGA|vcount\(7) & ( (\VGA|vcount~6_combout\ & \VGA|vcount\(6)) ) ) ) # 
-- ( \VGA|Equal0~2_combout\ & ( !\VGA|vcount\(7) & ( (\VGA|Add0~29_sumout\ & (\VGA|vcount~6_combout\ & \VGA|Add0~33_sumout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000010000000100000000001100110000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Add0~29_sumout\,
	datab => \VGA|ALT_INV_vcount~6_combout\,
	datac => \VGA|ALT_INV_Add0~33_sumout\,
	datad => \VGA|ALT_INV_vcount\(6),
	datae => \VGA|ALT_INV_Equal0~2_combout\,
	dataf => \VGA|ALT_INV_vcount\(7),
	combout => \VGA|Equal4~2_combout\);

-- Location: MLABCELL_X52_Y2_N27
\VGA|vcount~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~4_combout\ = ( \VGA|vcount~2_combout\ & ( \VGA|vcount~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount~1_combout\,
	dataf => \VGA|ALT_INV_vcount~2_combout\,
	combout => \VGA|vcount~4_combout\);

-- Location: LABCELL_X51_Y2_N42
\VGA|Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal4~0_combout\ = ( \VGA|Add0~13_sumout\ & ( \VGA|vcount[8]~DUPLICATE_q\ & ( (!\VGA|Equal0~2_combout\ & (((!\VGA|vcount\(9))))) # (\VGA|Equal0~2_combout\ & (\VGA|vcount~4_combout\ & (\VGA|Add0~9_sumout\))) ) ) ) # ( !\VGA|Add0~13_sumout\ & ( 
-- \VGA|vcount[8]~DUPLICATE_q\ & ( (!\VGA|Equal0~2_combout\ & ((!\VGA|vcount\(9)))) # (\VGA|Equal0~2_combout\ & (\VGA|Add0~9_sumout\)) ) ) ) # ( \VGA|Add0~13_sumout\ & ( !\VGA|vcount[8]~DUPLICATE_q\ & ( (\VGA|vcount~4_combout\ & (\VGA|Add0~9_sumout\ & 
-- \VGA|Equal0~2_combout\)) ) ) ) # ( !\VGA|Add0~13_sumout\ & ( !\VGA|vcount[8]~DUPLICATE_q\ & ( (\VGA|Add0~9_sumout\ & \VGA|Equal0~2_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000010000000111110011000000111111000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount~4_combout\,
	datab => \VGA|ALT_INV_Add0~9_sumout\,
	datac => \VGA|ALT_INV_Equal0~2_combout\,
	datad => \VGA|ALT_INV_vcount\(9),
	datae => \VGA|ALT_INV_Add0~13_sumout\,
	dataf => \VGA|ALT_INV_vcount[8]~DUPLICATE_q\,
	combout => \VGA|Equal4~0_combout\);

-- Location: LABCELL_X51_Y2_N18
\VGA|Equal4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal4~1_combout\ = ( \VGA|vcount\(5) & ( !\VGA|vcount~5_combout\ & ( (!\VGA|Equal0~2_combout\ & (((!\VGA|vcount\(4))))) # (\VGA|Equal0~2_combout\ & (\VGA|Add0~17_sumout\ & ((!\VGA|Add0~21_sumout\)))) ) ) ) # ( !\VGA|vcount\(5) & ( 
-- !\VGA|vcount~5_combout\ & ( (\VGA|Add0~17_sumout\ & (\VGA|Equal0~2_combout\ & !\VGA|Add0~21_sumout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000000110001011100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Add0~17_sumout\,
	datab => \VGA|ALT_INV_vcount\(4),
	datac => \VGA|ALT_INV_Equal0~2_combout\,
	datad => \VGA|ALT_INV_Add0~21_sumout\,
	datae => \VGA|ALT_INV_vcount\(5),
	dataf => \VGA|ALT_INV_vcount~5_combout\,
	combout => \VGA|Equal4~1_combout\);

-- Location: LABCELL_X50_Y2_N57
\VGA|VGA_VS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|VGA_VS~0_combout\ = ( \VGA|VGA_VS~q\ & ( \VGA|vcount~3_combout\ & ( (!\VGA|Equal4~2_combout\) # ((!\VGA|Equal4~0_combout\) # ((!\VGA|Equal4~1_combout\) # (\VGA|vcount~0_combout\))) ) ) ) # ( \VGA|VGA_VS~q\ & ( !\VGA|vcount~3_combout\ ) ) # ( 
-- !\VGA|VGA_VS~q\ & ( !\VGA|vcount~3_combout\ & ( (\VGA|Equal4~2_combout\ & (\VGA|Equal4~0_combout\ & (\VGA|vcount~0_combout\ & \VGA|Equal4~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001111111111111111100000000000000001111111111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal4~2_combout\,
	datab => \VGA|ALT_INV_Equal4~0_combout\,
	datac => \VGA|ALT_INV_vcount~0_combout\,
	datad => \VGA|ALT_INV_Equal4~1_combout\,
	datae => \VGA|ALT_INV_VGA_VS~q\,
	dataf => \VGA|ALT_INV_vcount~3_combout\,
	combout => \VGA|VGA_VS~0_combout\);

-- Location: FF_X50_Y2_N58
\VGA|VGA_VS\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|VGA_VS~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|VGA_VS~q\);

-- Location: IOIBUF_X22_Y0_N52
\KEY[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(1),
	o => \KEY[1]~input_o\);

-- Location: IOIBUF_X36_Y0_N1
\KEY[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(2),
	o => \KEY[2]~input_o\);

-- Location: IOIBUF_X36_Y0_N18
\KEY[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(3),
	o => \KEY[3]~input_o\);

-- Location: IOIBUF_X89_Y21_N4
\SW[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(0),
	o => \SW[0]~input_o\);

-- Location: IOIBUF_X89_Y25_N21
\SW[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(1),
	o => \SW[1]~input_o\);

-- Location: IOIBUF_X89_Y21_N38
\SW[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(2),
	o => \SW[2]~input_o\);

-- Location: IOIBUF_X89_Y25_N55
\SW[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(3),
	o => \SW[3]~input_o\);

-- Location: IOIBUF_X89_Y20_N44
\SW[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(4),
	o => \SW[4]~input_o\);

-- Location: IOIBUF_X89_Y20_N61
\SW[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(5),
	o => \SW[5]~input_o\);

-- Location: IOIBUF_X89_Y20_N78
\SW[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(6),
	o => \SW[6]~input_o\);

-- Location: IOIBUF_X89_Y25_N38
\SW[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(7),
	o => \SW[7]~input_o\);

-- Location: IOIBUF_X89_Y20_N95
\SW[8]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(8),
	o => \SW[8]~input_o\);

-- Location: IOIBUF_X89_Y21_N21
\SW[9]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(9),
	o => \SW[9]~input_o\);

-- Location: MLABCELL_X6_Y46_N0
\~QUARTUS_CREATED_GND~I\ : cyclonev_lcell_comb
-- Equation(s):

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
;


pll_reconfig_inst_tasks : altera_pll_reconfig_tasks
-- pragma translate_off
GENERIC MAP (
      number_of_fplls => 1);
-- pragma translate_on
END structure;


