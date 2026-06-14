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

-- DATE "09/30/2022 00:27:32"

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

ENTITY 	XGA_test IS
    PORT (
	CLOCK_50M : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	XGA_R : OUT std_logic_vector(7 DOWNTO 0);
	XGA_G : OUT std_logic_vector(7 DOWNTO 0);
	XGA_B : OUT std_logic_vector(7 DOWNTO 0);
	XGA_PCLK : BUFFER std_logic;
	XGA_BLANK : OUT std_logic;
	XGA_HS : OUT std_logic;
	XGA_VS : OUT std_logic
	);
END XGA_test;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_R[0]	=>  Location: PIN_AK29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_R[1]	=>  Location: PIN_AK28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_R[2]	=>  Location: PIN_AK27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_R[3]	=>  Location: PIN_AJ27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_R[4]	=>  Location: PIN_AH27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_R[5]	=>  Location: PIN_AF26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_R[6]	=>  Location: PIN_AG26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_R[7]	=>  Location: PIN_AJ26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_G[0]	=>  Location: PIN_AK26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_G[1]	=>  Location: PIN_AJ25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_G[2]	=>  Location: PIN_AH25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_G[3]	=>  Location: PIN_AK24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_G[4]	=>  Location: PIN_AJ24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_G[5]	=>  Location: PIN_AH24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_G[6]	=>  Location: PIN_AK23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_G[7]	=>  Location: PIN_AH23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_B[0]	=>  Location: PIN_AJ21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_B[1]	=>  Location: PIN_AJ20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_B[2]	=>  Location: PIN_AH20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_B[3]	=>  Location: PIN_AJ19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_B[4]	=>  Location: PIN_AH19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_B[5]	=>  Location: PIN_AJ17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_B[6]	=>  Location: PIN_AJ16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_B[7]	=>  Location: PIN_AK16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_PCLK	=>  Location: PIN_AK21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_BLANK	=>  Location: PIN_AK22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_HS	=>  Location: PIN_AK19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XGA_VS	=>  Location: PIN_AK18,	 I/O Standard: 2.5 V,	 Current Strength: Default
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


