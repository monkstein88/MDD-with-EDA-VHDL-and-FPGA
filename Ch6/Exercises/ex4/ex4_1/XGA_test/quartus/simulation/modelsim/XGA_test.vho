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

-- DATE "09/29/2022 23:47:50"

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
	XGA_PCLK : BUFFER std_logic;
	XGA_R : OUT std_logic_vector(7 DOWNTO 0);
	XGA_G : OUT std_logic_vector(7 DOWNTO 0);
	XGA_B : OUT std_logic_vector(7 DOWNTO 0);
	XGA_VS : OUT std_logic;
	XGA_HS : OUT std_logic;
	XGA_BLANK : OUT std_logic;
	X : OUT std_logic_vector(10 DOWNTO 0);
	Y : OUT std_logic_vector(9 DOWNTO 0)
	);
END XGA_test;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- XGA_PCLK	=>  Location: PIN_AK21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_R[0]	=>  Location: PIN_AK29,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_R[1]	=>  Location: PIN_AK28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_R[2]	=>  Location: PIN_AK27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_R[3]	=>  Location: PIN_AJ27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_R[4]	=>  Location: PIN_AH27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_R[5]	=>  Location: PIN_AF26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_R[6]	=>  Location: PIN_AG26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_R[7]	=>  Location: PIN_AJ26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_G[0]	=>  Location: PIN_AK26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_G[1]	=>  Location: PIN_AJ25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_G[2]	=>  Location: PIN_AH25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_G[3]	=>  Location: PIN_AK24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_G[4]	=>  Location: PIN_AJ24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_G[5]	=>  Location: PIN_AH24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_G[6]	=>  Location: PIN_AK23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_G[7]	=>  Location: PIN_AH23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_B[0]	=>  Location: PIN_AJ21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_B[1]	=>  Location: PIN_AJ20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_B[2]	=>  Location: PIN_AH20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_B[3]	=>  Location: PIN_AJ19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_B[4]	=>  Location: PIN_AH19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_B[5]	=>  Location: PIN_AJ17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_B[6]	=>  Location: PIN_AJ16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_B[7]	=>  Location: PIN_AK16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_VS	=>  Location: PIN_AK18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_HS	=>  Location: PIN_AK19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- XGA_BLANK	=>  Location: PIN_AK22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[0]	=>  Location: PIN_W17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[1]	=>  Location: PIN_AF16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[2]	=>  Location: PIN_AF19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[3]	=>  Location: PIN_AG23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[4]	=>  Location: PIN_AG21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[5]	=>  Location: PIN_AD17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[6]	=>  Location: PIN_AE16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[7]	=>  Location: PIN_V16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[8]	=>  Location: PIN_AC18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[9]	=>  Location: PIN_AH18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- X[10]	=>  Location: PIN_AG20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- Y[0]	=>  Location: PIN_AG17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- Y[1]	=>  Location: PIN_AH17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- Y[2]	=>  Location: PIN_AF18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- Y[3]	=>  Location: PIN_AB17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- Y[4]	=>  Location: PIN_AG16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- Y[5]	=>  Location: PIN_AA16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- Y[6]	=>  Location: PIN_W16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- Y[7]	=>  Location: PIN_AG18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- Y[8]	=>  Location: PIN_V17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- Y[9]	=>  Location: PIN_AE17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 16mA
-- SW[7]	=>  Location: PIN_AD30,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AC29,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AA30,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AC30,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_W25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_V25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AC28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB30,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_Y27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AB28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default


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
SIGNAL ww_XGA_PCLK : std_logic;
SIGNAL ww_XGA_R : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_XGA_G : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_XGA_B : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_XGA_VS : std_logic;
SIGNAL ww_XGA_HS : std_logic;
SIGNAL ww_XGA_BLANK : std_logic;
SIGNAL ww_X : std_logic_vector(10 DOWNTO 0);
SIGNAL ww_Y : std_logic_vector(9 DOWNTO 0);
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \Add0~5_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[0]~q\ : std_logic;
SIGNAL \Add0~6\ : std_logic;
SIGNAL \Add0~9_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[1]~q\ : std_logic;
SIGNAL \Add0~10\ : std_logic;
SIGNAL \Add0~13_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[2]~q\ : std_logic;
SIGNAL \Add0~14\ : std_logic;
SIGNAL \Add0~29_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[3]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~30\ : std_logic;
SIGNAL \Add0~33_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[4]~q\ : std_logic;
SIGNAL \Add0~34\ : std_logic;
SIGNAL \Add0~37_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[5]~q\ : std_logic;
SIGNAL \Add0~38\ : std_logic;
SIGNAL \Add0~17_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[6]~q\ : std_logic;
SIGNAL \Add0~18\ : std_logic;
SIGNAL \Add0~41_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[7]~q\ : std_logic;
SIGNAL \Add0~42\ : std_logic;
SIGNAL \Add0~21_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[8]~q\ : std_logic;
SIGNAL \Add0~22\ : std_logic;
SIGNAL \Add0~25_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[9]~q\ : std_logic;
SIGNAL \Add0~26\ : std_logic;
SIGNAL \Add0~1_sumout\ : std_logic;
SIGNAL \XGA_driver:hcount[10]~q\ : std_logic;
SIGNAL \LessThan4~2_combout\ : std_logic;
SIGNAL \LessThan4~1_combout\ : std_logic;
SIGNAL \LessThan4~0_combout\ : std_logic;
SIGNAL \LessThan4~3_combout\ : std_logic;
SIGNAL \XGA_driver:vcount[0]~q\ : std_logic;
SIGNAL \Add1~2\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \XGA_driver:vcount[1]~q\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \XGA_driver:vcount[2]~q\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \XGA_driver:vcount[3]~q\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \XGA_driver:vcount[4]~q\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \XGA_driver:vcount[5]~q\ : std_logic;
SIGNAL \Add1~14\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \XGA_driver:vcount[6]~q\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \XGA_driver:vcount[7]~q\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \XGA_driver:vcount[8]~q\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \XGA_driver:vcount[9]~q\ : std_logic;
SIGNAL \LessThan3~0_combout\ : std_logic;
SIGNAL \vcount~0_combout\ : std_logic;
SIGNAL \vcount~1_combout\ : std_logic;
SIGNAL \vcount~2_combout\ : std_logic;
SIGNAL \XGA_VS~5_combout\ : std_logic;
SIGNAL \XGA_VS~6_combout\ : std_logic;
SIGNAL \XGA_VS~1_combout\ : std_logic;
SIGNAL \XGA_VS~2_combout\ : std_logic;
SIGNAL \XGA_VS~0_combout\ : std_logic;
SIGNAL \XGA_VS~3_combout\ : std_logic;
SIGNAL \XGA_VS~4_combout\ : std_logic;
SIGNAL \XGA_VS~7_combout\ : std_logic;
SIGNAL \XGA_VS~reg0_q\ : std_logic;
SIGNAL \XGA_HS~2_combout\ : std_logic;
SIGNAL \XGA_HS~1_combout\ : std_logic;
SIGNAL \XGA_HS~3_combout\ : std_logic;
SIGNAL \XGA_HS~0_combout\ : std_logic;
SIGNAL \XGA_HS~4_combout\ : std_logic;
SIGNAL \XGA_HS~reg0_q\ : std_logic;
SIGNAL \XGA_driver~0_combout\ : std_logic;
SIGNAL \XGA_BLANK~reg0_q\ : std_logic;
SIGNAL \X[0]~reg0feeder_combout\ : std_logic;
SIGNAL \X[0]~0_combout\ : std_logic;
SIGNAL \X[0]~reg0_q\ : std_logic;
SIGNAL \X[1]~reg0feeder_combout\ : std_logic;
SIGNAL \X[1]~reg0_q\ : std_logic;
SIGNAL \X[2]~reg0_q\ : std_logic;
SIGNAL \XGA_driver:hcount[3]~q\ : std_logic;
SIGNAL \X[3]~reg0_q\ : std_logic;
SIGNAL \X[4]~reg0_q\ : std_logic;
SIGNAL \X[5]~reg0feeder_combout\ : std_logic;
SIGNAL \X[5]~reg0_q\ : std_logic;
SIGNAL \X[6]~reg0_q\ : std_logic;
SIGNAL \X[7]~reg0feeder_combout\ : std_logic;
SIGNAL \X[7]~reg0_q\ : std_logic;
SIGNAL \X[8]~reg0_q\ : std_logic;
SIGNAL \X[9]~reg0feeder_combout\ : std_logic;
SIGNAL \X[9]~reg0_q\ : std_logic;
SIGNAL \X[10]~reg0_q\ : std_logic;
SIGNAL \Y[0]~reg0_q\ : std_logic;
SIGNAL \Y[1]~reg0_q\ : std_logic;
SIGNAL \Y[2]~reg0_q\ : std_logic;
SIGNAL \Y[3]~reg0_q\ : std_logic;
SIGNAL \Y[4]~reg0_q\ : std_logic;
SIGNAL \Y[5]~reg0_q\ : std_logic;
SIGNAL \Y[6]~reg0_q\ : std_logic;
SIGNAL \Y[7]~reg0_q\ : std_logic;
SIGNAL \Y[8]~reg0_q\ : std_logic;
SIGNAL \Y[9]~reg0_q\ : std_logic;
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|fboutclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \ALT_INV_XGA_driver:hcount[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_XGA_HS~3_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_HS~2_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_HS~1_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_HS~0_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_VS~6_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_VS~5_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_VS~4_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_VS~3_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_VS~2_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~0_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~1_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan4~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan4~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan4~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan4~0_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_VS~1_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_VS~0_combout\ : std_logic;
SIGNAL \ALT_INV_XGA_HS~reg0_q\ : std_logic;
SIGNAL \ALT_INV_XGA_VS~reg0_q\ : std_logic;
SIGNAL \ALT_INV_Add0~41_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~37_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~33_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~37_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~33_sumout\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:vcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:vcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:vcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:vcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:vcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:vcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:vcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:vcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:vcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:vcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:hcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:hcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:hcount[10]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:hcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:hcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:hcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:hcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:hcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:hcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_XGA_driver:hcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_Add1~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~1_sumout\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_KEY <= KEY;
ww_SW <= SW;
XGA_PCLK <= ww_XGA_PCLK;
XGA_R <= ww_XGA_R;
XGA_G <= ww_XGA_G;
XGA_B <= ww_XGA_B;
XGA_VS <= ww_XGA_VS;
XGA_HS <= ww_XGA_HS;
XGA_BLANK <= ww_XGA_BLANK;
X <= ww_X;
Y <= ww_Y;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(0);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(1);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(2);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(3);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(4);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(5);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(6);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(7);

\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(0);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(1);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(2);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(3);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(4);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(5);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(6);
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(7);

\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ <= (gnd & gnd & gnd & \CLOCK_50M~input_o\);

\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ <= (\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ & \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ & 
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ & \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ & \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ & 
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ & \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ & \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\);

\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ <= \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\(6);

\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ <= (\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ & \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\
& \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ & \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ & \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ & 
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ & \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ & \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\);
\ALT_INV_XGA_driver:hcount[3]~DUPLICATE_q\ <= NOT \XGA_driver:hcount[3]~DUPLICATE_q\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_XGA_HS~3_combout\ <= NOT \XGA_HS~3_combout\;
\ALT_INV_XGA_HS~2_combout\ <= NOT \XGA_HS~2_combout\;
\ALT_INV_XGA_HS~1_combout\ <= NOT \XGA_HS~1_combout\;
\ALT_INV_XGA_HS~0_combout\ <= NOT \XGA_HS~0_combout\;
\ALT_INV_XGA_VS~6_combout\ <= NOT \XGA_VS~6_combout\;
\ALT_INV_XGA_VS~5_combout\ <= NOT \XGA_VS~5_combout\;
\ALT_INV_XGA_VS~4_combout\ <= NOT \XGA_VS~4_combout\;
\ALT_INV_XGA_VS~3_combout\ <= NOT \XGA_VS~3_combout\;
\ALT_INV_XGA_VS~2_combout\ <= NOT \XGA_VS~2_combout\;
\ALT_INV_vcount~2_combout\ <= NOT \vcount~2_combout\;
\ALT_INV_LessThan3~0_combout\ <= NOT \LessThan3~0_combout\;
\ALT_INV_vcount~1_combout\ <= NOT \vcount~1_combout\;
\ALT_INV_vcount~0_combout\ <= NOT \vcount~0_combout\;
\ALT_INV_LessThan4~3_combout\ <= NOT \LessThan4~3_combout\;
\ALT_INV_LessThan4~2_combout\ <= NOT \LessThan4~2_combout\;
\ALT_INV_LessThan4~1_combout\ <= NOT \LessThan4~1_combout\;
\ALT_INV_LessThan4~0_combout\ <= NOT \LessThan4~0_combout\;
\ALT_INV_XGA_VS~1_combout\ <= NOT \XGA_VS~1_combout\;
\ALT_INV_XGA_VS~0_combout\ <= NOT \XGA_VS~0_combout\;
\ALT_INV_XGA_HS~reg0_q\ <= NOT \XGA_HS~reg0_q\;
\ALT_INV_XGA_VS~reg0_q\ <= NOT \XGA_VS~reg0_q\;
\ALT_INV_Add0~41_sumout\ <= NOT \Add0~41_sumout\;
\ALT_INV_Add0~37_sumout\ <= NOT \Add0~37_sumout\;
\ALT_INV_Add0~33_sumout\ <= NOT \Add0~33_sumout\;
\ALT_INV_Add0~29_sumout\ <= NOT \Add0~29_sumout\;
\ALT_INV_Add0~25_sumout\ <= NOT \Add0~25_sumout\;
\ALT_INV_Add0~21_sumout\ <= NOT \Add0~21_sumout\;
\ALT_INV_Add0~17_sumout\ <= NOT \Add0~17_sumout\;
\ALT_INV_Add0~13_sumout\ <= NOT \Add0~13_sumout\;
\ALT_INV_Add0~9_sumout\ <= NOT \Add0~9_sumout\;
\ALT_INV_Add0~5_sumout\ <= NOT \Add0~5_sumout\;
\ALT_INV_Add0~1_sumout\ <= NOT \Add0~1_sumout\;
\ALT_INV_Add1~37_sumout\ <= NOT \Add1~37_sumout\;
\ALT_INV_Add1~33_sumout\ <= NOT \Add1~33_sumout\;
\ALT_INV_XGA_driver:vcount[8]~q\ <= NOT \XGA_driver:vcount[8]~q\;
\ALT_INV_XGA_driver:vcount[9]~q\ <= NOT \XGA_driver:vcount[9]~q\;
\ALT_INV_XGA_driver:vcount[6]~q\ <= NOT \XGA_driver:vcount[6]~q\;
\ALT_INV_XGA_driver:vcount[7]~q\ <= NOT \XGA_driver:vcount[7]~q\;
\ALT_INV_XGA_driver:vcount[0]~q\ <= NOT \XGA_driver:vcount[0]~q\;
\ALT_INV_XGA_driver:vcount[1]~q\ <= NOT \XGA_driver:vcount[1]~q\;
\ALT_INV_XGA_driver:vcount[2]~q\ <= NOT \XGA_driver:vcount[2]~q\;
\ALT_INV_XGA_driver:vcount[3]~q\ <= NOT \XGA_driver:vcount[3]~q\;
\ALT_INV_XGA_driver:vcount[4]~q\ <= NOT \XGA_driver:vcount[4]~q\;
\ALT_INV_XGA_driver:vcount[5]~q\ <= NOT \XGA_driver:vcount[5]~q\;
\ALT_INV_XGA_driver:hcount[6]~q\ <= NOT \XGA_driver:hcount[6]~q\;
\ALT_INV_XGA_driver:hcount[8]~q\ <= NOT \XGA_driver:hcount[8]~q\;
\ALT_INV_XGA_driver:hcount[10]~q\ <= NOT \XGA_driver:hcount[10]~q\;
\ALT_INV_XGA_driver:hcount[0]~q\ <= NOT \XGA_driver:hcount[0]~q\;
\ALT_INV_XGA_driver:hcount[1]~q\ <= NOT \XGA_driver:hcount[1]~q\;
\ALT_INV_XGA_driver:hcount[2]~q\ <= NOT \XGA_driver:hcount[2]~q\;
\ALT_INV_XGA_driver:hcount[4]~q\ <= NOT \XGA_driver:hcount[4]~q\;
\ALT_INV_XGA_driver:hcount[5]~q\ <= NOT \XGA_driver:hcount[5]~q\;
\ALT_INV_XGA_driver:hcount[7]~q\ <= NOT \XGA_driver:hcount[7]~q\;
\ALT_INV_XGA_driver:hcount[9]~q\ <= NOT \XGA_driver:hcount[9]~q\;
\ALT_INV_Add1~29_sumout\ <= NOT \Add1~29_sumout\;
\ALT_INV_Add1~25_sumout\ <= NOT \Add1~25_sumout\;
\ALT_INV_Add1~21_sumout\ <= NOT \Add1~21_sumout\;
\ALT_INV_Add1~17_sumout\ <= NOT \Add1~17_sumout\;
\ALT_INV_Add1~13_sumout\ <= NOT \Add1~13_sumout\;
\ALT_INV_Add1~9_sumout\ <= NOT \Add1~9_sumout\;
\ALT_INV_Add1~5_sumout\ <= NOT \Add1~5_sumout\;
\ALT_INV_Add1~1_sumout\ <= NOT \Add1~1_sumout\;

-- Location: IOOBUF_X68_Y0_N36
\XGA_PCLK~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	devoe => ww_devoe,
	o => ww_XGA_PCLK);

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
	i => \SW[7]~input_o\,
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
	i => \SW[8]~input_o\,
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
	i => \SW[9]~input_o\,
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
	i => \SW[3]~input_o\,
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
	i => \SW[4]~input_o\,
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
	i => \SW[5]~input_o\,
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
	i => \SW[6]~input_o\,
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
	i => \SW[0]~input_o\,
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
	i => \SW[1]~input_o\,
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
	i => \SW[2]~input_o\,
	devoe => ww_devoe,
	o => ww_XGA_B(7));

