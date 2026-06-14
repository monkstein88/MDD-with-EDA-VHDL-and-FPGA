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

-- DATE "09/01/2022 02:20:07"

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
-- SW[7]	=>  Location: PIN_AD30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AC29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AA30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AC30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_W25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_V25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
SIGNAL \VGA|Add1~17_sumout\ : std_logic;
SIGNAL \VGA|Add1~18\ : std_logic;
SIGNAL \VGA|Add1~21_sumout\ : std_logic;
SIGNAL \VGA|Add1~22\ : std_logic;
SIGNAL \VGA|Add1~25_sumout\ : std_logic;
SIGNAL \VGA|Add1~26\ : std_logic;
SIGNAL \VGA|Add1~29_sumout\ : std_logic;
SIGNAL \VGA|Equal0~1_combout\ : std_logic;
SIGNAL \VGA|Add1~30\ : std_logic;
SIGNAL \VGA|Add1~33_sumout\ : std_logic;
SIGNAL \VGA|Add1~34\ : std_logic;
SIGNAL \VGA|Add1~1_sumout\ : std_logic;
SIGNAL \VGA|hcount~0_combout\ : std_logic;
SIGNAL \VGA|Add1~2\ : std_logic;
SIGNAL \VGA|Add1~5_sumout\ : std_logic;
SIGNAL \VGA|Add1~6\ : std_logic;
SIGNAL \VGA|Add1~37_sumout\ : std_logic;
SIGNAL \VGA|Add1~38\ : std_logic;
SIGNAL \VGA|Add1~13_sumout\ : std_logic;
SIGNAL \VGA|hcount~2_combout\ : std_logic;
SIGNAL \VGA|Add1~14\ : std_logic;
SIGNAL \VGA|Add1~9_sumout\ : std_logic;
SIGNAL \VGA|hcount~1_combout\ : std_logic;
SIGNAL \VGA|Equal0~0_combout\ : std_logic;
SIGNAL \VGA|vcount[5]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA|Add0~25_sumout\ : std_logic;
SIGNAL \VGA|vcount~5_combout\ : std_logic;
SIGNAL \VGA|Add0~26\ : std_logic;
SIGNAL \VGA|Add0~1_sumout\ : std_logic;
SIGNAL \VGA|vcount~0_combout\ : std_logic;
SIGNAL \VGA|vcount~2_combout\ : std_logic;
SIGNAL \VGA|Add0~2\ : std_logic;
SIGNAL \VGA|Add0~5_sumout\ : std_logic;
SIGNAL \VGA|vcount~3_combout\ : std_logic;
SIGNAL \VGA|Add0~6\ : std_logic;
SIGNAL \VGA|Add0~38\ : std_logic;
SIGNAL \VGA|Add0~21_sumout\ : std_logic;
SIGNAL \VGA|vcount~12_combout\ : std_logic;
SIGNAL \VGA|Add0~22\ : std_logic;
SIGNAL \VGA|Add0~17_sumout\ : std_logic;
SIGNAL \VGA|vcount~11_combout\ : std_logic;
SIGNAL \VGA|Add0~18\ : std_logic;
SIGNAL \VGA|Add0~33_sumout\ : std_logic;
SIGNAL \VGA|vcount~10_combout\ : std_logic;
SIGNAL \VGA|vcount[6]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA|Add0~34\ : std_logic;
SIGNAL \VGA|Add0~29_sumout\ : std_logic;
SIGNAL \VGA|vcount~9_combout\ : std_logic;
SIGNAL \VGA|Add0~30\ : std_logic;
SIGNAL \VGA|Add0~9_sumout\ : std_logic;
SIGNAL \VGA|vcount~7_combout\ : std_logic;
SIGNAL \VGA|Add0~10\ : std_logic;
SIGNAL \VGA|Add0~13_sumout\ : std_logic;
SIGNAL \VGA|vcount~8_combout\ : std_logic;
SIGNAL \VGA|vcount~1_combout\ : std_logic;
SIGNAL \VGA|Add0~37_sumout\ : std_logic;
SIGNAL \VGA|vcount~6_combout\ : std_logic;
SIGNAL \VGA|LessThan3~0_combout\ : std_logic;
SIGNAL \VGA|X[9]~0_combout\ : std_logic;
SIGNAL \CLOCK_50M~inputCLKENA0_outclk\ : std_logic;
SIGNAL \Add0~17_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[12]~q\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \Add0~2\ : std_logic;
SIGNAL \Add0~73_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[17]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~74\ : std_logic;
SIGNAL \Add0~69_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[18]~q\ : std_logic;
SIGNAL \Add0~70\ : std_logic;
SIGNAL \Add0~77_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[19]~q\ : std_logic;
SIGNAL \move_clock:loopcount[17]~q\ : std_logic;
SIGNAL \Add0~78\ : std_logic;
SIGNAL \Add0~81_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[20]~q\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \LessThan0~4_combout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \move_clock:loopcount[0]~q\ : std_logic;
SIGNAL \Add0~18\ : std_logic;
SIGNAL \Add0~13_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[1]~q\ : std_logic;
SIGNAL \Add0~14\ : std_logic;
SIGNAL \Add0~37_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[2]~q\ : std_logic;
SIGNAL \Add0~38\ : std_logic;
SIGNAL \Add0~33_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[3]~q\ : std_logic;
SIGNAL \Add0~34\ : std_logic;
SIGNAL \Add0~29_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[4]~q\ : std_logic;
SIGNAL \Add0~30\ : std_logic;
SIGNAL \Add0~21_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[5]~q\ : std_logic;
SIGNAL \Add0~22\ : std_logic;
SIGNAL \Add0~25_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[6]~q\ : std_logic;
SIGNAL \Add0~26\ : std_logic;
SIGNAL \Add0~49_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[7]~q\ : std_logic;
SIGNAL \Add0~50\ : std_logic;
SIGNAL \Add0~45_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[8]~q\ : std_logic;
SIGNAL \Add0~46\ : std_logic;
SIGNAL \Add0~41_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[9]~q\ : std_logic;
SIGNAL \Add0~42\ : std_logic;
SIGNAL \Add0~9_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[10]~q\ : std_logic;
SIGNAL \Add0~10\ : std_logic;
SIGNAL \Add0~53_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[11]~q\ : std_logic;
SIGNAL \Add0~54\ : std_logic;
SIGNAL \Add0~57_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[12]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~58\ : std_logic;
SIGNAL \Add0~61_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[13]~q\ : std_logic;
SIGNAL \Add0~62\ : std_logic;
SIGNAL \Add0~65_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[14]~q\ : std_logic;
SIGNAL \Add0~66\ : std_logic;
SIGNAL \Add0~5_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[15]~q\ : std_logic;
SIGNAL \Add0~6\ : std_logic;
SIGNAL \Add0~1_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[16]~q\ : std_logic;
SIGNAL \mclock~0_combout\ : std_logic;
SIGNAL \mclock~q\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \Add1~14\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \Equal2~2_combout\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \Add2~29_sumout\ : std_logic;
SIGNAL \Add2~30\ : std_logic;
SIGNAL \Add2~33_sumout\ : std_logic;
SIGNAL \Add2~34\ : std_logic;
SIGNAL \Add2~17_sumout\ : std_logic;
SIGNAL \Add2~18\ : std_logic;
SIGNAL \Add2~21_sumout\ : std_logic;
SIGNAL \Add2~22\ : std_logic;
SIGNAL \Add2~25_sumout\ : std_logic;
SIGNAL \Add2~26\ : std_logic;
SIGNAL \Add2~13_sumout\ : std_logic;
SIGNAL \Equal3~1_combout\ : std_logic;
SIGNAL \my[7]~DUPLICATE_q\ : std_logic;
SIGNAL \Add2~14\ : std_logic;
SIGNAL \Add2~1_sumout\ : std_logic;
SIGNAL \my[6]~DUPLICATE_q\ : std_logic;
SIGNAL \Add2~2\ : std_logic;
SIGNAL \Add2~5_sumout\ : std_logic;
SIGNAL \Add2~6\ : std_logic;
SIGNAL \Add2~9_sumout\ : std_logic;
SIGNAL \Equal3~0_combout\ : std_logic;
SIGNAL \Equal3~2_combout\ : std_logic;
SIGNAL \VGA_R~2_combout\ : std_logic;
SIGNAL \VGA_R~3_combout\ : std_logic;
SIGNAL \VGA_R~1_combout\ : std_logic;
SIGNAL \VGA_R~4_combout\ : std_logic;
SIGNAL \VGA_R~0_combout\ : std_logic;
SIGNAL \VGA_R~5_combout\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \VGA_R~6_combout\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \VGA_R~7_combout\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \VGA_R~8_combout\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \VGA_G~0_combout\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \VGA_G~1_combout\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \VGA_G~2_combout\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \VGA_G~3_combout\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \VGA_B~0_combout\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \VGA_B~1_combout\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \VGA_B~2_combout\ : std_logic;
SIGNAL \VGA|process_0~0_combout\ : std_logic;
SIGNAL \VGA|BLANK~q\ : std_logic;
SIGNAL \VGA|Equal2~0_combout\ : std_logic;
SIGNAL \VGA|VGA_HS~0_combout\ : std_logic;
SIGNAL \VGA|VGA_HS~q\ : std_logic;
SIGNAL \VGA|Equal0~2_combout\ : std_logic;
SIGNAL \VGA|Equal4~1_combout\ : std_logic;
SIGNAL \VGA|vcount~4_combout\ : std_logic;
SIGNAL \VGA|Equal4~0_combout\ : std_logic;
SIGNAL \VGA|Equal4~2_combout\ : std_logic;
SIGNAL \VGA|VGA_VS~0_combout\ : std_logic;
SIGNAL \VGA|VGA_VS~q\ : std_logic;
SIGNAL \VGA|X\ : std_logic_vector(9 DOWNTO 0);
SIGNAL my : std_logic_vector(8 DOWNTO 0);
SIGNAL mx : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|fboutclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA|Y\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA|vcount\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA|hcount\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA|ALT_INV_vcount[5]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount[6]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[17]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[12]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_my[7]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_my[6]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[6]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[5]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[4]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[9]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[8]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_LessThan0~4_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal4~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~6_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal4~1_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~5_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~4_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal0~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~3_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA|ALT_INV_vcount~1_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_vcount~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_hcount~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_hcount~1_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_hcount~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_hcount\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_LessThan3~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~1_combout\ : std_logic;
SIGNAL \ALT_INV_mclock~q\ : std_logic;
SIGNAL \VGA|ALT_INV_VGA_VS~q\ : std_logic;
SIGNAL \VGA|ALT_INV_VGA_HS~q\ : std_logic;
SIGNAL \ALT_INV_VGA_R~5_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~4_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_X\ : std_logic_vector(9 DOWNTO 3);
SIGNAL \ALT_INV_VGA_R~3_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~2_combout\ : std_logic;
SIGNAL \VGA|ALT_INV_Y\ : std_logic_vector(8 DOWNTO 3);
SIGNAL \ALT_INV_VGA_R~1_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_R~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~0_combout\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[20]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[19]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[17]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[18]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[14]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[13]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[12]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[11]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[1]~q\ : std_logic;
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
SIGNAL ALT_INV_mx : std_logic_vector(9 DOWNTO 0);
SIGNAL ALT_INV_my : std_logic_vector(8 DOWNTO 0);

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
\VGA|ALT_INV_vcount[5]~DUPLICATE_q\ <= NOT \VGA|vcount[5]~DUPLICATE_q\;
\VGA|ALT_INV_vcount[6]~DUPLICATE_q\ <= NOT \VGA|vcount[6]~DUPLICATE_q\;
\ALT_INV_move_clock:loopcount[17]~DUPLICATE_q\ <= NOT \move_clock:loopcount[17]~DUPLICATE_q\;
\ALT_INV_move_clock:loopcount[12]~DUPLICATE_q\ <= NOT \move_clock:loopcount[12]~DUPLICATE_q\;
\ALT_INV_my[7]~DUPLICATE_q\ <= NOT \my[7]~DUPLICATE_q\;
\ALT_INV_my[6]~DUPLICATE_q\ <= NOT \my[6]~DUPLICATE_q\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_SW[2]~input_o\ <= NOT \SW[2]~input_o\;
\ALT_INV_SW[1]~input_o\ <= NOT \SW[1]~input_o\;
\ALT_INV_SW[0]~input_o\ <= NOT \SW[0]~input_o\;
\ALT_INV_SW[6]~input_o\ <= NOT \SW[6]~input_o\;
\ALT_INV_SW[5]~input_o\ <= NOT \SW[5]~input_o\;
\ALT_INV_SW[4]~input_o\ <= NOT \SW[4]~input_o\;
\ALT_INV_SW[3]~input_o\ <= NOT \SW[3]~input_o\;
\ALT_INV_SW[9]~input_o\ <= NOT \SW[9]~input_o\;
\ALT_INV_SW[8]~input_o\ <= NOT \SW[8]~input_o\;
\ALT_INV_SW[7]~input_o\ <= NOT \SW[7]~input_o\;
\ALT_INV_LessThan0~4_combout\ <= NOT \LessThan0~4_combout\;
\ALT_INV_LessThan0~2_combout\ <= NOT \LessThan0~2_combout\;
\ALT_INV_LessThan0~1_combout\ <= NOT \LessThan0~1_combout\;
\ALT_INV_LessThan0~0_combout\ <= NOT \LessThan0~0_combout\;
\VGA|ALT_INV_Equal4~2_combout\ <= NOT \VGA|Equal4~2_combout\;
\VGA|ALT_INV_vcount~6_combout\ <= NOT \VGA|vcount~6_combout\;
\VGA|ALT_INV_Equal4~1_combout\ <= NOT \VGA|Equal4~1_combout\;
\VGA|ALT_INV_vcount~5_combout\ <= NOT \VGA|vcount~5_combout\;
\VGA|ALT_INV_Equal4~0_combout\ <= NOT \VGA|Equal4~0_combout\;
\VGA|ALT_INV_vcount~4_combout\ <= NOT \VGA|vcount~4_combout\;
\VGA|ALT_INV_Equal0~2_combout\ <= NOT \VGA|Equal0~2_combout\;
\VGA|ALT_INV_vcount~3_combout\ <= NOT \VGA|vcount~3_combout\;
\VGA|ALT_INV_vcount~2_combout\ <= NOT \VGA|vcount~2_combout\;
\VGA|ALT_INV_vcount\(0) <= NOT \VGA|vcount\(0);
\VGA|ALT_INV_vcount~1_combout\ <= NOT \VGA|vcount~1_combout\;
\VGA|ALT_INV_vcount\(2) <= NOT \VGA|vcount\(2);
\VGA|ALT_INV_vcount~0_combout\ <= NOT \VGA|vcount~0_combout\;
\VGA|ALT_INV_vcount\(1) <= NOT \VGA|vcount\(1);
\VGA|ALT_INV_Equal2~0_combout\ <= NOT \VGA|Equal2~0_combout\;
\VGA|ALT_INV_hcount~2_combout\ <= NOT \VGA|hcount~2_combout\;
\VGA|ALT_INV_hcount~1_combout\ <= NOT \VGA|hcount~1_combout\;
\VGA|ALT_INV_hcount~0_combout\ <= NOT \VGA|hcount~0_combout\;
\VGA|ALT_INV_Equal0~1_combout\ <= NOT \VGA|Equal0~1_combout\;
\VGA|ALT_INV_hcount\(0) <= NOT \VGA|hcount\(0);
\VGA|ALT_INV_hcount\(1) <= NOT \VGA|hcount\(1);
\VGA|ALT_INV_hcount\(2) <= NOT \VGA|hcount\(2);
\VGA|ALT_INV_Equal0~0_combout\ <= NOT \VGA|Equal0~0_combout\;
\VGA|ALT_INV_hcount\(6) <= NOT \VGA|hcount\(6);
\VGA|ALT_INV_hcount\(5) <= NOT \VGA|hcount\(5);
\VGA|ALT_INV_hcount\(4) <= NOT \VGA|hcount\(4);
\VGA|ALT_INV_hcount\(3) <= NOT \VGA|hcount\(3);
\VGA|ALT_INV_vcount\(4) <= NOT \VGA|vcount\(4);
\VGA|ALT_INV_vcount\(3) <= NOT \VGA|vcount\(3);
\ALT_INV_Equal2~1_combout\ <= NOT \Equal2~1_combout\;
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\VGA|ALT_INV_LessThan3~0_combout\ <= NOT \VGA|LessThan3~0_combout\;
\VGA|ALT_INV_vcount\(5) <= NOT \VGA|vcount\(5);
\VGA|ALT_INV_vcount\(6) <= NOT \VGA|vcount\(6);
\VGA|ALT_INV_vcount\(7) <= NOT \VGA|vcount\(7);
\VGA|ALT_INV_hcount\(7) <= NOT \VGA|hcount\(7);
\VGA|ALT_INV_hcount\(8) <= NOT \VGA|hcount\(8);
\VGA|ALT_INV_hcount\(9) <= NOT \VGA|hcount\(9);
\VGA|ALT_INV_vcount\(9) <= NOT \VGA|vcount\(9);
\VGA|ALT_INV_vcount\(8) <= NOT \VGA|vcount\(8);
\ALT_INV_Equal3~1_combout\ <= NOT \Equal3~1_combout\;
\ALT_INV_mclock~q\ <= NOT \mclock~q\;
\VGA|ALT_INV_VGA_VS~q\ <= NOT \VGA|VGA_VS~q\;
\VGA|ALT_INV_VGA_HS~q\ <= NOT \VGA|VGA_HS~q\;
\ALT_INV_VGA_R~5_combout\ <= NOT \VGA_R~5_combout\;
\ALT_INV_VGA_R~4_combout\ <= NOT \VGA_R~4_combout\;
\VGA|ALT_INV_X\(8) <= NOT \VGA|X\(8);
\VGA|ALT_INV_X\(7) <= NOT \VGA|X\(7);
\VGA|ALT_INV_X\(6) <= NOT \VGA|X\(6);
\ALT_INV_VGA_R~3_combout\ <= NOT \VGA_R~3_combout\;
\VGA|ALT_INV_X\(5) <= NOT \VGA|X\(5);
\VGA|ALT_INV_X\(4) <= NOT \VGA|X\(4);
\VGA|ALT_INV_X\(3) <= NOT \VGA|X\(3);
\ALT_INV_VGA_R~2_combout\ <= NOT \VGA_R~2_combout\;
\VGA|ALT_INV_Y\(4) <= NOT \VGA|Y\(4);
\VGA|ALT_INV_Y\(3) <= NOT \VGA|Y\(3);
\VGA|ALT_INV_X\(9) <= NOT \VGA|X\(9);
\ALT_INV_VGA_R~1_combout\ <= NOT \VGA_R~1_combout\;
\VGA|ALT_INV_Y\(7) <= NOT \VGA|Y\(7);
\VGA|ALT_INV_Y\(6) <= NOT \VGA|Y\(6);
\VGA|ALT_INV_Y\(5) <= NOT \VGA|Y\(5);
\ALT_INV_VGA_R~0_combout\ <= NOT \VGA_R~0_combout\;
\VGA|ALT_INV_Y\(8) <= NOT \VGA|Y\(8);
\ALT_INV_Equal3~0_combout\ <= NOT \Equal3~0_combout\;
\ALT_INV_move_clock:loopcount[20]~q\ <= NOT \move_clock:loopcount[20]~q\;
\ALT_INV_move_clock:loopcount[19]~q\ <= NOT \move_clock:loopcount[19]~q\;
\ALT_INV_move_clock:loopcount[17]~q\ <= NOT \move_clock:loopcount[17]~q\;
\ALT_INV_move_clock:loopcount[18]~q\ <= NOT \move_clock:loopcount[18]~q\;
\ALT_INV_move_clock:loopcount[14]~q\ <= NOT \move_clock:loopcount[14]~q\;
\ALT_INV_move_clock:loopcount[13]~q\ <= NOT \move_clock:loopcount[13]~q\;
\ALT_INV_move_clock:loopcount[12]~q\ <= NOT \move_clock:loopcount[12]~q\;
\ALT_INV_move_clock:loopcount[11]~q\ <= NOT \move_clock:loopcount[11]~q\;
\ALT_INV_move_clock:loopcount[7]~q\ <= NOT \move_clock:loopcount[7]~q\;
\ALT_INV_move_clock:loopcount[8]~q\ <= NOT \move_clock:loopcount[8]~q\;
\ALT_INV_move_clock:loopcount[9]~q\ <= NOT \move_clock:loopcount[9]~q\;
\ALT_INV_move_clock:loopcount[2]~q\ <= NOT \move_clock:loopcount[2]~q\;
\ALT_INV_move_clock:loopcount[3]~q\ <= NOT \move_clock:loopcount[3]~q\;
\ALT_INV_move_clock:loopcount[4]~q\ <= NOT \move_clock:loopcount[4]~q\;
\ALT_INV_move_clock:loopcount[6]~q\ <= NOT \move_clock:loopcount[6]~q\;
\ALT_INV_move_clock:loopcount[5]~q\ <= NOT \move_clock:loopcount[5]~q\;
\ALT_INV_move_clock:loopcount[0]~q\ <= NOT \move_clock:loopcount[0]~q\;
\ALT_INV_move_clock:loopcount[1]~q\ <= NOT \move_clock:loopcount[1]~q\;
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
ALT_INV_mx(5) <= NOT mx(5);
ALT_INV_mx(4) <= NOT mx(4);
ALT_INV_mx(3) <= NOT mx(3);
ALT_INV_mx(2) <= NOT mx(2);
ALT_INV_mx(1) <= NOT mx(1);
ALT_INV_mx(0) <= NOT mx(0);
ALT_INV_my(1) <= NOT my(1);
ALT_INV_my(0) <= NOT my(0);
ALT_INV_mx(6) <= NOT mx(6);
ALT_INV_my(4) <= NOT my(4);
ALT_INV_my(3) <= NOT my(3);
ALT_INV_my(2) <= NOT my(2);
ALT_INV_mx(7) <= NOT mx(7);
ALT_INV_mx(8) <= NOT mx(8);
ALT_INV_mx(9) <= NOT mx(9);
ALT_INV_my(5) <= NOT my(5);
ALT_INV_my(8) <= NOT my(8);
ALT_INV_my(7) <= NOT my(7);
ALT_INV_my(6) <= NOT my(6);

