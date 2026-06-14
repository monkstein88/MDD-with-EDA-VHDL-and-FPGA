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

-- DATE "09/29/2022 23:34:17"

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

ENTITY 	VGA_test IS
    PORT (
	CLOCK_50M : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	VGA_R : BUFFER std_logic_vector(7 DOWNTO 0);
	VGA_G : BUFFER std_logic_vector(7 DOWNTO 0);
	VGA_B : BUFFER std_logic_vector(7 DOWNTO 0);
	VGA_CLK : BUFFER std_logic;
	VGA_BLANK_N : BUFFER std_logic;
	VGA_HS : BUFFER std_logic;
	VGA_VS : BUFFER std_logic;
	X : BUFFER std_logic_vector(9 DOWNTO 0);
	Y : BUFFER std_logic_vector(8 DOWNTO 0)
	);
END VGA_test;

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
-- X[0]	=>  Location: PIN_AG21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[1]	=>  Location: PIN_AE17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[2]	=>  Location: PIN_AF16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[3]	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[4]	=>  Location: PIN_AH18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[5]	=>  Location: PIN_AG20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[6]	=>  Location: PIN_AE16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[7]	=>  Location: PIN_AB17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[8]	=>  Location: PIN_W16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[9]	=>  Location: PIN_AA16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[0]	=>  Location: PIN_AH17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[1]	=>  Location: PIN_AG18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[2]	=>  Location: PIN_V17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[3]	=>  Location: PIN_AD17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[4]	=>  Location: PIN_AC18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[5]	=>  Location: PIN_W17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[6]	=>  Location: PIN_AG23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[7]	=>  Location: PIN_AE19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[8]	=>  Location: PIN_AF19,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF VGA_test IS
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
SIGNAL ww_X : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_Y : std_logic_vector(8 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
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
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \hcount~0_combout\ : std_logic;
SIGNAL \Add1~2\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \hcount~1_combout\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \hcount~2_combout\ : std_logic;
SIGNAL \Add0~25_sumout\ : std_logic;
SIGNAL \vcount~5_combout\ : std_logic;
SIGNAL \Add0~26\ : std_logic;
SIGNAL \Add0~1_sumout\ : std_logic;
SIGNAL \vcount~0_combout\ : std_logic;
SIGNAL \Add0~2\ : std_logic;
SIGNAL \Add0~5_sumout\ : std_logic;
SIGNAL \vcount~3_combout\ : std_logic;
SIGNAL \vcount~2_combout\ : std_logic;
SIGNAL \vcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~18\ : std_logic;
SIGNAL \Add0~33_sumout\ : std_logic;
SIGNAL \vcount~10_combout\ : std_logic;
SIGNAL \Add0~34\ : std_logic;
SIGNAL \Add0~29_sumout\ : std_logic;
SIGNAL \vcount~9_combout\ : std_logic;
SIGNAL \Add0~30\ : std_logic;
SIGNAL \Add0~9_sumout\ : std_logic;
SIGNAL \vcount~8_combout\ : std_logic;
SIGNAL \Add0~10\ : std_logic;
SIGNAL \Add0~13_sumout\ : std_logic;
SIGNAL \vcount~7_combout\ : std_logic;
SIGNAL \vcount~1_combout\ : std_logic;
SIGNAL \Add0~6\ : std_logic;
SIGNAL \Add0~37_sumout\ : std_logic;
SIGNAL \vcount~6_combout\ : std_logic;
SIGNAL \Add0~38\ : std_logic;
SIGNAL \Add0~21_sumout\ : std_logic;
SIGNAL \vcount~12_combout\ : std_logic;
SIGNAL \Add0~22\ : std_logic;
SIGNAL \Add0~17_sumout\ : std_logic;
SIGNAL \vcount~11_combout\ : std_logic;
SIGNAL \LessThan3~0_combout\ : std_logic;
SIGNAL \process_0~0_combout\ : std_logic;
SIGNAL \VGA_BLANK_N~reg0_q\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \VGA_HS~0_combout\ : std_logic;
SIGNAL \VGA_HS~reg0_q\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \Equal4~1_combout\ : std_logic;
SIGNAL \Equal4~2_combout\ : std_logic;
SIGNAL \vcount~4_combout\ : std_logic;
SIGNAL \Equal4~0_combout\ : std_logic;
SIGNAL \VGA_VS~0_combout\ : std_logic;
SIGNAL \VGA_VS~reg0_q\ : std_logic;
SIGNAL \X[0]~0_combout\ : std_logic;
SIGNAL \X[0]~reg0_q\ : std_logic;
SIGNAL \X[1]~reg0_q\ : std_logic;
SIGNAL \X[2]~reg0_q\ : std_logic;
SIGNAL \X[3]~reg0_q\ : std_logic;
SIGNAL \X[4]~reg0feeder_combout\ : std_logic;
SIGNAL \X[4]~reg0_q\ : std_logic;
SIGNAL \X[5]~reg0_q\ : std_logic;
SIGNAL \X[6]~reg0feeder_combout\ : std_logic;
SIGNAL \X[6]~reg0_q\ : std_logic;
SIGNAL \X[7]~reg0_q\ : std_logic;
SIGNAL \X[8]~reg0_q\ : std_logic;
SIGNAL \X[9]~reg0_q\ : std_logic;
SIGNAL \Y[0]~reg0_q\ : std_logic;
SIGNAL \Y[1]~reg0_q\ : std_logic;
SIGNAL \Y[2]~reg0_q\ : std_logic;
SIGNAL \Y[3]~reg0_q\ : std_logic;
SIGNAL \Y[4]~reg0_q\ : std_logic;
SIGNAL \Y[5]~reg0_q\ : std_logic;
SIGNAL \Y[6]~reg0_q\ : std_logic;
SIGNAL \Y[7]~reg0_q\ : std_logic;
SIGNAL \Y[8]~reg0_q\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|fboutclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL vcount : std_logic_vector(9 DOWNTO 0);
SIGNAL hcount : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \ALT_INV_vcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_Equal4~2_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~6_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~1_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~5_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~4_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~2_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~3_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~2_combout\ : std_logic;
SIGNAL ALT_INV_vcount : std_logic_vector(9 DOWNTO 0);
SIGNAL \ALT_INV_vcount~1_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_hcount~2_combout\ : std_logic;
SIGNAL \ALT_INV_hcount~1_combout\ : std_logic;
SIGNAL \ALT_INV_hcount~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL ALT_INV_hcount : std_logic_vector(9 DOWNTO 0);
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~0_combout\ : std_logic;
SIGNAL \ALT_INV_VGA_VS~reg0_q\ : std_logic;
SIGNAL \ALT_INV_VGA_HS~reg0_q\ : std_logic;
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
VGA_R <= ww_VGA_R;
VGA_G <= ww_VGA_G;
VGA_B <= ww_VGA_B;
VGA_CLK <= ww_VGA_CLK;
VGA_BLANK_N <= ww_VGA_BLANK_N;
VGA_HS <= ww_VGA_HS;
VGA_VS <= ww_VGA_VS;
X <= ww_X;
Y <= ww_Y;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(0);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(1);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(2);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(3);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(4);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(5);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(6);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(7);

\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(0);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(1);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(2);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(3);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(4);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(5);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(6);
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(7);

\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ <= (gnd & gnd & gnd & \CLOCK_50M~input_o\);

\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ <= (\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ & 
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ & 
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\);

\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\(6);

\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ <= (\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\
& \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ & 
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\);
\ALT_INV_vcount[9]~DUPLICATE_q\ <= NOT \vcount[9]~DUPLICATE_q\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_Equal4~2_combout\ <= NOT \Equal4~2_combout\;
\ALT_INV_vcount~6_combout\ <= NOT \vcount~6_combout\;
\ALT_INV_Equal4~1_combout\ <= NOT \Equal4~1_combout\;
\ALT_INV_vcount~5_combout\ <= NOT \vcount~5_combout\;
\ALT_INV_Equal4~0_combout\ <= NOT \Equal4~0_combout\;
\ALT_INV_vcount~4_combout\ <= NOT \vcount~4_combout\;
\ALT_INV_Equal0~2_combout\ <= NOT \Equal0~2_combout\;
\ALT_INV_vcount~3_combout\ <= NOT \vcount~3_combout\;
\ALT_INV_vcount~2_combout\ <= NOT \vcount~2_combout\;
ALT_INV_vcount(3) <= NOT vcount(3);
ALT_INV_vcount(0) <= NOT vcount(0);
\ALT_INV_vcount~1_combout\ <= NOT \vcount~1_combout\;
ALT_INV_vcount(4) <= NOT vcount(4);
ALT_INV_vcount(2) <= NOT vcount(2);
\ALT_INV_vcount~0_combout\ <= NOT \vcount~0_combout\;
ALT_INV_vcount(1) <= NOT vcount(1);
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\ALT_INV_hcount~2_combout\ <= NOT \hcount~2_combout\;
\ALT_INV_hcount~1_combout\ <= NOT \hcount~1_combout\;
\ALT_INV_hcount~0_combout\ <= NOT \hcount~0_combout\;
\ALT_INV_Equal0~1_combout\ <= NOT \Equal0~1_combout\;
ALT_INV_hcount(0) <= NOT hcount(0);
ALT_INV_hcount(1) <= NOT hcount(1);
ALT_INV_hcount(2) <= NOT hcount(2);
ALT_INV_hcount(3) <= NOT hcount(3);
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
ALT_INV_hcount(4) <= NOT hcount(4);
ALT_INV_hcount(5) <= NOT hcount(5);
ALT_INV_hcount(6) <= NOT hcount(6);
\ALT_INV_LessThan3~0_combout\ <= NOT \LessThan3~0_combout\;
ALT_INV_vcount(5) <= NOT vcount(5);
ALT_INV_vcount(6) <= NOT vcount(6);
ALT_INV_vcount(7) <= NOT vcount(7);
ALT_INV_vcount(8) <= NOT vcount(8);
ALT_INV_hcount(7) <= NOT hcount(7);
ALT_INV_hcount(8) <= NOT hcount(8);
ALT_INV_hcount(9) <= NOT hcount(9);
ALT_INV_vcount(9) <= NOT vcount(9);
\ALT_INV_VGA_VS~reg0_q\ <= NOT \VGA_VS~reg0_q\;
\ALT_INV_VGA_HS~reg0_q\ <= NOT \VGA_HS~reg0_q\;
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
\ALT_INV_Add1~29_sumout\ <= NOT \Add1~29_sumout\;
\ALT_INV_Add1~25_sumout\ <= NOT \Add1~25_sumout\;
\ALT_INV_Add1~21_sumout\ <= NOT \Add1~21_sumout\;
\ALT_INV_Add1~17_sumout\ <= NOT \Add1~17_sumout\;
\ALT_INV_Add1~13_sumout\ <= NOT \Add1~13_sumout\;
\ALT_INV_Add1~9_sumout\ <= NOT \Add1~9_sumout\;
\ALT_INV_Add1~5_sumout\ <= NOT \Add1~5_sumout\;
\ALT_INV_Add1~1_sumout\ <= NOT \Add1~1_sumout\;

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
	i => \SW[7]~input_o\,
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
	i => \SW[8]~input_o\,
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
	i => \SW[9]~input_o\,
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
	i => \SW[3]~input_o\,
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
	i => \SW[4]~input_o\,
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
	i => \SW[5]~input_o\,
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
	i => \SW[6]~input_o\,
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
	i => \SW[0]~input_o\,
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
	i => \SW[1]~input_o\,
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
	i => \SW[2]~input_o\,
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
	i => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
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
	i => \VGA_BLANK_N~reg0_q\,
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
	i => \ALT_INV_VGA_HS~reg0_q\,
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
	i => \ALT_INV_VGA_VS~reg0_q\,
	devoe => ww_devoe,
	o => ww_VGA_VS);