-- Location: IOOBUF_X58_Y0_N59
\XGA_VS~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_XGA_VS~reg0_q\,
	devoe => ww_devoe,
	o => ww_XGA_VS);

-- Location: IOOBUF_X60_Y0_N53
\XGA_HS~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_XGA_HS~reg0_q\,
	devoe => ww_devoe,
	o => ww_XGA_HS);

-- Location: IOOBUF_X68_Y0_N53
\XGA_BLANK~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \XGA_BLANK~reg0_q\,
	devoe => ww_devoe,
	o => ww_XGA_BLANK);

-- Location: IOOBUF_X60_Y0_N19
\X[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[0]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(0));

-- Location: IOOBUF_X52_Y0_N53
\X[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[1]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(1));

-- Location: IOOBUF_X62_Y0_N2
\X[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[2]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(2));

-- Location: IOOBUF_X64_Y0_N36
\X[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[3]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(3));

-- Location: IOOBUF_X54_Y0_N2
\X[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[4]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(4));

-- Location: IOOBUF_X64_Y0_N19
\X[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[5]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(5));

-- Location: IOOBUF_X52_Y0_N36
\X[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[6]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(6));

-- Location: IOOBUF_X52_Y0_N2
\X[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[7]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(7));

-- Location: IOOBUF_X64_Y0_N2
\X[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[8]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(8));