-- Location: IOOBUF_X82_Y0_N93
\VGA_R[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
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
	i => GND,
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
	i => GND,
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
	i => GND,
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
	i => GND,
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
	i => \VGA_R~6_combout\,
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
	i => \VGA_R~7_combout\,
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
	i => \VGA_R~8_combout\,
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
	i => GND,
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
	i => GND,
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
	i => GND,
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
	i => GND,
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
	i => \VGA_G~0_combout\,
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
	i => \VGA_G~1_combout\,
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
	i => \VGA_G~3_combout\,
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
	i => GND,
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
	i => GND,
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
	i => GND,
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
	i => GND,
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
	i => GND,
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
	i => \VGA_B~1_combout\,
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
	i => \VGA_B~2_combout\,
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

-- Location: MLABCELL_X39_Y1_N30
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

-- Location: FF_X39_Y1_N31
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

-- Location: MLABCELL_X39_Y1_N33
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

-- Location: FF_X39_Y1_N34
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

-- Location: MLABCELL_X39_Y1_N36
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

-- Location: FF_X39_Y1_N38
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

-- Location: MLABCELL_X39_Y1_N39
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

-- Location: FF_X39_Y1_N41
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

-- Location: MLABCELL_X39_Y1_N18
\VGA|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal0~1_combout\ = ( \VGA|hcount\(2) & ( (\VGA|hcount\(1) & (\VGA|hcount\(0) & \VGA|hcount\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_hcount\(1),
	datac => \VGA|ALT_INV_hcount\(0),
	datad => \VGA|ALT_INV_hcount\(3),
	dataf => \VGA|ALT_INV_hcount\(2),
	combout => \VGA|Equal0~1_combout\);

-- Location: MLABCELL_X39_Y1_N42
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

-- Location: FF_X39_Y1_N44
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

-- Location: MLABCELL_X39_Y1_N45
\VGA|Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add1~1_sumout\ = SUM(( \VGA|hcount\(5) ) + ( GND ) + ( \VGA|Add1~34\ ))
-- \VGA|Add1~2\ = CARRY(( \VGA|hcount\(5) ) + ( GND ) + ( \VGA|Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_hcount\(5),
	cin => \VGA|Add1~34\,
	sumout => \VGA|Add1~1_sumout\,
	cout => \VGA|Add1~2\);

-- Location: LABCELL_X36_Y1_N45
\VGA|hcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|hcount~0_combout\ = ( \VGA|Add1~1_sumout\ & ( (!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111010111110101111101011111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~1_combout\,
	datac => \VGA|ALT_INV_Equal0~0_combout\,
	dataf => \VGA|ALT_INV_Add1~1_sumout\,
	combout => \VGA|hcount~0_combout\);

-- Location: FF_X39_Y1_N23
\VGA|hcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(5));

-- Location: MLABCELL_X39_Y1_N48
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

-- Location: FF_X39_Y1_N50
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

-- Location: MLABCELL_X39_Y1_N51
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

-- Location: FF_X39_Y1_N53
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

-- Location: MLABCELL_X39_Y1_N54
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

-- Location: MLABCELL_X39_Y1_N9
\VGA|hcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|hcount~2_combout\ = ( \VGA|Equal0~0_combout\ & ( (!\VGA|Equal0~1_combout\ & \VGA|Add1~13_sumout\) ) ) # ( !\VGA|Equal0~0_combout\ & ( \VGA|Add1~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_Equal0~1_combout\,
	datad => \VGA|ALT_INV_Add1~13_sumout\,
	dataf => \VGA|ALT_INV_Equal0~0_combout\,
	combout => \VGA|hcount~2_combout\);

-- Location: FF_X39_Y1_N11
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

-- Location: MLABCELL_X39_Y1_N57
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

-- Location: MLABCELL_X39_Y1_N21
\VGA|hcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|hcount~1_combout\ = ( \VGA|Equal0~0_combout\ & ( (\VGA|Add1~9_sumout\ & !\VGA|Equal0~1_combout\) ) ) # ( !\VGA|Equal0~0_combout\ & ( \VGA|Add1~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_Add1~9_sumout\,
	datac => \VGA|ALT_INV_Equal0~1_combout\,
	dataf => \VGA|ALT_INV_Equal0~0_combout\,
	combout => \VGA|hcount~1_combout\);

-- Location: FF_X39_Y1_N47
\VGA|hcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount~1_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|hcount\(9));

-- Location: MLABCELL_X39_Y1_N24
\VGA|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal0~0_combout\ = ( !\VGA|hcount\(5) & ( !\VGA|hcount\(7) & ( (!\VGA|hcount\(6) & (\VGA|hcount\(8) & (\VGA|hcount\(4) & \VGA|hcount\(9)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_hcount\(6),
	datab => \VGA|ALT_INV_hcount\(8),
	datac => \VGA|ALT_INV_hcount\(4),
	datad => \VGA|ALT_INV_hcount\(9),
	datae => \VGA|ALT_INV_hcount\(5),
	dataf => \VGA|ALT_INV_hcount\(7),
	combout => \VGA|Equal0~0_combout\);

-- Location: FF_X36_Y1_N55
\VGA|vcount[5]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~11_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount[5]~DUPLICATE_q\);

-- Location: MLABCELL_X34_Y1_N0
\VGA|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~25_sumout\ = SUM(( \VGA|vcount\(0) ) + ( VCC ) + ( !VCC ))
-- \VGA|Add0~26\ = CARRY(( \VGA|vcount\(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_vcount\(0),
	cin => GND,
	sumout => \VGA|Add0~25_sumout\,
	cout => \VGA|Add0~26\);

-- Location: MLABCELL_X34_Y1_N54
\VGA|vcount~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~5_combout\ = ( \VGA|vcount\(0) & ( \VGA|Add0~25_sumout\ & ( (!\VGA|vcount~1_combout\) # ((!\VGA|Equal0~0_combout\) # ((!\VGA|Equal0~1_combout\) # (!\VGA|vcount~2_combout\))) ) ) ) # ( !\VGA|vcount\(0) & ( \VGA|Add0~25_sumout\ & ( 
-- (\VGA|Equal0~0_combout\ & (\VGA|Equal0~1_combout\ & ((!\VGA|vcount~1_combout\) # (!\VGA|vcount~2_combout\)))) ) ) ) # ( \VGA|vcount\(0) & ( !\VGA|Add0~25_sumout\ & ( (!\VGA|Equal0~0_combout\) # (!\VGA|Equal0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111001111110000000011000000101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount~1_combout\,
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datac => \VGA|ALT_INV_Equal0~1_combout\,
	datad => \VGA|ALT_INV_vcount~2_combout\,
	datae => \VGA|ALT_INV_vcount\(0),
	dataf => \VGA|ALT_INV_Add0~25_sumout\,
	combout => \VGA|vcount~5_combout\);

-- Location: FF_X34_Y1_N56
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

-- Location: MLABCELL_X34_Y1_N3
\VGA|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~1_sumout\ = SUM(( \VGA|vcount\(1) ) + ( GND ) + ( \VGA|Add0~26\ ))
-- \VGA|Add0~2\ = CARRY(( \VGA|vcount\(1) ) + ( GND ) + ( \VGA|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount\(1),
	cin => \VGA|Add0~26\,
	sumout => \VGA|Add0~1_sumout\,
	cout => \VGA|Add0~2\);

-- Location: MLABCELL_X34_Y1_N51
\VGA|vcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~0_combout\ = ( \VGA|Add0~1_sumout\ & ( ((\VGA|Equal0~1_combout\ & \VGA|Equal0~0_combout\)) # (\VGA|vcount\(1)) ) ) # ( !\VGA|Add0~1_sumout\ & ( (\VGA|vcount\(1) & ((!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~1_combout\,
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datad => \VGA|ALT_INV_vcount\(1),
	dataf => \VGA|ALT_INV_Add0~1_sumout\,
	combout => \VGA|vcount~0_combout\);

-- Location: FF_X34_Y1_N53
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

-- Location: MLABCELL_X34_Y1_N36
\VGA|vcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~2_combout\ = ( \VGA|vcount\(2) & ( (!\VGA|vcount\(0) & (\VGA|vcount\(3) & !\VGA|vcount\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000100000001000000010000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount\(0),
	datab => \VGA|ALT_INV_vcount\(3),
	datac => \VGA|ALT_INV_vcount\(1),
	dataf => \VGA|ALT_INV_vcount\(2),
	combout => \VGA|vcount~2_combout\);

-- Location: MLABCELL_X34_Y1_N6
\VGA|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~5_sumout\ = SUM(( \VGA|vcount\(2) ) + ( GND ) + ( \VGA|Add0~2\ ))
-- \VGA|Add0~6\ = CARRY(( \VGA|vcount\(2) ) + ( GND ) + ( \VGA|Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_vcount\(2),
	cin => \VGA|Add0~2\,
	sumout => \VGA|Add0~5_sumout\,
	cout => \VGA|Add0~6\);

-- Location: LABCELL_X36_Y1_N9
\VGA|vcount~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~3_combout\ = ( \VGA|vcount\(2) & ( \VGA|Add0~5_sumout\ & ( (!\VGA|Equal0~1_combout\) # ((!\VGA|vcount~1_combout\) # ((!\VGA|Equal0~0_combout\) # (!\VGA|vcount~2_combout\))) ) ) ) # ( !\VGA|vcount\(2) & ( \VGA|Add0~5_sumout\ & ( 
-- (\VGA|Equal0~1_combout\ & (\VGA|Equal0~0_combout\ & ((!\VGA|vcount~1_combout\) # (!\VGA|vcount~2_combout\)))) ) ) ) # ( \VGA|vcount\(2) & ( !\VGA|Add0~5_sumout\ & ( (!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110101111101000000101000001001111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~1_combout\,
	datab => \VGA|ALT_INV_vcount~1_combout\,
	datac => \VGA|ALT_INV_Equal0~0_combout\,
	datad => \VGA|ALT_INV_vcount~2_combout\,
	datae => \VGA|ALT_INV_vcount\(2),
	dataf => \VGA|ALT_INV_Add0~5_sumout\,
	combout => \VGA|vcount~3_combout\);

-- Location: FF_X36_Y1_N11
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

-- Location: MLABCELL_X34_Y1_N9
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

-- Location: MLABCELL_X34_Y1_N12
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

-- Location: LABCELL_X36_Y1_N57
\VGA|vcount~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~12_combout\ = ( \VGA|Add0~21_sumout\ & ( ((\VGA|Equal0~1_combout\ & \VGA|Equal0~0_combout\)) # (\VGA|vcount\(4)) ) ) # ( !\VGA|Add0~21_sumout\ & ( (\VGA|vcount\(4) & ((!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~1_combout\,
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datad => \VGA|ALT_INV_vcount\(4),
	dataf => \VGA|ALT_INV_Add0~21_sumout\,
	combout => \VGA|vcount~12_combout\);

-- Location: FF_X36_Y1_N58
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

-- Location: MLABCELL_X34_Y1_N15
\VGA|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~17_sumout\ = SUM(( \VGA|vcount[5]~DUPLICATE_q\ ) + ( GND ) + ( \VGA|Add0~22\ ))
-- \VGA|Add0~18\ = CARRY(( \VGA|vcount[5]~DUPLICATE_q\ ) + ( GND ) + ( \VGA|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount[5]~DUPLICATE_q\,
	cin => \VGA|Add0~22\,
	sumout => \VGA|Add0~17_sumout\,
	cout => \VGA|Add0~18\);

-- Location: LABCELL_X36_Y1_N54
\VGA|vcount~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~11_combout\ = ( \VGA|Add0~17_sumout\ & ( ((\VGA|Equal0~0_combout\ & \VGA|Equal0~1_combout\)) # (\VGA|vcount\(5)) ) ) # ( !\VGA|Add0~17_sumout\ & ( (\VGA|vcount\(5) & ((!\VGA|Equal0~0_combout\) # (!\VGA|Equal0~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111100000000001111110000000011111111110000001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datac => \VGA|ALT_INV_Equal0~1_combout\,
	datad => \VGA|ALT_INV_vcount\(5),
	dataf => \VGA|ALT_INV_Add0~17_sumout\,
	combout => \VGA|vcount~11_combout\);

-- Location: FF_X36_Y1_N56
\VGA|vcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA|vcount~11_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|vcount\(5));

-- Location: FF_X36_Y1_N50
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

-- Location: MLABCELL_X34_Y1_N18
\VGA|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~33_sumout\ = SUM(( \VGA|vcount[6]~DUPLICATE_q\ ) + ( GND ) + ( \VGA|Add0~18\ ))
-- \VGA|Add0~34\ = CARRY(( \VGA|vcount[6]~DUPLICATE_q\ ) + ( GND ) + ( \VGA|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA|ALT_INV_vcount[6]~DUPLICATE_q\,
	cin => \VGA|Add0~18\,
	sumout => \VGA|Add0~33_sumout\,
	cout => \VGA|Add0~34\);

-- Location: LABCELL_X36_Y1_N48
\VGA|vcount~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~10_combout\ = ( \VGA|Add0~33_sumout\ & ( ((\VGA|Equal0~0_combout\ & \VGA|Equal0~1_combout\)) # (\VGA|vcount\(6)) ) ) # ( !\VGA|Add0~33_sumout\ & ( (\VGA|vcount\(6) & ((!\VGA|Equal0~0_combout\) # (!\VGA|Equal0~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111100000000001111110000000011111111110000001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datac => \VGA|ALT_INV_Equal0~1_combout\,
	datad => \VGA|ALT_INV_vcount\(6),
	dataf => \VGA|ALT_INV_Add0~33_sumout\,
	combout => \VGA|vcount~10_combout\);

-- Location: FF_X36_Y1_N49
\VGA|vcount[6]~DUPLICATE\ : dffeas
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
	q => \VGA|vcount[6]~DUPLICATE_q\);

-- Location: MLABCELL_X34_Y1_N21
\VGA|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Add0~29_sumout\ = SUM(( \VGA|vcount\(7) ) + ( GND ) + ( \VGA|Add0~34\ ))
-- \VGA|Add0~30\ = CARRY(( \VGA|vcount\(7) ) + ( GND ) + ( \VGA|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount\(7),
	cin => \VGA|Add0~34\,
	sumout => \VGA|Add0~29_sumout\,
	cout => \VGA|Add0~30\);

-- Location: LABCELL_X36_Y1_N15
\VGA|vcount~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~9_combout\ = ( \VGA|Equal0~1_combout\ & ( (!\VGA|Equal0~0_combout\ & ((\VGA|vcount\(7)))) # (\VGA|Equal0~0_combout\ & (\VGA|Add0~29_sumout\)) ) ) # ( !\VGA|Equal0~1_combout\ & ( \VGA|vcount\(7) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000101101011110000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~0_combout\,
	datac => \VGA|ALT_INV_Add0~29_sumout\,
	datad => \VGA|ALT_INV_vcount\(7),
	dataf => \VGA|ALT_INV_Equal0~1_combout\,
	combout => \VGA|vcount~9_combout\);

-- Location: FF_X36_Y1_N16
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

-- Location: MLABCELL_X34_Y1_N24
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

-- Location: MLABCELL_X34_Y1_N48
\VGA|vcount~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~7_combout\ = (!\VGA|Equal0~1_combout\ & (((\VGA|vcount\(8))))) # (\VGA|Equal0~1_combout\ & ((!\VGA|Equal0~0_combout\ & ((\VGA|vcount\(8)))) # (\VGA|Equal0~0_combout\ & (\VGA|Add0~9_sumout\))))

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
	combout => \VGA|vcount~7_combout\);

-- Location: FF_X34_Y1_N49
\VGA|vcount[8]\ : dffeas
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
	q => \VGA|vcount\(8));

-- Location: MLABCELL_X34_Y1_N27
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

-- Location: LABCELL_X36_Y1_N6
\VGA|vcount~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~8_combout\ = ( \VGA|vcount\(9) & ( \VGA|Add0~13_sumout\ & ( (!\VGA|Equal0~1_combout\) # ((!\VGA|vcount~1_combout\) # ((!\VGA|vcount~2_combout\) # (!\VGA|Equal0~0_combout\))) ) ) ) # ( !\VGA|vcount\(9) & ( \VGA|Add0~13_sumout\ & ( 
-- (\VGA|Equal0~1_combout\ & (\VGA|Equal0~0_combout\ & ((!\VGA|vcount~1_combout\) # (!\VGA|vcount~2_combout\)))) ) ) ) # ( \VGA|vcount\(9) & ( !\VGA|Add0~13_sumout\ & ( (!\VGA|Equal0~1_combout\) # (!\VGA|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111010101000000000010101001111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~1_combout\,
	datab => \VGA|ALT_INV_vcount~1_combout\,
	datac => \VGA|ALT_INV_vcount~2_combout\,
	datad => \VGA|ALT_INV_Equal0~0_combout\,
	datae => \VGA|ALT_INV_vcount\(9),
	dataf => \VGA|ALT_INV_Add0~13_sumout\,
	combout => \VGA|vcount~8_combout\);

-- Location: FF_X36_Y1_N7
\VGA|vcount[9]\ : dffeas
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
	q => \VGA|vcount\(9));

-- Location: LABCELL_X36_Y1_N30
\VGA|vcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~1_combout\ = ( !\VGA|vcount[6]~DUPLICATE_q\ & ( !\VGA|vcount\(8) & ( (!\VGA|vcount\(5) & (!\VGA|vcount\(7) & (\VGA|vcount\(9) & !\VGA|vcount\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount\(5),
	datab => \VGA|ALT_INV_vcount\(7),
	datac => \VGA|ALT_INV_vcount\(9),
	datad => \VGA|ALT_INV_vcount\(4),
	datae => \VGA|ALT_INV_vcount[6]~DUPLICATE_q\,
	dataf => \VGA|ALT_INV_vcount\(8),
	combout => \VGA|vcount~1_combout\);

-- Location: MLABCELL_X34_Y1_N57
\VGA|vcount~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~6_combout\ = ( \VGA|vcount\(3) & ( \VGA|Add0~37_sumout\ & ( (!\VGA|vcount~1_combout\) # ((!\VGA|Equal0~0_combout\) # ((!\VGA|vcount~2_combout\) # (!\VGA|Equal0~1_combout\))) ) ) ) # ( !\VGA|vcount\(3) & ( \VGA|Add0~37_sumout\ & ( 
-- (\VGA|Equal0~0_combout\ & (\VGA|Equal0~1_combout\ & ((!\VGA|vcount~1_combout\) # (!\VGA|vcount~2_combout\)))) ) ) ) # ( \VGA|vcount\(3) & ( !\VGA|Add0~37_sumout\ & ( (!\VGA|Equal0~0_combout\) # (!\VGA|Equal0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111100110000000000001100101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount~1_combout\,
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	datac => \VGA|ALT_INV_vcount~2_combout\,
	datad => \VGA|ALT_INV_Equal0~1_combout\,
	datae => \VGA|ALT_INV_vcount\(3),
	dataf => \VGA|ALT_INV_Add0~37_sumout\,
	combout => \VGA|vcount~6_combout\);

-- Location: FF_X34_Y1_N59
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

-- Location: LABCELL_X36_Y1_N12
\VGA|LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|LessThan3~0_combout\ = ( \VGA|vcount\(8) & ( (\VGA|vcount\(7) & (\VGA|vcount\(6) & \VGA|vcount\(5))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_vcount\(7),
	datac => \VGA|ALT_INV_vcount\(6),
	datad => \VGA|ALT_INV_vcount\(5),
	dataf => \VGA|ALT_INV_vcount\(8),
	combout => \VGA|LessThan3~0_combout\);

-- Location: MLABCELL_X39_Y1_N12
\VGA|X[9]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|X[9]~0_combout\ = ( \KEY[0]~input_o\ & ( \VGA|hcount\(7) & ( (!\VGA|LessThan3~0_combout\ & (!\VGA|hcount\(9) & !\VGA|vcount\(9))) ) ) ) # ( \KEY[0]~input_o\ & ( !\VGA|hcount\(7) & ( (!\VGA|LessThan3~0_combout\ & (!\VGA|vcount\(9) & 
-- ((!\VGA|hcount\(9)) # (!\VGA|hcount\(8))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101000001000000000000000000000001000000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_LessThan3~0_combout\,
	datab => \VGA|ALT_INV_hcount\(9),
	datac => \VGA|ALT_INV_vcount\(9),
	datad => \VGA|ALT_INV_hcount\(8),
	datae => \ALT_INV_KEY[0]~input_o\,
	dataf => \VGA|ALT_INV_hcount\(7),
	combout => \VGA|X[9]~0_combout\);

-- Location: FF_X37_Y1_N38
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
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(3));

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

-- Location: LABCELL_X35_Y2_N30
\Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~17_sumout\ = SUM(( \move_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add0~18\ = CARRY(( \move_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[0]~q\,
	cin => GND,
	sumout => \Add0~17_sumout\,
	cout => \Add0~18\);

-- Location: FF_X35_Y1_N7
\move_clock:loopcount[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~57_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[12]~q\);

-- Location: LABCELL_X35_Y1_N45
\LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = ( !\move_clock:loopcount[14]~q\ & ( (!\move_clock:loopcount[11]~q\ & (!\move_clock:loopcount[13]~q\ & !\move_clock:loopcount[12]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[11]~q\,
	datac => \ALT_INV_move_clock:loopcount[13]~q\,
	datad => \ALT_INV_move_clock:loopcount[12]~q\,
	dataf => \ALT_INV_move_clock:loopcount[14]~q\,
	combout => \LessThan0~1_combout\);

-- Location: LABCELL_X35_Y1_N18
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_sumout\ = SUM(( \move_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add0~6\ ))
-- \Add0~2\ = CARRY(( \move_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[16]~q\,
	cin => \Add0~6\,
	sumout => \Add0~1_sumout\,
	cout => \Add0~2\);

-- Location: LABCELL_X35_Y1_N21
\Add0~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~73_sumout\ = SUM(( \move_clock:loopcount[17]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~2\ ))
-- \Add0~74\ = CARRY(( \move_clock:loopcount[17]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[17]~DUPLICATE_q\,
	cin => \Add0~2\,
	sumout => \Add0~73_sumout\,
	cout => \Add0~74\);

-- Location: FF_X35_Y1_N22
\move_clock:loopcount[17]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~73_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[17]~DUPLICATE_q\);

-- Location: LABCELL_X35_Y1_N24
\Add0~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~69_sumout\ = SUM(( \move_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add0~74\ ))
-- \Add0~70\ = CARRY(( \move_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add0~74\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[18]~q\,
	cin => \Add0~74\,
	sumout => \Add0~69_sumout\,
	cout => \Add0~70\);

-- Location: FF_X35_Y1_N25
\move_clock:loopcount[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~69_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[18]~q\);

-- Location: LABCELL_X35_Y1_N27
\Add0~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~77_sumout\ = SUM(( \move_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add0~70\ ))
-- \Add0~78\ = CARRY(( \move_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add0~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[19]~q\,
	cin => \Add0~70\,
	sumout => \Add0~77_sumout\,
	cout => \Add0~78\);

-- Location: FF_X35_Y1_N29
\move_clock:loopcount[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~77_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[19]~q\);

-- Location: FF_X35_Y1_N23
\move_clock:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~73_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[17]~q\);

-- Location: LABCELL_X35_Y1_N30
\Add0~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~81_sumout\ = SUM(( \move_clock:loopcount[20]~q\ ) + ( GND ) + ( \Add0~78\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[20]~q\,
	cin => \Add0~78\,
	sumout => \Add0~81_sumout\);

-- Location: FF_X35_Y1_N31
\move_clock:loopcount[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~81_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[20]~q\);

-- Location: LABCELL_X35_Y1_N42
\LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = ( \move_clock:loopcount[20]~q\ & ( (\move_clock:loopcount[18]~q\ & (\move_clock:loopcount[19]~q\ & \move_clock:loopcount[17]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[18]~q\,
	datac => \ALT_INV_move_clock:loopcount[19]~q\,
	datad => \ALT_INV_move_clock:loopcount[17]~q\,
	dataf => \ALT_INV_move_clock:loopcount[20]~q\,
	combout => \LessThan0~2_combout\);

-- Location: LABCELL_X35_Y2_N6
\LessThan0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~4_combout\ = ( \move_clock:loopcount[5]~q\ & ( \move_clock:loopcount[3]~q\ & ( (\move_clock:loopcount[6]~q\ & (\move_clock:loopcount[0]~q\ & (\move_clock:loopcount[2]~q\ & \move_clock:loopcount[4]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[6]~q\,
	datab => \ALT_INV_move_clock:loopcount[0]~q\,
	datac => \ALT_INV_move_clock:loopcount[2]~q\,
	datad => \ALT_INV_move_clock:loopcount[4]~q\,
	datae => \ALT_INV_move_clock:loopcount[5]~q\,
	dataf => \ALT_INV_move_clock:loopcount[3]~q\,
	combout => \LessThan0~4_combout\);

-- Location: LABCELL_X35_Y2_N3
\LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ( \move_clock:loopcount[9]~q\ & ( \move_clock:loopcount[1]~q\ & ( \move_clock:loopcount[10]~q\ ) ) ) # ( !\move_clock:loopcount[9]~q\ & ( \move_clock:loopcount[1]~q\ & ( (\move_clock:loopcount[10]~q\ & 
-- (((\move_clock:loopcount[8]~q\) # (\LessThan0~4_combout\)) # (\move_clock:loopcount[7]~q\))) ) ) ) # ( \move_clock:loopcount[9]~q\ & ( !\move_clock:loopcount[1]~q\ & ( \move_clock:loopcount[10]~q\ ) ) ) # ( !\move_clock:loopcount[9]~q\ & ( 
-- !\move_clock:loopcount[1]~q\ & ( (\move_clock:loopcount[10]~q\ & ((\move_clock:loopcount[8]~q\) # (\move_clock:loopcount[7]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100001111000011110000111100000111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[7]~q\,
	datab => \ALT_INV_LessThan0~4_combout\,
	datac => \ALT_INV_move_clock:loopcount[10]~q\,
	datad => \ALT_INV_move_clock:loopcount[8]~q\,
	datae => \ALT_INV_move_clock:loopcount[9]~q\,
	dataf => \ALT_INV_move_clock:loopcount[1]~q\,
	combout => \LessThan0~0_combout\);

-- Location: LABCELL_X35_Y1_N36
\LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = ( \LessThan0~0_combout\ & ( (\LessThan0~2_combout\ & ((\move_clock:loopcount[15]~q\) # (\move_clock:loopcount[16]~q\))) ) ) # ( !\LessThan0~0_combout\ & ( (\LessThan0~2_combout\ & (((\move_clock:loopcount[15]~q\ & 
-- !\LessThan0~1_combout\)) # (\move_clock:loopcount[16]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001110101000000000111010100000000011101110000000001110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[16]~q\,
	datab => \ALT_INV_move_clock:loopcount[15]~q\,
	datac => \ALT_INV_LessThan0~1_combout\,
	datad => \ALT_INV_LessThan0~2_combout\,
	dataf => \ALT_INV_LessThan0~0_combout\,
	combout => \LessThan0~3_combout\);

-- Location: FF_X35_Y2_N32
\move_clock:loopcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[0]~q\);

-- Location: LABCELL_X35_Y2_N33
\Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~13_sumout\ = SUM(( \move_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add0~18\ ))
-- \Add0~14\ = CARRY(( \move_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[1]~q\,
	cin => \Add0~18\,
	sumout => \Add0~13_sumout\,
	cout => \Add0~14\);

-- Location: FF_X35_Y2_N35
\move_clock:loopcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[1]~q\);

-- Location: LABCELL_X35_Y2_N36
\Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~37_sumout\ = SUM(( \move_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add0~14\ ))
-- \Add0~38\ = CARRY(( \move_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[2]~q\,
	cin => \Add0~14\,
	sumout => \Add0~37_sumout\,
	cout => \Add0~38\);

-- Location: FF_X35_Y2_N38
\move_clock:loopcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[2]~q\);

-- Location: LABCELL_X35_Y2_N39
\Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~33_sumout\ = SUM(( \move_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add0~38\ ))
-- \Add0~34\ = CARRY(( \move_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[3]~q\,
	cin => \Add0~38\,
	sumout => \Add0~33_sumout\,
	cout => \Add0~34\);

-- Location: FF_X35_Y2_N41
\move_clock:loopcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[3]~q\);

-- Location: LABCELL_X35_Y2_N42
\Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~29_sumout\ = SUM(( GND ) + ( \move_clock:loopcount[4]~q\ ) + ( \Add0~34\ ))
-- \Add0~30\ = CARRY(( GND ) + ( \move_clock:loopcount[4]~q\ ) + ( \Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_move_clock:loopcount[4]~q\,
	cin => \Add0~34\,
	sumout => \Add0~29_sumout\,
	cout => \Add0~30\);

-- Location: FF_X35_Y2_N44
\move_clock:loopcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[4]~q\);

-- Location: LABCELL_X35_Y2_N45
\Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~21_sumout\ = SUM(( \move_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add0~30\ ))
-- \Add0~22\ = CARRY(( \move_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[5]~q\,
	cin => \Add0~30\,
	sumout => \Add0~21_sumout\,
	cout => \Add0~22\);

-- Location: FF_X35_Y2_N47
\move_clock:loopcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[5]~q\);

-- Location: LABCELL_X35_Y2_N48
\Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~25_sumout\ = SUM(( \move_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add0~22\ ))
-- \Add0~26\ = CARRY(( \move_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[6]~q\,
	cin => \Add0~22\,
	sumout => \Add0~25_sumout\,
	cout => \Add0~26\);

-- Location: FF_X35_Y2_N50
\move_clock:loopcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[6]~q\);

-- Location: LABCELL_X35_Y2_N51
\Add0~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~49_sumout\ = SUM(( GND ) + ( \move_clock:loopcount[7]~q\ ) + ( \Add0~26\ ))
-- \Add0~50\ = CARRY(( GND ) + ( \move_clock:loopcount[7]~q\ ) + ( \Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_move_clock:loopcount[7]~q\,
	cin => \Add0~26\,
	sumout => \Add0~49_sumout\,
	cout => \Add0~50\);

-- Location: FF_X35_Y2_N53
\move_clock:loopcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~49_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[7]~q\);

-- Location: LABCELL_X35_Y2_N54
\Add0~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~45_sumout\ = SUM(( \move_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add0~50\ ))
-- \Add0~46\ = CARRY(( \move_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add0~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[8]~q\,
	cin => \Add0~50\,
	sumout => \Add0~45_sumout\,
	cout => \Add0~46\);

-- Location: FF_X35_Y2_N56
\move_clock:loopcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~45_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[8]~q\);

-- Location: LABCELL_X35_Y2_N57
\Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~41_sumout\ = SUM(( \move_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add0~46\ ))
-- \Add0~42\ = CARRY(( \move_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add0~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[9]~q\,
	cin => \Add0~46\,
	sumout => \Add0~41_sumout\,
	cout => \Add0~42\);

-- Location: FF_X35_Y2_N59
\move_clock:loopcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~41_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[9]~q\);

-- Location: LABCELL_X35_Y1_N0
\Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~9_sumout\ = SUM(( \move_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add0~42\ ))
-- \Add0~10\ = CARRY(( \move_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[10]~q\,
	cin => \Add0~42\,
	sumout => \Add0~9_sumout\,
	cout => \Add0~10\);

-- Location: FF_X35_Y1_N2
\move_clock:loopcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[10]~q\);

-- Location: LABCELL_X35_Y1_N3
\Add0~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~53_sumout\ = SUM(( \move_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add0~10\ ))
-- \Add0~54\ = CARRY(( \move_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[11]~q\,
	cin => \Add0~10\,
	sumout => \Add0~53_sumout\,
	cout => \Add0~54\);

-- Location: FF_X35_Y1_N5
\move_clock:loopcount[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~53_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[11]~q\);

-- Location: LABCELL_X35_Y1_N6
\Add0~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~57_sumout\ = SUM(( GND ) + ( \move_clock:loopcount[12]~DUPLICATE_q\ ) + ( \Add0~54\ ))
-- \Add0~58\ = CARRY(( GND ) + ( \move_clock:loopcount[12]~DUPLICATE_q\ ) + ( \Add0~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_move_clock:loopcount[12]~DUPLICATE_q\,
	cin => \Add0~54\,
	sumout => \Add0~57_sumout\,
	cout => \Add0~58\);

-- Location: FF_X35_Y1_N8
\move_clock:loopcount[12]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~57_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[12]~DUPLICATE_q\);

-- Location: LABCELL_X35_Y1_N9
\Add0~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~61_sumout\ = SUM(( \move_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add0~58\ ))
-- \Add0~62\ = CARRY(( \move_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add0~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[13]~q\,
	cin => \Add0~58\,
	sumout => \Add0~61_sumout\,
	cout => \Add0~62\);

-- Location: FF_X35_Y1_N11
\move_clock:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~61_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[13]~q\);

-- Location: LABCELL_X35_Y1_N12
\Add0~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~65_sumout\ = SUM(( \move_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add0~62\ ))
-- \Add0~66\ = CARRY(( \move_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add0~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[14]~q\,
	cin => \Add0~62\,
	sumout => \Add0~65_sumout\,
	cout => \Add0~66\);

-- Location: FF_X35_Y1_N13
\move_clock:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~65_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[14]~q\);

-- Location: LABCELL_X35_Y1_N15
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_sumout\ = SUM(( \move_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add0~66\ ))
-- \Add0~6\ = CARRY(( \move_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add0~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[15]~q\,
	cin => \Add0~66\,
	sumout => \Add0~5_sumout\,
	cout => \Add0~6\);

-- Location: FF_X35_Y1_N17
\move_clock:loopcount[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[15]~q\);

-- Location: FF_X35_Y1_N20
\move_clock:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \move_clock:loopcount[16]~q\);

-- Location: LABCELL_X35_Y1_N48
\mclock~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \mclock~0_combout\ = ( \mclock~q\ & ( \LessThan0~0_combout\ & ( (!\LessThan0~2_combout\) # ((!\move_clock:loopcount[16]~q\ & !\move_clock:loopcount[15]~q\)) ) ) ) # ( !\mclock~q\ & ( \LessThan0~0_combout\ & ( (\LessThan0~2_combout\ & 
-- ((\move_clock:loopcount[15]~q\) # (\move_clock:loopcount[16]~q\))) ) ) ) # ( \mclock~q\ & ( !\LessThan0~0_combout\ & ( (!\LessThan0~2_combout\) # ((!\move_clock:loopcount[16]~q\ & ((!\move_clock:loopcount[15]~q\) # (\LessThan0~1_combout\)))) ) ) ) # ( 
-- !\mclock~q\ & ( !\LessThan0~0_combout\ & ( (\LessThan0~2_combout\ & (((\move_clock:loopcount[15]~q\ & !\LessThan0~1_combout\)) # (\move_clock:loopcount[16]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001110101111111111000101000000000011101111111111110001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[16]~q\,
	datab => \ALT_INV_move_clock:loopcount[15]~q\,
	datac => \ALT_INV_LessThan0~1_combout\,
	datad => \ALT_INV_LessThan0~2_combout\,
	datae => \ALT_INV_mclock~q\,
	dataf => \ALT_INV_LessThan0~0_combout\,
	combout => \mclock~0_combout\);

-- Location: FF_X35_Y1_N59
mclock : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~input_o\,
	asdata => \mclock~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \mclock~q\);

-- Location: LABCELL_X33_Y1_N30
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( mx(0) ) + ( VCC ) + ( !VCC ))
-- \Add1~18\ = CARRY(( mx(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(0),
	cin => GND,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: LABCELL_X33_Y1_N48
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( mx(6) ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~14\ = CARRY(( mx(6) ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(6),
	cin => \Add1~38\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\);

-- Location: LABCELL_X33_Y1_N51
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( mx(7) ) + ( GND ) + ( \Add1~14\ ))
-- \Add1~10\ = CARRY(( mx(7) ) + ( GND ) + ( \Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(7),
	cin => \Add1~14\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: FF_X34_Y1_N38
\mx[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add1~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal2~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(7));

-- Location: LABCELL_X33_Y1_N54
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( mx(8) ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~6\ = CARRY(( mx(8) ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(8),
	cin => \Add1~10\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: FF_X34_Y1_N35
\mx[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add1~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal2~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(8));

-- Location: LABCELL_X33_Y1_N57
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( mx(9) ) + ( GND ) + ( \Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(9),
	cin => \Add1~6\,
	sumout => \Add1~1_sumout\);

-- Location: FF_X34_Y1_N2
\mx[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add1~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal2~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(9));

-- Location: LABCELL_X33_Y1_N27
\Equal2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = ( !mx(7) & ( !mx(8) & ( (!mx(9) & mx(0)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(9),
	datad => ALT_INV_mx(0),
	datae => ALT_INV_mx(7),
	dataf => ALT_INV_mx(8),
	combout => \Equal2~1_combout\);

-- Location: LABCELL_X33_Y1_N21
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = ( mx(1) & ( !mx(4) & ( (mx(6) & !mx(5)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100000011000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(6),
	datac => ALT_INV_mx(5),
	datae => ALT_INV_mx(1),
	dataf => ALT_INV_mx(4),
	combout => \Equal2~0_combout\);

-- Location: LABCELL_X33_Y1_N0
\Equal2~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~2_combout\ = ( mx(3) & ( (\Equal2~1_combout\ & (mx(2) & \Equal2~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~1_combout\,
	datab => ALT_INV_mx(2),
	datac => \ALT_INV_Equal2~0_combout\,
	dataf => ALT_INV_mx(3),
	combout => \Equal2~2_combout\);

-- Location: FF_X34_Y1_N47
\mx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add1~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal2~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(0));

-- Location: LABCELL_X33_Y1_N33
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( mx(1) ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~22\ = CARRY(( mx(1) ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(1),
	cin => \Add1~18\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: FF_X34_Y1_N13
\mx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add1~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal2~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(1));

-- Location: LABCELL_X33_Y1_N36
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( mx(2) ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~26\ = CARRY(( mx(2) ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(2),
	cin => \Add1~22\,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: FF_X34_Y1_N11
\mx[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add1~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal2~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(2));

-- Location: LABCELL_X33_Y1_N39
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( mx(3) ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~30\ = CARRY(( mx(3) ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(3),
	cin => \Add1~26\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: FF_X34_Y1_N32
\mx[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add1~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal2~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(3));

-- Location: LABCELL_X33_Y1_N42
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( mx(4) ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~34\ = CARRY(( mx(4) ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(4),
	cin => \Add1~30\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: FF_X34_Y1_N26
\mx[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add1~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal2~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(4));

-- Location: LABCELL_X33_Y1_N45
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( mx(5) ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~38\ = CARRY(( mx(5) ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(5),
	cin => \Add1~34\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: FF_X34_Y1_N44
\mx[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add1~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal2~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(5));

-- Location: FF_X34_Y1_N20
\mx[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add1~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal2~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(6));

-- Location: LABCELL_X37_Y1_N30
\Add2~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~29_sumout\ = SUM(( my(0) ) + ( VCC ) + ( !VCC ))
-- \Add2~30\ = CARRY(( my(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(0),
	cin => GND,
	sumout => \Add2~29_sumout\,
	cout => \Add2~30\);

-- Location: LABCELL_X37_Y1_N33
\Add2~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~33_sumout\ = SUM(( my(1) ) + ( GND ) + ( \Add2~30\ ))
-- \Add2~34\ = CARRY(( my(1) ) + ( GND ) + ( \Add2~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(1),
	cin => \Add2~30\,
	sumout => \Add2~33_sumout\,
	cout => \Add2~34\);

-- Location: FF_X36_Y1_N38
\my[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(1));

-- Location: LABCELL_X37_Y1_N36
\Add2~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~17_sumout\ = SUM(( my(2) ) + ( GND ) + ( \Add2~34\ ))
-- \Add2~18\ = CARRY(( my(2) ) + ( GND ) + ( \Add2~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(2),
	cin => \Add2~34\,
	sumout => \Add2~17_sumout\,
	cout => \Add2~18\);

-- Location: FF_X36_Y1_N32
\my[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(2));

-- Location: LABCELL_X37_Y1_N39
\Add2~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~21_sumout\ = SUM(( my(3) ) + ( GND ) + ( \Add2~18\ ))
-- \Add2~22\ = CARRY(( my(3) ) + ( GND ) + ( \Add2~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(3),
	cin => \Add2~18\,
	sumout => \Add2~21_sumout\,
	cout => \Add2~22\);

-- Location: FF_X36_Y1_N47
\my[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(3));

-- Location: LABCELL_X37_Y1_N42
\Add2~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~25_sumout\ = SUM(( my(4) ) + ( GND ) + ( \Add2~22\ ))
-- \Add2~26\ = CARRY(( my(4) ) + ( GND ) + ( \Add2~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(4),
	cin => \Add2~22\,
	sumout => \Add2~25_sumout\,
	cout => \Add2~26\);

-- Location: FF_X36_Y1_N26
\my[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(4));

-- Location: LABCELL_X37_Y1_N45
\Add2~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~13_sumout\ = SUM(( my(5) ) + ( GND ) + ( \Add2~26\ ))
-- \Add2~14\ = CARRY(( my(5) ) + ( GND ) + ( \Add2~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(5),
	cin => \Add2~26\,
	sumout => \Add2~13_sumout\,
	cout => \Add2~14\);

-- Location: FF_X36_Y1_N22
\my[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(5));

-- Location: LABCELL_X37_Y1_N18
\Equal3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~1_combout\ = ( my(5) & ( my(1) & ( (my(3) & my(4)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(3),
	datab => ALT_INV_my(4),
	datae => ALT_INV_my(5),
	dataf => ALT_INV_my(1),
	combout => \Equal3~1_combout\);

-- Location: FF_X36_Y1_N40
\my[7]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \my[7]~DUPLICATE_q\);

-- Location: LABCELL_X37_Y1_N48
\Add2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~1_sumout\ = SUM(( \my[6]~DUPLICATE_q\ ) + ( GND ) + ( \Add2~14\ ))
-- \Add2~2\ = CARRY(( \my[6]~DUPLICATE_q\ ) + ( GND ) + ( \Add2~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_my[6]~DUPLICATE_q\,
	cin => \Add2~14\,
	sumout => \Add2~1_sumout\,
	cout => \Add2~2\);

-- Location: FF_X36_Y1_N34
\my[6]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \my[6]~DUPLICATE_q\);

-- Location: LABCELL_X37_Y1_N51
\Add2~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~5_sumout\ = SUM(( \my[7]~DUPLICATE_q\ ) + ( GND ) + ( \Add2~2\ ))
-- \Add2~6\ = CARRY(( \my[7]~DUPLICATE_q\ ) + ( GND ) + ( \Add2~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_my[7]~DUPLICATE_q\,
	cin => \Add2~2\,
	sumout => \Add2~5_sumout\,
	cout => \Add2~6\);

-- Location: FF_X36_Y1_N41
\my[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(7));

-- Location: FF_X36_Y1_N35
\my[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(6));

-- Location: LABCELL_X37_Y1_N54
\Add2~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~9_sumout\ = SUM(( my(8) ) + ( GND ) + ( \Add2~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(8),
	cin => \Add2~6\,
	sumout => \Add2~9_sumout\);

-- Location: FF_X36_Y1_N43
\my[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(8));

-- Location: LABCELL_X36_Y1_N42
\Equal3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~0_combout\ = (!my(7) & (!my(6) & !my(8)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000110000000000000011000000000000001100000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(7),
	datac => ALT_INV_my(6),
	datad => ALT_INV_my(8),
	combout => \Equal3~0_combout\);

-- Location: LABCELL_X37_Y1_N24
\Equal3~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~2_combout\ = ( my(0) & ( \Equal3~0_combout\ & ( (\Equal3~1_combout\ & !my(2)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal3~1_combout\,
	datac => ALT_INV_my(2),
	datae => ALT_INV_my(0),
	dataf => \ALT_INV_Equal3~0_combout\,
	combout => \Equal3~2_combout\);

-- Location: FF_X36_Y1_N20
\my[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal3~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(0));

-- Location: FF_X39_Y1_N4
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
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(9));

-- Location: FF_X37_Y1_N8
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
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(4));

-- Location: LABCELL_X37_Y1_N6
\VGA_R~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~2_combout\ = ( \VGA|Y\(4) & ( my(1) & ( (!\VGA|Y\(3) & (!my(0) & (!mx(6) $ (\VGA|X\(9))))) # (\VGA|Y\(3) & (my(0) & (!mx(6) $ (\VGA|X\(9))))) ) ) ) # ( !\VGA|Y\(4) & ( !my(1) & ( (!\VGA|Y\(3) & (!my(0) & (!mx(6) $ (\VGA|X\(9))))) # (\VGA|Y\(3) & 
-- (my(0) & (!mx(6) $ (\VGA|X\(9))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000010000100001000000000000000000000000000000001000010000100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Y\(3),
	datab => ALT_INV_mx(6),
	datac => ALT_INV_my(0),
	datad => \VGA|ALT_INV_X\(9),
	datae => \VGA|ALT_INV_Y\(4),
	dataf => ALT_INV_my(1),
	combout => \VGA_R~2_combout\);

-- Location: FF_X33_Y1_N11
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
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(4));

-- Location: FF_X33_Y1_N32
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
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(3));

-- Location: FF_X33_Y1_N8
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
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(5));

-- Location: LABCELL_X33_Y1_N6
\VGA_R~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~3_combout\ = ( \VGA|X\(5) & ( mx(2) & ( (!mx(0) & (!\VGA|X\(3) & (!\VGA|X\(4) $ (mx(1))))) # (mx(0) & (\VGA|X\(3) & (!\VGA|X\(4) $ (mx(1))))) ) ) ) # ( !\VGA|X\(5) & ( !mx(2) & ( (!mx(0) & (!\VGA|X\(3) & (!\VGA|X\(4) $ (mx(1))))) # (mx(0) & 
-- (\VGA|X\(3) & (!\VGA|X\(4) $ (mx(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001001000001000000000000000000000000000000001000001001000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(0),
	datab => \VGA|ALT_INV_X\(4),
	datac => ALT_INV_mx(1),
	datad => \VGA|ALT_INV_X\(3),
	datae => \VGA|ALT_INV_X\(5),
	dataf => ALT_INV_mx(2),
	combout => \VGA_R~3_combout\);

-- Location: FF_X36_Y1_N4
\VGA|Y[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount[6]~DUPLICATE_q\,
	sload => VCC,
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(6));

-- Location: FF_X36_Y1_N1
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
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(5));

-- Location: FF_X37_Y1_N2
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
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(7));

-- Location: LABCELL_X37_Y1_N0
\VGA_R~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~1_combout\ = ( \VGA|Y\(7) & ( my(2) & ( (my(4) & (\VGA|Y\(5) & (!\VGA|Y\(6) $ (my(3))))) ) ) ) # ( !\VGA|Y\(7) & ( my(2) & ( (!my(4) & (\VGA|Y\(5) & (!\VGA|Y\(6) $ (my(3))))) ) ) ) # ( \VGA|Y\(7) & ( !my(2) & ( (my(4) & (!\VGA|Y\(5) & (!\VGA|Y\(6) 
-- $ (my(3))))) ) ) ) # ( !\VGA|Y\(7) & ( !my(2) & ( (!my(4) & (!\VGA|Y\(5) & (!\VGA|Y\(6) $ (my(3))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001000000000010000010000000000000000100000100000000001000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(4),
	datab => \VGA|ALT_INV_Y\(6),
	datac => ALT_INV_my(3),
	datad => \VGA|ALT_INV_Y\(5),
	datae => \VGA|ALT_INV_Y\(7),
	dataf => ALT_INV_my(2),
	combout => \VGA_R~1_combout\);

-- Location: FF_X33_Y1_N44
\VGA|X[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|hcount\(6),
	sload => VCC,
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(6));

-- Location: FF_X33_Y1_N17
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
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(7));

-- Location: FF_X33_Y1_N14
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
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|X\(8));

-- Location: LABCELL_X33_Y1_N12
\VGA_R~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~4_combout\ = ( \VGA|X\(8) & ( mx(4) & ( (mx(5) & (\VGA|X\(7) & (!\VGA|X\(6) $ (mx(3))))) ) ) ) # ( !\VGA|X\(8) & ( mx(4) & ( (!mx(5) & (\VGA|X\(7) & (!\VGA|X\(6) $ (mx(3))))) ) ) ) # ( \VGA|X\(8) & ( !mx(4) & ( (mx(5) & (!\VGA|X\(7) & (!\VGA|X\(6) 
-- $ (mx(3))))) ) ) ) # ( !\VGA|X\(8) & ( !mx(4) & ( (!mx(5) & (!\VGA|X\(7) & (!\VGA|X\(6) $ (mx(3))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000010000000000001000010000000000000000100001000000000000100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_X\(6),
	datab => ALT_INV_mx(5),
	datac => ALT_INV_mx(3),
	datad => \VGA|ALT_INV_X\(7),
	datae => \VGA|ALT_INV_X\(8),
	dataf => ALT_INV_mx(4),
	combout => \VGA_R~4_combout\);

-- Location: FF_X33_Y1_N1
\VGA|Y[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA|VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA|vcount\(8),
	sload => VCC,
	ena => \VGA|X[9]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA|Y\(8));

-- Location: MLABCELL_X34_Y1_N30
\VGA_R~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~0_combout\ = ( my(5) & ( !mx(8) & ( (!mx(7) & (\VGA|Y\(8) & !mx(9))) ) ) ) # ( !my(5) & ( !mx(8) & ( (!mx(7) & (!\VGA|Y\(8) & !mx(9))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000001000000010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(7),
	datab => \VGA|ALT_INV_Y\(8),
	datac => ALT_INV_mx(9),
	datae => ALT_INV_my(5),
	dataf => ALT_INV_mx(8),
	combout => \VGA_R~0_combout\);

-- Location: LABCELL_X36_Y1_N24
\VGA_R~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~5_combout\ = ( \VGA_R~4_combout\ & ( \VGA_R~0_combout\ & ( (\VGA_R~2_combout\ & (\VGA_R~3_combout\ & (\VGA_R~1_combout\ & \Equal3~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_VGA_R~2_combout\,
	datab => \ALT_INV_VGA_R~3_combout\,
	datac => \ALT_INV_VGA_R~1_combout\,
	datad => \ALT_INV_Equal3~0_combout\,
	datae => \ALT_INV_VGA_R~4_combout\,
	dataf => \ALT_INV_VGA_R~0_combout\,
	combout => \VGA_R~5_combout\);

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

-- Location: LABCELL_X88_Y4_N0
\VGA_R~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~6_combout\ = ( \SW[7]~input_o\ & ( \VGA_R~5_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_VGA_R~5_combout\,
	dataf => \ALT_INV_SW[7]~input_o\,
	combout => \VGA_R~6_combout\);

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

-- Location: LABCELL_X88_Y4_N39
\VGA_R~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~7_combout\ = ( \SW[8]~input_o\ & ( \VGA_R~5_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \ALT_INV_VGA_R~5_combout\,
	combout => \VGA_R~7_combout\);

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

-- Location: MLABCELL_X82_Y4_N0
\VGA_R~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_R~8_combout\ = ( \VGA_R~5_combout\ & ( \SW[9]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_VGA_R~5_combout\,
	dataf => \ALT_INV_SW[9]~input_o\,
	combout => \VGA_R~8_combout\);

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

-- Location: MLABCELL_X82_Y4_N36
\VGA_G~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_G~0_combout\ = ( \VGA_R~5_combout\ & ( \SW[3]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW[3]~input_o\,
	datae => \ALT_INV_VGA_R~5_combout\,
	combout => \VGA_G~0_combout\);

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

-- Location: MLABCELL_X82_Y4_N45
\VGA_G~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_G~1_combout\ = ( \VGA_R~5_combout\ & ( \SW[4]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW[4]~input_o\,
	datae => \ALT_INV_VGA_R~5_combout\,
	combout => \VGA_G~1_combout\);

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

-- Location: MLABCELL_X82_Y4_N21
\VGA_G~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_G~2_combout\ = ( \VGA_R~5_combout\ & ( \SW[5]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_VGA_R~5_combout\,
	dataf => \ALT_INV_SW[5]~input_o\,
	combout => \VGA_G~2_combout\);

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

-- Location: MLABCELL_X82_Y4_N24
\VGA_G~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_G~3_combout\ = ( \VGA_R~5_combout\ & ( \SW[6]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW[6]~input_o\,
	datae => \ALT_INV_VGA_R~5_combout\,
	combout => \VGA_G~3_combout\);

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

-- Location: LABCELL_X60_Y4_N3
\VGA_B~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_B~0_combout\ = ( \SW[0]~input_o\ & ( \VGA_R~5_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_VGA_R~5_combout\,
	dataf => \ALT_INV_SW[0]~input_o\,
	combout => \VGA_B~0_combout\);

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

-- Location: MLABCELL_X82_Y4_N30
\VGA_B~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_B~1_combout\ = ( \VGA_R~5_combout\ & ( \SW[1]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_VGA_R~5_combout\,
	dataf => \ALT_INV_SW[1]~input_o\,
	combout => \VGA_B~1_combout\);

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

-- Location: MLABCELL_X82_Y4_N9
\VGA_B~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_B~2_combout\ = ( \VGA_R~5_combout\ & ( \SW[2]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_VGA_R~5_combout\,
	dataf => \ALT_INV_SW[2]~input_o\,
	combout => \VGA_B~2_combout\);

-- Location: MLABCELL_X39_Y1_N6
\VGA|process_0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|process_0~0_combout\ = ( \VGA|hcount\(7) & ( (!\VGA|LessThan3~0_combout\ & (!\VGA|vcount\(9) & !\VGA|hcount\(9))) ) ) # ( !\VGA|hcount\(7) & ( (!\VGA|LessThan3~0_combout\ & (!\VGA|vcount\(9) & ((!\VGA|hcount\(8)) # (!\VGA|hcount\(9))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010000000101000001000000010100000000000001010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_LessThan3~0_combout\,
	datab => \VGA|ALT_INV_hcount\(8),
	datac => \VGA|ALT_INV_vcount\(9),
	datad => \VGA|ALT_INV_hcount\(9),
	dataf => \VGA|ALT_INV_hcount\(7),
	combout => \VGA|process_0~0_combout\);

-- Location: FF_X39_Y1_N7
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

-- Location: MLABCELL_X39_Y1_N0
\VGA|Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal2~0_combout\ = ( !\VGA|Add1~25_sumout\ & ( !\VGA|Add1~17_sumout\ & ( (\VGA|Add1~37_sumout\ & (\VGA|Add1~33_sumout\ & (!\VGA|Add1~21_sumout\ & !\VGA|Add1~29_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Add1~37_sumout\,
	datab => \VGA|ALT_INV_Add1~33_sumout\,
	datac => \VGA|ALT_INV_Add1~21_sumout\,
	datad => \VGA|ALT_INV_Add1~29_sumout\,
	datae => \VGA|ALT_INV_Add1~25_sumout\,
	dataf => \VGA|ALT_INV_Add1~17_sumout\,
	combout => \VGA|Equal2~0_combout\);

-- Location: LABCELL_X40_Y1_N33
\VGA|VGA_HS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|VGA_HS~0_combout\ = ( \VGA|VGA_HS~q\ & ( \VGA|Equal2~0_combout\ & ( (!\VGA|hcount~1_combout\) # (((!\VGA|Add1~5_sumout\) # (!\VGA|hcount~0_combout\)) # (\VGA|hcount~2_combout\)) ) ) ) # ( !\VGA|VGA_HS~q\ & ( \VGA|Equal2~0_combout\ & ( 
-- (\VGA|hcount~1_combout\ & (!\VGA|hcount~2_combout\ & (!\VGA|Add1~5_sumout\ & !\VGA|hcount~0_combout\))) ) ) ) # ( \VGA|VGA_HS~q\ & ( !\VGA|Equal2~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111101000000000000001111111111111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_hcount~1_combout\,
	datab => \VGA|ALT_INV_hcount~2_combout\,
	datac => \VGA|ALT_INV_Add1~5_sumout\,
	datad => \VGA|ALT_INV_hcount~0_combout\,
	datae => \VGA|ALT_INV_VGA_HS~q\,
	dataf => \VGA|ALT_INV_Equal2~0_combout\,
	combout => \VGA|VGA_HS~0_combout\);

-- Location: FF_X40_Y1_N34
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

-- Location: LABCELL_X36_Y1_N51
\VGA|Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal0~2_combout\ = ( \VGA|Equal0~1_combout\ & ( \VGA|Equal0~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA|ALT_INV_Equal0~0_combout\,
	dataf => \VGA|ALT_INV_Equal0~1_combout\,
	combout => \VGA|Equal0~2_combout\);

-- Location: LABCELL_X36_Y1_N18
\VGA|Equal4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal4~1_combout\ = ( \VGA|vcount\(5) & ( \VGA|Add0~21_sumout\ & ( (!\VGA|Equal0~2_combout\ & (!\VGA|vcount~5_combout\ & !\VGA|vcount\(4))) ) ) ) # ( \VGA|vcount\(5) & ( !\VGA|Add0~21_sumout\ & ( (!\VGA|vcount~5_combout\ & ((!\VGA|Equal0~2_combout\ & 
-- ((!\VGA|vcount\(4)))) # (\VGA|Equal0~2_combout\ & (\VGA|Add0~17_sumout\)))) ) ) ) # ( !\VGA|vcount\(5) & ( !\VGA|Add0~21_sumout\ & ( (\VGA|Equal0~2_combout\ & (\VGA|Add0~17_sumout\ & !\VGA|vcount~5_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000010000101100000001000000000000000000001010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Equal0~2_combout\,
	datab => \VGA|ALT_INV_Add0~17_sumout\,
	datac => \VGA|ALT_INV_vcount~5_combout\,
	datad => \VGA|ALT_INV_vcount\(4),
	datae => \VGA|ALT_INV_vcount\(5),
	dataf => \VGA|ALT_INV_Add0~21_sumout\,
	combout => \VGA|Equal4~1_combout\);

-- Location: MLABCELL_X34_Y1_N39
\VGA|vcount~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|vcount~4_combout\ = ( \VGA|vcount~1_combout\ & ( \VGA|vcount~2_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA|ALT_INV_vcount~2_combout\,
	dataf => \VGA|ALT_INV_vcount~1_combout\,
	combout => \VGA|vcount~4_combout\);

-- Location: MLABCELL_X34_Y1_N42
\VGA|Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal4~0_combout\ = ( \VGA|vcount\(8) & ( \VGA|Equal0~2_combout\ & ( (\VGA|Add0~9_sumout\ & ((!\VGA|Add0~13_sumout\) # (\VGA|vcount~4_combout\))) ) ) ) # ( !\VGA|vcount\(8) & ( \VGA|Equal0~2_combout\ & ( (\VGA|Add0~9_sumout\ & 
-- ((!\VGA|Add0~13_sumout\) # (\VGA|vcount~4_combout\))) ) ) ) # ( \VGA|vcount\(8) & ( !\VGA|Equal0~2_combout\ & ( !\VGA|vcount\(9) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000001000100010101010100010001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Add0~9_sumout\,
	datab => \VGA|ALT_INV_Add0~13_sumout\,
	datac => \VGA|ALT_INV_vcount\(9),
	datad => \VGA|ALT_INV_vcount~4_combout\,
	datae => \VGA|ALT_INV_vcount\(8),
	dataf => \VGA|ALT_INV_Equal0~2_combout\,
	combout => \VGA|Equal4~0_combout\);

-- Location: LABCELL_X36_Y1_N36
\VGA|Equal4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|Equal4~2_combout\ = ( \VGA|Equal0~2_combout\ & ( \VGA|vcount~6_combout\ & ( (\VGA|Add0~33_sumout\ & \VGA|Add0~29_sumout\) ) ) ) # ( !\VGA|Equal0~2_combout\ & ( \VGA|vcount~6_combout\ & ( (\VGA|vcount\(6) & \VGA|vcount\(7)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000011110001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_Add0~33_sumout\,
	datab => \VGA|ALT_INV_Add0~29_sumout\,
	datac => \VGA|ALT_INV_vcount\(6),
	datad => \VGA|ALT_INV_vcount\(7),
	datae => \VGA|ALT_INV_Equal0~2_combout\,
	dataf => \VGA|ALT_INV_vcount~6_combout\,
	combout => \VGA|Equal4~2_combout\);

-- Location: LABCELL_X37_Y1_N15
\VGA|VGA_VS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA|VGA_VS~0_combout\ = ( \VGA|VGA_VS~q\ & ( \VGA|Equal4~2_combout\ & ( ((!\VGA|Equal4~1_combout\) # ((!\VGA|vcount~3_combout\) # (!\VGA|Equal4~0_combout\))) # (\VGA|vcount~0_combout\) ) ) ) # ( !\VGA|VGA_VS~q\ & ( \VGA|Equal4~2_combout\ & ( 
-- (\VGA|vcount~0_combout\ & (\VGA|Equal4~1_combout\ & (!\VGA|vcount~3_combout\ & \VGA|Equal4~0_combout\))) ) ) ) # ( \VGA|VGA_VS~q\ & ( !\VGA|Equal4~2_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000100001111111111111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA|ALT_INV_vcount~0_combout\,
	datab => \VGA|ALT_INV_Equal4~1_combout\,
	datac => \VGA|ALT_INV_vcount~3_combout\,
	datad => \VGA|ALT_INV_Equal4~0_combout\,
	datae => \VGA|ALT_INV_VGA_VS~q\,
	dataf => \VGA|ALT_INV_Equal4~2_combout\,
	combout => \VGA|VGA_VS~0_combout\);

-- Location: FF_X37_Y1_N16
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

-- Location: LABCELL_X56_Y19_N0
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