-- Location: IOOBUF_X54_Y0_N2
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

-- Location: IOOBUF_X50_Y0_N42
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

-- Location: IOOBUF_X52_Y0_N53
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

-- Location: IOOBUF_X52_Y0_N2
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

-- Location: IOOBUF_X56_Y0_N53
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

-- Location: IOOBUF_X62_Y0_N19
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

-- Location: IOOBUF_X56_Y0_N19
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

-- Location: IOOBUF_X52_Y0_N19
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

-- Location: IOOBUF_X56_Y0_N2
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

-- Location: IOOBUF_X56_Y0_N36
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

-- Location: IOOBUF_X58_Y0_N76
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

-- Location: IOOBUF_X60_Y0_N2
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

-- Location: IOOBUF_X64_Y0_N19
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

-- Location: IOOBUF_X64_Y0_N2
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

-- Location: IOOBUF_X60_Y0_N19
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

-- Location: IOOBUF_X64_Y0_N36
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

-- Location: IOOBUF_X66_Y0_N59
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

-- Location: IOOBUF_X62_Y0_N2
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
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT\ : cyclonev_pll_refclk_select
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
	clkin => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\,
	clkout => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	extswitchbuf => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\);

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
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL\ : cyclonev_fractional_pll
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
	coreclkfb => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|fboutclk_wire\(0),
	ecnc1test => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\,
	nresync => \ALT_INV_KEY[0]~input_o\,
	refclkin => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	shift => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftdonein => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	cntnen => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	fbclk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|fboutclk_wire\(0),
	tclk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	vcoph => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\,
	mhi => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\);