-- Location: IOOBUF_X56_Y0_N53
\X[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[9]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(9));

-- Location: IOOBUF_X62_Y0_N19
\X[10]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \X[10]~reg0_q\,
	devoe => ww_devoe,
	o => ww_X(10));

-- Location: IOOBUF_X50_Y0_N93
\Y[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Y[0]~reg0_q\,
	devoe => ww_devoe,
	o => ww_Y(0));

-- Location: IOOBUF_X56_Y0_N36
\Y[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Y[1]~reg0_q\,
	devoe => ww_devoe,
	o => ww_Y(1));

-- Location: IOOBUF_X50_Y0_N59
\Y[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Y[2]~reg0_q\,
	devoe => ww_devoe,
	o => ww_Y(2));

-- Location: IOOBUF_X56_Y0_N19
\Y[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Y[3]~reg0_q\,
	devoe => ww_devoe,
	o => ww_Y(3));

-- Location: IOOBUF_X50_Y0_N76
\Y[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Y[4]~reg0_q\,
	devoe => ww_devoe,
	o => ww_Y(4));

-- Location: IOOBUF_X56_Y0_N2
\Y[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Y[5]~reg0_q\,
	devoe => ww_devoe,
	o => ww_Y(5));

-- Location: IOOBUF_X52_Y0_N19
\Y[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Y[6]~reg0_q\,
	devoe => ww_devoe,
	o => ww_Y(6));