ARCHITECTURE structure OF XGA_test IS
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
SIGNAL ww_XGA_R : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_XGA_G : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_XGA_B : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_XGA_PCLK : std_logic;
SIGNAL ww_XGA_BLANK : std_logic;
SIGNAL ww_XGA_HS : std_logic;
SIGNAL ww_XGA_VS : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \CLOCK_50M~inputCLKENA0_outclk\ : std_logic;
SIGNAL \Add0~81_sumout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \Add0~6\ : std_logic;
SIGNAL \Add0~1_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[16]~q\ : std_logic;
SIGNAL \Add0~2\ : std_logic;
SIGNAL \Add0~45_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[17]~q\ : std_logic;
SIGNAL \Add0~46\ : std_logic;
SIGNAL \Add0~41_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[18]~q\ : std_logic;
SIGNAL \Add0~42\ : std_logic;
SIGNAL \Add0~49_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[19]~q\ : std_logic;
SIGNAL \Add0~50\ : std_logic;
SIGNAL \Add0~53_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[20]~q\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \move_clock:loopcount[9]~q\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \move_clock:loopcount[0]~q\ : std_logic;
SIGNAL \Add0~82\ : std_logic;
SIGNAL \Add0~77_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[1]~q\ : std_logic;
SIGNAL \Add0~78\ : std_logic;
SIGNAL \Add0~73_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[2]~q\ : std_logic;
SIGNAL \Add0~74\ : std_logic;
SIGNAL \Add0~69_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[3]~q\ : std_logic;
SIGNAL \Add0~70\ : std_logic;
SIGNAL \Add0~65_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[4]~q\ : std_logic;
SIGNAL \Add0~66\ : std_logic;
SIGNAL \Add0~61_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[5]~q\ : std_logic;
SIGNAL \Add0~62\ : std_logic;
SIGNAL \Add0~57_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[6]~q\ : std_logic;
SIGNAL \Add0~58\ : std_logic;
SIGNAL \Add0~13_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[7]~q\ : std_logic;
SIGNAL \Add0~14\ : std_logic;
SIGNAL \Add0~21_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[8]~q\ : std_logic;
SIGNAL \Add0~22\ : std_logic;
SIGNAL \Add0~17_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~18\ : std_logic;
SIGNAL \Add0~9_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[10]~q\ : std_logic;
SIGNAL \Add0~10\ : std_logic;
SIGNAL \Add0~37_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[11]~q\ : std_logic;
SIGNAL \Add0~38\ : std_logic;
SIGNAL \Add0~33_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[12]~q\ : std_logic;
SIGNAL \Add0~34\ : std_logic;
SIGNAL \Add0~29_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[13]~q\ : std_logic;
SIGNAL \Add0~30\ : std_logic;
SIGNAL \Add0~25_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[14]~q\ : std_logic;
SIGNAL \Add0~26\ : std_logic;
SIGNAL \Add0~5_sumout\ : std_logic;
SIGNAL \move_clock:loopcount[15]~q\ : std_logic;
SIGNAL \mclock~0_combout\ : std_logic;
SIGNAL \mclock~q\ : std_logic;
SIGNAL \Add2~37_sumout\ : std_logic;
SIGNAL \Add2~38\ : std_logic;
SIGNAL \Add2~25_sumout\ : std_logic;
SIGNAL \Add2~26\ : std_logic;
SIGNAL \Add2~29_sumout\ : std_logic;
SIGNAL \my[2]~feeder_combout\ : std_logic;
SIGNAL \Add2~30\ : std_logic;
SIGNAL \Add2~33_sumout\ : std_logic;
SIGNAL \my[3]~feeder_combout\ : std_logic;
SIGNAL \Add2~34\ : std_logic;
SIGNAL \Add2~13_sumout\ : std_logic;
SIGNAL \my[4]~feeder_combout\ : std_logic;
SIGNAL \Add2~14\ : std_logic;
SIGNAL \Add2~18\ : std_logic;
SIGNAL \Add2~21_sumout\ : std_logic;
SIGNAL \Add2~22\ : std_logic;
SIGNAL \Add2~1_sumout\ : std_logic;
SIGNAL \Add2~2\ : std_logic;
SIGNAL \Add2~5_sumout\ : std_logic;
SIGNAL \my[8]~feeder_combout\ : std_logic;
SIGNAL \Add2~6\ : std_logic;
SIGNAL \Add2~9_sumout\ : std_logic;
SIGNAL \LessThan2~0_combout\ : std_logic;
SIGNAL \Add2~17_sumout\ : std_logic;
SIGNAL \my[5]~DUPLICATE_q\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ : std_logic;
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\ : std_logic;
SIGNAL \XGA_Interface|Add1~1_sumout\ : std_logic;
SIGNAL \XGA_Interface|Add0~5_sumout\ : std_logic;
SIGNAL \XGA_Interface|Add0~30\ : std_logic;
SIGNAL \XGA_Interface|Add0~33_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[4]~q\ : std_logic;
SIGNAL \XGA_Interface|Add0~34\ : std_logic;
SIGNAL \XGA_Interface|Add0~37_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[5]~q\ : std_logic;
SIGNAL \XGA_Interface|Add0~38\ : std_logic;
SIGNAL \XGA_Interface|Add0~17_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[6]~q\ : std_logic;
SIGNAL \XGA_Interface|Add0~18\ : std_logic;
SIGNAL \XGA_Interface|Add0~41_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[7]~q\ : std_logic;
SIGNAL \XGA_Interface|Add0~42\ : std_logic;
SIGNAL \XGA_Interface|Add0~21_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[8]~q\ : std_logic;
SIGNAL \XGA_Interface|Add0~22\ : std_logic;
SIGNAL \XGA_Interface|Add0~25_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[9]~q\ : std_logic;
SIGNAL \XGA_Interface|Add0~26\ : std_logic;
SIGNAL \XGA_Interface|Add0~1_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[10]~q\ : std_logic;
SIGNAL \XGA_Interface|LessThan4~2_combout\ : std_logic;
SIGNAL \XGA_Interface|LessThan4~0_combout\ : std_logic;
SIGNAL \XGA_Interface|LessThan4~3_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[0]~q\ : std_logic;
SIGNAL \XGA_Interface|Add0~6\ : std_logic;
SIGNAL \XGA_Interface|Add0~9_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[1]~q\ : std_logic;
SIGNAL \XGA_Interface|Add0~10\ : std_logic;
SIGNAL \XGA_Interface|Add0~13_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[2]~q\ : std_logic;
SIGNAL \XGA_Interface|Add0~14\ : std_logic;
SIGNAL \XGA_Interface|Add0~29_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[3]~DUPLICATE_q\ : std_logic;
SIGNAL \XGA_Interface|LessThan4~1_combout\ : std_logic;
SIGNAL \XGA_Interface|Add1~10\ : std_logic;
SIGNAL \XGA_Interface|Add1~13_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:vcount[5]~q\ : std_logic;
SIGNAL \XGA_Interface|Add1~14\ : std_logic;
SIGNAL \XGA_Interface|Add1~17_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:vcount[6]~q\ : std_logic;
SIGNAL \XGA_Interface|Add1~18\ : std_logic;
SIGNAL \XGA_Interface|Add1~21_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:vcount[7]~q\ : std_logic;
SIGNAL \XGA_Interface|vcount~1_combout\ : std_logic;
SIGNAL \XGA_Interface|Add1~22\ : std_logic;
SIGNAL \XGA_Interface|Add1~25_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:vcount[8]~q\ : std_logic;
SIGNAL \XGA_Interface|Add1~26\ : std_logic;
SIGNAL \XGA_Interface|Add1~29_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:vcount[9]~q\ : std_logic;
SIGNAL \XGA_Interface|LessThan3~0_combout\ : std_logic;
SIGNAL \XGA_Interface|vcount~0_combout\ : std_logic;
SIGNAL \XGA_Interface|vcount~2_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:vcount[0]~q\ : std_logic;
SIGNAL \XGA_Interface|Add1~2\ : std_logic;
SIGNAL \XGA_Interface|Add1~33_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:vcount[1]~q\ : std_logic;
SIGNAL \XGA_Interface|Add1~34\ : std_logic;
SIGNAL \XGA_Interface|Add1~5_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:vcount[2]~q\ : std_logic;
SIGNAL \XGA_Interface|Add1~6\ : std_logic;
SIGNAL \XGA_Interface|Add1~37_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:vcount[3]~q\ : std_logic;
SIGNAL \XGA_Interface|Add1~38\ : std_logic;
SIGNAL \XGA_Interface|Add1~9_sumout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:vcount[4]~q\ : std_logic;
SIGNAL \XGA_Interface|X[10]~0_combout\ : std_logic;
SIGNAL \XGA_R~1_combout\ : std_logic;
SIGNAL \my[9]~DUPLICATE_q\ : std_logic;
SIGNAL \my[8]~DUPLICATE_q\ : std_logic;
SIGNAL \my[7]~DUPLICATE_q\ : std_logic;
SIGNAL \XGA_R~0_combout\ : std_logic;
SIGNAL \XGA_R~2_combout\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~41_sumout\ : std_logic;
SIGNAL \Add1~42\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \Add1~14\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \Add1~2\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \mx[9]~DUPLICATE_q\ : std_logic;
SIGNAL \XGA_Interface|X[9]~feeder_combout\ : std_logic;
SIGNAL \XGA_R~3_combout\ : std_logic;
SIGNAL \XGA_Interface|X[6]~feeder_combout\ : std_logic;
SIGNAL \XGA_R~4_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver:hcount[3]~q\ : std_logic;
SIGNAL \XGA_R~6_combout\ : std_logic;
SIGNAL \XGA_R~5_combout\ : std_logic;
SIGNAL \XGA_R~7_combout\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \XGA_R~8_combout\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \XGA_R~9_combout\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \XGA_R~10_combout\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \XGA_G~0_combout\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \XGA_G~1_combout\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \XGA_G~2_combout\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \XGA_G~3_combout\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \XGA_B~0_combout\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \XGA_B~1_combout\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \XGA_B~2_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_driver~0_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_BLANK~q\ : std_logic;
SIGNAL \XGA_Interface|XGA_HS~0_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_HS~2_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_HS~3_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_HS~1_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_HS~4_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_HS~q\ : std_logic;
SIGNAL \XGA_Interface|XGA_VS~3_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_VS~5_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_VS~6_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_VS~0_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_VS~2_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_VS~4_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_VS~1_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_VS~7_combout\ : std_logic;
SIGNAL \XGA_Interface|XGA_VS~q\ : std_logic;
SIGNAL my : std_logic_vector(9 DOWNTO 0);
SIGNAL mx : std_logic_vector(10 DOWNTO 0);
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|fboutclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \XGA_Interface|Y\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \XGA_Interface|X\ : std_logic_vector(10 DOWNTO 0);
SIGNAL \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \ALT_INV_move_clock:loopcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_mx[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_my[5]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_my[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_my[8]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_my[7]~DUPLICATE_q\ : std_logic;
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
SIGNAL \ALT_INV_LessThan0~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~0_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_VS~6_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_VS~5_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_VS~4_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_VS~3_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_VS~2_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_vcount~2_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_vcount~1_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_vcount~0_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_LessThan3~0_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_LessThan4~3_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_VS~1_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_VS~0_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_HS~3_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_HS~2_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_HS~1_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_HS~0_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_LessThan4~2_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_LessThan4~1_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_LessThan4~0_combout\ : std_logic;
SIGNAL \ALT_INV_mclock~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_VS~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_HS~q\ : std_logic;
SIGNAL \ALT_INV_XGA_R~7_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_R~6_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_X\ : std_logic_vector(10 DOWNTO 0);
SIGNAL \ALT_INV_XGA_R~5_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_R~4_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_R~3_combout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Y\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \ALT_INV_XGA_R~2_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_R~1_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_R~0_combout\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[20]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[19]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[17]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[18]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[11]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[12]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[13]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[14]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[10]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[15]~q\ : std_logic;
SIGNAL \ALT_INV_move_clock:loopcount[16]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add1~37_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add1~33_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add1~29_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add1~25_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add1~21_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add1~17_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add1~13_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add1~9_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add1~5_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add1~1_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~41_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~37_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~33_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~29_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~25_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~17_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~13_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~9_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~5_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_Add0~1_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[4]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[2]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[1]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[0]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[8]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[7]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[6]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[5]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:vcount[0]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_Add2~33_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:vcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_Add2~29_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:vcount[2]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:vcount[1]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:vcount[6]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:vcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_Add2~13_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:vcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_Add2~5_sumout\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:vcount[8]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:vcount[9]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:hcount[10]~q\ : std_logic;
SIGNAL \XGA_Interface|ALT_INV_XGA_driver:vcount[7]~q\ : std_logic;
SIGNAL ALT_INV_mx : std_logic_vector(10 DOWNTO 0);
SIGNAL ALT_INV_my : std_logic_vector(9 DOWNTO 0);

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_KEY <= KEY;
ww_SW <= SW;
XGA_R <= ww_XGA_R;
XGA_G <= ww_XGA_G;
XGA_B <= ww_XGA_B;
XGA_PCLK <= ww_XGA_PCLK;
XGA_BLANK <= ww_XGA_BLANK;
XGA_HS <= ww_XGA_HS;
XGA_VS <= ww_XGA_VS;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(0);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(1);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(2);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(3);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(4);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(5);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(6);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(7);

\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(0);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(1);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(2);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(3);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(4);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(5);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(6);
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(7);

\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ <= (gnd & gnd & gnd & \CLOCK_50M~input_o\);

\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ <= (\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ & 
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ & \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ & 
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ & \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ & 
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ & \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ & 
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\);

\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ <= \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\(6);

\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ <= (\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ & 
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ & \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ & 
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ & \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ & 
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ & \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ & 
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\);
\ALT_INV_move_clock:loopcount[9]~DUPLICATE_q\ <= NOT \move_clock:loopcount[9]~DUPLICATE_q\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[3]~DUPLICATE_q\ <= NOT \XGA_Interface|XGA_driver:hcount[3]~DUPLICATE_q\;
\ALT_INV_mx[9]~DUPLICATE_q\ <= NOT \mx[9]~DUPLICATE_q\;
\ALT_INV_my[5]~DUPLICATE_q\ <= NOT \my[5]~DUPLICATE_q\;
\ALT_INV_my[9]~DUPLICATE_q\ <= NOT \my[9]~DUPLICATE_q\;
\ALT_INV_my[8]~DUPLICATE_q\ <= NOT \my[8]~DUPLICATE_q\;
\ALT_INV_my[7]~DUPLICATE_q\ <= NOT \my[7]~DUPLICATE_q\;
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
\ALT_INV_LessThan0~2_combout\ <= NOT \LessThan0~2_combout\;
\ALT_INV_LessThan0~1_combout\ <= NOT \LessThan0~1_combout\;
\ALT_INV_LessThan0~0_combout\ <= NOT \LessThan0~0_combout\;
\XGA_Interface|ALT_INV_XGA_VS~6_combout\ <= NOT \XGA_Interface|XGA_VS~6_combout\;
\XGA_Interface|ALT_INV_XGA_VS~5_combout\ <= NOT \XGA_Interface|XGA_VS~5_combout\;
\XGA_Interface|ALT_INV_XGA_VS~4_combout\ <= NOT \XGA_Interface|XGA_VS~4_combout\;
\XGA_Interface|ALT_INV_XGA_VS~3_combout\ <= NOT \XGA_Interface|XGA_VS~3_combout\;
\XGA_Interface|ALT_INV_XGA_VS~2_combout\ <= NOT \XGA_Interface|XGA_VS~2_combout\;
\XGA_Interface|ALT_INV_vcount~2_combout\ <= NOT \XGA_Interface|vcount~2_combout\;
\XGA_Interface|ALT_INV_vcount~1_combout\ <= NOT \XGA_Interface|vcount~1_combout\;
\XGA_Interface|ALT_INV_vcount~0_combout\ <= NOT \XGA_Interface|vcount~0_combout\;
\XGA_Interface|ALT_INV_LessThan3~0_combout\ <= NOT \XGA_Interface|LessThan3~0_combout\;
\XGA_Interface|ALT_INV_LessThan4~3_combout\ <= NOT \XGA_Interface|LessThan4~3_combout\;
\XGA_Interface|ALT_INV_XGA_VS~1_combout\ <= NOT \XGA_Interface|XGA_VS~1_combout\;
\XGA_Interface|ALT_INV_XGA_VS~0_combout\ <= NOT \XGA_Interface|XGA_VS~0_combout\;
\XGA_Interface|ALT_INV_XGA_HS~3_combout\ <= NOT \XGA_Interface|XGA_HS~3_combout\;
\XGA_Interface|ALT_INV_XGA_HS~2_combout\ <= NOT \XGA_Interface|XGA_HS~2_combout\;
\XGA_Interface|ALT_INV_XGA_HS~1_combout\ <= NOT \XGA_Interface|XGA_HS~1_combout\;
\XGA_Interface|ALT_INV_XGA_HS~0_combout\ <= NOT \XGA_Interface|XGA_HS~0_combout\;
\XGA_Interface|ALT_INV_LessThan4~2_combout\ <= NOT \XGA_Interface|LessThan4~2_combout\;
\XGA_Interface|ALT_INV_LessThan4~1_combout\ <= NOT \XGA_Interface|LessThan4~1_combout\;
\XGA_Interface|ALT_INV_LessThan4~0_combout\ <= NOT \XGA_Interface|LessThan4~0_combout\;
\ALT_INV_mclock~q\ <= NOT \mclock~q\;
\XGA_Interface|ALT_INV_XGA_VS~q\ <= NOT \XGA_Interface|XGA_VS~q\;
\XGA_Interface|ALT_INV_XGA_HS~q\ <= NOT \XGA_Interface|XGA_HS~q\;
\ALT_INV_XGA_R~7_combout\ <= NOT \XGA_R~7_combout\;
\ALT_INV_XGA_R~6_combout\ <= NOT \XGA_R~6_combout\;
\XGA_Interface|ALT_INV_X\(4) <= NOT \XGA_Interface|X\(4);
\XGA_Interface|ALT_INV_X\(3) <= NOT \XGA_Interface|X\(3);
\ALT_INV_XGA_R~5_combout\ <= NOT \XGA_R~5_combout\;
\XGA_Interface|ALT_INV_X\(2) <= NOT \XGA_Interface|X\(2);
\XGA_Interface|ALT_INV_X\(1) <= NOT \XGA_Interface|X\(1);
\XGA_Interface|ALT_INV_X\(0) <= NOT \XGA_Interface|X\(0);
\ALT_INV_XGA_R~4_combout\ <= NOT \XGA_R~4_combout\;
\XGA_Interface|ALT_INV_X\(8) <= NOT \XGA_Interface|X\(8);
\XGA_Interface|ALT_INV_X\(7) <= NOT \XGA_Interface|X\(7);
\XGA_Interface|ALT_INV_X\(6) <= NOT \XGA_Interface|X\(6);
\XGA_Interface|ALT_INV_X\(5) <= NOT \XGA_Interface|X\(5);
\ALT_INV_XGA_R~3_combout\ <= NOT \XGA_R~3_combout\;
\XGA_Interface|ALT_INV_Y\(0) <= NOT \XGA_Interface|Y\(0);
\XGA_Interface|ALT_INV_X\(10) <= NOT \XGA_Interface|X\(10);
\XGA_Interface|ALT_INV_X\(9) <= NOT \XGA_Interface|X\(9);
\ALT_INV_XGA_R~2_combout\ <= NOT \XGA_R~2_combout\;
\XGA_Interface|ALT_INV_Y\(3) <= NOT \XGA_Interface|Y\(3);
\XGA_Interface|ALT_INV_Y\(2) <= NOT \XGA_Interface|Y\(2);
\XGA_Interface|ALT_INV_Y\(1) <= NOT \XGA_Interface|Y\(1);
\ALT_INV_XGA_R~1_combout\ <= NOT \XGA_R~1_combout\;
\XGA_Interface|ALT_INV_Y\(6) <= NOT \XGA_Interface|Y\(6);
\XGA_Interface|ALT_INV_Y\(5) <= NOT \XGA_Interface|Y\(5);
\XGA_Interface|ALT_INV_Y\(4) <= NOT \XGA_Interface|Y\(4);
\ALT_INV_XGA_R~0_combout\ <= NOT \XGA_R~0_combout\;
\XGA_Interface|ALT_INV_Y\(9) <= NOT \XGA_Interface|Y\(9);
\XGA_Interface|ALT_INV_Y\(8) <= NOT \XGA_Interface|Y\(8);
\XGA_Interface|ALT_INV_Y\(7) <= NOT \XGA_Interface|Y\(7);
\ALT_INV_move_clock:loopcount[0]~q\ <= NOT \move_clock:loopcount[0]~q\;
\ALT_INV_move_clock:loopcount[1]~q\ <= NOT \move_clock:loopcount[1]~q\;
\ALT_INV_move_clock:loopcount[2]~q\ <= NOT \move_clock:loopcount[2]~q\;
\ALT_INV_move_clock:loopcount[3]~q\ <= NOT \move_clock:loopcount[3]~q\;
\ALT_INV_move_clock:loopcount[4]~q\ <= NOT \move_clock:loopcount[4]~q\;
\ALT_INV_move_clock:loopcount[5]~q\ <= NOT \move_clock:loopcount[5]~q\;
\ALT_INV_move_clock:loopcount[6]~q\ <= NOT \move_clock:loopcount[6]~q\;
\ALT_INV_move_clock:loopcount[20]~q\ <= NOT \move_clock:loopcount[20]~q\;
\ALT_INV_move_clock:loopcount[19]~q\ <= NOT \move_clock:loopcount[19]~q\;
\ALT_INV_move_clock:loopcount[17]~q\ <= NOT \move_clock:loopcount[17]~q\;
\ALT_INV_move_clock:loopcount[18]~q\ <= NOT \move_clock:loopcount[18]~q\;
\ALT_INV_move_clock:loopcount[11]~q\ <= NOT \move_clock:loopcount[11]~q\;
\ALT_INV_move_clock:loopcount[12]~q\ <= NOT \move_clock:loopcount[12]~q\;
\ALT_INV_move_clock:loopcount[13]~q\ <= NOT \move_clock:loopcount[13]~q\;
\ALT_INV_move_clock:loopcount[14]~q\ <= NOT \move_clock:loopcount[14]~q\;
\ALT_INV_move_clock:loopcount[8]~q\ <= NOT \move_clock:loopcount[8]~q\;
\ALT_INV_move_clock:loopcount[9]~q\ <= NOT \move_clock:loopcount[9]~q\;
\ALT_INV_move_clock:loopcount[7]~q\ <= NOT \move_clock:loopcount[7]~q\;
\ALT_INV_move_clock:loopcount[10]~q\ <= NOT \move_clock:loopcount[10]~q\;
\ALT_INV_move_clock:loopcount[15]~q\ <= NOT \move_clock:loopcount[15]~q\;
\ALT_INV_move_clock:loopcount[16]~q\ <= NOT \move_clock:loopcount[16]~q\;
\XGA_Interface|ALT_INV_Add1~37_sumout\ <= NOT \XGA_Interface|Add1~37_sumout\;
\XGA_Interface|ALT_INV_Add1~33_sumout\ <= NOT \XGA_Interface|Add1~33_sumout\;
\XGA_Interface|ALT_INV_Add1~29_sumout\ <= NOT \XGA_Interface|Add1~29_sumout\;
\XGA_Interface|ALT_INV_Add1~25_sumout\ <= NOT \XGA_Interface|Add1~25_sumout\;
\XGA_Interface|ALT_INV_Add1~21_sumout\ <= NOT \XGA_Interface|Add1~21_sumout\;
\XGA_Interface|ALT_INV_Add1~17_sumout\ <= NOT \XGA_Interface|Add1~17_sumout\;
\XGA_Interface|ALT_INV_Add1~13_sumout\ <= NOT \XGA_Interface|Add1~13_sumout\;
\XGA_Interface|ALT_INV_Add1~9_sumout\ <= NOT \XGA_Interface|Add1~9_sumout\;
\XGA_Interface|ALT_INV_Add1~5_sumout\ <= NOT \XGA_Interface|Add1~5_sumout\;
\XGA_Interface|ALT_INV_Add1~1_sumout\ <= NOT \XGA_Interface|Add1~1_sumout\;
\XGA_Interface|ALT_INV_Add0~41_sumout\ <= NOT \XGA_Interface|Add0~41_sumout\;
\XGA_Interface|ALT_INV_Add0~37_sumout\ <= NOT \XGA_Interface|Add0~37_sumout\;
\XGA_Interface|ALT_INV_Add0~33_sumout\ <= NOT \XGA_Interface|Add0~33_sumout\;
\XGA_Interface|ALT_INV_Add0~29_sumout\ <= NOT \XGA_Interface|Add0~29_sumout\;
\XGA_Interface|ALT_INV_Add0~25_sumout\ <= NOT \XGA_Interface|Add0~25_sumout\;
\XGA_Interface|ALT_INV_Add0~21_sumout\ <= NOT \XGA_Interface|Add0~21_sumout\;
\XGA_Interface|ALT_INV_Add0~17_sumout\ <= NOT \XGA_Interface|Add0~17_sumout\;
\XGA_Interface|ALT_INV_Add0~13_sumout\ <= NOT \XGA_Interface|Add0~13_sumout\;
\XGA_Interface|ALT_INV_Add0~9_sumout\ <= NOT \XGA_Interface|Add0~9_sumout\;
\XGA_Interface|ALT_INV_Add0~5_sumout\ <= NOT \XGA_Interface|Add0~5_sumout\;
\XGA_Interface|ALT_INV_Add0~1_sumout\ <= NOT \XGA_Interface|Add0~1_sumout\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[4]~q\ <= NOT \XGA_Interface|XGA_driver:hcount[4]~q\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[2]~q\ <= NOT \XGA_Interface|XGA_driver:hcount[2]~q\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[1]~q\ <= NOT \XGA_Interface|XGA_driver:hcount[1]~q\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[0]~q\ <= NOT \XGA_Interface|XGA_driver:hcount[0]~q\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[8]~q\ <= NOT \XGA_Interface|XGA_driver:hcount[8]~q\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[7]~q\ <= NOT \XGA_Interface|XGA_driver:hcount[7]~q\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[6]~q\ <= NOT \XGA_Interface|XGA_driver:hcount[6]~q\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[5]~q\ <= NOT \XGA_Interface|XGA_driver:hcount[5]~q\;
\XGA_Interface|ALT_INV_XGA_driver:vcount[0]~q\ <= NOT \XGA_Interface|XGA_driver:vcount[0]~q\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[9]~q\ <= NOT \XGA_Interface|XGA_driver:hcount[9]~q\;
\ALT_INV_Add2~33_sumout\ <= NOT \Add2~33_sumout\;
\XGA_Interface|ALT_INV_XGA_driver:vcount[3]~q\ <= NOT \XGA_Interface|XGA_driver:vcount[3]~q\;
\ALT_INV_Add2~29_sumout\ <= NOT \Add2~29_sumout\;
\XGA_Interface|ALT_INV_XGA_driver:vcount[2]~q\ <= NOT \XGA_Interface|XGA_driver:vcount[2]~q\;
\XGA_Interface|ALT_INV_XGA_driver:vcount[1]~q\ <= NOT \XGA_Interface|XGA_driver:vcount[1]~q\;
\XGA_Interface|ALT_INV_XGA_driver:vcount[6]~q\ <= NOT \XGA_Interface|XGA_driver:vcount[6]~q\;
\XGA_Interface|ALT_INV_XGA_driver:vcount[5]~q\ <= NOT \XGA_Interface|XGA_driver:vcount[5]~q\;
\ALT_INV_Add2~13_sumout\ <= NOT \Add2~13_sumout\;
\XGA_Interface|ALT_INV_XGA_driver:vcount[4]~q\ <= NOT \XGA_Interface|XGA_driver:vcount[4]~q\;
\ALT_INV_Add2~5_sumout\ <= NOT \Add2~5_sumout\;
\XGA_Interface|ALT_INV_XGA_driver:vcount[8]~q\ <= NOT \XGA_Interface|XGA_driver:vcount[8]~q\;
\XGA_Interface|ALT_INV_XGA_driver:vcount[9]~q\ <= NOT \XGA_Interface|XGA_driver:vcount[9]~q\;
\XGA_Interface|ALT_INV_XGA_driver:hcount[10]~q\ <= NOT \XGA_Interface|XGA_driver:hcount[10]~q\;
\XGA_Interface|ALT_INV_XGA_driver:vcount[7]~q\ <= NOT \XGA_Interface|XGA_driver:vcount[7]~q\;
ALT_INV_mx(4) <= NOT mx(4);
ALT_INV_mx(3) <= NOT mx(3);
ALT_INV_mx(2) <= NOT mx(2);
ALT_INV_mx(1) <= NOT mx(1);
ALT_INV_mx(0) <= NOT mx(0);
ALT_INV_mx(8) <= NOT mx(8);
ALT_INV_mx(7) <= NOT mx(7);
ALT_INV_mx(6) <= NOT mx(6);
ALT_INV_mx(5) <= NOT mx(5);
ALT_INV_my(0) <= NOT my(0);
ALT_INV_mx(10) <= NOT mx(10);
ALT_INV_mx(9) <= NOT mx(9);
ALT_INV_my(3) <= NOT my(3);
ALT_INV_my(2) <= NOT my(2);
ALT_INV_my(1) <= NOT my(1);
ALT_INV_my(6) <= NOT my(6);
ALT_INV_my(5) <= NOT my(5);
ALT_INV_my(4) <= NOT my(4);
ALT_INV_my(9) <= NOT my(9);
ALT_INV_my(8) <= NOT my(8);
ALT_INV_my(7) <= NOT my(7);

-- Location: IOOBUF_X82_Y0_N93
\XGA_R[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_R(0));

-- Location: IOOBUF_X82_Y0_N76
\XGA_R[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_R(1));

-- Location: IOOBUF_X80_Y0_N53
\XGA_R[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_R(2));

-- Location: IOOBUF_X80_Y0_N36
\XGA_R[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_R(3));

-- Location: IOOBUF_X84_Y0_N53
\XGA_R[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_R(4));

-- Location: IOOBUF_X86_Y0_N53
\XGA_R[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_R~8_combout\,
	devoe => ww_devoe,
	o => ww_XGA_R(5));

-- Location: IOOBUF_X84_Y0_N36
\XGA_R[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_R~9_combout\,
	devoe => ww_devoe,
	o => ww_XGA_R(6));

-- Location: IOOBUF_X76_Y0_N36
\XGA_R[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_R~10_combout\,
	devoe => ww_devoe,
	o => ww_XGA_R(7));

-- Location: IOOBUF_X76_Y0_N53
\XGA_G[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_G(0));

-- Location: IOOBUF_X74_Y0_N93
\XGA_G[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_G(1));

-- Location: IOOBUF_X78_Y0_N53
\XGA_G[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_G(2));

-- Location: IOOBUF_X72_Y0_N53
\XGA_G[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_G(3));

-- Location: IOOBUF_X74_Y0_N76
\XGA_G[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_G~0_combout\,
	devoe => ww_devoe,
	o => ww_XGA_G(4));

-- Location: IOOBUF_X64_Y0_N53
\XGA_G[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_G~1_combout\,
	devoe => ww_devoe,
	o => ww_XGA_G(5));

-- Location: IOOBUF_X72_Y0_N36
\XGA_G[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_G~2_combout\,
	devoe => ww_devoe,
	o => ww_XGA_G(6));

-- Location: IOOBUF_X70_Y0_N36
\XGA_G[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_G~3_combout\,
	devoe => ww_devoe,
	o => ww_XGA_G(7));

-- Location: IOOBUF_X62_Y0_N53
\XGA_B[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_B(0));

-- Location: IOOBUF_X62_Y0_N36
\XGA_B[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_B(1));

-- Location: IOOBUF_X54_Y0_N19
\XGA_B[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_B(2));

-- Location: IOOBUF_X60_Y0_N36
\XGA_B[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_B(3));

-- Location: IOOBUF_X58_Y0_N93
\XGA_B[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_XGA_B(4));

-- Location: IOOBUF_X58_Y0_N42
\XGA_B[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_B~0_combout\,
	devoe => ww_devoe,
	o => ww_XGA_B(5));

-- Location: IOOBUF_X54_Y0_N36
\XGA_B[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_B~1_combout\,
	devoe => ww_devoe,
	o => ww_XGA_B(6));

-- Location: IOOBUF_X54_Y0_N53
\XGA_B[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_B~2_combout\,
	devoe => ww_devoe,
	o => ww_XGA_B(7));

-- Location: IOOBUF_X68_Y0_N36
\XGA_PCLK~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	devoe => ww_devoe,
	o => ww_XGA_PCLK);

-- Location: IOOBUF_X68_Y0_N53
\XGA_BLANK~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_Interface|XGA_BLANK~q\,
	devoe => ww_devoe,
	o => ww_XGA_BLANK);