-- Location: PLLRECONFIG_X0_Y19_N0
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG\ : cyclonev_pll_reconfig
-- pragma translate_off
GENERIC MAP (
  fractional_pll_index => 0)
-- pragma translate_on
PORT MAP (
	cntnen => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	mhi => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\,
	shift => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftenm => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	shiften => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\);

-- Location: PLLOUTPUTCOUNTER_X0_Y20_N1
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER\ : cyclonev_pll_output_counter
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
	nen0 => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	shift0 => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\,
	tclk0 => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	up0 => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	vco0ph => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\,
	divclk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire\(0));

-- Location: CLKCTRL_G7
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire\(0),
	outclk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\);

-- Location: LABCELL_X57_Y1_N0
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( hcount(0) ) + ( VCC ) + ( !VCC ))
-- \Add1~18\ = CARRY(( hcount(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_hcount(0),
	cin => GND,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: FF_X57_Y1_N2
\hcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~17_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(0));

-- Location: LABCELL_X57_Y1_N3
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( hcount(1) ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~22\ = CARRY(( hcount(1) ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_hcount(1),
	cin => \Add1~18\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: FF_X57_Y1_N5
\hcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~21_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(1));

-- Location: LABCELL_X57_Y1_N6
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( hcount(2) ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~26\ = CARRY(( hcount(2) ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_hcount(2),
	cin => \Add1~22\,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: FF_X57_Y1_N8
\hcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~25_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(2));

-- Location: LABCELL_X57_Y1_N9
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( hcount(3) ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~30\ = CARRY(( hcount(3) ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_hcount(3),
	cin => \Add1~26\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: FF_X57_Y1_N11
\hcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~29_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(3));

-- Location: LABCELL_X57_Y1_N54
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( hcount(1) & ( (hcount(3) & (hcount(0) & hcount(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_hcount(3),
	datac => ALT_INV_hcount(0),
	datad => ALT_INV_hcount(2),
	dataf => ALT_INV_hcount(1),
	combout => \Equal0~1_combout\);

-- Location: LABCELL_X57_Y1_N12
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( hcount(4) ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~34\ = CARRY(( hcount(4) ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_hcount(4),
	cin => \Add1~30\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: FF_X57_Y1_N14
\hcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(4));

-- Location: LABCELL_X57_Y1_N15
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( hcount(5) ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~2\ = CARRY(( hcount(5) ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_hcount(5),
	cin => \Add1~34\,
	sumout => \Add1~1_sumout\,
	cout => \Add1~2\);

-- Location: LABCELL_X57_Y1_N42
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( hcount(8) & ( !hcount(6) & ( (hcount(9) & (!hcount(5) & (hcount(4) & !hcount(7)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_hcount(9),
	datab => ALT_INV_hcount(5),
	datac => ALT_INV_hcount(4),
	datad => ALT_INV_hcount(7),
	datae => ALT_INV_hcount(8),
	dataf => ALT_INV_hcount(6),
	combout => \Equal0~0_combout\);

-- Location: LABCELL_X57_Y1_N57
\hcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \hcount~0_combout\ = ( \Equal0~0_combout\ & ( (\Add1~1_sumout\ & !\Equal0~1_combout\) ) ) # ( !\Equal0~0_combout\ & ( \Add1~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add1~1_sumout\,
	datad => \ALT_INV_Equal0~1_combout\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \hcount~0_combout\);

-- Location: FF_X57_Y1_N59
\hcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \hcount~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(5));

-- Location: LABCELL_X57_Y1_N18
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( hcount(6) ) + ( GND ) + ( \Add1~2\ ))
-- \Add1~6\ = CARRY(( hcount(6) ) + ( GND ) + ( \Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_hcount(6),
	cin => \Add1~2\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: FF_X57_Y1_N20
\hcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(6));

-- Location: LABCELL_X57_Y1_N21
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( hcount(7) ) + ( GND ) + ( \Add1~6\ ))
-- \Add1~38\ = CARRY(( hcount(7) ) + ( GND ) + ( \Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_hcount(7),
	cin => \Add1~6\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: FF_X57_Y1_N23
\hcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~37_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(7));

-- Location: LABCELL_X57_Y1_N24
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( hcount(8) ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~10\ = CARRY(( hcount(8) ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_hcount(8),
	cin => \Add1~38\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: MLABCELL_X59_Y1_N3
\hcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \hcount~1_combout\ = ( \Equal0~0_combout\ & ( (!\Equal0~1_combout\ & \Add1~9_sumout\) ) ) # ( !\Equal0~0_combout\ & ( \Add1~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Equal0~1_combout\,
	datad => \ALT_INV_Add1~9_sumout\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \hcount~1_combout\);

-- Location: FF_X59_Y1_N5
\hcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \hcount~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(8));

-- Location: LABCELL_X57_Y1_N27
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( hcount(9) ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_hcount(9),
	cin => \Add1~10\,
	sumout => \Add1~13_sumout\);

-- Location: LABCELL_X57_Y1_N48
\hcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \hcount~2_combout\ = ( \Equal0~0_combout\ & ( (\Add1~13_sumout\ & !\Equal0~1_combout\) ) ) # ( !\Equal0~0_combout\ & ( \Add1~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add1~13_sumout\,
	datad => \ALT_INV_Equal0~1_combout\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \hcount~2_combout\);

-- Location: FF_X57_Y1_N50
\hcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \hcount~2_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(9));

-- Location: LABCELL_X60_Y1_N0
\Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~25_sumout\ = SUM(( vcount(0) ) + ( VCC ) + ( !VCC ))
-- \Add0~26\ = CARRY(( vcount(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_vcount(0),
	cin => GND,
	sumout => \Add0~25_sumout\,
	cout => \Add0~26\);

-- Location: LABCELL_X60_Y1_N57
\vcount~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~5_combout\ = ( vcount(0) & ( \Add0~25_sumout\ & ( (!\vcount~1_combout\) # ((!\Equal0~1_combout\) # ((!\vcount~2_combout\) # (!\Equal0~0_combout\))) ) ) ) # ( !vcount(0) & ( \Add0~25_sumout\ & ( (\Equal0~1_combout\ & (\Equal0~0_combout\ & 
-- ((!\vcount~1_combout\) # (!\vcount~2_combout\)))) ) ) ) # ( vcount(0) & ( !\Add0~25_sumout\ & ( (!\Equal0~1_combout\) # (!\Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111100110000000000001100101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~1_combout\,
	datab => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_vcount~2_combout\,
	datad => \ALT_INV_Equal0~0_combout\,
	datae => ALT_INV_vcount(0),
	dataf => \ALT_INV_Add0~25_sumout\,
	combout => \vcount~5_combout\);

-- Location: FF_X60_Y1_N59
\vcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~5_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(0));

-- Location: LABCELL_X60_Y1_N3
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_sumout\ = SUM(( vcount(1) ) + ( GND ) + ( \Add0~26\ ))
-- \Add0~2\ = CARRY(( vcount(1) ) + ( GND ) + ( \Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_vcount(1),
	cin => \Add0~26\,
	sumout => \Add0~1_sumout\,
	cout => \Add0~2\);

-- Location: MLABCELL_X59_Y1_N54
\vcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~0_combout\ = ( \Add0~1_sumout\ & ( ((\Equal0~0_combout\ & \Equal0~1_combout\)) # (vcount(1)) ) ) # ( !\Add0~1_sumout\ & ( (vcount(1) & ((!\Equal0~0_combout\) # (!\Equal0~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datab => \ALT_INV_Equal0~1_combout\,
	datad => ALT_INV_vcount(1),
	dataf => \ALT_INV_Add0~1_sumout\,
	combout => \vcount~0_combout\);

-- Location: FF_X59_Y1_N56
\vcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(1));

-- Location: LABCELL_X60_Y1_N6
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_sumout\ = SUM(( vcount(2) ) + ( GND ) + ( \Add0~2\ ))
-- \Add0~6\ = CARRY(( vcount(2) ) + ( GND ) + ( \Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_vcount(2),
	cin => \Add0~2\,
	sumout => \Add0~5_sumout\,
	cout => \Add0~6\);

-- Location: MLABCELL_X59_Y1_N15
\vcount~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~3_combout\ = ( vcount(2) & ( \Add0~5_sumout\ & ( (!\Equal0~1_combout\) # ((!\vcount~1_combout\) # ((!\vcount~2_combout\) # (!\Equal0~0_combout\))) ) ) ) # ( !vcount(2) & ( \Add0~5_sumout\ & ( (\Equal0~1_combout\ & (\Equal0~0_combout\ & 
-- ((!\vcount~1_combout\) # (!\vcount~2_combout\)))) ) ) ) # ( vcount(2) & ( !\Add0~5_sumout\ & ( (!\Equal0~1_combout\) # (!\Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111010101000000000010101001111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datab => \ALT_INV_vcount~1_combout\,
	datac => \ALT_INV_vcount~2_combout\,
	datad => \ALT_INV_Equal0~0_combout\,
	datae => ALT_INV_vcount(2),
	dataf => \ALT_INV_Add0~5_sumout\,
	combout => \vcount~3_combout\);

-- Location: FF_X59_Y1_N17
\vcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~3_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(2));

-- Location: LABCELL_X60_Y1_N48
\vcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~2_combout\ = ( !vcount(1) & ( (vcount(3) & (vcount(2) & !vcount(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000000000000110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_vcount(3),
	datac => ALT_INV_vcount(2),
	datad => ALT_INV_vcount(0),
	dataf => ALT_INV_vcount(1),
	combout => \vcount~2_combout\);

-- Location: FF_X59_Y1_N13
\vcount[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~7_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vcount[9]~DUPLICATE_q\);

-- Location: LABCELL_X60_Y1_N15
\Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~17_sumout\ = SUM(( vcount(5) ) + ( GND ) + ( \Add0~22\ ))
-- \Add0~18\ = CARRY(( vcount(5) ) + ( GND ) + ( \Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_vcount(5),
	cin => \Add0~22\,
	sumout => \Add0~17_sumout\,
	cout => \Add0~18\);

-- Location: LABCELL_X60_Y1_N18
\Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~33_sumout\ = SUM(( vcount(6) ) + ( GND ) + ( \Add0~18\ ))
-- \Add0~34\ = CARRY(( vcount(6) ) + ( GND ) + ( \Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_vcount(6),
	cin => \Add0~18\,
	sumout => \Add0~33_sumout\,
	cout => \Add0~34\);

-- Location: LABCELL_X60_Y1_N42
\vcount~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~10_combout\ = ( \Add0~33_sumout\ & ( ((\Equal0~1_combout\ & \Equal0~0_combout\)) # (vcount(6)) ) ) # ( !\Add0~33_sumout\ & ( (vcount(6) & ((!\Equal0~1_combout\) # (!\Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111010000000001111101000000101111111110000010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_Equal0~0_combout\,
	datad => ALT_INV_vcount(6),
	dataf => \ALT_INV_Add0~33_sumout\,
	combout => \vcount~10_combout\);

-- Location: FF_X60_Y1_N43
\vcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~10_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(6));

-- Location: LABCELL_X60_Y1_N21
\Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~29_sumout\ = SUM(( vcount(7) ) + ( GND ) + ( \Add0~34\ ))
-- \Add0~30\ = CARRY(( vcount(7) ) + ( GND ) + ( \Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_vcount(7),
	cin => \Add0~34\,
	sumout => \Add0~29_sumout\,
	cout => \Add0~30\);

-- Location: LABCELL_X57_Y1_N51
\vcount~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~9_combout\ = ( \Add0~29_sumout\ & ( ((\Equal0~1_combout\ & \Equal0~0_combout\)) # (vcount(7)) ) ) # ( !\Add0~29_sumout\ & ( (vcount(7) & ((!\Equal0~1_combout\) # (!\Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datab => \ALT_INV_Equal0~0_combout\,
	datad => ALT_INV_vcount(7),
	dataf => \ALT_INV_Add0~29_sumout\,
	combout => \vcount~9_combout\);

-- Location: FF_X57_Y1_N52
\vcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~9_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(7));

-- Location: LABCELL_X60_Y1_N24
\Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~9_sumout\ = SUM(( vcount(8) ) + ( GND ) + ( \Add0~30\ ))
-- \Add0~10\ = CARRY(( vcount(8) ) + ( GND ) + ( \Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_vcount(8),
	cin => \Add0~30\,
	sumout => \Add0~9_sumout\,
	cout => \Add0~10\);

-- Location: MLABCELL_X59_Y1_N18
\vcount~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~8_combout\ = ( \Add0~9_sumout\ & ( ((\Equal0~1_combout\ & \Equal0~0_combout\)) # (vcount(8)) ) ) # ( !\Add0~9_sumout\ & ( (vcount(8) & ((!\Equal0~1_combout\) # (!\Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111100000000001111110000000011111111110000001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_Equal0~0_combout\,
	datad => ALT_INV_vcount(8),
	dataf => \ALT_INV_Add0~9_sumout\,
	combout => \vcount~8_combout\);

-- Location: FF_X59_Y1_N19
\vcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~8_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(8));

-- Location: LABCELL_X60_Y1_N27
\Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~13_sumout\ = SUM(( \vcount[9]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount[9]~DUPLICATE_q\,
	cin => \Add0~10\,
	sumout => \Add0~13_sumout\);

-- Location: MLABCELL_X59_Y1_N12
\vcount~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~7_combout\ = ( vcount(9) & ( \Add0~13_sumout\ & ( (!\Equal0~1_combout\) # ((!\vcount~1_combout\) # ((!\Equal0~0_combout\) # (!\vcount~2_combout\))) ) ) ) # ( !vcount(9) & ( \Add0~13_sumout\ & ( (\Equal0~1_combout\ & (\Equal0~0_combout\ & 
-- ((!\vcount~1_combout\) # (!\vcount~2_combout\)))) ) ) ) # ( vcount(9) & ( !\Add0~13_sumout\ & ( (!\Equal0~1_combout\) # (!\Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110101111101000000101000001001111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datab => \ALT_INV_vcount~1_combout\,
	datac => \ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_vcount~2_combout\,
	datae => ALT_INV_vcount(9),
	dataf => \ALT_INV_Add0~13_sumout\,
	combout => \vcount~7_combout\);

-- Location: FF_X59_Y1_N14
\vcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~7_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(9));

-- Location: MLABCELL_X59_Y1_N30
\vcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~1_combout\ = ( !vcount(6) & ( !vcount(4) & ( (!vcount(5) & (vcount(9) & (!vcount(8) & !vcount(7)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_vcount(5),
	datab => ALT_INV_vcount(9),
	datac => ALT_INV_vcount(8),
	datad => ALT_INV_vcount(7),
	datae => ALT_INV_vcount(6),
	dataf => ALT_INV_vcount(4),
	combout => \vcount~1_combout\);

-- Location: LABCELL_X60_Y1_N9
\Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~37_sumout\ = SUM(( vcount(3) ) + ( GND ) + ( \Add0~6\ ))
-- \Add0~38\ = CARRY(( vcount(3) ) + ( GND ) + ( \Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_vcount(3),
	cin => \Add0~6\,
	sumout => \Add0~37_sumout\,
	cout => \Add0~38\);

-- Location: LABCELL_X60_Y1_N54
\vcount~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~6_combout\ = ( vcount(3) & ( \Add0~37_sumout\ & ( (!\vcount~1_combout\) # ((!\Equal0~1_combout\) # ((!\Equal0~0_combout\) # (!\vcount~2_combout\))) ) ) ) # ( !vcount(3) & ( \Add0~37_sumout\ & ( (\Equal0~1_combout\ & (\Equal0~0_combout\ & 
-- ((!\vcount~1_combout\) # (!\vcount~2_combout\)))) ) ) ) # ( vcount(3) & ( !\Add0~37_sumout\ & ( (!\Equal0~1_combout\) # (!\Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111001111110000000011000000101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~1_combout\,
	datab => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_vcount~2_combout\,
	datae => ALT_INV_vcount(3),
	dataf => \ALT_INV_Add0~37_sumout\,
	combout => \vcount~6_combout\);

-- Location: FF_X60_Y1_N56
\vcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~6_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(3));

-- Location: LABCELL_X60_Y1_N12
\Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~21_sumout\ = SUM(( vcount(4) ) + ( GND ) + ( \Add0~38\ ))
-- \Add0~22\ = CARRY(( vcount(4) ) + ( GND ) + ( \Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_vcount(4),
	cin => \Add0~38\,
	sumout => \Add0~21_sumout\,
	cout => \Add0~22\);

-- Location: LABCELL_X60_Y1_N51
\vcount~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~12_combout\ = ( \Equal0~0_combout\ & ( (!\Equal0~1_combout\ & ((vcount(4)))) # (\Equal0~1_combout\ & (\Add0~21_sumout\)) ) ) # ( !\Equal0~0_combout\ & ( vcount(4) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000101101011110000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_Add0~21_sumout\,
	datad => ALT_INV_vcount(4),
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \vcount~12_combout\);

-- Location: FF_X60_Y1_N53
\vcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~12_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(4));

-- Location: MLABCELL_X59_Y1_N57
\vcount~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~11_combout\ = ( \Add0~17_sumout\ & ( ((\Equal0~0_combout\ & \Equal0~1_combout\)) # (vcount(5)) ) ) # ( !\Add0~17_sumout\ & ( (vcount(5) & ((!\Equal0~0_combout\) # (!\Equal0~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datab => \ALT_INV_Equal0~1_combout\,
	datad => ALT_INV_vcount(5),
	dataf => \ALT_INV_Add0~17_sumout\,
	combout => \vcount~11_combout\);

-- Location: FF_X59_Y1_N58
\vcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~11_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(5));

-- Location: MLABCELL_X59_Y1_N24
\LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~0_combout\ = ( vcount(6) & ( vcount(8) & ( (vcount(5) & vcount(7)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_vcount(5),
	datac => ALT_INV_vcount(7),
	datae => ALT_INV_vcount(6),
	dataf => ALT_INV_vcount(8),
	combout => \LessThan3~0_combout\);

-- Location: MLABCELL_X59_Y1_N0
\process_0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \process_0~0_combout\ = ( !vcount(9) & ( (!\LessThan3~0_combout\ & ((!hcount(9)) # ((!hcount(7) & !hcount(8))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110000010100000111000001010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_hcount(9),
	datab => ALT_INV_hcount(7),
	datac => \ALT_INV_LessThan3~0_combout\,
	datad => ALT_INV_hcount(8),
	dataf => ALT_INV_vcount(9),
	combout => \process_0~0_combout\);

-- Location: FF_X59_Y1_N1
\VGA_BLANK_N~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \process_0~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_BLANK_N~reg0_q\);

-- Location: LABCELL_X57_Y1_N36
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = ( !\Add1~17_sumout\ & ( !\Add1~25_sumout\ & ( (\Add1~37_sumout\ & (\Add1~33_sumout\ & (!\Add1~21_sumout\ & !\Add1~29_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~37_sumout\,
	datab => \ALT_INV_Add1~33_sumout\,
	datac => \ALT_INV_Add1~21_sumout\,
	datad => \ALT_INV_Add1~29_sumout\,
	datae => \ALT_INV_Add1~17_sumout\,
	dataf => \ALT_INV_Add1~25_sumout\,
	combout => \Equal2~0_combout\);

-- Location: LABCELL_X57_Y1_N30
\VGA_HS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_HS~0_combout\ = ( \VGA_HS~reg0_q\ & ( \hcount~1_combout\ ) ) # ( \VGA_HS~reg0_q\ & ( !\hcount~1_combout\ & ( (!\Equal2~0_combout\) # ((!\Add1~5_sumout\) # ((!\hcount~2_combout\) # (!\hcount~0_combout\))) ) ) ) # ( !\VGA_HS~reg0_q\ & ( 
-- !\hcount~1_combout\ & ( (\Equal2~0_combout\ & (!\Add1~5_sumout\ & (\hcount~2_combout\ & !\hcount~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000000111111111111111000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~0_combout\,
	datab => \ALT_INV_Add1~5_sumout\,
	datac => \ALT_INV_hcount~2_combout\,
	datad => \ALT_INV_hcount~0_combout\,
	datae => \ALT_INV_VGA_HS~reg0_q\,
	dataf => \ALT_INV_hcount~1_combout\,
	combout => \VGA_HS~0_combout\);

-- Location: FF_X57_Y1_N31
\VGA_HS~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_HS~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_HS~reg0_q\);

-- Location: LABCELL_X60_Y1_N45
\Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = ( \Equal0~0_combout\ & ( \Equal0~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \Equal0~2_combout\);

-- Location: LABCELL_X60_Y1_N30
\Equal4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~1_combout\ = ( \Equal0~2_combout\ & ( !\vcount~5_combout\ & ( (\Add0~17_sumout\ & !\Add0~21_sumout\) ) ) ) # ( !\Equal0~2_combout\ & ( !\vcount~5_combout\ & ( (vcount(5) & !vcount(4)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000001100110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_vcount(5),
	datab => \ALT_INV_Add0~17_sumout\,
	datac => ALT_INV_vcount(4),
	datad => \ALT_INV_Add0~21_sumout\,
	datae => \ALT_INV_Equal0~2_combout\,
	dataf => \ALT_INV_vcount~5_combout\,
	combout => \Equal4~1_combout\);

-- Location: LABCELL_X60_Y1_N36
\Equal4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~2_combout\ = ( \Add0~29_sumout\ & ( vcount(7) & ( (\vcount~6_combout\ & ((!\Equal0~2_combout\ & (vcount(6))) # (\Equal0~2_combout\ & ((\Add0~33_sumout\))))) ) ) ) # ( !\Add0~29_sumout\ & ( vcount(7) & ( (\vcount~6_combout\ & (vcount(6) & 
-- !\Equal0~2_combout\)) ) ) ) # ( \Add0~29_sumout\ & ( !vcount(7) & ( (\vcount~6_combout\ & (\Add0~33_sumout\ & \Equal0~2_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010100010001000000000001000100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~6_combout\,
	datab => ALT_INV_vcount(6),
	datac => \ALT_INV_Add0~33_sumout\,
	datad => \ALT_INV_Equal0~2_combout\,
	datae => \ALT_INV_Add0~29_sumout\,
	dataf => ALT_INV_vcount(7),
	combout => \Equal4~2_combout\);

-- Location: MLABCELL_X59_Y1_N21
\vcount~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~4_combout\ = (\vcount~1_combout\ & \vcount~2_combout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_vcount~1_combout\,
	datad => \ALT_INV_vcount~2_combout\,
	combout => \vcount~4_combout\);

-- Location: MLABCELL_X59_Y1_N36
\Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~0_combout\ = ( \vcount~4_combout\ & ( vcount(8) & ( (!\Equal0~2_combout\ & ((!vcount(9)))) # (\Equal0~2_combout\ & (\Add0~9_sumout\)) ) ) ) # ( !\vcount~4_combout\ & ( vcount(8) & ( (!\Equal0~2_combout\ & (((!vcount(9))))) # (\Equal0~2_combout\ & 
-- (\Add0~9_sumout\ & (!\Add0~13_sumout\))) ) ) ) # ( \vcount~4_combout\ & ( !vcount(8) & ( (\Equal0~2_combout\ & \Add0~9_sumout\) ) ) ) # ( !\vcount~4_combout\ & ( !vcount(8) & ( (\Equal0~2_combout\ & (\Add0~9_sumout\ & !\Add0~13_sumout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000010000000100010001000110111010000100001011101100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~2_combout\,
	datab => \ALT_INV_Add0~9_sumout\,
	datac => \ALT_INV_Add0~13_sumout\,
	datad => ALT_INV_vcount(9),
	datae => \ALT_INV_vcount~4_combout\,
	dataf => ALT_INV_vcount(8),
	combout => \Equal4~0_combout\);

-- Location: MLABCELL_X59_Y1_N6
\VGA_VS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_VS~0_combout\ = ( \VGA_VS~reg0_q\ & ( \Equal4~0_combout\ & ( (!\Equal4~1_combout\) # ((!\vcount~3_combout\) # ((!\Equal4~2_combout\) # (\vcount~0_combout\))) ) ) ) # ( !\VGA_VS~reg0_q\ & ( \Equal4~0_combout\ & ( (\Equal4~1_combout\ & 
-- (!\vcount~3_combout\ & (\vcount~0_combout\ & \Equal4~2_combout\))) ) ) ) # ( \VGA_VS~reg0_q\ & ( !\Equal4~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000001001111111111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal4~1_combout\,
	datab => \ALT_INV_vcount~3_combout\,
	datac => \ALT_INV_vcount~0_combout\,
	datad => \ALT_INV_Equal4~2_combout\,
	datae => \ALT_INV_VGA_VS~reg0_q\,
	dataf => \ALT_INV_Equal4~0_combout\,
	combout => \VGA_VS~0_combout\);

-- Location: FF_X59_Y1_N8
\VGA_VS~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_VS~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_VS~reg0_q\);

-- Location: MLABCELL_X59_Y1_N42
\X[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[0]~0_combout\ = ( hcount(8) & ( !vcount(9) & ( (!hcount(9) & (!\LessThan3~0_combout\ & \KEY[0]~input_o\)) ) ) ) # ( !hcount(8) & ( !vcount(9) & ( (!\LessThan3~0_combout\ & (\KEY[0]~input_o\ & ((!hcount(9)) # (!hcount(7))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011100000000000001010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_hcount(9),
	datab => ALT_INV_hcount(7),
	datac => \ALT_INV_LessThan3~0_combout\,
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => ALT_INV_hcount(8),
	dataf => ALT_INV_vcount(9),
	combout => \X[0]~0_combout\);

-- Location: FF_X57_Y1_N40
\X[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => hcount(0),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[0]~reg0_q\);

-- Location: FF_X56_Y1_N4
\X[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => hcount(1),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[1]~reg0_q\);

-- Location: FF_X57_Y1_N46
\X[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => hcount(2),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[2]~reg0_q\);

-- Location: FF_X56_Y1_N10
\X[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => hcount(3),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[3]~reg0_q\);

-- Location: LABCELL_X56_Y1_N42
\X[4]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[4]~reg0feeder_combout\ = ( hcount(4) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_hcount(4),
	combout => \X[4]~reg0feeder_combout\);

-- Location: FF_X56_Y1_N44
\X[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \X[4]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[4]~reg0_q\);

-- Location: FF_X59_Y1_N46
\X[5]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => hcount(5),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[5]~reg0_q\);

-- Location: LABCELL_X56_Y1_N51
\X[6]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[6]~reg0feeder_combout\ = ( hcount(6) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_hcount(6),
	combout => \X[6]~reg0feeder_combout\);

-- Location: FF_X56_Y1_N53
\X[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \X[6]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[6]~reg0_q\);

-- Location: FF_X59_Y1_N49
\X[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => hcount(7),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[7]~reg0_q\);

-- Location: FF_X57_Y1_N44
\X[8]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => hcount(8),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[8]~reg0_q\);

-- Location: FF_X56_Y1_N28
\X[9]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => hcount(9),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[9]~reg0_q\);

-- Location: FF_X59_Y1_N52
\Y[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => vcount(0),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[0]~reg0_q\);

-- Location: FF_X59_Y1_N28
\Y[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => vcount(1),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[1]~reg0_q\);

-- Location: FF_X60_Y1_N2
\Y[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => vcount(2),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[2]~reg0_q\);

-- Location: FF_X60_Y1_N34
\Y[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => vcount(3),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[3]~reg0_q\);

-- Location: FF_X59_Y1_N34
\Y[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => vcount(4),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[4]~reg0_q\);

-- Location: FF_X60_Y1_N5
\Y[5]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => vcount(5),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[5]~reg0_q\);

-- Location: FF_X60_Y1_N10
\Y[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => vcount(6),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[6]~reg0_q\);

-- Location: FF_X60_Y1_N40
\Y[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => vcount(7),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[7]~reg0_q\);

-- Location: FF_X59_Y1_N40
\Y[8]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => vcount(8),
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[8]~reg0_q\);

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

-- Location: LABCELL_X4_Y39_N3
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