-- Location: IOOBUF_X58_Y0_N76
\Y[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Y[7]~reg0_q\,
	devoe => ww_devoe,
	o => ww_Y(7));

-- Location: IOOBUF_X60_Y0_N2
\Y[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Y[8]~reg0_q\,
	devoe => ww_devoe,
	o => ww_Y(8));

-- Location: IOOBUF_X50_Y0_N42
\Y[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Y[9]~reg0_q\,
	devoe => ww_devoe,
	o => ww_Y(9));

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
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT\ : cyclonev_pll_refclk_select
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
	clkin => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\,
	clkout => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	extswitchbuf => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\);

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
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL\ : cyclonev_fractional_pll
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
	coreclkfb => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|fboutclk_wire\(0),
	ecnc1test => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\,
	nresync => \ALT_INV_KEY[0]~input_o\,
	refclkin => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	shift => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftdonein => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	cntnen => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	fbclk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|fboutclk_wire\(0),
	tclk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	vcoph => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\,
	mhi => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\);

-- Location: PLLRECONFIG_X0_Y19_N0
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG\ : cyclonev_pll_reconfig
-- pragma translate_off
GENERIC MAP (
  fractional_pll_index => 0)
-- pragma translate_on
PORT MAP (
	cntnen => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	mhi => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\,
	shift => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftenm => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	shiften => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\);

-- Location: PLLOUTPUTCOUNTER_X0_Y20_N1
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER\ : cyclonev_pll_output_counter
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
	nen0 => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	shift0 => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\,
	tclk0 => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	up0 => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	vco0ph => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\,
	divclk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire\(0));

-- Location: CLKCTRL_G7
\XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire\(0),
	outclk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\);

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