-- Location: IOOBUF_X60_Y0_N53
\XGA_HS~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_Interface|ALT_INV_XGA_HS~q\,
	devoe => ww_devoe,
	o => ww_XGA_HS);

-- Location: IOOBUF_X58_Y0_N59
\XGA_VS~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_Interface|ALT_INV_XGA_VS~q\,
	devoe => ww_devoe,
	o => ww_XGA_VS);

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

-- Location: LABCELL_X61_Y2_N30
\Add0~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~81_sumout\ = SUM(( \move_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add0~82\ = CARRY(( \move_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[0]~q\,
	cin => GND,
	sumout => \Add0~81_sumout\,
	cout => \Add0~82\);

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

-- Location: LABCELL_X61_Y1_N42
\LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = ( !\move_clock:loopcount[14]~q\ & ( (!\move_clock:loopcount[12]~q\ & (!\move_clock:loopcount[11]~q\ & !\move_clock:loopcount[13]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000110000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[12]~q\,
	datac => \ALT_INV_move_clock:loopcount[11]~q\,
	datad => \ALT_INV_move_clock:loopcount[13]~q\,
	dataf => \ALT_INV_move_clock:loopcount[14]~q\,
	combout => \LessThan0~1_combout\);

-- Location: LABCELL_X61_Y1_N15
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_sumout\ = SUM(( \move_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add0~26\ ))
-- \Add0~6\ = CARRY(( \move_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[15]~q\,
	cin => \Add0~26\,
	sumout => \Add0~5_sumout\,
	cout => \Add0~6\);

-- Location: LABCELL_X61_Y1_N18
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

-- Location: FF_X61_Y1_N20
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

-- Location: LABCELL_X61_Y1_N21
\Add0~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~45_sumout\ = SUM(( \move_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add0~2\ ))
-- \Add0~46\ = CARRY(( \move_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[17]~q\,
	cin => \Add0~2\,
	sumout => \Add0~45_sumout\,
	cout => \Add0~46\);

-- Location: FF_X61_Y1_N22
\move_clock:loopcount[17]\ : dffeas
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
	q => \move_clock:loopcount[17]~q\);

-- Location: LABCELL_X61_Y1_N24
\Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~41_sumout\ = SUM(( \move_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add0~46\ ))
-- \Add0~42\ = CARRY(( \move_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add0~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[18]~q\,
	cin => \Add0~46\,
	sumout => \Add0~41_sumout\,
	cout => \Add0~42\);

-- Location: FF_X61_Y1_N25
\move_clock:loopcount[18]\ : dffeas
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
	q => \move_clock:loopcount[18]~q\);

-- Location: LABCELL_X61_Y1_N27
\Add0~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~49_sumout\ = SUM(( \move_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add0~42\ ))
-- \Add0~50\ = CARRY(( \move_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[19]~q\,
	cin => \Add0~42\,
	sumout => \Add0~49_sumout\,
	cout => \Add0~50\);

-- Location: FF_X61_Y1_N29
\move_clock:loopcount[19]\ : dffeas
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
	q => \move_clock:loopcount[19]~q\);

-- Location: LABCELL_X61_Y1_N30
\Add0~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~53_sumout\ = SUM(( \move_clock:loopcount[20]~q\ ) + ( GND ) + ( \Add0~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[20]~q\,
	cin => \Add0~50\,
	sumout => \Add0~53_sumout\);

-- Location: FF_X61_Y1_N32
\move_clock:loopcount[20]\ : dffeas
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
	q => \move_clock:loopcount[20]~q\);

-- Location: LABCELL_X61_Y1_N45
\LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = ( \move_clock:loopcount[17]~q\ & ( (\move_clock:loopcount[19]~q\ & (\move_clock:loopcount[20]~q\ & \move_clock:loopcount[18]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[19]~q\,
	datac => \ALT_INV_move_clock:loopcount[20]~q\,
	datad => \ALT_INV_move_clock:loopcount[18]~q\,
	dataf => \ALT_INV_move_clock:loopcount[17]~q\,
	combout => \LessThan0~2_combout\);

-- Location: FF_X61_Y2_N58
\move_clock:loopcount[9]\ : dffeas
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
	q => \move_clock:loopcount[9]~q\);

-- Location: LABCELL_X61_Y2_N0
\LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ( \move_clock:loopcount[9]~q\ & ( \move_clock:loopcount[10]~q\ ) ) # ( !\move_clock:loopcount[9]~q\ & ( (\move_clock:loopcount[10]~q\ & ((\move_clock:loopcount[8]~q\) # (\move_clock:loopcount[7]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100001111000000110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[7]~q\,
	datac => \ALT_INV_move_clock:loopcount[10]~q\,
	datad => \ALT_INV_move_clock:loopcount[8]~q\,
	dataf => \ALT_INV_move_clock:loopcount[9]~q\,
	combout => \LessThan0~0_combout\);

-- Location: LABCELL_X61_Y1_N54
\LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = ( \LessThan0~2_combout\ & ( \LessThan0~0_combout\ & ( (\move_clock:loopcount[15]~q\) # (\move_clock:loopcount[16]~q\) ) ) ) # ( \LessThan0~2_combout\ & ( !\LessThan0~0_combout\ & ( ((!\LessThan0~1_combout\ & 
-- \move_clock:loopcount[15]~q\)) # (\move_clock:loopcount[16]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111100111100000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_LessThan0~1_combout\,
	datac => \ALT_INV_move_clock:loopcount[16]~q\,
	datad => \ALT_INV_move_clock:loopcount[15]~q\,
	datae => \ALT_INV_LessThan0~2_combout\,
	dataf => \ALT_INV_LessThan0~0_combout\,
	combout => \LessThan0~3_combout\);

-- Location: FF_X61_Y2_N32
\move_clock:loopcount[0]\ : dffeas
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
	q => \move_clock:loopcount[0]~q\);

-- Location: LABCELL_X61_Y2_N33
\Add0~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~77_sumout\ = SUM(( \move_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add0~82\ ))
-- \Add0~78\ = CARRY(( \move_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add0~82\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[1]~q\,
	cin => \Add0~82\,
	sumout => \Add0~77_sumout\,
	cout => \Add0~78\);

-- Location: FF_X61_Y2_N35
\move_clock:loopcount[1]\ : dffeas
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
	q => \move_clock:loopcount[1]~q\);

-- Location: LABCELL_X61_Y2_N36
\Add0~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~73_sumout\ = SUM(( \move_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add0~78\ ))
-- \Add0~74\ = CARRY(( \move_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add0~78\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[2]~q\,
	cin => \Add0~78\,
	sumout => \Add0~73_sumout\,
	cout => \Add0~74\);

-- Location: FF_X61_Y2_N38
\move_clock:loopcount[2]\ : dffeas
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
	q => \move_clock:loopcount[2]~q\);

-- Location: LABCELL_X61_Y2_N39
\Add0~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~69_sumout\ = SUM(( \move_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add0~74\ ))
-- \Add0~70\ = CARRY(( \move_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add0~74\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[3]~q\,
	cin => \Add0~74\,
	sumout => \Add0~69_sumout\,
	cout => \Add0~70\);

-- Location: FF_X61_Y2_N40
\move_clock:loopcount[3]\ : dffeas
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
	q => \move_clock:loopcount[3]~q\);

-- Location: LABCELL_X61_Y2_N42
\Add0~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~65_sumout\ = SUM(( \move_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add0~70\ ))
-- \Add0~66\ = CARRY(( \move_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add0~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[4]~q\,
	cin => \Add0~70\,
	sumout => \Add0~65_sumout\,
	cout => \Add0~66\);

-- Location: FF_X61_Y2_N44
\move_clock:loopcount[4]\ : dffeas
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
	q => \move_clock:loopcount[4]~q\);

-- Location: LABCELL_X61_Y2_N45
\Add0~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~61_sumout\ = SUM(( \move_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add0~66\ ))
-- \Add0~62\ = CARRY(( \move_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add0~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[5]~q\,
	cin => \Add0~66\,
	sumout => \Add0~61_sumout\,
	cout => \Add0~62\);

-- Location: FF_X61_Y2_N47
\move_clock:loopcount[5]\ : dffeas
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
	q => \move_clock:loopcount[5]~q\);

-- Location: LABCELL_X61_Y2_N48
\Add0~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~57_sumout\ = SUM(( \move_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add0~62\ ))
-- \Add0~58\ = CARRY(( \move_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add0~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[6]~q\,
	cin => \Add0~62\,
	sumout => \Add0~57_sumout\,
	cout => \Add0~58\);

-- Location: FF_X61_Y2_N50
\move_clock:loopcount[6]\ : dffeas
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
	q => \move_clock:loopcount[6]~q\);

-- Location: LABCELL_X61_Y2_N51
\Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~13_sumout\ = SUM(( \move_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add0~58\ ))
-- \Add0~14\ = CARRY(( \move_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add0~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[7]~q\,
	cin => \Add0~58\,
	sumout => \Add0~13_sumout\,
	cout => \Add0~14\);

-- Location: FF_X61_Y2_N52
\move_clock:loopcount[7]\ : dffeas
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
	q => \move_clock:loopcount[7]~q\);

-- Location: LABCELL_X61_Y2_N54
\Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~21_sumout\ = SUM(( \move_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add0~14\ ))
-- \Add0~22\ = CARRY(( \move_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[8]~q\,
	cin => \Add0~14\,
	sumout => \Add0~21_sumout\,
	cout => \Add0~22\);

-- Location: FF_X61_Y2_N56
\move_clock:loopcount[8]\ : dffeas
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
	q => \move_clock:loopcount[8]~q\);

-- Location: LABCELL_X61_Y2_N57
\Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~17_sumout\ = SUM(( \move_clock:loopcount[9]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~22\ ))
-- \Add0~18\ = CARRY(( \move_clock:loopcount[9]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[9]~DUPLICATE_q\,
	cin => \Add0~22\,
	sumout => \Add0~17_sumout\,
	cout => \Add0~18\);

-- Location: FF_X61_Y2_N59
\move_clock:loopcount[9]~DUPLICATE\ : dffeas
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
	q => \move_clock:loopcount[9]~DUPLICATE_q\);

-- Location: LABCELL_X61_Y1_N0
\Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~9_sumout\ = SUM(( \move_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add0~18\ ))
-- \Add0~10\ = CARRY(( \move_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_move_clock:loopcount[10]~q\,
	cin => \Add0~18\,
	sumout => \Add0~9_sumout\,
	cout => \Add0~10\);

-- Location: FF_X61_Y1_N1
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

-- Location: LABCELL_X61_Y1_N3
\Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~37_sumout\ = SUM(( \move_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add0~10\ ))
-- \Add0~38\ = CARRY(( \move_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[11]~q\,
	cin => \Add0~10\,
	sumout => \Add0~37_sumout\,
	cout => \Add0~38\);

-- Location: FF_X61_Y1_N5
\move_clock:loopcount[11]\ : dffeas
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
	q => \move_clock:loopcount[11]~q\);

-- Location: LABCELL_X61_Y1_N6
\Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~33_sumout\ = SUM(( \move_clock:loopcount[12]~q\ ) + ( GND ) + ( \Add0~38\ ))
-- \Add0~34\ = CARRY(( \move_clock:loopcount[12]~q\ ) + ( GND ) + ( \Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[12]~q\,
	cin => \Add0~38\,
	sumout => \Add0~33_sumout\,
	cout => \Add0~34\);

-- Location: FF_X61_Y1_N8
\move_clock:loopcount[12]\ : dffeas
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
	q => \move_clock:loopcount[12]~q\);

-- Location: LABCELL_X61_Y1_N9
\Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~29_sumout\ = SUM(( \move_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add0~34\ ))
-- \Add0~30\ = CARRY(( \move_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_move_clock:loopcount[13]~q\,
	cin => \Add0~34\,
	sumout => \Add0~29_sumout\,
	cout => \Add0~30\);

-- Location: FF_X61_Y1_N10
\move_clock:loopcount[13]\ : dffeas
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
	q => \move_clock:loopcount[13]~q\);

-- Location: LABCELL_X61_Y1_N12
\Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~25_sumout\ = SUM(( \move_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add0~30\ ))
-- \Add0~26\ = CARRY(( \move_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_move_clock:loopcount[14]~q\,
	cin => \Add0~30\,
	sumout => \Add0~25_sumout\,
	cout => \Add0~26\);

-- Location: FF_X61_Y1_N14
\move_clock:loopcount[14]\ : dffeas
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
	q => \move_clock:loopcount[14]~q\);

-- Location: FF_X61_Y1_N16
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

-- Location: LABCELL_X61_Y1_N48
\mclock~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \mclock~0_combout\ = ( \LessThan0~2_combout\ & ( \LessThan0~0_combout\ & ( !\mclock~q\ $ (((!\move_clock:loopcount[15]~q\ & !\move_clock:loopcount[16]~q\))) ) ) ) # ( !\LessThan0~2_combout\ & ( \LessThan0~0_combout\ & ( \mclock~q\ ) ) ) # ( 
-- \LessThan0~2_combout\ & ( !\LessThan0~0_combout\ & ( !\mclock~q\ $ (((!\move_clock:loopcount[16]~q\ & ((!\move_clock:loopcount[15]~q\) # (\LessThan0~1_combout\))))) ) ) ) # ( !\LessThan0~2_combout\ & ( !\LessThan0~0_combout\ & ( \mclock~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101011010100101101001010101010101010110101001101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_mclock~q\,
	datab => \ALT_INV_move_clock:loopcount[15]~q\,
	datac => \ALT_INV_move_clock:loopcount[16]~q\,
	datad => \ALT_INV_LessThan0~1_combout\,
	datae => \ALT_INV_LessThan0~2_combout\,
	dataf => \ALT_INV_LessThan0~0_combout\,
	combout => \mclock~0_combout\);

-- Location: FF_X56_Y1_N47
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

-- Location: LABCELL_X57_Y1_N0
\Add2~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~37_sumout\ = SUM(( my(0) ) + ( VCC ) + ( !VCC ))
-- \Add2~38\ = CARRY(( my(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(0),
	cin => GND,
	sumout => \Add2~37_sumout\,
	cout => \Add2~38\);

-- Location: FF_X57_Y1_N41
\my[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(0));

-- Location: LABCELL_X57_Y1_N3
\Add2~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~25_sumout\ = SUM(( my(1) ) + ( GND ) + ( \Add2~38\ ))
-- \Add2~26\ = CARRY(( my(1) ) + ( GND ) + ( \Add2~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(1),
	cin => \Add2~38\,
	sumout => \Add2~25_sumout\,
	cout => \Add2~26\);

-- Location: FF_X57_Y1_N46
\my[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(1));

-- Location: LABCELL_X57_Y1_N6
\Add2~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~29_sumout\ = SUM(( my(2) ) + ( GND ) + ( \Add2~26\ ))
-- \Add2~30\ = CARRY(( my(2) ) + ( GND ) + ( \Add2~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(2),
	cin => \Add2~26\,
	sumout => \Add2~29_sumout\,
	cout => \Add2~30\);

-- Location: LABCELL_X57_Y1_N42
\my[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \my[2]~feeder_combout\ = ( \Add2~29_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add2~29_sumout\,
	combout => \my[2]~feeder_combout\);

-- Location: FF_X57_Y1_N44
\my[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \my[2]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(2));

-- Location: LABCELL_X57_Y1_N9
\Add2~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~33_sumout\ = SUM(( my(3) ) + ( GND ) + ( \Add2~30\ ))
-- \Add2~34\ = CARRY(( my(3) ) + ( GND ) + ( \Add2~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(3),
	cin => \Add2~30\,
	sumout => \Add2~33_sumout\,
	cout => \Add2~34\);

-- Location: LABCELL_X57_Y1_N39
\my[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \my[3]~feeder_combout\ = ( \Add2~33_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add2~33_sumout\,
	combout => \my[3]~feeder_combout\);

-- Location: FF_X57_Y1_N40
\my[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \my[3]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(3));

-- Location: LABCELL_X57_Y1_N12
\Add2~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~13_sumout\ = SUM(( my(4) ) + ( GND ) + ( \Add2~34\ ))
-- \Add2~14\ = CARRY(( my(4) ) + ( GND ) + ( \Add2~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_my(4),
	cin => \Add2~34\,
	sumout => \Add2~13_sumout\,
	cout => \Add2~14\);

-- Location: LABCELL_X57_Y1_N45
\my[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \my[4]~feeder_combout\ = \Add2~13_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add2~13_sumout\,
	combout => \my[4]~feeder_combout\);

-- Location: FF_X57_Y1_N47
\my[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \my[4]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(4));

-- Location: LABCELL_X57_Y1_N15
\Add2~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~17_sumout\ = SUM(( my(5) ) + ( GND ) + ( \Add2~14\ ))
-- \Add2~18\ = CARRY(( my(5) ) + ( GND ) + ( \Add2~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(5),
	cin => \Add2~14\,
	sumout => \Add2~17_sumout\,
	cout => \Add2~18\);

-- Location: LABCELL_X57_Y1_N18
\Add2~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~21_sumout\ = SUM(( my(6) ) + ( GND ) + ( \Add2~18\ ))
-- \Add2~22\ = CARRY(( my(6) ) + ( GND ) + ( \Add2~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(6),
	cin => \Add2~18\,
	sumout => \Add2~21_sumout\,
	cout => \Add2~22\);

-- Location: FF_X57_Y1_N43
\my[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(6));

-- Location: LABCELL_X57_Y1_N21
\Add2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~1_sumout\ = SUM(( my(7) ) + ( GND ) + ( \Add2~22\ ))
-- \Add2~2\ = CARRY(( my(7) ) + ( GND ) + ( \Add2~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(7),
	cin => \Add2~22\,
	sumout => \Add2~1_sumout\,
	cout => \Add2~2\);

-- Location: FF_X57_Y1_N32
\my[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(7));

-- Location: LABCELL_X57_Y1_N24
\Add2~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~5_sumout\ = SUM(( my(8) ) + ( GND ) + ( \Add2~2\ ))
-- \Add2~6\ = CARRY(( my(8) ) + ( GND ) + ( \Add2~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_my(8),
	cin => \Add2~2\,
	sumout => \Add2~5_sumout\,
	cout => \Add2~6\);

-- Location: LABCELL_X57_Y1_N33
\my[8]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \my[8]~feeder_combout\ = ( \Add2~5_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add2~5_sumout\,
	combout => \my[8]~feeder_combout\);

-- Location: FF_X57_Y1_N35
\my[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \my[8]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(8));

-- Location: LABCELL_X57_Y1_N27
\Add2~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~9_sumout\ = SUM(( my(9) ) + ( GND ) + ( \Add2~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(9),
	cin => \Add2~6\,
	sumout => \Add2~9_sumout\);

-- Location: FF_X57_Y1_N38
\my[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(9));

-- Location: LABCELL_X57_Y1_N51
\LessThan2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~0_combout\ = ( my(9) & ( my(8) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(8),
	datae => ALT_INV_my(9),
	combout => \LessThan2~0_combout\);

-- Location: FF_X57_Y1_N50
\my[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => my(5));

-- Location: FF_X57_Y1_N49
\my[5]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \my[5]~DUPLICATE_q\);

-- Location: PLLREFCLKSELECT_X0_Y21_N0
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT\ : cyclonev_pll_refclk_select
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
	clkin => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\,
	clkout => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	extswitchbuf => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\);

-- Location: FRACTIONALPLL_X0_Y15_N0
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL\ : cyclonev_fractional_pll
-- pragma translate_off
GENERIC MAP (
	dsm_accumulator_reset_value => 0,
	forcelock => "false",
	mimic_fbclk_type => "none",
	nreset_invert => "true",
	output_clock_frequency => "1231.25 mhz",
	pll_atb => 0,
	pll_bwctrl => 14000,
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
	pll_m_cnt_hi_div => 99,
	pll_m_cnt_in_src => "ph_mux_clk",
	pll_m_cnt_lo_div => 98,
	pll_m_cnt_odd_div_duty_en => "true",
	pll_m_cnt_ph_mux_prst => 0,
	pll_m_cnt_prst => 1,
	pll_n_cnt_bypass_en => "false",
	pll_n_cnt_coarse_dly => "0 ps",
	pll_n_cnt_fine_dly => "0 ps",
	pll_n_cnt_hi_div => 4,
	pll_n_cnt_lo_div => 4,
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
	coreclkfb => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|fboutclk_wire\(0),
	ecnc1test => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\,
	nresync => \ALT_INV_KEY[0]~input_o\,
	refclkin => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	shift => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftdonein => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	cntnen => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	fbclk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|fboutclk_wire\(0),
	tclk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	vcoph => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\,
	mhi => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\);

-- Location: PLLRECONFIG_X0_Y19_N0
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG\ : cyclonev_pll_reconfig
-- pragma translate_off
GENERIC MAP (
  fractional_pll_index => 0)
-- pragma translate_on
PORT MAP (
	cntnen => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	mhi => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\,
	shift => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftenm => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	shiften => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\);

-- Location: PLLOUTPUTCOUNTER_X0_Y20_N1
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER\ : cyclonev_pll_output_counter
-- pragma translate_off
GENERIC MAP (
	c_cnt_coarse_dly => "0 ps",
	c_cnt_fine_dly => "0 ps",
	c_cnt_in_src => "ph_mux_clk",
	c_cnt_ph_mux_prst => 0,
	c_cnt_prst => 1,
	cnt_fpll_src => "fpll_0",
	dprio0_cnt_bypass_en => "false",
	dprio0_cnt_hi_div => 10,
	dprio0_cnt_lo_div => 9,
	dprio0_cnt_odd_div_even_duty_en => "true",
	duty_cycle => 50,
	output_clock_frequency => "64.802631 mhz",
	phase_shift => "0 ps",
  fractional_pll_index => 0,
  output_counter_index => 6)
-- pragma translate_on
PORT MAP (
	nen0 => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	shift0 => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\,
	tclk0 => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	up0 => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	vco0ph => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\,
	divclk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire\(0));

-- Location: CLKCTRL_G7
\XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire\(0),
	outclk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\);

-- Location: LABCELL_X60_Y2_N30
\XGA_Interface|Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add1~1_sumout\ = SUM(( \XGA_Interface|XGA_driver:vcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \XGA_Interface|Add1~2\ = CARRY(( \XGA_Interface|XGA_driver:vcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[0]~q\,
	cin => GND,
	sumout => \XGA_Interface|Add1~1_sumout\,
	cout => \XGA_Interface|Add1~2\);

-- Location: LABCELL_X56_Y1_N0
\XGA_Interface|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~5_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \XGA_Interface|Add0~6\ = CARRY(( \XGA_Interface|XGA_driver:hcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_XGA_driver:hcount[0]~q\,
	cin => GND,
	sumout => \XGA_Interface|Add0~5_sumout\,
	cout => \XGA_Interface|Add0~6\);

-- Location: LABCELL_X56_Y1_N9
\XGA_Interface|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~29_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[3]~DUPLICATE_q\ ) + ( GND ) + ( \XGA_Interface|Add0~14\ ))
-- \XGA_Interface|Add0~30\ = CARRY(( \XGA_Interface|XGA_driver:hcount[3]~DUPLICATE_q\ ) + ( GND ) + ( \XGA_Interface|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_XGA_driver:hcount[3]~DUPLICATE_q\,
	cin => \XGA_Interface|Add0~14\,
	sumout => \XGA_Interface|Add0~29_sumout\,
	cout => \XGA_Interface|Add0~30\);

-- Location: LABCELL_X56_Y1_N12
\XGA_Interface|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~33_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[4]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~30\ ))
-- \XGA_Interface|Add0~34\ = CARRY(( \XGA_Interface|XGA_driver:hcount[4]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \XGA_Interface|ALT_INV_XGA_driver:hcount[4]~q\,
	cin => \XGA_Interface|Add0~30\,
	sumout => \XGA_Interface|Add0~33_sumout\,
	cout => \XGA_Interface|Add0~34\);

-- Location: FF_X56_Y1_N14
\XGA_Interface|XGA_driver:hcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add0~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[4]~q\);

-- Location: LABCELL_X56_Y1_N15
\XGA_Interface|Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~37_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[5]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~34\ ))
-- \XGA_Interface|Add0~38\ = CARRY(( \XGA_Interface|XGA_driver:hcount[5]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_XGA_driver:hcount[5]~q\,
	cin => \XGA_Interface|Add0~34\,
	sumout => \XGA_Interface|Add0~37_sumout\,
	cout => \XGA_Interface|Add0~38\);

-- Location: FF_X56_Y1_N17
\XGA_Interface|XGA_driver:hcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add0~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[5]~q\);

-- Location: LABCELL_X56_Y1_N18
\XGA_Interface|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~17_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[6]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~38\ ))
-- \XGA_Interface|Add0~18\ = CARRY(( \XGA_Interface|XGA_driver:hcount[6]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_XGA_driver:hcount[6]~q\,
	cin => \XGA_Interface|Add0~38\,
	sumout => \XGA_Interface|Add0~17_sumout\,
	cout => \XGA_Interface|Add0~18\);

-- Location: FF_X56_Y1_N20
\XGA_Interface|XGA_driver:hcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add0~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[6]~q\);

-- Location: LABCELL_X56_Y1_N21
\XGA_Interface|Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~41_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[7]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~18\ ))
-- \XGA_Interface|Add0~42\ = CARRY(( \XGA_Interface|XGA_driver:hcount[7]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_XGA_driver:hcount[7]~q\,
	cin => \XGA_Interface|Add0~18\,
	sumout => \XGA_Interface|Add0~41_sumout\,
	cout => \XGA_Interface|Add0~42\);

-- Location: FF_X56_Y1_N23
\XGA_Interface|XGA_driver:hcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add0~41_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[7]~q\);

-- Location: LABCELL_X56_Y1_N24
\XGA_Interface|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~21_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[8]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~42\ ))
-- \XGA_Interface|Add0~22\ = CARRY(( \XGA_Interface|XGA_driver:hcount[8]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_XGA_driver:hcount[8]~q\,
	cin => \XGA_Interface|Add0~42\,
	sumout => \XGA_Interface|Add0~21_sumout\,
	cout => \XGA_Interface|Add0~22\);

-- Location: FF_X56_Y1_N26
\XGA_Interface|XGA_driver:hcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add0~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[8]~q\);

-- Location: LABCELL_X56_Y1_N27
\XGA_Interface|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~25_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[9]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~22\ ))
-- \XGA_Interface|Add0~26\ = CARRY(( \XGA_Interface|XGA_driver:hcount[9]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_XGA_driver:hcount[9]~q\,
	cin => \XGA_Interface|Add0~22\,
	sumout => \XGA_Interface|Add0~25_sumout\,
	cout => \XGA_Interface|Add0~26\);

-- Location: FF_X56_Y1_N29
\XGA_Interface|XGA_driver:hcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add0~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[9]~q\);

-- Location: LABCELL_X56_Y1_N30
\XGA_Interface|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~1_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[10]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \XGA_Interface|ALT_INV_XGA_driver:hcount[10]~q\,
	cin => \XGA_Interface|Add0~26\,
	sumout => \XGA_Interface|Add0~1_sumout\);

-- Location: FF_X56_Y1_N32
\XGA_Interface|XGA_driver:hcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add0~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[10]~q\);

-- Location: LABCELL_X56_Y1_N54
\XGA_Interface|LessThan4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|LessThan4~2_combout\ = ( \XGA_Interface|XGA_driver:hcount[6]~q\ & ( (\XGA_Interface|XGA_driver:hcount[10]~q\ & ((\XGA_Interface|XGA_driver:hcount[9]~q\) # (\XGA_Interface|XGA_driver:hcount[8]~q\))) ) ) # ( 
-- !\XGA_Interface|XGA_driver:hcount[6]~q\ & ( (\XGA_Interface|XGA_driver:hcount[10]~q\ & (((\XGA_Interface|XGA_driver:hcount[7]~q\ & \XGA_Interface|XGA_driver:hcount[8]~q\)) # (\XGA_Interface|XGA_driver:hcount[9]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100110011000000010011001100000011001100110000001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_XGA_driver:hcount[7]~q\,
	datab => \XGA_Interface|ALT_INV_XGA_driver:hcount[10]~q\,
	datac => \XGA_Interface|ALT_INV_XGA_driver:hcount[8]~q\,
	datad => \XGA_Interface|ALT_INV_XGA_driver:hcount[9]~q\,
	dataf => \XGA_Interface|ALT_INV_XGA_driver:hcount[6]~q\,
	combout => \XGA_Interface|LessThan4~2_combout\);

-- Location: LABCELL_X53_Y1_N33
\XGA_Interface|LessThan4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|LessThan4~0_combout\ = ( !\XGA_Interface|XGA_driver:hcount[7]~q\ & ( !\XGA_Interface|XGA_driver:hcount[9]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \XGA_Interface|ALT_INV_XGA_driver:hcount[7]~q\,
	dataf => \XGA_Interface|ALT_INV_XGA_driver:hcount[9]~q\,
	combout => \XGA_Interface|LessThan4~0_combout\);

-- Location: LABCELL_X61_Y2_N21
\XGA_Interface|LessThan4~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|LessThan4~3_combout\ = ( !\XGA_Interface|LessThan4~0_combout\ & ( \XGA_Interface|LessThan4~1_combout\ & ( \XGA_Interface|LessThan4~2_combout\ ) ) ) # ( \XGA_Interface|LessThan4~0_combout\ & ( !\XGA_Interface|LessThan4~1_combout\ & ( 
-- \XGA_Interface|LessThan4~2_combout\ ) ) ) # ( !\XGA_Interface|LessThan4~0_combout\ & ( !\XGA_Interface|LessThan4~1_combout\ & ( \XGA_Interface|LessThan4~2_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_LessThan4~2_combout\,
	datae => \XGA_Interface|ALT_INV_LessThan4~0_combout\,
	dataf => \XGA_Interface|ALT_INV_LessThan4~1_combout\,
	combout => \XGA_Interface|LessThan4~3_combout\);

-- Location: FF_X56_Y1_N2
\XGA_Interface|XGA_driver:hcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add0~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[0]~q\);

-- Location: LABCELL_X56_Y1_N3
\XGA_Interface|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~9_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[1]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~6\ ))
-- \XGA_Interface|Add0~10\ = CARRY(( \XGA_Interface|XGA_driver:hcount[1]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_XGA_driver:hcount[1]~q\,
	cin => \XGA_Interface|Add0~6\,
	sumout => \XGA_Interface|Add0~9_sumout\,
	cout => \XGA_Interface|Add0~10\);

-- Location: FF_X56_Y1_N5
\XGA_Interface|XGA_driver:hcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add0~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[1]~q\);

-- Location: LABCELL_X56_Y1_N6
\XGA_Interface|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add0~13_sumout\ = SUM(( \XGA_Interface|XGA_driver:hcount[2]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~10\ ))
-- \XGA_Interface|Add0~14\ = CARRY(( \XGA_Interface|XGA_driver:hcount[2]~q\ ) + ( GND ) + ( \XGA_Interface|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \XGA_Interface|ALT_INV_XGA_driver:hcount[2]~q\,
	cin => \XGA_Interface|Add0~10\,
	sumout => \XGA_Interface|Add0~13_sumout\,
	cout => \XGA_Interface|Add0~14\);

-- Location: FF_X56_Y1_N8
\XGA_Interface|XGA_driver:hcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add0~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[2]~q\);

-- Location: FF_X56_Y1_N35
\XGA_Interface|XGA_driver:hcount[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|Add0~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[3]~DUPLICATE_q\);

-- Location: LABCELL_X56_Y1_N36
\XGA_Interface|LessThan4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|LessThan4~1_combout\ = ( \XGA_Interface|XGA_driver:hcount[0]~q\ & ( !\XGA_Interface|XGA_driver:hcount[4]~q\ & ( (!\XGA_Interface|XGA_driver:hcount[3]~DUPLICATE_q\ & (!\XGA_Interface|XGA_driver:hcount[1]~q\ & 
-- (!\XGA_Interface|XGA_driver:hcount[5]~q\ & !\XGA_Interface|XGA_driver:hcount[2]~q\))) ) ) ) # ( !\XGA_Interface|XGA_driver:hcount[0]~q\ & ( !\XGA_Interface|XGA_driver:hcount[4]~q\ & ( (!\XGA_Interface|XGA_driver:hcount[3]~DUPLICATE_q\ & 
-- (!\XGA_Interface|XGA_driver:hcount[5]~q\ & !\XGA_Interface|XGA_driver:hcount[2]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_XGA_driver:hcount[3]~DUPLICATE_q\,
	datab => \XGA_Interface|ALT_INV_XGA_driver:hcount[1]~q\,
	datac => \XGA_Interface|ALT_INV_XGA_driver:hcount[5]~q\,
	datad => \XGA_Interface|ALT_INV_XGA_driver:hcount[2]~q\,
	datae => \XGA_Interface|ALT_INV_XGA_driver:hcount[0]~q\,
	dataf => \XGA_Interface|ALT_INV_XGA_driver:hcount[4]~q\,
	combout => \XGA_Interface|LessThan4~1_combout\);

-- Location: LABCELL_X60_Y2_N42
\XGA_Interface|Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add1~9_sumout\ = SUM(( \XGA_Interface|XGA_driver:vcount[4]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~38\ ))
-- \XGA_Interface|Add1~10\ = CARRY(( \XGA_Interface|XGA_driver:vcount[4]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[4]~q\,
	cin => \XGA_Interface|Add1~38\,
	sumout => \XGA_Interface|Add1~9_sumout\,
	cout => \XGA_Interface|Add1~10\);

-- Location: LABCELL_X60_Y2_N45
\XGA_Interface|Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add1~13_sumout\ = SUM(( \XGA_Interface|XGA_driver:vcount[5]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~10\ ))
-- \XGA_Interface|Add1~14\ = CARRY(( \XGA_Interface|XGA_driver:vcount[5]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[5]~q\,
	cin => \XGA_Interface|Add1~10\,
	sumout => \XGA_Interface|Add1~13_sumout\,
	cout => \XGA_Interface|Add1~14\);

-- Location: FF_X60_Y2_N47
\XGA_Interface|XGA_driver:vcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add1~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|vcount~2_combout\,
	ena => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:vcount[5]~q\);

-- Location: LABCELL_X60_Y2_N48
\XGA_Interface|Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add1~17_sumout\ = SUM(( \XGA_Interface|XGA_driver:vcount[6]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~14\ ))
-- \XGA_Interface|Add1~18\ = CARRY(( \XGA_Interface|XGA_driver:vcount[6]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[6]~q\,
	cin => \XGA_Interface|Add1~14\,
	sumout => \XGA_Interface|Add1~17_sumout\,
	cout => \XGA_Interface|Add1~18\);

-- Location: FF_X60_Y2_N50
\XGA_Interface|XGA_driver:vcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add1~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|vcount~2_combout\,
	ena => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:vcount[6]~q\);

-- Location: LABCELL_X60_Y2_N51
\XGA_Interface|Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add1~21_sumout\ = SUM(( \XGA_Interface|XGA_driver:vcount[7]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~18\ ))
-- \XGA_Interface|Add1~22\ = CARRY(( \XGA_Interface|XGA_driver:vcount[7]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[7]~q\,
	cin => \XGA_Interface|Add1~18\,
	sumout => \XGA_Interface|Add1~21_sumout\,
	cout => \XGA_Interface|Add1~22\);

-- Location: FF_X60_Y2_N53
\XGA_Interface|XGA_driver:vcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add1~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|vcount~2_combout\,
	ena => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:vcount[7]~q\);

-- Location: MLABCELL_X59_Y2_N15
\XGA_Interface|vcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|vcount~1_combout\ = ( !\XGA_Interface|XGA_driver:vcount[6]~q\ & ( !\XGA_Interface|XGA_driver:vcount[7]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \XGA_Interface|ALT_INV_XGA_driver:vcount[6]~q\,
	dataf => \XGA_Interface|ALT_INV_XGA_driver:vcount[7]~q\,
	combout => \XGA_Interface|vcount~1_combout\);

-- Location: LABCELL_X60_Y2_N54
\XGA_Interface|Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add1~25_sumout\ = SUM(( \XGA_Interface|XGA_driver:vcount[8]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~22\ ))
-- \XGA_Interface|Add1~26\ = CARRY(( \XGA_Interface|XGA_driver:vcount[8]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[8]~q\,
	cin => \XGA_Interface|Add1~22\,
	sumout => \XGA_Interface|Add1~25_sumout\,
	cout => \XGA_Interface|Add1~26\);

-- Location: FF_X60_Y2_N56
\XGA_Interface|XGA_driver:vcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add1~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|vcount~2_combout\,
	ena => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:vcount[8]~q\);

-- Location: LABCELL_X60_Y2_N57
\XGA_Interface|Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add1~29_sumout\ = SUM(( \XGA_Interface|XGA_driver:vcount[9]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[9]~q\,
	cin => \XGA_Interface|Add1~26\,
	sumout => \XGA_Interface|Add1~29_sumout\);

-- Location: FF_X60_Y2_N59
\XGA_Interface|XGA_driver:vcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add1~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|vcount~2_combout\,
	ena => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:vcount[9]~q\);

-- Location: MLABCELL_X59_Y2_N9
\XGA_Interface|LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|LessThan3~0_combout\ = ( \XGA_Interface|XGA_driver:vcount[8]~q\ & ( \XGA_Interface|XGA_driver:vcount[9]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_XGA_driver:vcount[9]~q\,
	datae => \XGA_Interface|ALT_INV_XGA_driver:vcount[8]~q\,
	combout => \XGA_Interface|LessThan3~0_combout\);

-- Location: LABCELL_X60_Y2_N18
\XGA_Interface|vcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|vcount~0_combout\ = ( \XGA_Interface|XGA_driver:vcount[5]~q\ & ( \XGA_Interface|XGA_driver:vcount[1]~q\ & ( ((\XGA_Interface|XGA_driver:vcount[3]~q\) # (\XGA_Interface|XGA_driver:vcount[4]~q\)) # (\XGA_Interface|XGA_driver:vcount[2]~q\) ) ) 
-- ) # ( \XGA_Interface|XGA_driver:vcount[5]~q\ & ( !\XGA_Interface|XGA_driver:vcount[1]~q\ & ( (((\XGA_Interface|XGA_driver:vcount[2]~q\ & \XGA_Interface|XGA_driver:vcount[0]~q\)) # (\XGA_Interface|XGA_driver:vcount[3]~q\)) # 
-- (\XGA_Interface|XGA_driver:vcount[4]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000111111111111100000000000000000101111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_XGA_driver:vcount[2]~q\,
	datab => \XGA_Interface|ALT_INV_XGA_driver:vcount[0]~q\,
	datac => \XGA_Interface|ALT_INV_XGA_driver:vcount[4]~q\,
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[3]~q\,
	datae => \XGA_Interface|ALT_INV_XGA_driver:vcount[5]~q\,
	dataf => \XGA_Interface|ALT_INV_XGA_driver:vcount[1]~q\,
	combout => \XGA_Interface|vcount~0_combout\);

-- Location: LABCELL_X60_Y2_N24
\XGA_Interface|vcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|vcount~2_combout\ = ( \XGA_Interface|LessThan4~0_combout\ & ( \XGA_Interface|vcount~0_combout\ & ( (!\XGA_Interface|LessThan4~1_combout\ & (\XGA_Interface|LessThan4~2_combout\ & \XGA_Interface|LessThan3~0_combout\)) ) ) ) # ( 
-- !\XGA_Interface|LessThan4~0_combout\ & ( \XGA_Interface|vcount~0_combout\ & ( (\XGA_Interface|LessThan4~2_combout\ & \XGA_Interface|LessThan3~0_combout\) ) ) ) # ( \XGA_Interface|LessThan4~0_combout\ & ( !\XGA_Interface|vcount~0_combout\ & ( 
-- (!\XGA_Interface|LessThan4~1_combout\ & (!\XGA_Interface|vcount~1_combout\ & (\XGA_Interface|LessThan4~2_combout\ & \XGA_Interface|LessThan3~0_combout\))) ) ) ) # ( !\XGA_Interface|LessThan4~0_combout\ & ( !\XGA_Interface|vcount~0_combout\ & ( 
-- (!\XGA_Interface|vcount~1_combout\ & (\XGA_Interface|LessThan4~2_combout\ & \XGA_Interface|LessThan3~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001100000000000000100000000000000011110000000000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_LessThan4~1_combout\,
	datab => \XGA_Interface|ALT_INV_vcount~1_combout\,
	datac => \XGA_Interface|ALT_INV_LessThan4~2_combout\,
	datad => \XGA_Interface|ALT_INV_LessThan3~0_combout\,
	datae => \XGA_Interface|ALT_INV_LessThan4~0_combout\,
	dataf => \XGA_Interface|ALT_INV_vcount~0_combout\,
	combout => \XGA_Interface|vcount~2_combout\);

-- Location: FF_X60_Y2_N32
\XGA_Interface|XGA_driver:vcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add1~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|vcount~2_combout\,
	ena => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:vcount[0]~q\);

-- Location: LABCELL_X60_Y2_N33
\XGA_Interface|Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add1~33_sumout\ = SUM(( \XGA_Interface|XGA_driver:vcount[1]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~2\ ))
-- \XGA_Interface|Add1~34\ = CARRY(( \XGA_Interface|XGA_driver:vcount[1]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[1]~q\,
	cin => \XGA_Interface|Add1~2\,
	sumout => \XGA_Interface|Add1~33_sumout\,
	cout => \XGA_Interface|Add1~34\);

-- Location: FF_X60_Y2_N35
\XGA_Interface|XGA_driver:vcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add1~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|vcount~2_combout\,
	ena => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:vcount[1]~q\);

-- Location: LABCELL_X60_Y2_N36
\XGA_Interface|Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add1~5_sumout\ = SUM(( \XGA_Interface|XGA_driver:vcount[2]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~34\ ))
-- \XGA_Interface|Add1~6\ = CARRY(( \XGA_Interface|XGA_driver:vcount[2]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[2]~q\,
	cin => \XGA_Interface|Add1~34\,
	sumout => \XGA_Interface|Add1~5_sumout\,
	cout => \XGA_Interface|Add1~6\);

-- Location: FF_X60_Y2_N38
\XGA_Interface|XGA_driver:vcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add1~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|vcount~2_combout\,
	ena => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:vcount[2]~q\);

-- Location: LABCELL_X60_Y2_N39
\XGA_Interface|Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|Add1~37_sumout\ = SUM(( \XGA_Interface|XGA_driver:vcount[3]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~6\ ))
-- \XGA_Interface|Add1~38\ = CARRY(( \XGA_Interface|XGA_driver:vcount[3]~q\ ) + ( GND ) + ( \XGA_Interface|Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[3]~q\,
	cin => \XGA_Interface|Add1~6\,
	sumout => \XGA_Interface|Add1~37_sumout\,
	cout => \XGA_Interface|Add1~38\);

-- Location: FF_X60_Y2_N41
\XGA_Interface|XGA_driver:vcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add1~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|vcount~2_combout\,
	ena => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:vcount[3]~q\);

-- Location: FF_X60_Y2_N44
\XGA_Interface|XGA_driver:vcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|Add1~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|vcount~2_combout\,
	ena => \XGA_Interface|LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:vcount[4]~q\);

-- Location: LABCELL_X61_Y2_N12
\XGA_Interface|X[10]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|X[10]~0_combout\ = ( \XGA_Interface|XGA_driver:vcount[8]~q\ & ( (!\XGA_Interface|XGA_driver:vcount[9]~q\ & (\KEY[0]~input_o\ & !\XGA_Interface|XGA_driver:hcount[10]~q\)) ) ) # ( !\XGA_Interface|XGA_driver:vcount[8]~q\ & ( (\KEY[0]~input_o\ 
-- & !\XGA_Interface|XGA_driver:hcount[10]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001100000000000000110000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \XGA_Interface|ALT_INV_XGA_driver:vcount[9]~q\,
	datac => \ALT_INV_KEY[0]~input_o\,
	datad => \XGA_Interface|ALT_INV_XGA_driver:hcount[10]~q\,
	dataf => \XGA_Interface|ALT_INV_XGA_driver:vcount[8]~q\,
	combout => \XGA_Interface|X[10]~0_combout\);

-- Location: FF_X60_Y2_N10
\XGA_Interface|Y[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:vcount[4]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|Y\(4));

-- Location: FF_X56_Y2_N5
\XGA_Interface|Y[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:vcount[6]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|Y\(6));

-- Location: FF_X60_Y2_N16
\XGA_Interface|Y[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:vcount[5]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|Y\(5));

-- Location: LABCELL_X56_Y2_N3
\XGA_R~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~1_combout\ = ( \XGA_Interface|Y\(6) & ( \XGA_Interface|Y\(5) & ( (\my[5]~DUPLICATE_q\ & (my(6) & (!my(4) $ (\XGA_Interface|Y\(4))))) ) ) ) # ( !\XGA_Interface|Y\(6) & ( \XGA_Interface|Y\(5) & ( (\my[5]~DUPLICATE_q\ & (!my(6) & (!my(4) $ 
-- (\XGA_Interface|Y\(4))))) ) ) ) # ( \XGA_Interface|Y\(6) & ( !\XGA_Interface|Y\(5) & ( (!\my[5]~DUPLICATE_q\ & (my(6) & (!my(4) $ (\XGA_Interface|Y\(4))))) ) ) ) # ( !\XGA_Interface|Y\(6) & ( !\XGA_Interface|Y\(5) & ( (!\my[5]~DUPLICATE_q\ & (!my(6) & 
-- (!my(4) $ (\XGA_Interface|Y\(4))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000100000000010000000001001000000000100000000010000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_my[5]~DUPLICATE_q\,
	datab => ALT_INV_my(4),
	datac => ALT_INV_my(6),
	datad => \XGA_Interface|ALT_INV_Y\(4),
	datae => \XGA_Interface|ALT_INV_Y\(6),
	dataf => \XGA_Interface|ALT_INV_Y\(5),
	combout => \XGA_R~1_combout\);

-- Location: FF_X57_Y1_N37
\my[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \my[9]~DUPLICATE_q\);

-- Location: FF_X60_Y2_N4
\XGA_Interface|Y[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:vcount[7]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|Y\(7));

-- Location: FF_X57_Y1_N34
\my[8]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \my[8]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \my[8]~DUPLICATE_q\);

-- Location: FF_X57_Y1_N31
\my[7]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	asdata => \Add2~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan2~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \my[7]~DUPLICATE_q\);

-- Location: FF_X61_Y1_N38
\XGA_Interface|Y[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:vcount[9]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|Y\(9));

-- Location: FF_X61_Y1_N41
\XGA_Interface|Y[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:vcount[8]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|Y\(8));

-- Location: LABCELL_X61_Y1_N36
\XGA_R~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~0_combout\ = ( \XGA_Interface|Y\(9) & ( \XGA_Interface|Y\(8) & ( (\my[9]~DUPLICATE_q\ & (\my[8]~DUPLICATE_q\ & (!\XGA_Interface|Y\(7) $ (\my[7]~DUPLICATE_q\)))) ) ) ) # ( !\XGA_Interface|Y\(9) & ( \XGA_Interface|Y\(8) & ( (!\my[9]~DUPLICATE_q\ & 
-- (\my[8]~DUPLICATE_q\ & (!\XGA_Interface|Y\(7) $ (\my[7]~DUPLICATE_q\)))) ) ) ) # ( \XGA_Interface|Y\(9) & ( !\XGA_Interface|Y\(8) & ( (\my[9]~DUPLICATE_q\ & (!\my[8]~DUPLICATE_q\ & (!\XGA_Interface|Y\(7) $ (\my[7]~DUPLICATE_q\)))) ) ) ) # ( 
-- !\XGA_Interface|Y\(9) & ( !\XGA_Interface|Y\(8) & ( (!\my[9]~DUPLICATE_q\ & (!\my[8]~DUPLICATE_q\ & (!\XGA_Interface|Y\(7) $ (\my[7]~DUPLICATE_q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000100000010000000001000000001000000000100000010000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_my[9]~DUPLICATE_q\,
	datab => \XGA_Interface|ALT_INV_Y\(7),
	datac => \ALT_INV_my[8]~DUPLICATE_q\,
	datad => \ALT_INV_my[7]~DUPLICATE_q\,
	datae => \XGA_Interface|ALT_INV_Y\(9),
	dataf => \XGA_Interface|ALT_INV_Y\(8),
	combout => \XGA_R~0_combout\);

-- Location: FF_X57_Y1_N4
\XGA_Interface|Y[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:vcount[2]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|Y\(2));

-- Location: FF_X57_Y1_N56
\XGA_Interface|Y[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:vcount[3]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|Y\(3));

-- Location: FF_X60_Y2_N22
\XGA_Interface|Y[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:vcount[1]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|Y\(1));

-- Location: LABCELL_X57_Y1_N54
\XGA_R~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~2_combout\ = ( \XGA_Interface|Y\(3) & ( \XGA_Interface|Y\(1) & ( (my(3) & (my(1) & (!\XGA_Interface|Y\(2) $ (my(2))))) ) ) ) # ( !\XGA_Interface|Y\(3) & ( \XGA_Interface|Y\(1) & ( (!my(3) & (my(1) & (!\XGA_Interface|Y\(2) $ (my(2))))) ) ) ) # ( 
-- \XGA_Interface|Y\(3) & ( !\XGA_Interface|Y\(1) & ( (my(3) & (!my(1) & (!\XGA_Interface|Y\(2) $ (my(2))))) ) ) ) # ( !\XGA_Interface|Y\(3) & ( !\XGA_Interface|Y\(1) & ( (!my(3) & (!my(1) & (!\XGA_Interface|Y\(2) $ (my(2))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000001000010000000000010000100000000000100001000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_my(3),
	datab => ALT_INV_my(1),
	datac => \XGA_Interface|ALT_INV_Y\(2),
	datad => ALT_INV_my(2),
	datae => \XGA_Interface|ALT_INV_Y\(3),
	dataf => \XGA_Interface|ALT_INV_Y\(1),
	combout => \XGA_R~2_combout\);

-- Location: LABCELL_X55_Y1_N0
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( mx(0) ) + ( VCC ) + ( !VCC ))
-- \Add1~26\ = CARRY(( mx(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(0),
	cin => GND,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: FF_X55_Y1_N2
\mx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(0));

-- Location: LABCELL_X55_Y1_N3
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( mx(1) ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~30\ = CARRY(( mx(1) ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(1),
	cin => \Add1~26\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: FF_X55_Y1_N5
\mx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(1));

-- Location: LABCELL_X55_Y1_N6
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( mx(2) ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~34\ = CARRY(( mx(2) ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(2),
	cin => \Add1~30\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: FF_X55_Y1_N8
\mx[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(2));

-- Location: LABCELL_X55_Y1_N9
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( mx(3) ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~38\ = CARRY(( mx(3) ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(3),
	cin => \Add1~34\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: FF_X55_Y1_N11
\mx[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(3));

-- Location: LABCELL_X55_Y1_N12
\Add1~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~41_sumout\ = SUM(( mx(4) ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~42\ = CARRY(( mx(4) ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(4),
	cin => \Add1~38\,
	sumout => \Add1~41_sumout\,
	cout => \Add1~42\);

-- Location: FF_X55_Y1_N14
\mx[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~41_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(4));

-- Location: LABCELL_X55_Y1_N15
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( mx(5) ) + ( GND ) + ( \Add1~42\ ))
-- \Add1~10\ = CARRY(( mx(5) ) + ( GND ) + ( \Add1~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(5),
	cin => \Add1~42\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: FF_X55_Y1_N16
\mx[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(5));

-- Location: LABCELL_X55_Y1_N18
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( mx(6) ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~14\ = CARRY(( mx(6) ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(6),
	cin => \Add1~10\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\);

-- Location: FF_X55_Y1_N20
\mx[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(6));

-- Location: LABCELL_X55_Y1_N21
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( mx(7) ) + ( GND ) + ( \Add1~14\ ))
-- \Add1~18\ = CARRY(( mx(7) ) + ( GND ) + ( \Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(7),
	cin => \Add1~14\,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: FF_X55_Y1_N23
\mx[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(7));

-- Location: LABCELL_X55_Y1_N24
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( mx(8) ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~22\ = CARRY(( mx(8) ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_mx(8),
	cin => \Add1~18\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: FF_X55_Y1_N26
\mx[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(8));

-- Location: LABCELL_X55_Y1_N27
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( mx(9) ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~2\ = CARRY(( mx(9) ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(9),
	cin => \Add1~22\,
	sumout => \Add1~1_sumout\,
	cout => \Add1~2\);

-- Location: FF_X55_Y1_N29
\mx[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(9));

-- Location: LABCELL_X55_Y1_N30
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( mx(10) ) + ( GND ) + ( \Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(10),
	cin => \Add1~2\,
	sumout => \Add1~5_sumout\);

-- Location: FF_X55_Y1_N32
\mx[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mx(10));

-- Location: FF_X55_Y1_N28
\mx[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \mclock~q\,
	d => \Add1~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => mx(10),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \mx[9]~DUPLICATE_q\);

-- Location: LABCELL_X55_Y1_N36
\XGA_Interface|X[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|X[9]~feeder_combout\ = \XGA_Interface|XGA_driver:hcount[9]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_XGA_driver:hcount[9]~q\,
	combout => \XGA_Interface|X[9]~feeder_combout\);

-- Location: FF_X55_Y1_N38
\XGA_Interface|X[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|X[9]~feeder_combout\,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(9));

-- Location: FF_X56_Y1_N40
\XGA_Interface|X[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:hcount[10]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(10));

-- Location: FF_X59_Y1_N32
\XGA_Interface|Y[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:vcount[0]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|Y\(0));

-- Location: MLABCELL_X59_Y1_N30
\XGA_R~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~3_combout\ = ( \XGA_Interface|Y\(0) & ( my(0) & ( (!mx(10) & (!\XGA_Interface|X\(10) & (!\mx[9]~DUPLICATE_q\ $ (\XGA_Interface|X\(9))))) # (mx(10) & (\XGA_Interface|X\(10) & (!\mx[9]~DUPLICATE_q\ $ (\XGA_Interface|X\(9))))) ) ) ) # ( 
-- !\XGA_Interface|Y\(0) & ( !my(0) & ( (!mx(10) & (!\XGA_Interface|X\(10) & (!\mx[9]~DUPLICATE_q\ $ (\XGA_Interface|X\(9))))) # (mx(10) & (\XGA_Interface|X\(10) & (!\mx[9]~DUPLICATE_q\ $ (\XGA_Interface|X\(9))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001001000001000000000000000000000000000000001000001001000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(10),
	datab => \ALT_INV_mx[9]~DUPLICATE_q\,
	datac => \XGA_Interface|ALT_INV_X\(9),
	datad => \XGA_Interface|ALT_INV_X\(10),
	datae => \XGA_Interface|ALT_INV_Y\(0),
	dataf => ALT_INV_my(0),
	combout => \XGA_R~3_combout\);

-- Location: LABCELL_X55_Y1_N45
\XGA_Interface|X[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|X[6]~feeder_combout\ = \XGA_Interface|XGA_driver:hcount[6]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_XGA_driver:hcount[6]~q\,
	combout => \XGA_Interface|X[6]~feeder_combout\);

-- Location: FF_X55_Y1_N46
\XGA_Interface|X[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|X[6]~feeder_combout\,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(6));

-- Location: FF_X55_Y1_N52
\XGA_Interface|X[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:hcount[7]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(7));

-- Location: FF_X55_Y1_N56
\XGA_Interface|X[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:hcount[8]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(8));

-- Location: LABCELL_X55_Y1_N54
\XGA_R~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~4_combout\ = ( \XGA_Interface|X\(8) & ( mx(6) & ( (mx(8) & (\XGA_Interface|X\(6) & (!mx(7) $ (\XGA_Interface|X\(7))))) ) ) ) # ( !\XGA_Interface|X\(8) & ( mx(6) & ( (!mx(8) & (\XGA_Interface|X\(6) & (!mx(7) $ (\XGA_Interface|X\(7))))) ) ) ) # ( 
-- \XGA_Interface|X\(8) & ( !mx(6) & ( (mx(8) & (!\XGA_Interface|X\(6) & (!mx(7) $ (\XGA_Interface|X\(7))))) ) ) ) # ( !\XGA_Interface|X\(8) & ( !mx(6) & ( (!mx(8) & (!\XGA_Interface|X\(6) & (!mx(7) $ (\XGA_Interface|X\(7))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000001000010000000000010000100000000000100001000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(8),
	datab => \XGA_Interface|ALT_INV_X\(6),
	datac => ALT_INV_mx(7),
	datad => \XGA_Interface|ALT_INV_X\(7),
	datae => \XGA_Interface|ALT_INV_X\(8),
	dataf => ALT_INV_mx(6),
	combout => \XGA_R~4_combout\);

-- Location: FF_X56_Y1_N34
\XGA_Interface|XGA_driver:hcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|Add0~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \XGA_Interface|LessThan4~3_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_driver:hcount[3]~q\);

-- Location: FF_X55_Y1_N47
\XGA_Interface|X[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:hcount[3]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(3));

-- Location: FF_X55_Y1_N44
\XGA_Interface|X[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:hcount[4]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(4));

-- Location: LABCELL_X55_Y1_N42
\XGA_R~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~6_combout\ = ( mx(4) & ( (\XGA_Interface|X\(4) & (!mx(3) $ (\XGA_Interface|X\(3)))) ) ) # ( !mx(4) & ( (!\XGA_Interface|X\(4) & (!mx(3) $ (\XGA_Interface|X\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001100000000110000110000000000000000110000110000000011000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_mx(3),
	datac => \XGA_Interface|ALT_INV_X\(3),
	datad => \XGA_Interface|ALT_INV_X\(4),
	dataf => ALT_INV_mx(4),
	combout => \XGA_R~6_combout\);

-- Location: FF_X55_Y1_N41
\XGA_Interface|X[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:hcount[5]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(5));

-- Location: FF_X55_Y1_N37
\XGA_Interface|X[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:hcount[0]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(0));

-- Location: FF_X55_Y1_N50
\XGA_Interface|X[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:hcount[2]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(2));

-- Location: FF_X55_Y1_N58
\XGA_Interface|X[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_Interface|XGA_driver:hcount[1]~q\,
	sload => VCC,
	ena => \XGA_Interface|X[10]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|X\(1));

-- Location: LABCELL_X55_Y1_N48
\XGA_R~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~5_combout\ = ( \XGA_Interface|X\(2) & ( \XGA_Interface|X\(1) & ( (mx(2) & (mx(1) & (!mx(0) $ (\XGA_Interface|X\(0))))) ) ) ) # ( !\XGA_Interface|X\(2) & ( \XGA_Interface|X\(1) & ( (!mx(2) & (mx(1) & (!mx(0) $ (\XGA_Interface|X\(0))))) ) ) ) # ( 
-- \XGA_Interface|X\(2) & ( !\XGA_Interface|X\(1) & ( (mx(2) & (!mx(1) & (!mx(0) $ (\XGA_Interface|X\(0))))) ) ) ) # ( !\XGA_Interface|X\(2) & ( !\XGA_Interface|X\(1) & ( (!mx(2) & (!mx(1) & (!mx(0) $ (\XGA_Interface|X\(0))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000001000000001000000001000000001000000001000000001000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mx(0),
	datab => ALT_INV_mx(2),
	datac => ALT_INV_mx(1),
	datad => \XGA_Interface|ALT_INV_X\(0),
	datae => \XGA_Interface|ALT_INV_X\(2),
	dataf => \XGA_Interface|ALT_INV_X\(1),
	combout => \XGA_R~5_combout\);

-- Location: LABCELL_X55_Y1_N39
\XGA_R~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~7_combout\ = ( \XGA_R~5_combout\ & ( (\XGA_R~4_combout\ & (\XGA_R~6_combout\ & (!mx(5) $ (\XGA_Interface|X\(5))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010000000000010001000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~4_combout\,
	datab => \ALT_INV_XGA_R~6_combout\,
	datac => ALT_INV_mx(5),
	datad => \XGA_Interface|ALT_INV_X\(5),
	dataf => \ALT_INV_XGA_R~5_combout\,
	combout => \XGA_R~7_combout\);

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

-- Location: LABCELL_X80_Y4_N3
\XGA_R~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~8_combout\ = ( \XGA_R~7_combout\ & ( \SW[7]~input_o\ & ( (\XGA_R~1_combout\ & (\XGA_R~0_combout\ & (\XGA_R~2_combout\ & \XGA_R~3_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~1_combout\,
	datab => \ALT_INV_XGA_R~0_combout\,
	datac => \ALT_INV_XGA_R~2_combout\,
	datad => \ALT_INV_XGA_R~3_combout\,
	datae => \ALT_INV_XGA_R~7_combout\,
	dataf => \ALT_INV_SW[7]~input_o\,
	combout => \XGA_R~8_combout\);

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

-- Location: LABCELL_X80_Y4_N6
\XGA_R~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~9_combout\ = ( \XGA_R~7_combout\ & ( \SW[8]~input_o\ & ( (\XGA_R~3_combout\ & (\XGA_R~2_combout\ & (\XGA_R~1_combout\ & \XGA_R~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~3_combout\,
	datab => \ALT_INV_XGA_R~2_combout\,
	datac => \ALT_INV_XGA_R~1_combout\,
	datad => \ALT_INV_XGA_R~0_combout\,
	datae => \ALT_INV_XGA_R~7_combout\,
	dataf => \ALT_INV_SW[8]~input_o\,
	combout => \XGA_R~9_combout\);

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

-- Location: LABCELL_X80_Y4_N15
\XGA_R~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_R~10_combout\ = ( \XGA_R~7_combout\ & ( \SW[9]~input_o\ & ( (\XGA_R~1_combout\ & (\XGA_R~0_combout\ & (\XGA_R~2_combout\ & \XGA_R~3_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~1_combout\,
	datab => \ALT_INV_XGA_R~0_combout\,
	datac => \ALT_INV_XGA_R~2_combout\,
	datad => \ALT_INV_XGA_R~3_combout\,
	datae => \ALT_INV_XGA_R~7_combout\,
	dataf => \ALT_INV_SW[9]~input_o\,
	combout => \XGA_R~10_combout\);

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

-- Location: LABCELL_X80_Y4_N18
\XGA_G~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_G~0_combout\ = ( \XGA_R~7_combout\ & ( \SW[3]~input_o\ & ( (\XGA_R~3_combout\ & (\XGA_R~2_combout\ & (\XGA_R~1_combout\ & \XGA_R~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~3_combout\,
	datab => \ALT_INV_XGA_R~2_combout\,
	datac => \ALT_INV_XGA_R~1_combout\,
	datad => \ALT_INV_XGA_R~0_combout\,
	datae => \ALT_INV_XGA_R~7_combout\,
	dataf => \ALT_INV_SW[3]~input_o\,
	combout => \XGA_G~0_combout\);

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

-- Location: LABCELL_X80_Y4_N27
\XGA_G~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_G~1_combout\ = ( \XGA_R~7_combout\ & ( \SW[4]~input_o\ & ( (\XGA_R~1_combout\ & (\XGA_R~0_combout\ & (\XGA_R~2_combout\ & \XGA_R~3_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~1_combout\,
	datab => \ALT_INV_XGA_R~0_combout\,
	datac => \ALT_INV_XGA_R~2_combout\,
	datad => \ALT_INV_XGA_R~3_combout\,
	datae => \ALT_INV_XGA_R~7_combout\,
	dataf => \ALT_INV_SW[4]~input_o\,
	combout => \XGA_G~1_combout\);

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

-- Location: LABCELL_X80_Y4_N30
\XGA_G~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_G~2_combout\ = ( \XGA_R~7_combout\ & ( \SW[5]~input_o\ & ( (\XGA_R~3_combout\ & (\XGA_R~2_combout\ & (\XGA_R~1_combout\ & \XGA_R~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~3_combout\,
	datab => \ALT_INV_XGA_R~2_combout\,
	datac => \ALT_INV_XGA_R~1_combout\,
	datad => \ALT_INV_XGA_R~0_combout\,
	datae => \ALT_INV_XGA_R~7_combout\,
	dataf => \ALT_INV_SW[5]~input_o\,
	combout => \XGA_G~2_combout\);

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

-- Location: LABCELL_X80_Y4_N39
\XGA_G~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_G~3_combout\ = ( \XGA_R~7_combout\ & ( \SW[6]~input_o\ & ( (\XGA_R~1_combout\ & (\XGA_R~0_combout\ & (\XGA_R~2_combout\ & \XGA_R~3_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~1_combout\,
	datab => \ALT_INV_XGA_R~0_combout\,
	datac => \ALT_INV_XGA_R~2_combout\,
	datad => \ALT_INV_XGA_R~3_combout\,
	datae => \ALT_INV_XGA_R~7_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \XGA_G~3_combout\);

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

-- Location: LABCELL_X80_Y4_N42
\XGA_B~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_B~0_combout\ = ( \SW[0]~input_o\ & ( \XGA_R~7_combout\ & ( (\XGA_R~3_combout\ & (\XGA_R~2_combout\ & (\XGA_R~1_combout\ & \XGA_R~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~3_combout\,
	datab => \ALT_INV_XGA_R~2_combout\,
	datac => \ALT_INV_XGA_R~1_combout\,
	datad => \ALT_INV_XGA_R~0_combout\,
	datae => \ALT_INV_SW[0]~input_o\,
	dataf => \ALT_INV_XGA_R~7_combout\,
	combout => \XGA_B~0_combout\);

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

-- Location: LABCELL_X80_Y4_N51
\XGA_B~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_B~1_combout\ = ( \XGA_R~7_combout\ & ( \SW[1]~input_o\ & ( (\XGA_R~1_combout\ & (\XGA_R~0_combout\ & (\XGA_R~2_combout\ & \XGA_R~3_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~1_combout\,
	datab => \ALT_INV_XGA_R~0_combout\,
	datac => \ALT_INV_XGA_R~2_combout\,
	datad => \ALT_INV_XGA_R~3_combout\,
	datae => \ALT_INV_XGA_R~7_combout\,
	dataf => \ALT_INV_SW[1]~input_o\,
	combout => \XGA_B~1_combout\);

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

-- Location: LABCELL_X80_Y4_N54
\XGA_B~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_B~2_combout\ = ( \XGA_R~7_combout\ & ( \SW[2]~input_o\ & ( (\XGA_R~3_combout\ & (\XGA_R~2_combout\ & (\XGA_R~1_combout\ & \XGA_R~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_R~3_combout\,
	datab => \ALT_INV_XGA_R~2_combout\,
	datac => \ALT_INV_XGA_R~1_combout\,
	datad => \ALT_INV_XGA_R~0_combout\,
	datae => \ALT_INV_XGA_R~7_combout\,
	dataf => \ALT_INV_SW[2]~input_o\,
	combout => \XGA_B~2_combout\);

-- Location: LABCELL_X61_Y2_N3
\XGA_Interface|XGA_driver~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_driver~0_combout\ = ( \XGA_Interface|XGA_driver:vcount[8]~q\ & ( (!\XGA_Interface|XGA_driver:hcount[10]~q\ & !\XGA_Interface|XGA_driver:vcount[9]~q\) ) ) # ( !\XGA_Interface|XGA_driver:vcount[8]~q\ & ( 
-- !\XGA_Interface|XGA_driver:hcount[10]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010100000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_XGA_driver:hcount[10]~q\,
	datac => \XGA_Interface|ALT_INV_XGA_driver:vcount[9]~q\,
	dataf => \XGA_Interface|ALT_INV_XGA_driver:vcount[8]~q\,
	combout => \XGA_Interface|XGA_driver~0_combout\);

-- Location: FF_X61_Y2_N4
\XGA_Interface|XGA_BLANK\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|XGA_driver~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_BLANK~q\);

-- Location: LABCELL_X56_Y1_N42
\XGA_Interface|XGA_HS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_HS~0_combout\ = ( \XGA_Interface|LessThan4~1_combout\ & ( \XGA_Interface|Add0~9_sumout\ & ( (!\XGA_Interface|Add0~13_sumout\ & (!\XGA_Interface|Add0~5_sumout\ & ((!\XGA_Interface|LessThan4~2_combout\) # 
-- (\XGA_Interface|LessThan4~0_combout\)))) ) ) ) # ( !\XGA_Interface|LessThan4~1_combout\ & ( \XGA_Interface|Add0~9_sumout\ & ( (!\XGA_Interface|LessThan4~2_combout\ & (!\XGA_Interface|Add0~13_sumout\ & !\XGA_Interface|Add0~5_sumout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010000000100000001000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_LessThan4~2_combout\,
	datab => \XGA_Interface|ALT_INV_Add0~13_sumout\,
	datac => \XGA_Interface|ALT_INV_Add0~5_sumout\,
	datad => \XGA_Interface|ALT_INV_LessThan4~0_combout\,
	datae => \XGA_Interface|ALT_INV_LessThan4~1_combout\,
	dataf => \XGA_Interface|ALT_INV_Add0~9_sumout\,
	combout => \XGA_Interface|XGA_HS~0_combout\);

-- Location: LABCELL_X56_Y1_N51
\XGA_Interface|XGA_HS~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_HS~2_combout\ = ( \XGA_Interface|Add0~29_sumout\ & ( (!\XGA_Interface|Add0~41_sumout\ & (!\XGA_Interface|Add0~37_sumout\ & \XGA_Interface|Add0~33_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000100010000000000010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_Add0~41_sumout\,
	datab => \XGA_Interface|ALT_INV_Add0~37_sumout\,
	datad => \XGA_Interface|ALT_INV_Add0~33_sumout\,
	dataf => \XGA_Interface|ALT_INV_Add0~29_sumout\,
	combout => \XGA_Interface|XGA_HS~2_combout\);

-- Location: LABCELL_X56_Y1_N48
\XGA_Interface|XGA_HS~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_HS~3_combout\ = ( !\XGA_Interface|Add0~29_sumout\ & ( (\XGA_Interface|Add0~41_sumout\ & (\XGA_Interface|Add0~37_sumout\ & !\XGA_Interface|Add0~33_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000010000000100000001000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_Add0~41_sumout\,
	datab => \XGA_Interface|ALT_INV_Add0~37_sumout\,
	datac => \XGA_Interface|ALT_INV_Add0~33_sumout\,
	dataf => \XGA_Interface|ALT_INV_Add0~29_sumout\,
	combout => \XGA_Interface|XGA_HS~3_combout\);

-- Location: LABCELL_X56_Y1_N57
\XGA_Interface|XGA_HS~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_HS~1_combout\ = ( !\XGA_Interface|Add0~17_sumout\ & ( (!\XGA_Interface|Add0~21_sumout\ & !\XGA_Interface|Add0~25_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_Add0~21_sumout\,
	datad => \XGA_Interface|ALT_INV_Add0~25_sumout\,
	dataf => \XGA_Interface|ALT_INV_Add0~17_sumout\,
	combout => \XGA_Interface|XGA_HS~1_combout\);

-- Location: MLABCELL_X59_Y1_N6
\XGA_Interface|XGA_HS~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_HS~4_combout\ = ( \XGA_Interface|XGA_HS~q\ & ( \XGA_Interface|XGA_HS~1_combout\ & ( (!\XGA_Interface|XGA_HS~0_combout\) # ((!\XGA_Interface|Add0~1_sumout\) # (!\XGA_Interface|XGA_HS~3_combout\)) ) ) ) # ( !\XGA_Interface|XGA_HS~q\ & ( 
-- \XGA_Interface|XGA_HS~1_combout\ & ( (\XGA_Interface|XGA_HS~0_combout\ & (\XGA_Interface|Add0~1_sumout\ & (\XGA_Interface|XGA_HS~2_combout\ & !\XGA_Interface|XGA_HS~3_combout\))) ) ) ) # ( \XGA_Interface|XGA_HS~q\ & ( !\XGA_Interface|XGA_HS~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000001000000001111111111101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_XGA_HS~0_combout\,
	datab => \XGA_Interface|ALT_INV_Add0~1_sumout\,
	datac => \XGA_Interface|ALT_INV_XGA_HS~2_combout\,
	datad => \XGA_Interface|ALT_INV_XGA_HS~3_combout\,
	datae => \XGA_Interface|ALT_INV_XGA_HS~q\,
	dataf => \XGA_Interface|ALT_INV_XGA_HS~1_combout\,
	combout => \XGA_Interface|XGA_HS~4_combout\);

-- Location: FF_X59_Y1_N8
\XGA_Interface|XGA_HS\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|XGA_HS~4_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_HS~q\);

-- Location: LABCELL_X61_Y2_N24
\XGA_Interface|XGA_VS~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_VS~3_combout\ = (!\XGA_Interface|Add1~37_sumout\ & \XGA_Interface|Add1~33_sumout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \XGA_Interface|ALT_INV_Add1~37_sumout\,
	datad => \XGA_Interface|ALT_INV_Add1~33_sumout\,
	combout => \XGA_Interface|XGA_VS~3_combout\);

-- Location: LABCELL_X60_Y2_N6
\XGA_Interface|XGA_VS~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_VS~5_combout\ = ( !\XGA_Interface|XGA_driver:vcount[5]~q\ & ( !\XGA_Interface|XGA_driver:vcount[4]~q\ & ( (\XGA_Interface|LessThan3~0_combout\ & (\XGA_Interface|XGA_driver:vcount[0]~q\ & (!\XGA_Interface|XGA_driver:vcount[2]~q\ & 
-- \XGA_Interface|vcount~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_LessThan3~0_combout\,
	datab => \XGA_Interface|ALT_INV_XGA_driver:vcount[0]~q\,
	datac => \XGA_Interface|ALT_INV_XGA_driver:vcount[2]~q\,
	datad => \XGA_Interface|ALT_INV_vcount~1_combout\,
	datae => \XGA_Interface|ALT_INV_XGA_driver:vcount[5]~q\,
	dataf => \XGA_Interface|ALT_INV_XGA_driver:vcount[4]~q\,
	combout => \XGA_Interface|XGA_VS~5_combout\);

-- Location: LABCELL_X60_Y2_N0
\XGA_Interface|XGA_VS~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_VS~6_combout\ = ( !\XGA_Interface|XGA_VS~q\ & ( \XGA_Interface|LessThan4~3_combout\ & ( \XGA_Interface|vcount~2_combout\ ) ) ) # ( \XGA_Interface|XGA_VS~q\ & ( !\XGA_Interface|LessThan4~3_combout\ & ( (\XGA_Interface|XGA_VS~5_combout\ & 
-- (!\XGA_Interface|XGA_driver:vcount[1]~q\ & \XGA_Interface|XGA_driver:vcount[3]~q\)) ) ) ) # ( !\XGA_Interface|XGA_VS~q\ & ( !\XGA_Interface|LessThan4~3_combout\ & ( ((!\XGA_Interface|XGA_VS~5_combout\) # ((!\XGA_Interface|XGA_driver:vcount[1]~q\) # 
-- (\XGA_Interface|XGA_driver:vcount[3]~q\))) # (\XGA_Interface|vcount~2_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110111111111000000000011000001010101010101010000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_vcount~2_combout\,
	datab => \XGA_Interface|ALT_INV_XGA_VS~5_combout\,
	datac => \XGA_Interface|ALT_INV_XGA_driver:vcount[1]~q\,
	datad => \XGA_Interface|ALT_INV_XGA_driver:vcount[3]~q\,
	datae => \XGA_Interface|ALT_INV_XGA_VS~q\,
	dataf => \XGA_Interface|ALT_INV_LessThan4~3_combout\,
	combout => \XGA_Interface|XGA_VS~6_combout\);

-- Location: LABCELL_X60_Y2_N12
\XGA_Interface|XGA_VS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_VS~0_combout\ = ( !\XGA_Interface|Add1~5_sumout\ & ( \XGA_Interface|Add1~1_sumout\ & ( (!\XGA_Interface|Add1~17_sumout\ & (!\XGA_Interface|Add1~13_sumout\ & (!\XGA_Interface|Add1~21_sumout\ & !\XGA_Interface|Add1~9_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_Add1~17_sumout\,
	datab => \XGA_Interface|ALT_INV_Add1~13_sumout\,
	datac => \XGA_Interface|ALT_INV_Add1~21_sumout\,
	datad => \XGA_Interface|ALT_INV_Add1~9_sumout\,
	datae => \XGA_Interface|ALT_INV_Add1~5_sumout\,
	dataf => \XGA_Interface|ALT_INV_Add1~1_sumout\,
	combout => \XGA_Interface|XGA_VS~0_combout\);

-- Location: LABCELL_X61_Y2_N15
\XGA_Interface|XGA_VS~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_VS~2_combout\ = ( !\XGA_Interface|vcount~2_combout\ & ( (\XGA_Interface|Add1~37_sumout\ & (!\XGA_Interface|Add1~33_sumout\ & \XGA_Interface|LessThan4~3_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010000000000000101000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_Add1~37_sumout\,
	datac => \XGA_Interface|ALT_INV_Add1~33_sumout\,
	datad => \XGA_Interface|ALT_INV_LessThan4~3_combout\,
	dataf => \XGA_Interface|ALT_INV_vcount~2_combout\,
	combout => \XGA_Interface|XGA_VS~2_combout\);

-- Location: LABCELL_X61_Y2_N27
\XGA_Interface|XGA_VS~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_VS~4_combout\ = (\XGA_Interface|LessThan4~2_combout\ & (!\XGA_Interface|XGA_VS~q\ & ((!\XGA_Interface|LessThan4~1_combout\) # (!\XGA_Interface|LessThan4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001000000000001100100000000000110010000000000011001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_LessThan4~1_combout\,
	datab => \XGA_Interface|ALT_INV_LessThan4~2_combout\,
	datac => \XGA_Interface|ALT_INV_LessThan4~0_combout\,
	datad => \XGA_Interface|ALT_INV_XGA_VS~q\,
	combout => \XGA_Interface|XGA_VS~4_combout\);

-- Location: MLABCELL_X59_Y2_N30
\XGA_Interface|XGA_VS~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_VS~1_combout\ = ( \XGA_Interface|Add1~25_sumout\ & ( \XGA_Interface|Add1~29_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \XGA_Interface|ALT_INV_Add1~25_sumout\,
	dataf => \XGA_Interface|ALT_INV_Add1~29_sumout\,
	combout => \XGA_Interface|XGA_VS~1_combout\);

-- Location: LABCELL_X61_Y2_N6
\XGA_Interface|XGA_VS~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_Interface|XGA_VS~7_combout\ = ( \XGA_Interface|XGA_VS~4_combout\ & ( \XGA_Interface|XGA_VS~1_combout\ & ( (\XGA_Interface|XGA_VS~3_combout\ & (!\XGA_Interface|XGA_VS~6_combout\ & (\XGA_Interface|XGA_VS~0_combout\ & 
-- !\XGA_Interface|XGA_VS~2_combout\))) ) ) ) # ( !\XGA_Interface|XGA_VS~4_combout\ & ( \XGA_Interface|XGA_VS~1_combout\ & ( (!\XGA_Interface|XGA_VS~6_combout\ & ((!\XGA_Interface|XGA_VS~0_combout\) # (!\XGA_Interface|XGA_VS~2_combout\))) ) ) ) # ( 
-- !\XGA_Interface|XGA_VS~4_combout\ & ( !\XGA_Interface|XGA_VS~1_combout\ & ( !\XGA_Interface|XGA_VS~6_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100000000000000000011001100110000000000010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \XGA_Interface|ALT_INV_XGA_VS~3_combout\,
	datab => \XGA_Interface|ALT_INV_XGA_VS~6_combout\,
	datac => \XGA_Interface|ALT_INV_XGA_VS~0_combout\,
	datad => \XGA_Interface|ALT_INV_XGA_VS~2_combout\,
	datae => \XGA_Interface|ALT_INV_XGA_VS~4_combout\,
	dataf => \XGA_Interface|ALT_INV_XGA_VS~1_combout\,
	combout => \XGA_Interface|XGA_VS~7_combout\);

-- Location: FF_X61_Y2_N7
\XGA_Interface|XGA_VS\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_Interface|XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_Interface|XGA_VS~7_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_Interface|XGA_VS~q\);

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

-- Location: LABCELL_X31_Y27_N0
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