-- Location: LABCELL_X56_Y2_N0
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( \XGA_driver:vcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add1~2\ = CARRY(( \XGA_driver:vcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_XGA_driver:vcount[0]~q\,
	cin => GND,
	sumout => \Add1~1_sumout\,
	cout => \Add1~2\);

-- Location: MLABCELL_X59_Y2_N0
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_sumout\ = SUM(( \XGA_driver:hcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add0~6\ = CARRY(( \XGA_driver:hcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_XGA_driver:hcount[0]~q\,
	cin => GND,
	sumout => \Add0~5_sumout\,
	cout => \Add0~6\);

-- Location: FF_X59_Y2_N2
\XGA_driver:hcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[0]~q\);

-- Location: MLABCELL_X59_Y2_N3
\Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~9_sumout\ = SUM(( \XGA_driver:hcount[1]~q\ ) + ( GND ) + ( \Add0~6\ ))
-- \Add0~10\ = CARRY(( \XGA_driver:hcount[1]~q\ ) + ( GND ) + ( \Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_driver:hcount[1]~q\,
	cin => \Add0~6\,
	sumout => \Add0~9_sumout\,
	cout => \Add0~10\);

-- Location: FF_X59_Y2_N5
\XGA_driver:hcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[1]~q\);

-- Location: MLABCELL_X59_Y2_N6
\Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~13_sumout\ = SUM(( \XGA_driver:hcount[2]~q\ ) + ( GND ) + ( \Add0~10\ ))
-- \Add0~14\ = CARRY(( \XGA_driver:hcount[2]~q\ ) + ( GND ) + ( \Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_XGA_driver:hcount[2]~q\,
	cin => \Add0~10\,
	sumout => \Add0~13_sumout\,
	cout => \Add0~14\);

-- Location: FF_X59_Y2_N8
\XGA_driver:hcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[2]~q\);

-- Location: MLABCELL_X59_Y2_N9
\Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~29_sumout\ = SUM(( \XGA_driver:hcount[3]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~14\ ))
-- \Add0~30\ = CARRY(( \XGA_driver:hcount[3]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_driver:hcount[3]~DUPLICATE_q\,
	cin => \Add0~14\,
	sumout => \Add0~29_sumout\,
	cout => \Add0~30\);

-- Location: FF_X59_Y2_N35
\XGA_driver:hcount[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Add0~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[3]~DUPLICATE_q\);

-- Location: MLABCELL_X59_Y2_N12
\Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~33_sumout\ = SUM(( \XGA_driver:hcount[4]~q\ ) + ( GND ) + ( \Add0~30\ ))
-- \Add0~34\ = CARRY(( \XGA_driver:hcount[4]~q\ ) + ( GND ) + ( \Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_XGA_driver:hcount[4]~q\,
	cin => \Add0~30\,
	sumout => \Add0~33_sumout\,
	cout => \Add0~34\);

-- Location: FF_X59_Y2_N41
\XGA_driver:hcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Add0~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[4]~q\);

-- Location: MLABCELL_X59_Y2_N15
\Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~37_sumout\ = SUM(( \XGA_driver:hcount[5]~q\ ) + ( GND ) + ( \Add0~34\ ))
-- \Add0~38\ = CARRY(( \XGA_driver:hcount[5]~q\ ) + ( GND ) + ( \Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_XGA_driver:hcount[5]~q\,
	cin => \Add0~34\,
	sumout => \Add0~37_sumout\,
	cout => \Add0~38\);

-- Location: FF_X59_Y2_N17
\XGA_driver:hcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[5]~q\);

-- Location: MLABCELL_X59_Y2_N18
\Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~17_sumout\ = SUM(( \XGA_driver:hcount[6]~q\ ) + ( GND ) + ( \Add0~38\ ))
-- \Add0~18\ = CARRY(( \XGA_driver:hcount[6]~q\ ) + ( GND ) + ( \Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_XGA_driver:hcount[6]~q\,
	cin => \Add0~38\,
	sumout => \Add0~17_sumout\,
	cout => \Add0~18\);

-- Location: FF_X59_Y2_N20
\XGA_driver:hcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[6]~q\);

-- Location: MLABCELL_X59_Y2_N21
\Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~41_sumout\ = SUM(( \XGA_driver:hcount[7]~q\ ) + ( GND ) + ( \Add0~18\ ))
-- \Add0~42\ = CARRY(( \XGA_driver:hcount[7]~q\ ) + ( GND ) + ( \Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_XGA_driver:hcount[7]~q\,
	cin => \Add0~18\,
	sumout => \Add0~41_sumout\,
	cout => \Add0~42\);

-- Location: FF_X59_Y2_N23
\XGA_driver:hcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~41_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[7]~q\);

-- Location: MLABCELL_X59_Y2_N24
\Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~21_sumout\ = SUM(( \XGA_driver:hcount[8]~q\ ) + ( GND ) + ( \Add0~42\ ))
-- \Add0~22\ = CARRY(( \XGA_driver:hcount[8]~q\ ) + ( GND ) + ( \Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_XGA_driver:hcount[8]~q\,
	cin => \Add0~42\,
	sumout => \Add0~21_sumout\,
	cout => \Add0~22\);

-- Location: FF_X59_Y2_N26
\XGA_driver:hcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[8]~q\);

-- Location: MLABCELL_X59_Y2_N27
\Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~25_sumout\ = SUM(( \XGA_driver:hcount[9]~q\ ) + ( GND ) + ( \Add0~22\ ))
-- \Add0~26\ = CARRY(( \XGA_driver:hcount[9]~q\ ) + ( GND ) + ( \Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_driver:hcount[9]~q\,
	cin => \Add0~22\,
	sumout => \Add0~25_sumout\,
	cout => \Add0~26\);

-- Location: FF_X59_Y2_N29
\XGA_driver:hcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[9]~q\);

-- Location: MLABCELL_X59_Y2_N30
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_sumout\ = SUM(( \XGA_driver:hcount[10]~q\ ) + ( GND ) + ( \Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_XGA_driver:hcount[10]~q\,
	cin => \Add0~26\,
	sumout => \Add0~1_sumout\);

-- Location: FF_X59_Y2_N32
\XGA_driver:hcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[10]~q\);

-- Location: MLABCELL_X59_Y2_N54
\LessThan4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~2_combout\ = ( \XGA_driver:hcount[8]~q\ & ( (\XGA_driver:hcount[10]~q\ & (((\XGA_driver:hcount[7]~q\) # (\XGA_driver:hcount[9]~q\)) # (\XGA_driver:hcount[6]~q\))) ) ) # ( !\XGA_driver:hcount[8]~q\ & ( (\XGA_driver:hcount[10]~q\ & 
-- \XGA_driver:hcount[9]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001100010011001100110001001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_driver:hcount[6]~q\,
	datab => \ALT_INV_XGA_driver:hcount[10]~q\,
	datac => \ALT_INV_XGA_driver:hcount[9]~q\,
	datad => \ALT_INV_XGA_driver:hcount[7]~q\,
	dataf => \ALT_INV_XGA_driver:hcount[8]~q\,
	combout => \LessThan4~2_combout\);

-- Location: MLABCELL_X59_Y2_N42
\LessThan4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~1_combout\ = ( \XGA_driver:hcount[1]~q\ & ( !\XGA_driver:hcount[2]~q\ & ( (!\XGA_driver:hcount[0]~q\ & (!\XGA_driver:hcount[5]~q\ & (!\XGA_driver:hcount[3]~DUPLICATE_q\ & !\XGA_driver:hcount[4]~q\))) ) ) ) # ( !\XGA_driver:hcount[1]~q\ & ( 
-- !\XGA_driver:hcount[2]~q\ & ( (!\XGA_driver:hcount[5]~q\ & (!\XGA_driver:hcount[3]~DUPLICATE_q\ & !\XGA_driver:hcount[4]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_driver:hcount[0]~q\,
	datab => \ALT_INV_XGA_driver:hcount[5]~q\,
	datac => \ALT_INV_XGA_driver:hcount[3]~DUPLICATE_q\,
	datad => \ALT_INV_XGA_driver:hcount[4]~q\,
	datae => \ALT_INV_XGA_driver:hcount[1]~q\,
	dataf => \ALT_INV_XGA_driver:hcount[2]~q\,
	combout => \LessThan4~1_combout\);

-- Location: LABCELL_X57_Y2_N39
\LessThan4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~0_combout\ = ( !\XGA_driver:hcount[7]~q\ & ( !\XGA_driver:hcount[9]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_XGA_driver:hcount[9]~q\,
	dataf => \ALT_INV_XGA_driver:hcount[7]~q\,
	combout => \LessThan4~0_combout\);

-- Location: LABCELL_X57_Y2_N45
\LessThan4~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~3_combout\ = ( \LessThan4~0_combout\ & ( (\LessThan4~2_combout\ & !\LessThan4~1_combout\) ) ) # ( !\LessThan4~0_combout\ & ( \LessThan4~2_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan4~2_combout\,
	datac => \ALT_INV_LessThan4~1_combout\,
	dataf => \ALT_INV_LessThan4~0_combout\,
	combout => \LessThan4~3_combout\);

-- Location: FF_X56_Y2_N2
\XGA_driver:vcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \vcount~2_combout\,
	ena => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:vcount[0]~q\);

-- Location: LABCELL_X56_Y2_N3
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( \XGA_driver:vcount[1]~q\ ) + ( GND ) + ( \Add1~2\ ))
-- \Add1~34\ = CARRY(( \XGA_driver:vcount[1]~q\ ) + ( GND ) + ( \Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_XGA_driver:vcount[1]~q\,
	cin => \Add1~2\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: FF_X56_Y2_N5
\XGA_driver:vcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \vcount~2_combout\,
	ena => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:vcount[1]~q\);

-- Location: LABCELL_X56_Y2_N6
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( \XGA_driver:vcount[2]~q\ ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~6\ = CARRY(( \XGA_driver:vcount[2]~q\ ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_XGA_driver:vcount[2]~q\,
	cin => \Add1~34\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: FF_X56_Y2_N8
\XGA_driver:vcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \vcount~2_combout\,
	ena => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:vcount[2]~q\);

-- Location: LABCELL_X56_Y2_N9
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( \XGA_driver:vcount[3]~q\ ) + ( GND ) + ( \Add1~6\ ))
-- \Add1~38\ = CARRY(( \XGA_driver:vcount[3]~q\ ) + ( GND ) + ( \Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_XGA_driver:vcount[3]~q\,
	cin => \Add1~6\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: FF_X56_Y2_N11
\XGA_driver:vcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \vcount~2_combout\,
	ena => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:vcount[3]~q\);

-- Location: LABCELL_X56_Y2_N12
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( \XGA_driver:vcount[4]~q\ ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~10\ = CARRY(( \XGA_driver:vcount[4]~q\ ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_XGA_driver:vcount[4]~q\,
	cin => \Add1~38\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: FF_X56_Y2_N14
\XGA_driver:vcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \vcount~2_combout\,
	ena => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:vcount[4]~q\);

-- Location: LABCELL_X56_Y2_N15
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( \XGA_driver:vcount[5]~q\ ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~14\ = CARRY(( \XGA_driver:vcount[5]~q\ ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_XGA_driver:vcount[5]~q\,
	cin => \Add1~10\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\);

-- Location: FF_X56_Y2_N17
\XGA_driver:vcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \vcount~2_combout\,
	ena => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:vcount[5]~q\);

-- Location: LABCELL_X56_Y2_N18
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( \XGA_driver:vcount[6]~q\ ) + ( GND ) + ( \Add1~14\ ))
-- \Add1~18\ = CARRY(( \XGA_driver:vcount[6]~q\ ) + ( GND ) + ( \Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_XGA_driver:vcount[6]~q\,
	cin => \Add1~14\,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: FF_X56_Y2_N20
\XGA_driver:vcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \vcount~2_combout\,
	ena => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:vcount[6]~q\);

-- Location: LABCELL_X56_Y2_N21
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( \XGA_driver:vcount[7]~q\ ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~22\ = CARRY(( \XGA_driver:vcount[7]~q\ ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_XGA_driver:vcount[7]~q\,
	cin => \Add1~18\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: FF_X56_Y2_N23
\XGA_driver:vcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \vcount~2_combout\,
	ena => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:vcount[7]~q\);

-- Location: LABCELL_X56_Y2_N24
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( \XGA_driver:vcount[8]~q\ ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~26\ = CARRY(( \XGA_driver:vcount[8]~q\ ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_XGA_driver:vcount[8]~q\,
	cin => \Add1~22\,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: FF_X56_Y2_N26
\XGA_driver:vcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \vcount~2_combout\,
	ena => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:vcount[8]~q\);

-- Location: LABCELL_X56_Y2_N27
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( \XGA_driver:vcount[9]~q\ ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_XGA_driver:vcount[9]~q\,
	cin => \Add1~26\,
	sumout => \Add1~29_sumout\);

-- Location: FF_X56_Y2_N29
\XGA_driver:vcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \vcount~2_combout\,
	ena => \LessThan4~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:vcount[9]~q\);

-- Location: LABCELL_X57_Y2_N51
\LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~0_combout\ = (\XGA_driver:vcount[9]~q\ & \XGA_driver:vcount[8]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000100010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_driver:vcount[9]~q\,
	datab => \ALT_INV_XGA_driver:vcount[8]~q\,
	combout => \LessThan3~0_combout\);

-- Location: LABCELL_X56_Y2_N54
\vcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~0_combout\ = ( \XGA_driver:vcount[1]~q\ & ( \XGA_driver:vcount[4]~q\ & ( \XGA_driver:vcount[5]~q\ ) ) ) # ( !\XGA_driver:vcount[1]~q\ & ( \XGA_driver:vcount[4]~q\ & ( \XGA_driver:vcount[5]~q\ ) ) ) # ( \XGA_driver:vcount[1]~q\ & ( 
-- !\XGA_driver:vcount[4]~q\ & ( (\XGA_driver:vcount[5]~q\ & ((\XGA_driver:vcount[3]~q\) # (\XGA_driver:vcount[2]~q\))) ) ) ) # ( !\XGA_driver:vcount[1]~q\ & ( !\XGA_driver:vcount[4]~q\ & ( (\XGA_driver:vcount[5]~q\ & (((\XGA_driver:vcount[2]~q\ & 
-- \XGA_driver:vcount[0]~q\)) # (\XGA_driver:vcount[3]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000101010101000100010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_driver:vcount[5]~q\,
	datab => \ALT_INV_XGA_driver:vcount[2]~q\,
	datac => \ALT_INV_XGA_driver:vcount[0]~q\,
	datad => \ALT_INV_XGA_driver:vcount[3]~q\,
	datae => \ALT_INV_XGA_driver:vcount[1]~q\,
	dataf => \ALT_INV_XGA_driver:vcount[4]~q\,
	combout => \vcount~0_combout\);

-- Location: LABCELL_X57_Y2_N9
\vcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~1_combout\ = (!\XGA_driver:vcount[7]~q\ & !\XGA_driver:vcount[6]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101000000000101010100000000010101010000000001010101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_driver:vcount[7]~q\,
	datad => \ALT_INV_XGA_driver:vcount[6]~q\,
	combout => \vcount~1_combout\);

-- Location: LABCELL_X56_Y2_N36
\vcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~2_combout\ = ( \vcount~1_combout\ & ( \LessThan4~1_combout\ & ( (\LessThan3~0_combout\ & (\LessThan4~2_combout\ & (!\LessThan4~0_combout\ & \vcount~0_combout\))) ) ) ) # ( !\vcount~1_combout\ & ( \LessThan4~1_combout\ & ( (\LessThan3~0_combout\ & 
-- (\LessThan4~2_combout\ & !\LessThan4~0_combout\)) ) ) ) # ( \vcount~1_combout\ & ( !\LessThan4~1_combout\ & ( (\LessThan3~0_combout\ & (\LessThan4~2_combout\ & \vcount~0_combout\)) ) ) ) # ( !\vcount~1_combout\ & ( !\LessThan4~1_combout\ & ( 
-- (\LessThan3~0_combout\ & \LessThan4~2_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000000000001000100010000000100000000000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan3~0_combout\,
	datab => \ALT_INV_LessThan4~2_combout\,
	datac => \ALT_INV_LessThan4~0_combout\,
	datad => \ALT_INV_vcount~0_combout\,
	datae => \ALT_INV_vcount~1_combout\,
	dataf => \ALT_INV_LessThan4~1_combout\,
	combout => \vcount~2_combout\);

-- Location: LABCELL_X56_Y2_N42
\XGA_VS~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_VS~5_combout\ = ( \XGA_driver:vcount[0]~q\ & ( !\XGA_driver:vcount[2]~q\ & ( (\LessThan3~0_combout\ & (!\XGA_driver:vcount[4]~q\ & (!\XGA_driver:vcount[5]~q\ & \vcount~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan3~0_combout\,
	datab => \ALT_INV_XGA_driver:vcount[4]~q\,
	datac => \ALT_INV_XGA_driver:vcount[5]~q\,
	datad => \ALT_INV_vcount~1_combout\,
	datae => \ALT_INV_XGA_driver:vcount[0]~q\,
	dataf => \ALT_INV_XGA_driver:vcount[2]~q\,
	combout => \XGA_VS~5_combout\);

-- Location: LABCELL_X57_Y2_N54
\XGA_VS~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_VS~6_combout\ = ( \XGA_VS~reg0_q\ & ( \XGA_driver:vcount[3]~q\ & ( (\XGA_VS~5_combout\ & (!\XGA_driver:vcount[1]~q\ & !\LessThan4~3_combout\)) ) ) ) # ( !\XGA_VS~reg0_q\ & ( \XGA_driver:vcount[3]~q\ & ( (!\LessThan4~3_combout\) # (\vcount~2_combout\) 
-- ) ) ) # ( !\XGA_VS~reg0_q\ & ( !\XGA_driver:vcount[3]~q\ & ( ((!\LessThan4~3_combout\ & ((!\XGA_VS~5_combout\) # (!\XGA_driver:vcount[1]~q\)))) # (\vcount~2_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110101010101000000000000000011111111010101010011000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~2_combout\,
	datab => \ALT_INV_XGA_VS~5_combout\,
	datac => \ALT_INV_XGA_driver:vcount[1]~q\,
	datad => \ALT_INV_LessThan4~3_combout\,
	datae => \ALT_INV_XGA_VS~reg0_q\,
	dataf => \ALT_INV_XGA_driver:vcount[3]~q\,
	combout => \XGA_VS~6_combout\);

-- Location: LABCELL_X57_Y2_N36
\XGA_VS~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_VS~1_combout\ = ( \Add1~25_sumout\ & ( \Add1~29_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~29_sumout\,
	dataf => \ALT_INV_Add1~25_sumout\,
	combout => \XGA_VS~1_combout\);

-- Location: LABCELL_X57_Y2_N24
\XGA_VS~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_VS~2_combout\ = ( \Add1~37_sumout\ & ( (!\Add1~33_sumout\ & (!\vcount~2_combout\ & \LessThan4~3_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000110000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add1~33_sumout\,
	datac => \ALT_INV_vcount~2_combout\,
	datad => \ALT_INV_LessThan4~3_combout\,
	dataf => \ALT_INV_Add1~37_sumout\,
	combout => \XGA_VS~2_combout\);

-- Location: LABCELL_X56_Y2_N48
\XGA_VS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_VS~0_combout\ = ( !\Add1~5_sumout\ & ( !\Add1~13_sumout\ & ( (\Add1~1_sumout\ & (!\Add1~21_sumout\ & (!\Add1~17_sumout\ & !\Add1~9_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~1_sumout\,
	datab => \ALT_INV_Add1~21_sumout\,
	datac => \ALT_INV_Add1~17_sumout\,
	datad => \ALT_INV_Add1~9_sumout\,
	datae => \ALT_INV_Add1~5_sumout\,
	dataf => \ALT_INV_Add1~13_sumout\,
	combout => \XGA_VS~0_combout\);

-- Location: LABCELL_X57_Y2_N27
\XGA_VS~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_VS~3_combout\ = ( !\Add1~37_sumout\ & ( \Add1~33_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add1~33_sumout\,
	dataf => \ALT_INV_Add1~37_sumout\,
	combout => \XGA_VS~3_combout\);

-- Location: LABCELL_X57_Y2_N42
\XGA_VS~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_VS~4_combout\ = ( \LessThan4~0_combout\ & ( (\LessThan4~2_combout\ & (!\LessThan4~1_combout\ & !\XGA_VS~reg0_q\)) ) ) # ( !\LessThan4~0_combout\ & ( (\LessThan4~2_combout\ & !\XGA_VS~reg0_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000010100000101000001000000010000000100000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan4~2_combout\,
	datab => \ALT_INV_LessThan4~1_combout\,
	datac => \ALT_INV_XGA_VS~reg0_q\,
	dataf => \ALT_INV_LessThan4~0_combout\,
	combout => \XGA_VS~4_combout\);

-- Location: LABCELL_X57_Y2_N0
\XGA_VS~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_VS~7_combout\ = ( \XGA_VS~3_combout\ & ( \XGA_VS~4_combout\ & ( (!\XGA_VS~6_combout\ & (\XGA_VS~1_combout\ & (!\XGA_VS~2_combout\ & \XGA_VS~0_combout\))) ) ) ) # ( \XGA_VS~3_combout\ & ( !\XGA_VS~4_combout\ & ( (!\XGA_VS~6_combout\ & 
-- ((!\XGA_VS~1_combout\) # ((!\XGA_VS~2_combout\) # (!\XGA_VS~0_combout\)))) ) ) ) # ( !\XGA_VS~3_combout\ & ( !\XGA_VS~4_combout\ & ( (!\XGA_VS~6_combout\ & ((!\XGA_VS~1_combout\) # ((!\XGA_VS~2_combout\) # (!\XGA_VS~0_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101000101010101010100000000000000000000000000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_VS~6_combout\,
	datab => \ALT_INV_XGA_VS~1_combout\,
	datac => \ALT_INV_XGA_VS~2_combout\,
	datad => \ALT_INV_XGA_VS~0_combout\,
	datae => \ALT_INV_XGA_VS~3_combout\,
	dataf => \ALT_INV_XGA_VS~4_combout\,
	combout => \XGA_VS~7_combout\);

-- Location: FF_X57_Y2_N1
\XGA_VS~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_VS~7_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_VS~reg0_q\);

-- Location: MLABCELL_X59_Y2_N51
\XGA_HS~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_HS~2_combout\ = ( !\Add0~37_sumout\ & ( (!\Add0~41_sumout\ & (\Add0~29_sumout\ & \Add0~33_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000010000000100000001000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~41_sumout\,
	datab => \ALT_INV_Add0~29_sumout\,
	datac => \ALT_INV_Add0~33_sumout\,
	dataf => \ALT_INV_Add0~37_sumout\,
	combout => \XGA_HS~2_combout\);

-- Location: MLABCELL_X59_Y2_N57
\XGA_HS~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_HS~1_combout\ = ( !\Add0~17_sumout\ & ( (!\Add0~21_sumout\ & !\Add0~25_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add0~21_sumout\,
	datad => \ALT_INV_Add0~25_sumout\,
	dataf => \ALT_INV_Add0~17_sumout\,
	combout => \XGA_HS~1_combout\);

-- Location: MLABCELL_X59_Y2_N48
\XGA_HS~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_HS~3_combout\ = ( !\Add0~33_sumout\ & ( (\Add0~41_sumout\ & (!\Add0~29_sumout\ & \Add0~37_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000100000001000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~41_sumout\,
	datab => \ALT_INV_Add0~29_sumout\,
	datac => \ALT_INV_Add0~37_sumout\,
	dataf => \ALT_INV_Add0~33_sumout\,
	combout => \XGA_HS~3_combout\);

-- Location: LABCELL_X56_Y2_N30
\XGA_HS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_HS~0_combout\ = ( \Add0~9_sumout\ & ( \LessThan4~1_combout\ & ( (!\Add0~5_sumout\ & (!\Add0~13_sumout\ & ((!\LessThan4~2_combout\) # (\LessThan4~0_combout\)))) ) ) ) # ( \Add0~9_sumout\ & ( !\LessThan4~1_combout\ & ( (!\Add0~5_sumout\ & 
-- (!\Add0~13_sumout\ & !\LessThan4~2_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000100010000000000000000000000000001000100000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~5_sumout\,
	datab => \ALT_INV_Add0~13_sumout\,
	datac => \ALT_INV_LessThan4~0_combout\,
	datad => \ALT_INV_LessThan4~2_combout\,
	datae => \ALT_INV_Add0~9_sumout\,
	dataf => \ALT_INV_LessThan4~1_combout\,
	combout => \XGA_HS~0_combout\);

-- Location: MLABCELL_X59_Y2_N36
\XGA_HS~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_HS~4_combout\ = ( \XGA_HS~reg0_q\ & ( \Add0~1_sumout\ & ( (!\XGA_HS~1_combout\) # ((!\XGA_HS~3_combout\) # (!\XGA_HS~0_combout\)) ) ) ) # ( !\XGA_HS~reg0_q\ & ( \Add0~1_sumout\ & ( (\XGA_HS~2_combout\ & (\XGA_HS~1_combout\ & (!\XGA_HS~3_combout\ & 
-- \XGA_HS~0_combout\))) ) ) ) # ( \XGA_HS~reg0_q\ & ( !\Add0~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000100001111111111111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_HS~2_combout\,
	datab => \ALT_INV_XGA_HS~1_combout\,
	datac => \ALT_INV_XGA_HS~3_combout\,
	datad => \ALT_INV_XGA_HS~0_combout\,
	datae => \ALT_INV_XGA_HS~reg0_q\,
	dataf => \ALT_INV_Add0~1_sumout\,
	combout => \XGA_HS~4_combout\);

-- Location: FF_X59_Y2_N37
\XGA_HS~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_HS~4_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_HS~reg0_q\);

-- Location: LABCELL_X57_Y2_N6
\XGA_driver~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \XGA_driver~0_combout\ = ( !\XGA_driver:hcount[10]~q\ & ( (!\XGA_driver:vcount[8]~q\) # (!\XGA_driver:vcount[9]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110011111100111111001111110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_XGA_driver:vcount[8]~q\,
	datac => \ALT_INV_XGA_driver:vcount[9]~q\,
	dataf => \ALT_INV_XGA_driver:hcount[10]~q\,
	combout => \XGA_driver~0_combout\);

-- Location: FF_X57_Y2_N7
\XGA_BLANK~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \XGA_driver~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_BLANK~reg0_q\);

-- Location: LABCELL_X57_Y2_N15
\X[0]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[0]~reg0feeder_combout\ = ( \XGA_driver:hcount[0]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_XGA_driver:hcount[0]~q\,
	combout => \X[0]~reg0feeder_combout\);

-- Location: LABCELL_X57_Y2_N48
\X[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[0]~0_combout\ = ( !\XGA_driver:hcount[10]~q\ & ( (\KEY[0]~input_o\ & ((!\XGA_driver:vcount[9]~q\) # (!\XGA_driver:vcount[8]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_driver:vcount[9]~q\,
	datab => \ALT_INV_XGA_driver:vcount[8]~q\,
	datad => \ALT_INV_KEY[0]~input_o\,
	dataf => \ALT_INV_XGA_driver:hcount[10]~q\,
	combout => \X[0]~0_combout\);

-- Location: FF_X57_Y2_N17
\X[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \X[0]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[0]~reg0_q\);

-- Location: LABCELL_X57_Y2_N21
\X[1]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[1]~reg0feeder_combout\ = \XGA_driver:hcount[1]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_XGA_driver:hcount[1]~q\,
	combout => \X[1]~reg0feeder_combout\);

-- Location: FF_X57_Y2_N22
\X[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \X[1]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[1]~reg0_q\);

-- Location: FF_X59_Y2_N46
\X[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:hcount[2]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[2]~reg0_q\);

-- Location: FF_X59_Y2_N34
\XGA_driver:hcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Add0~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan4~3_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \XGA_driver:hcount[3]~q\);

-- Location: FF_X59_Y2_N49
\X[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:hcount[3]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[3]~reg0_q\);

-- Location: FF_X57_Y2_N13
\X[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:hcount[4]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[4]~reg0_q\);

-- Location: LABCELL_X60_Y2_N3
\X[5]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[5]~reg0feeder_combout\ = ( \XGA_driver:hcount[5]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_XGA_driver:hcount[5]~q\,
	combout => \X[5]~reg0feeder_combout\);

-- Location: FF_X60_Y2_N4
\X[5]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \X[5]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[5]~reg0_q\);

-- Location: FF_X57_Y2_N58
\X[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:hcount[6]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[6]~reg0_q\);

-- Location: LABCELL_X57_Y2_N33
\X[7]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[7]~reg0feeder_combout\ = ( \XGA_driver:hcount[7]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_XGA_driver:hcount[7]~q\,
	combout => \X[7]~reg0feeder_combout\);

-- Location: FF_X57_Y2_N34
\X[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \X[7]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[7]~reg0_q\);

-- Location: FF_X60_Y2_N37
\X[8]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:hcount[8]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[8]~reg0_q\);

-- Location: LABCELL_X57_Y2_N30
\X[9]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[9]~reg0feeder_combout\ = ( \XGA_driver:hcount[9]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_XGA_driver:hcount[9]~q\,
	combout => \X[9]~reg0feeder_combout\);

-- Location: FF_X57_Y2_N32
\X[9]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \X[9]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[9]~reg0_q\);

-- Location: FF_X59_Y2_N53
\X[10]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:hcount[10]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[10]~reg0_q\);

-- Location: FF_X56_Y2_N34
\Y[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:vcount[0]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[0]~reg0_q\);

-- Location: FF_X56_Y2_N41
\Y[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:vcount[1]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[1]~reg0_q\);

-- Location: FF_X56_Y2_N46
\Y[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:vcount[2]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[2]~reg0_q\);

-- Location: FF_X56_Y2_N53
\Y[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:vcount[3]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[3]~reg0_q\);

-- Location: FF_X56_Y2_N58
\Y[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:vcount[4]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[4]~reg0_q\);

-- Location: FF_X57_Y2_N23
\Y[5]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:vcount[5]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[5]~reg0_q\);

-- Location: FF_X57_Y2_N19
\Y[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:vcount[6]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[6]~reg0_q\);

-- Location: FF_X57_Y2_N31
\Y[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:vcount[7]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[7]~reg0_q\);

-- Location: FF_X57_Y2_N16
\Y[8]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:vcount[8]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[8]~reg0_q\);

-- Location: FF_X56_Y2_N50
\Y[9]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \XGA_PLL_inst|xga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \XGA_driver:vcount[9]~q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[9]~reg0_q\);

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

-- Location: LABCELL_X10_Y57_N0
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


