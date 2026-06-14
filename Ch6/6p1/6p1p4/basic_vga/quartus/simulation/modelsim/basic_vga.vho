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

-- DATE "08/20/2022 22:29:05"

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

ENTITY 	BASIC_VGA IS
    PORT (
	CLOCK : IN std_logic;
	RESET : IN std_logic;
	VGA_HS : OUT std_logic;
	VGA_VS : OUT std_logic;
	BLANK : OUT std_logic;
	X : OUT std_logic_vector(9 DOWNTO 0);
	Y : OUT std_logic_vector(8 DOWNTO 0)
	);
END BASIC_VGA;

-- Design Ports Information
-- VGA_HS	=>  Location: PIN_AE7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_VS	=>  Location: PIN_AG3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- BLANK	=>  Location: PIN_AB27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[0]	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[1]	=>  Location: PIN_AC30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[2]	=>  Location: PIN_Y26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[3]	=>  Location: PIN_AJ1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[4]	=>  Location: PIN_AA12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[5]	=>  Location: PIN_AB12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[6]	=>  Location: PIN_AC12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[7]	=>  Location: PIN_AD12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[8]	=>  Location: PIN_AH5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- X[9]	=>  Location: PIN_AG5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[0]	=>  Location: PIN_AH3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[1]	=>  Location: PIN_AG6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[2]	=>  Location: PIN_AD7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[3]	=>  Location: PIN_AJ2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[4]	=>  Location: PIN_AF6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[5]	=>  Location: PIN_AE29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[6]	=>  Location: PIN_AD30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[7]	=>  Location: PIN_AG2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Y[8]	=>  Location: PIN_AG11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- RESET	=>  Location: PIN_AH2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF BASIC_VGA IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLOCK : std_logic;
SIGNAL ww_RESET : std_logic;
SIGNAL ww_VGA_HS : std_logic;
SIGNAL ww_VGA_VS : std_logic;
SIGNAL ww_BLANK : std_logic;
SIGNAL ww_X : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_Y : std_logic_vector(8 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLOCK~input_o\ : std_logic;
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\ : std_logic;
SIGNAL \RESET~input_o\ : std_logic;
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
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN5\ : std_logic;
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
SIGNAL \Add1~17_RTM041_combout\ : std_logic;
SIGNAL \Add1~17_OTERM39\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \Add1~21_OTERM37\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \Add1~25_OTERM35\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \Add1~29_OTERM33\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \Add1~33_OTERM31\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \Add1~1_OTERM49\ : std_logic;
SIGNAL \Add1~25_OTERM35DUPLICATE_q\ : std_logic;
SIGNAL \Add1~17_OTERM39DUPLICATE_q\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal0~1_OTERM51\ : std_logic;
SIGNAL \Add1~5_OTERM47DUPLICATE_q\ : std_logic;
SIGNAL \Equal0~0_OTERM53DUPLICATE_q\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \Add1~9_OTERM45\ : std_logic;
SIGNAL \hcount~1_combout\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \Add1~13_OTERM43\ : std_logic;
SIGNAL \hcount~2_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \Equal0~0_OTERM53\ : std_logic;
SIGNAL \hcount~0_combout\ : std_logic;
SIGNAL \Add1~2\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \Add1~5_OTERM47\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \Add1~37_OTERM29\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \VGA_HS~0_combout\ : std_logic;
SIGNAL \VGA_HS~reg0_q\ : std_logic;
SIGNAL \vcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~30\ : std_logic;
SIGNAL \Add0~9_sumout\ : std_logic;
SIGNAL \Add0~9_OTERM17\ : std_logic;
SIGNAL \vcount~8_combout\ : std_logic;
SIGNAL \Add0~10\ : std_logic;
SIGNAL \Add0~13_sumout\ : std_logic;
SIGNAL \Add0~13_OTERM15\ : std_logic;
SIGNAL \vcount~2_OTERM23DUPLICATE_q\ : std_logic;
SIGNAL \vcount~7_combout\ : std_logic;
SIGNAL \vcount~1_combout\ : std_logic;
SIGNAL \vcount~1_OTERM25DUPLICATE_q\ : std_logic;
SIGNAL \Add0~25_RTM09_combout\ : std_logic;
SIGNAL \Add0~25_OTERM7\ : std_logic;
SIGNAL \vcount~5_combout\ : std_logic;
SIGNAL \Add0~26\ : std_logic;
SIGNAL \Add0~1_sumout\ : std_logic;
SIGNAL \Add0~1_OTERM21\ : std_logic;
SIGNAL \vcount~0_combout\ : std_logic;
SIGNAL \Add0~2\ : std_logic;
SIGNAL \Add0~5_sumout\ : std_logic;
SIGNAL \Add0~5_OTERM19\ : std_logic;
SIGNAL \vcount~3_combout\ : std_logic;
SIGNAL \vcount~2_combout\ : std_logic;
SIGNAL \vcount~2_OTERM23\ : std_logic;
SIGNAL \Add0~6\ : std_logic;
SIGNAL \Add0~37_sumout\ : std_logic;
SIGNAL \Add0~37_OTERM1DUPLICATE_q\ : std_logic;
SIGNAL \vcount~6_combout\ : std_logic;
SIGNAL \Add0~38\ : std_logic;
SIGNAL \Add0~21_sumout\ : std_logic;
SIGNAL \Add0~21_OTERM11\ : std_logic;
SIGNAL \vcount~12_combout\ : std_logic;
SIGNAL \Add0~22\ : std_logic;
SIGNAL \Add0~17_sumout\ : std_logic;
SIGNAL \Add0~17_OTERM13\ : std_logic;
SIGNAL \vcount~11_combout\ : std_logic;
SIGNAL \Add0~18\ : std_logic;
SIGNAL \Add0~33_sumout\ : std_logic;
SIGNAL \Add0~33_OTERM3\ : std_logic;
SIGNAL \vcount~10_combout\ : std_logic;
SIGNAL \Add0~34\ : std_logic;
SIGNAL \Add0~29_sumout\ : std_logic;
SIGNAL \Add0~29_OTERM5\ : std_logic;
SIGNAL \vcount~9_combout\ : std_logic;
SIGNAL \vcount~1_OTERM25\ : std_logic;
SIGNAL \Add0~37_OTERM1\ : std_logic;
SIGNAL \Add0~33_OTERM3DUPLICATE_q\ : std_logic;
SIGNAL \Equal4~2_RESYN110_BDD111\ : std_logic;
SIGNAL \Equal4~2_combout\ : std_logic;
SIGNAL \vcount[0]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~25_OTERM7DUPLICATE_q\ : std_logic;
SIGNAL \Equal4~1_RESYN108_BDD109\ : std_logic;
SIGNAL \Equal4~1_combout\ : std_logic;
SIGNAL \Equal4~0_RESYN106_BDD107\ : std_logic;
SIGNAL \vcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \Equal4~0_combout\ : std_logic;
SIGNAL \VGA_VS~0_combout\ : std_logic;
SIGNAL \VGA_VS~reg0_q\ : std_logic;
SIGNAL \LessThan3~0_combout\ : std_logic;
SIGNAL \LessThan3~0_OTERM27\ : std_logic;
SIGNAL \process_0~0_combout\ : std_logic;
SIGNAL \BLANK~reg0_q\ : std_logic;
SIGNAL \Add1~17_NEW_REG38_RTM040_combout\ : std_logic;
SIGNAL \hcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \X[0]~0_combout\ : std_logic;
SIGNAL \X[0]~reg0_q\ : std_logic;
SIGNAL \X[1]~reg0_q\ : std_logic;
SIGNAL \X[2]~reg0_q\ : std_logic;
SIGNAL \X[3]~reg0feeder_combout\ : std_logic;
SIGNAL \X[3]~reg0_q\ : std_logic;
SIGNAL \X[4]~reg0feeder_combout\ : std_logic;
SIGNAL \X[4]~reg0_q\ : std_logic;
SIGNAL \X[5]~reg0_q\ : std_logic;
SIGNAL \X[6]~reg0feeder_combout\ : std_logic;
SIGNAL \X[6]~reg0_q\ : std_logic;
SIGNAL \X[7]~reg0feeder_combout\ : std_logic;
SIGNAL \X[7]~reg0_q\ : std_logic;
SIGNAL \hcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \X[8]~reg0_q\ : std_logic;
SIGNAL \X[9]~reg0_q\ : std_logic;
SIGNAL \Y[0]~reg0_q\ : std_logic;
SIGNAL \Y[1]~reg0_q\ : std_logic;
SIGNAL \Y[2]~reg0_q\ : std_logic;
SIGNAL \Y[3]~reg0_q\ : std_logic;
SIGNAL \Y[4]~reg0_q\ : std_logic;
SIGNAL \Y[5]~reg0_q\ : std_logic;
SIGNAL \Y[6]~reg0feeder_combout\ : std_logic;
SIGNAL \Y[6]~reg0_q\ : std_logic;
SIGNAL \Y[7]~reg0feeder_combout\ : std_logic;
SIGNAL \Y[7]~reg0_q\ : std_logic;
SIGNAL \Y[8]~reg0feeder_combout\ : std_logic;
SIGNAL \Y[8]~reg0_q\ : std_logic;
SIGNAL hcount : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|fboutclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL vcount : std_logic_vector(9 DOWNTO 0);
SIGNAL \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \ALT_INV_Add0~5_OTERM19\ : std_logic;
SIGNAL \ALT_INV_Add0~9_OTERM17\ : std_logic;
SIGNAL \ALT_INV_Add0~13_OTERM15\ : std_logic;
SIGNAL \ALT_INV_Add0~17_OTERM13\ : std_logic;
SIGNAL \ALT_INV_Add0~21_OTERM11\ : std_logic;
SIGNAL \ALT_INV_Add0~25_OTERM7\ : std_logic;
SIGNAL \ALT_INV_Add0~29_OTERM5\ : std_logic;
SIGNAL \ALT_INV_Add0~33_OTERM3\ : std_logic;
SIGNAL \ALT_INV_Add0~37_OTERM1\ : std_logic;
SIGNAL \ALT_INV_RESET~input_o\ : std_logic;
SIGNAL \ALT_INV_vcount~12_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~11_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~10_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~9_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~8_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~7_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~2_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~6_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~1_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~5_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~3_combout\ : std_logic;
SIGNAL ALT_INV_vcount : std_logic_vector(9 DOWNTO 0);
SIGNAL \ALT_INV_vcount~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_hcount~2_combout\ : std_logic;
SIGNAL \ALT_INV_hcount~1_combout\ : std_logic;
SIGNAL \ALT_INV_hcount~0_combout\ : std_logic;
SIGNAL ALT_INV_hcount : std_logic_vector(9 DOWNTO 3);
SIGNAL \ALT_INV_VGA_VS~reg0_q\ : std_logic;
SIGNAL \ALT_INV_VGA_HS~reg0_q\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Add1~5_OTERM47DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Add1~17_OTERM39DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Add1~25_OTERM35DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_vcount~1_OTERM25DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_vcount~2_OTERM23DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Add0~25_OTERM7DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Add0~33_OTERM3DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Add0~37_OTERM1DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_vcount[0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_vcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_vcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_hcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Equal4~2_RESYN110_BDD111\ : std_logic;
SIGNAL \ALT_INV_Equal4~1_RESYN108_BDD109\ : std_logic;
SIGNAL \ALT_INV_Equal4~0_RESYN106_BDD107\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_OTERM53\ : std_logic;
SIGNAL \ALT_INV_Equal0~1_OTERM51\ : std_logic;
SIGNAL \ALT_INV_Add1~1_OTERM49\ : std_logic;
SIGNAL \ALT_INV_Add1~5_OTERM47\ : std_logic;
SIGNAL \ALT_INV_Add1~9_OTERM45\ : std_logic;
SIGNAL \ALT_INV_Add1~13_OTERM43\ : std_logic;
SIGNAL \ALT_INV_Add1~17_OTERM39\ : std_logic;
SIGNAL \ALT_INV_Add1~21_OTERM37\ : std_logic;
SIGNAL \ALT_INV_Add1~25_OTERM35\ : std_logic;
SIGNAL \ALT_INV_Add1~29_OTERM33\ : std_logic;
SIGNAL \ALT_INV_Add1~33_OTERM31\ : std_logic;
SIGNAL \ALT_INV_Add1~37_OTERM29\ : std_logic;
SIGNAL \ALT_INV_LessThan3~0_OTERM27\ : std_logic;
SIGNAL \ALT_INV_vcount~1_OTERM25\ : std_logic;
SIGNAL \ALT_INV_vcount~2_OTERM23\ : std_logic;
SIGNAL \ALT_INV_Add0~1_OTERM21\ : std_logic;

BEGIN

ww_CLOCK <= CLOCK;
ww_RESET <= RESET;
VGA_HS <= ww_VGA_HS;
VGA_VS <= ww_VGA_VS;
BLANK <= ww_BLANK;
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

\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ <= (gnd & gnd & gnd & \CLOCK~input_o\);

\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ <= (\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ & 
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ & 
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\);

\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN5\ <= \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\(5);

\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ <= (\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\
& \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ & 
\VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ & \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\);
\ALT_INV_Add0~5_OTERM19\ <= NOT \Add0~5_OTERM19\;
\ALT_INV_Add0~9_OTERM17\ <= NOT \Add0~9_OTERM17\;
\ALT_INV_Add0~13_OTERM15\ <= NOT \Add0~13_OTERM15\;
\ALT_INV_Add0~17_OTERM13\ <= NOT \Add0~17_OTERM13\;
\ALT_INV_Add0~21_OTERM11\ <= NOT \Add0~21_OTERM11\;
\ALT_INV_Add0~25_OTERM7\ <= NOT \Add0~25_OTERM7\;
\ALT_INV_Add0~29_OTERM5\ <= NOT \Add0~29_OTERM5\;
\ALT_INV_Add0~33_OTERM3\ <= NOT \Add0~33_OTERM3\;
\ALT_INV_Add0~37_OTERM1\ <= NOT \Add0~37_OTERM1\;
\ALT_INV_RESET~input_o\ <= NOT \RESET~input_o\;
\ALT_INV_vcount~12_combout\ <= NOT \vcount~12_combout\;
\ALT_INV_vcount~11_combout\ <= NOT \vcount~11_combout\;
\ALT_INV_vcount~10_combout\ <= NOT \vcount~10_combout\;
\ALT_INV_vcount~9_combout\ <= NOT \vcount~9_combout\;
\ALT_INV_vcount~8_combout\ <= NOT \vcount~8_combout\;
\ALT_INV_vcount~7_combout\ <= NOT \vcount~7_combout\;
\ALT_INV_Equal4~2_combout\ <= NOT \Equal4~2_combout\;
\ALT_INV_vcount~6_combout\ <= NOT \vcount~6_combout\;
\ALT_INV_Equal4~1_combout\ <= NOT \Equal4~1_combout\;
\ALT_INV_vcount~5_combout\ <= NOT \vcount~5_combout\;
\ALT_INV_Equal4~0_combout\ <= NOT \Equal4~0_combout\;
\ALT_INV_vcount~3_combout\ <= NOT \vcount~3_combout\;
ALT_INV_vcount(3) <= NOT vcount(3);
ALT_INV_vcount(0) <= NOT vcount(0);
ALT_INV_vcount(4) <= NOT vcount(4);
ALT_INV_vcount(5) <= NOT vcount(5);
ALT_INV_vcount(6) <= NOT vcount(6);
ALT_INV_vcount(7) <= NOT vcount(7);
ALT_INV_vcount(8) <= NOT vcount(8);
ALT_INV_vcount(9) <= NOT vcount(9);
ALT_INV_vcount(2) <= NOT vcount(2);
\ALT_INV_vcount~0_combout\ <= NOT \vcount~0_combout\;
ALT_INV_vcount(1) <= NOT vcount(1);
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\ALT_INV_hcount~2_combout\ <= NOT \hcount~2_combout\;
\ALT_INV_hcount~1_combout\ <= NOT \hcount~1_combout\;
\ALT_INV_hcount~0_combout\ <= NOT \hcount~0_combout\;
ALT_INV_hcount(3) <= NOT hcount(3);
ALT_INV_hcount(4) <= NOT hcount(4);
ALT_INV_hcount(6) <= NOT hcount(6);
ALT_INV_hcount(7) <= NOT hcount(7);
ALT_INV_hcount(8) <= NOT hcount(8);
ALT_INV_hcount(9) <= NOT hcount(9);
\ALT_INV_VGA_VS~reg0_q\ <= NOT \VGA_VS~reg0_q\;
\ALT_INV_VGA_HS~reg0_q\ <= NOT \VGA_HS~reg0_q\;
\ALT_INV_Equal0~0_OTERM53DUPLICATE_q\ <= NOT \Equal0~0_OTERM53DUPLICATE_q\;
\ALT_INV_Add1~5_OTERM47DUPLICATE_q\ <= NOT \Add1~5_OTERM47DUPLICATE_q\;
\ALT_INV_Add1~17_OTERM39DUPLICATE_q\ <= NOT \Add1~17_OTERM39DUPLICATE_q\;
\ALT_INV_Add1~25_OTERM35DUPLICATE_q\ <= NOT \Add1~25_OTERM35DUPLICATE_q\;
\ALT_INV_vcount~1_OTERM25DUPLICATE_q\ <= NOT \vcount~1_OTERM25DUPLICATE_q\;
\ALT_INV_vcount~2_OTERM23DUPLICATE_q\ <= NOT \vcount~2_OTERM23DUPLICATE_q\;
\ALT_INV_Add0~25_OTERM7DUPLICATE_q\ <= NOT \Add0~25_OTERM7DUPLICATE_q\;
\ALT_INV_Add0~33_OTERM3DUPLICATE_q\ <= NOT \Add0~33_OTERM3DUPLICATE_q\;
\ALT_INV_Add0~37_OTERM1DUPLICATE_q\ <= NOT \Add0~37_OTERM1DUPLICATE_q\;
\ALT_INV_vcount[0]~DUPLICATE_q\ <= NOT \vcount[0]~DUPLICATE_q\;
\ALT_INV_vcount[7]~DUPLICATE_q\ <= NOT \vcount[7]~DUPLICATE_q\;
\ALT_INV_vcount[9]~DUPLICATE_q\ <= NOT \vcount[9]~DUPLICATE_q\;
\ALT_INV_hcount[9]~DUPLICATE_q\ <= NOT \hcount[9]~DUPLICATE_q\;
\ALT_INV_Equal4~2_RESYN110_BDD111\ <= NOT \Equal4~2_RESYN110_BDD111\;
\ALT_INV_Equal4~1_RESYN108_BDD109\ <= NOT \Equal4~1_RESYN108_BDD109\;
\ALT_INV_Equal4~0_RESYN106_BDD107\ <= NOT \Equal4~0_RESYN106_BDD107\;
\ALT_INV_Equal0~0_OTERM53\ <= NOT \Equal0~0_OTERM53\;
\ALT_INV_Equal0~1_OTERM51\ <= NOT \Equal0~1_OTERM51\;
\ALT_INV_Add1~1_OTERM49\ <= NOT \Add1~1_OTERM49\;
\ALT_INV_Add1~5_OTERM47\ <= NOT \Add1~5_OTERM47\;
\ALT_INV_Add1~9_OTERM45\ <= NOT \Add1~9_OTERM45\;
\ALT_INV_Add1~13_OTERM43\ <= NOT \Add1~13_OTERM43\;
\ALT_INV_Add1~17_OTERM39\ <= NOT \Add1~17_OTERM39\;
\ALT_INV_Add1~21_OTERM37\ <= NOT \Add1~21_OTERM37\;
\ALT_INV_Add1~25_OTERM35\ <= NOT \Add1~25_OTERM35\;
\ALT_INV_Add1~29_OTERM33\ <= NOT \Add1~29_OTERM33\;
\ALT_INV_Add1~33_OTERM31\ <= NOT \Add1~33_OTERM31\;
\ALT_INV_Add1~37_OTERM29\ <= NOT \Add1~37_OTERM29\;
\ALT_INV_LessThan3~0_OTERM27\ <= NOT \LessThan3~0_OTERM27\;
\ALT_INV_vcount~1_OTERM25\ <= NOT \vcount~1_OTERM25\;
\ALT_INV_vcount~2_OTERM23\ <= NOT \vcount~2_OTERM23\;
\ALT_INV_Add0~1_OTERM21\ <= NOT \Add0~1_OTERM21\;

-- Location: IOOBUF_X6_Y0_N19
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

-- Location: IOOBUF_X6_Y0_N36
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

-- Location: IOOBUF_X89_Y23_N22
\BLANK~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \BLANK~reg0_q\,
	devoe => ww_devoe,
	o => ww_BLANK);

-- Location: IOOBUF_X89_Y25_N22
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

-- Location: IOOBUF_X89_Y25_N56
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

-- Location: IOOBUF_X89_Y25_N5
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

-- Location: IOOBUF_X14_Y0_N2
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

-- Location: IOOBUF_X12_Y0_N2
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

-- Location: IOOBUF_X12_Y0_N19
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

-- Location: IOOBUF_X16_Y0_N2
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

-- Location: IOOBUF_X16_Y0_N19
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

-- Location: IOOBUF_X14_Y0_N53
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

-- Location: IOOBUF_X14_Y0_N36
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

-- Location: IOOBUF_X16_Y0_N53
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

-- Location: IOOBUF_X12_Y0_N53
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

-- Location: IOOBUF_X6_Y0_N2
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

-- Location: IOOBUF_X14_Y0_N19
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

-- Location: IOOBUF_X12_Y0_N36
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

-- Location: IOOBUF_X89_Y23_N39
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

-- Location: IOOBUF_X89_Y25_N39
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

-- Location: IOOBUF_X16_Y0_N36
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

-- Location: IOOBUF_X18_Y0_N59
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

-- Location: IOIBUF_X32_Y0_N1
\CLOCK~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLOCK,
	o => \CLOCK~input_o\);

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

-- Location: IOIBUF_X10_Y0_N58
\RESET~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_RESET,
	o => \RESET~input_o\);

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
	nresync => \RESET~input_o\,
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

-- Location: PLLOUTPUTCOUNTER_X0_Y19_N1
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
  output_counter_index => 5)
-- pragma translate_on
PORT MAP (
	nen0 => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	shift0 => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN5\,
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

-- Location: LABCELL_X10_Y29_N45
\Add1~17_RTM041\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_RTM041_combout\ = !\Add1~17_OTERM39\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Add1~17_OTERM39\,
	combout => \Add1~17_RTM041_combout\);

-- Location: FF_X10_Y29_N47
\Add1~17_NEW_REG38\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~17_RTM041_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~17_OTERM39\);

-- Location: LABCELL_X10_Y29_N0
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~18\ = CARRY(( !\Add1~17_OTERM39\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Add1~17_OTERM39\,
	cin => GND,
	cout => \Add1~18\);

-- Location: LABCELL_X10_Y29_N3
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( \Add1~21_OTERM37\ ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~22\ = CARRY(( \Add1~21_OTERM37\ ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Add1~21_OTERM37\,
	cin => \Add1~18\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: FF_X10_Y29_N5
\Add1~21_NEW_REG36\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~21_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~21_OTERM37\);

-- Location: LABCELL_X10_Y29_N6
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( \Add1~25_OTERM35\ ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~26\ = CARRY(( \Add1~25_OTERM35\ ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Add1~25_OTERM35\,
	cin => \Add1~22\,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: FF_X10_Y29_N7
\Add1~25_NEW_REG34\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~25_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~25_OTERM35\);

-- Location: LABCELL_X10_Y29_N9
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( \Add1~29_OTERM33\ ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~30\ = CARRY(( \Add1~29_OTERM33\ ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Add1~29_OTERM33\,
	cin => \Add1~26\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: FF_X10_Y29_N11
\Add1~29_NEW_REG32\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~29_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~29_OTERM33\);

-- Location: LABCELL_X10_Y29_N12
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( \Add1~33_OTERM31\ ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~34\ = CARRY(( \Add1~33_OTERM31\ ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Add1~33_OTERM31\,
	cin => \Add1~30\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: FF_X10_Y29_N14
\Add1~33_NEW_REG30\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~33_OTERM31\);

-- Location: LABCELL_X10_Y29_N15
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( \hcount~0_combout\ ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~2\ = CARRY(( \hcount~0_combout\ ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_hcount~0_combout\,
	cin => \Add1~34\,
	sumout => \Add1~1_sumout\,
	cout => \Add1~2\);

-- Location: FF_X10_Y29_N17
\Add1~1_NEW_REG48\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~1_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~1_OTERM49\);

-- Location: FF_X10_Y29_N8
\Add1~25_OTERM35DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~25_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~25_OTERM35DUPLICATE_q\);

-- Location: FF_X10_Y29_N46
\Add1~17_OTERM39DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~17_RTM041_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~17_OTERM39DUPLICATE_q\);

-- Location: LABCELL_X10_Y29_N42
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( \Add1~29_OTERM33\ & ( (\Add1~25_OTERM35DUPLICATE_q\ & (!\Add1~17_OTERM39DUPLICATE_q\ & \Add1~21_OTERM37\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000001100000000000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add1~25_OTERM35DUPLICATE_q\,
	datac => \ALT_INV_Add1~17_OTERM39DUPLICATE_q\,
	datad => \ALT_INV_Add1~21_OTERM37\,
	dataf => \ALT_INV_Add1~29_OTERM33\,
	combout => \Equal0~1_combout\);

-- Location: FF_X11_Y29_N50
\Equal0~1_NEW_REG50\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Equal0~1_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Equal0~1_OTERM51\);

-- Location: FF_X10_Y29_N19
\Add1~5_OTERM47DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~5_OTERM47DUPLICATE_q\);

-- Location: FF_X12_Y29_N26
\Equal0~0_OTERM53DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Equal0~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Equal0~0_OTERM53DUPLICATE_q\);

-- Location: LABCELL_X10_Y29_N21
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( \Add1~37_OTERM29\ ) + ( GND ) + ( \Add1~6\ ))
-- \Add1~38\ = CARRY(( \Add1~37_OTERM29\ ) + ( GND ) + ( \Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Add1~37_OTERM29\,
	cin => \Add1~6\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: LABCELL_X10_Y29_N24
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( \hcount~1_combout\ ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~10\ = CARRY(( \hcount~1_combout\ ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_hcount~1_combout\,
	cin => \Add1~38\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: FF_X10_Y29_N25
\Add1~9_NEW_REG44\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~9_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~9_OTERM45\);

-- Location: LABCELL_X11_Y29_N48
\hcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \hcount~1_combout\ = ( \Add1~9_OTERM45\ & ( (!\Equal0~0_OTERM53DUPLICATE_q\) # (!\Equal0~1_OTERM51\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111110011001111111111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	datad => \ALT_INV_Equal0~1_OTERM51\,
	dataf => \ALT_INV_Add1~9_OTERM45\,
	combout => \hcount~1_combout\);

-- Location: LABCELL_X10_Y29_N27
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( \hcount~2_combout\ ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_hcount~2_combout\,
	cin => \Add1~10\,
	sumout => \Add1~13_sumout\);

-- Location: FF_X10_Y29_N28
\Add1~13_NEW_REG42\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~13_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~13_OTERM43\);

-- Location: LABCELL_X12_Y29_N21
\hcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \hcount~2_combout\ = ( \Equal0~1_OTERM51\ & ( (!\Equal0~0_OTERM53\ & \Add1~13_OTERM43\) ) ) # ( !\Equal0~1_OTERM51\ & ( \Add1~13_OTERM43\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Equal0~0_OTERM53\,
	datac => \ALT_INV_Add1~13_OTERM43\,
	dataf => \ALT_INV_Equal0~1_OTERM51\,
	combout => \hcount~2_combout\);

-- Location: LABCELL_X12_Y29_N24
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( \hcount~1_combout\ & ( \hcount~2_combout\ & ( (!\Add1~5_OTERM47DUPLICATE_q\ & (\Add1~33_OTERM31\ & (!\Add1~37_OTERM29\ & !\hcount~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~5_OTERM47DUPLICATE_q\,
	datab => \ALT_INV_Add1~33_OTERM31\,
	datac => \ALT_INV_Add1~37_OTERM29\,
	datad => \ALT_INV_hcount~0_combout\,
	datae => \ALT_INV_hcount~1_combout\,
	dataf => \ALT_INV_hcount~2_combout\,
	combout => \Equal0~0_combout\);

-- Location: FF_X12_Y29_N25
\Equal0~0_NEW_REG52\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Equal0~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Equal0~0_OTERM53\);

-- Location: LABCELL_X10_Y29_N36
\hcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \hcount~0_combout\ = ( \Equal0~0_OTERM53\ & ( (\Add1~1_OTERM49\ & !\Equal0~1_OTERM51\) ) ) # ( !\Equal0~0_OTERM53\ & ( \Add1~1_OTERM49\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011000000000011001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add1~1_OTERM49\,
	datad => \ALT_INV_Equal0~1_OTERM51\,
	dataf => \ALT_INV_Equal0~0_OTERM53\,
	combout => \hcount~0_combout\);

-- Location: LABCELL_X10_Y29_N18
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( \Add1~5_OTERM47\ ) + ( GND ) + ( \Add1~2\ ))
-- \Add1~6\ = CARRY(( \Add1~5_OTERM47\ ) + ( GND ) + ( \Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Add1~5_OTERM47\,
	cin => \Add1~2\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: FF_X10_Y29_N20
\Add1~5_NEW_REG46\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~5_OTERM47\);

-- Location: FF_X10_Y29_N23
\Add1~37_NEW_REG28\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~37_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add1~37_OTERM29\);

-- Location: LABCELL_X10_Y29_N33
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = ( \Add1~37_OTERM29\ & ( \Add1~33_OTERM31\ & ( (!\Add1~25_OTERM35\ & (!\Add1~29_OTERM33\ & (\Add1~17_OTERM39\ & !\Add1~21_OTERM37\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000100000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~25_OTERM35\,
	datab => \ALT_INV_Add1~29_OTERM33\,
	datac => \ALT_INV_Add1~17_OTERM39\,
	datad => \ALT_INV_Add1~21_OTERM37\,
	datae => \ALT_INV_Add1~37_OTERM29\,
	dataf => \ALT_INV_Add1~33_OTERM31\,
	combout => \Equal2~0_combout\);

-- Location: LABCELL_X10_Y29_N54
\VGA_HS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_HS~0_combout\ = ( \VGA_HS~reg0_q\ & ( \hcount~0_combout\ & ( (!\Equal2~0_combout\) # (((!\Add1~5_OTERM47\) # (!\hcount~2_combout\)) # (\hcount~1_combout\)) ) ) ) # ( \VGA_HS~reg0_q\ & ( !\hcount~0_combout\ ) ) # ( !\VGA_HS~reg0_q\ & ( 
-- !\hcount~0_combout\ & ( (\Equal2~0_combout\ & (!\hcount~1_combout\ & (!\Add1~5_OTERM47\ & \hcount~2_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000000111111111111111100000000000000001111111111111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~0_combout\,
	datab => \ALT_INV_hcount~1_combout\,
	datac => \ALT_INV_Add1~5_OTERM47\,
	datad => \ALT_INV_hcount~2_combout\,
	datae => \ALT_INV_VGA_HS~reg0_q\,
	dataf => \ALT_INV_hcount~0_combout\,
	combout => \VGA_HS~0_combout\);

-- Location: FF_X10_Y29_N56
\VGA_HS~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_HS~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_HS~reg0_q\);

-- Location: FF_X12_Y29_N47
\vcount[7]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vcount~9_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vcount[7]~DUPLICATE_q\);

-- Location: LABCELL_X11_Y29_N21
\Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~29_sumout\ = SUM(( \vcount~9_combout\ ) + ( GND ) + ( \Add0~34\ ))
-- \Add0~30\ = CARRY(( \vcount~9_combout\ ) + ( GND ) + ( \Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_vcount~9_combout\,
	cin => \Add0~34\,
	sumout => \Add0~29_sumout\,
	cout => \Add0~30\);

-- Location: LABCELL_X11_Y29_N24
\Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~9_sumout\ = SUM(( \vcount~8_combout\ ) + ( GND ) + ( \Add0~30\ ))
-- \Add0~10\ = CARRY(( \vcount~8_combout\ ) + ( GND ) + ( \Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_vcount~8_combout\,
	cin => \Add0~30\,
	sumout => \Add0~9_sumout\,
	cout => \Add0~10\);

-- Location: FF_X11_Y29_N25
\Add0~9_NEW_REG16\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~9_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~9_OTERM17\);

-- Location: FF_X12_Y29_N14
\vcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~8_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(8));

-- Location: LABCELL_X12_Y29_N12
\vcount~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~8_combout\ = ( \Equal0~0_OTERM53\ & ( (!\Equal0~1_OTERM51\ & ((vcount(8)))) # (\Equal0~1_OTERM51\ & (\Add0~9_OTERM17\)) ) ) # ( !\Equal0~0_OTERM53\ & ( vcount(8) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000011111100110000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add0~9_OTERM17\,
	datac => \ALT_INV_Equal0~1_OTERM51\,
	datad => ALT_INV_vcount(8),
	dataf => \ALT_INV_Equal0~0_OTERM53\,
	combout => \vcount~8_combout\);

-- Location: LABCELL_X11_Y29_N27
\Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~13_sumout\ = SUM(( \vcount~7_combout\ ) + ( GND ) + ( \Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_vcount~7_combout\,
	cin => \Add0~10\,
	sumout => \Add0~13_sumout\);

-- Location: FF_X11_Y29_N28
\Add0~13_NEW_REG14\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~13_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~13_OTERM15\);

-- Location: FF_X12_Y29_N8
\vcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vcount~7_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(9));

-- Location: FF_X11_Y29_N34
\vcount~2_OTERM23DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~2_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vcount~2_OTERM23DUPLICATE_q\);

-- Location: LABCELL_X12_Y29_N54
\vcount~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~7_combout\ = ( \vcount~2_OTERM23DUPLICATE_q\ & ( \Equal0~1_OTERM51\ & ( (!\Equal0~0_OTERM53DUPLICATE_q\ & (((vcount(9))))) # (\Equal0~0_OTERM53DUPLICATE_q\ & (!\vcount~1_OTERM25DUPLICATE_q\ & (\Add0~13_OTERM15\))) ) ) ) # ( 
-- !\vcount~2_OTERM23DUPLICATE_q\ & ( \Equal0~1_OTERM51\ & ( (!\Equal0~0_OTERM53DUPLICATE_q\ & ((vcount(9)))) # (\Equal0~0_OTERM53DUPLICATE_q\ & (\Add0~13_OTERM15\)) ) ) ) # ( \vcount~2_OTERM23DUPLICATE_q\ & ( !\Equal0~1_OTERM51\ & ( vcount(9) ) ) ) # ( 
-- !\vcount~2_OTERM23DUPLICATE_q\ & ( !\Equal0~1_OTERM51\ & ( vcount(9) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000101101011110000010010101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	datab => \ALT_INV_vcount~1_OTERM25DUPLICATE_q\,
	datac => \ALT_INV_Add0~13_OTERM15\,
	datad => ALT_INV_vcount(9),
	datae => \ALT_INV_vcount~2_OTERM23DUPLICATE_q\,
	dataf => \ALT_INV_Equal0~1_OTERM51\,
	combout => \vcount~7_combout\);

-- Location: LABCELL_X12_Y29_N42
\vcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~1_combout\ = ( \vcount~7_combout\ & ( !\vcount~9_combout\ & ( (!\vcount~12_combout\ & (!\vcount~11_combout\ & (!\vcount~8_combout\ & !\vcount~10_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~12_combout\,
	datab => \ALT_INV_vcount~11_combout\,
	datac => \ALT_INV_vcount~8_combout\,
	datad => \ALT_INV_vcount~10_combout\,
	datae => \ALT_INV_vcount~7_combout\,
	dataf => \ALT_INV_vcount~9_combout\,
	combout => \vcount~1_combout\);

-- Location: FF_X12_Y29_N44
\vcount~1_OTERM25DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~1_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vcount~1_OTERM25DUPLICATE_q\);

-- Location: FF_X11_Y29_N56
\vcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~3_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(2));

-- Location: FF_X11_Y29_N44
\vcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vcount~5_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(0));

-- Location: LABCELL_X11_Y29_N39
\Add0~25_RTM09\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~25_RTM09_combout\ = ( \vcount~5_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_vcount~5_combout\,
	combout => \Add0~25_RTM09_combout\);

-- Location: FF_X11_Y29_N41
\Add0~25_NEW_REG6\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~25_RTM09_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~25_OTERM7\);

-- Location: LABCELL_X11_Y29_N45
\vcount~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~5_combout\ = ( \vcount~1_OTERM25DUPLICATE_q\ & ( \Equal0~0_OTERM53DUPLICATE_q\ & ( (!\Equal0~1_OTERM51\ & (vcount(0))) # (\Equal0~1_OTERM51\ & (((!\Add0~25_OTERM7\ & !\vcount~2_OTERM23\)))) ) ) ) # ( !\vcount~1_OTERM25DUPLICATE_q\ & ( 
-- \Equal0~0_OTERM53DUPLICATE_q\ & ( (!\Equal0~1_OTERM51\ & (vcount(0))) # (\Equal0~1_OTERM51\ & ((!\Add0~25_OTERM7\))) ) ) ) # ( \vcount~1_OTERM25DUPLICATE_q\ & ( !\Equal0~0_OTERM53DUPLICATE_q\ & ( vcount(0) ) ) ) # ( !\vcount~1_OTERM25DUPLICATE_q\ & ( 
-- !\Equal0~0_OTERM53DUPLICATE_q\ & ( vcount(0) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001101110010011100100111001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_OTERM51\,
	datab => ALT_INV_vcount(0),
	datac => \ALT_INV_Add0~25_OTERM7\,
	datad => \ALT_INV_vcount~2_OTERM23\,
	datae => \ALT_INV_vcount~1_OTERM25DUPLICATE_q\,
	dataf => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	combout => \vcount~5_combout\);

-- Location: LABCELL_X11_Y29_N0
\Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~26\ = CARRY(( \vcount~5_combout\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_vcount~5_combout\,
	cin => GND,
	cout => \Add0~26\);

-- Location: LABCELL_X11_Y29_N3
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_sumout\ = SUM(( \vcount~0_combout\ ) + ( GND ) + ( \Add0~26\ ))
-- \Add0~2\ = CARRY(( \vcount~0_combout\ ) + ( GND ) + ( \Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_vcount~0_combout\,
	cin => \Add0~26\,
	sumout => \Add0~1_sumout\,
	cout => \Add0~2\);

-- Location: FF_X11_Y29_N5
\Add0~1_NEW_REG20\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~1_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~1_OTERM21\);

-- Location: FF_X11_Y29_N32
\vcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vcount~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(1));

-- Location: LABCELL_X11_Y29_N36
\vcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~0_combout\ = ( \Equal0~0_OTERM53DUPLICATE_q\ & ( (!\Equal0~1_OTERM51\ & ((vcount(1)))) # (\Equal0~1_OTERM51\ & (\Add0~1_OTERM21\)) ) ) # ( !\Equal0~0_OTERM53DUPLICATE_q\ & ( vcount(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110101001101010011010100110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~1_OTERM21\,
	datab => ALT_INV_vcount(1),
	datac => \ALT_INV_Equal0~1_OTERM51\,
	dataf => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	combout => \vcount~0_combout\);

-- Location: LABCELL_X11_Y29_N6
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_sumout\ = SUM(( \vcount~3_combout\ ) + ( GND ) + ( \Add0~2\ ))
-- \Add0~6\ = CARRY(( \vcount~3_combout\ ) + ( GND ) + ( \Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_vcount~3_combout\,
	cin => \Add0~2\,
	sumout => \Add0~5_sumout\,
	cout => \Add0~6\);

-- Location: FF_X11_Y29_N7
\Add0~5_NEW_REG18\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~5_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~5_OTERM19\);

-- Location: LABCELL_X11_Y29_N54
\vcount~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~3_combout\ = ( vcount(2) & ( \Add0~5_OTERM19\ & ( (!\vcount~2_OTERM23\) # ((!\vcount~1_OTERM25DUPLICATE_q\) # ((!\Equal0~1_OTERM51\) # (!\Equal0~0_OTERM53DUPLICATE_q\))) ) ) ) # ( !vcount(2) & ( \Add0~5_OTERM19\ & ( (\Equal0~1_OTERM51\ & 
-- (\Equal0~0_OTERM53DUPLICATE_q\ & ((!\vcount~2_OTERM23\) # (!\vcount~1_OTERM25DUPLICATE_q\)))) ) ) ) # ( vcount(2) & ( !\Add0~5_OTERM19\ & ( (!\Equal0~1_OTERM51\) # (!\Equal0~0_OTERM53DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111000000000000000011101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~2_OTERM23\,
	datab => \ALT_INV_vcount~1_OTERM25DUPLICATE_q\,
	datac => \ALT_INV_Equal0~1_OTERM51\,
	datad => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	datae => ALT_INV_vcount(2),
	dataf => \ALT_INV_Add0~5_OTERM19\,
	combout => \vcount~3_combout\);

-- Location: LABCELL_X11_Y29_N33
\vcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~2_combout\ = ( !\vcount~0_combout\ & ( (\vcount~6_combout\ & (\vcount~3_combout\ & !\vcount~5_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000000000001010000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~6_combout\,
	datac => \ALT_INV_vcount~3_combout\,
	datad => \ALT_INV_vcount~5_combout\,
	dataf => \ALT_INV_vcount~0_combout\,
	combout => \vcount~2_combout\);

-- Location: FF_X11_Y29_N35
\vcount~2_NEW_REG22\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~2_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vcount~2_OTERM23\);

-- Location: FF_X11_Y29_N59
\vcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~6_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(3));

-- Location: LABCELL_X11_Y29_N9
\Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~37_sumout\ = SUM(( \vcount~6_combout\ ) + ( GND ) + ( \Add0~6\ ))
-- \Add0~38\ = CARRY(( \vcount~6_combout\ ) + ( GND ) + ( \Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_vcount~6_combout\,
	cin => \Add0~6\,
	sumout => \Add0~37_sumout\,
	cout => \Add0~38\);

-- Location: FF_X11_Y29_N11
\Add0~37_OTERM1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~37_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~37_OTERM1DUPLICATE_q\);

-- Location: LABCELL_X11_Y29_N57
\vcount~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~6_combout\ = ( vcount(3) & ( \Add0~37_OTERM1DUPLICATE_q\ & ( (!\vcount~2_OTERM23\) # ((!\vcount~1_OTERM25DUPLICATE_q\) # ((!\Equal0~0_OTERM53DUPLICATE_q\) # (!\Equal0~1_OTERM51\))) ) ) ) # ( !vcount(3) & ( \Add0~37_OTERM1DUPLICATE_q\ & ( 
-- (\Equal0~0_OTERM53DUPLICATE_q\ & (\Equal0~1_OTERM51\ & ((!\vcount~2_OTERM23\) # (!\vcount~1_OTERM25DUPLICATE_q\)))) ) ) ) # ( vcount(3) & ( !\Add0~37_OTERM1DUPLICATE_q\ & ( (!\Equal0~0_OTERM53DUPLICATE_q\) # (!\Equal0~1_OTERM51\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111000000000000000011101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~2_OTERM23\,
	datab => \ALT_INV_vcount~1_OTERM25DUPLICATE_q\,
	datac => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	datad => \ALT_INV_Equal0~1_OTERM51\,
	datae => ALT_INV_vcount(3),
	dataf => \ALT_INV_Add0~37_OTERM1DUPLICATE_q\,
	combout => \vcount~6_combout\);

-- Location: LABCELL_X11_Y29_N12
\Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~21_sumout\ = SUM(( \vcount~12_combout\ ) + ( GND ) + ( \Add0~38\ ))
-- \Add0~22\ = CARRY(( \vcount~12_combout\ ) + ( GND ) + ( \Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_vcount~12_combout\,
	cin => \Add0~38\,
	sumout => \Add0~21_sumout\,
	cout => \Add0~22\);

-- Location: FF_X11_Y29_N13
\Add0~21_NEW_REG10\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~21_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~21_OTERM11\);

-- Location: FF_X12_Y29_N35
\vcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vcount~12_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(4));

-- Location: LABCELL_X12_Y29_N3
\vcount~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~12_combout\ = ( vcount(4) & ( (!\Equal0~0_OTERM53DUPLICATE_q\) # ((!\Equal0~1_OTERM51\) # (\Add0~21_OTERM11\)) ) ) # ( !vcount(4) & ( (\Equal0~0_OTERM53DUPLICATE_q\ & (\Equal0~1_OTERM51\ & \Add0~21_OTERM11\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101000000000000010111111010111111111111101011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	datac => \ALT_INV_Equal0~1_OTERM51\,
	datad => \ALT_INV_Add0~21_OTERM11\,
	dataf => ALT_INV_vcount(4),
	combout => \vcount~12_combout\);

-- Location: LABCELL_X11_Y29_N15
\Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~17_sumout\ = SUM(( \vcount~11_combout\ ) + ( GND ) + ( \Add0~22\ ))
-- \Add0~18\ = CARRY(( \vcount~11_combout\ ) + ( GND ) + ( \Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_vcount~11_combout\,
	cin => \Add0~22\,
	sumout => \Add0~17_sumout\,
	cout => \Add0~18\);

-- Location: FF_X11_Y29_N17
\Add0~17_NEW_REG12\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~17_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~17_OTERM13\);

-- Location: FF_X11_Y29_N38
\vcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vcount~11_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(5));

-- Location: LABCELL_X11_Y29_N30
\vcount~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~11_combout\ = ( \Equal0~0_OTERM53DUPLICATE_q\ & ( (!\Equal0~1_OTERM51\ & ((vcount(5)))) # (\Equal0~1_OTERM51\ & (\Add0~17_OTERM13\)) ) ) # ( !\Equal0~0_OTERM53DUPLICATE_q\ & ( vcount(5) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000011111100110000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add0~17_OTERM13\,
	datac => \ALT_INV_Equal0~1_OTERM51\,
	datad => ALT_INV_vcount(5),
	dataf => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	combout => \vcount~11_combout\);

-- Location: LABCELL_X11_Y29_N18
\Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~33_sumout\ = SUM(( \vcount~10_combout\ ) + ( GND ) + ( \Add0~18\ ))
-- \Add0~34\ = CARRY(( \vcount~10_combout\ ) + ( GND ) + ( \Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_vcount~10_combout\,
	cin => \Add0~18\,
	sumout => \Add0~33_sumout\,
	cout => \Add0~34\);

-- Location: FF_X11_Y29_N20
\Add0~33_NEW_REG2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~33_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~33_OTERM3\);

-- Location: FF_X11_Y29_N53
\vcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~10_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(6));

-- Location: LABCELL_X11_Y29_N51
\vcount~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~10_combout\ = ( \Equal0~1_OTERM51\ & ( (!\Equal0~0_OTERM53DUPLICATE_q\ & ((vcount(6)))) # (\Equal0~0_OTERM53DUPLICATE_q\ & (\Add0~33_OTERM3\)) ) ) # ( !\Equal0~1_OTERM51\ & ( vcount(6) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100010001110111010001000111011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~33_OTERM3\,
	datab => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	datad => ALT_INV_vcount(6),
	dataf => \ALT_INV_Equal0~1_OTERM51\,
	combout => \vcount~10_combout\);

-- Location: FF_X11_Y29_N22
\Add0~29_NEW_REG4\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~29_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~29_OTERM5\);

-- Location: LABCELL_X12_Y29_N15
\vcount~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~9_combout\ = ( \Equal0~1_OTERM51\ & ( (!\Equal0~0_OTERM53DUPLICATE_q\ & (\vcount[7]~DUPLICATE_q\)) # (\Equal0~0_OTERM53DUPLICATE_q\ & ((\Add0~29_OTERM5\))) ) ) # ( !\Equal0~1_OTERM51\ & ( \vcount[7]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001010010111110000101001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	datac => \ALT_INV_vcount[7]~DUPLICATE_q\,
	datad => \ALT_INV_Add0~29_OTERM5\,
	dataf => \ALT_INV_Equal0~1_OTERM51\,
	combout => \vcount~9_combout\);

-- Location: FF_X12_Y29_N46
\vcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vcount~9_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => vcount(7));

-- Location: FF_X12_Y29_N43
\vcount~1_NEW_REG24\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~1_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vcount~1_OTERM25\);

-- Location: FF_X11_Y29_N10
\Add0~37_NEW_REG0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~37_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~37_OTERM1\);

-- Location: FF_X11_Y29_N19
\Add0~33_OTERM3DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~33_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~33_OTERM3DUPLICATE_q\);

-- Location: LABCELL_X12_Y29_N39
\Equal4~2_RESYN110\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~2_RESYN110_BDD111\ = ( \Add0~33_OTERM3DUPLICATE_q\ & ( (\Add0~37_OTERM1\ & (\Add0~29_OTERM5\ & ((!\vcount~1_OTERM25\) # (!\vcount~2_OTERM23DUPLICATE_q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000011100000000000001110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~1_OTERM25\,
	datab => \ALT_INV_vcount~2_OTERM23DUPLICATE_q\,
	datac => \ALT_INV_Add0~37_OTERM1\,
	datad => \ALT_INV_Add0~29_OTERM5\,
	dataf => \ALT_INV_Add0~33_OTERM3DUPLICATE_q\,
	combout => \Equal4~2_RESYN110_BDD111\);

-- Location: LABCELL_X13_Y29_N33
\Equal4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~2_combout\ = ( vcount(3) & ( \Equal4~2_RESYN110_BDD111\ & ( (!vcount(7) & (\Equal0~0_OTERM53\ & (\Equal0~1_OTERM51\))) # (vcount(7) & (((\Equal0~0_OTERM53\ & \Equal0~1_OTERM51\)) # (vcount(6)))) ) ) ) # ( !vcount(3) & ( \Equal4~2_RESYN110_BDD111\ 
-- & ( (\Equal0~0_OTERM53\ & \Equal0~1_OTERM51\) ) ) ) # ( vcount(3) & ( !\Equal4~2_RESYN110_BDD111\ & ( (vcount(7) & (vcount(6) & ((!\Equal0~0_OTERM53\) # (!\Equal0~1_OTERM51\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000101010000000011000000110000001101010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_vcount(7),
	datab => \ALT_INV_Equal0~0_OTERM53\,
	datac => \ALT_INV_Equal0~1_OTERM51\,
	datad => ALT_INV_vcount(6),
	datae => ALT_INV_vcount(3),
	dataf => \ALT_INV_Equal4~2_RESYN110_BDD111\,
	combout => \Equal4~2_combout\);

-- Location: FF_X11_Y29_N43
\vcount[0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vcount~5_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vcount[0]~DUPLICATE_q\);

-- Location: FF_X11_Y29_N40
\Add0~25_OTERM7DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add0~25_RTM09_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Add0~25_OTERM7DUPLICATE_q\);

-- Location: LABCELL_X12_Y29_N36
\Equal4~1_RESYN108\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~1_RESYN108_BDD109\ = ( \Add0~17_OTERM13\ & ( (!\Add0~21_OTERM11\ & (((\vcount~1_OTERM25\ & \vcount~2_OTERM23DUPLICATE_q\)) # (\Add0~25_OTERM7DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000011111000000000001111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~1_OTERM25\,
	datab => \ALT_INV_vcount~2_OTERM23DUPLICATE_q\,
	datac => \ALT_INV_Add0~25_OTERM7DUPLICATE_q\,
	datad => \ALT_INV_Add0~21_OTERM11\,
	dataf => \ALT_INV_Add0~17_OTERM13\,
	combout => \Equal4~1_RESYN108_BDD109\);

-- Location: LABCELL_X12_Y29_N9
\Equal4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~1_combout\ = ( \Equal4~1_RESYN108_BDD109\ & ( \Equal0~1_OTERM51\ & ( ((!vcount(4) & (!\vcount[0]~DUPLICATE_q\ & vcount(5)))) # (\Equal0~0_OTERM53DUPLICATE_q\) ) ) ) # ( !\Equal4~1_RESYN108_BDD109\ & ( \Equal0~1_OTERM51\ & ( (!vcount(4) & 
-- (!\vcount[0]~DUPLICATE_q\ & (vcount(5) & !\Equal0~0_OTERM53DUPLICATE_q\))) ) ) ) # ( \Equal4~1_RESYN108_BDD109\ & ( !\Equal0~1_OTERM51\ & ( (!vcount(4) & (!\vcount[0]~DUPLICATE_q\ & vcount(5))) ) ) ) # ( !\Equal4~1_RESYN108_BDD109\ & ( !\Equal0~1_OTERM51\ 
-- & ( (!vcount(4) & (!\vcount[0]~DUPLICATE_q\ & vcount(5))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000000010000000100000001000000000000000100011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_vcount(4),
	datab => \ALT_INV_vcount[0]~DUPLICATE_q\,
	datac => ALT_INV_vcount(5),
	datad => \ALT_INV_Equal0~0_OTERM53DUPLICATE_q\,
	datae => \ALT_INV_Equal4~1_RESYN108_BDD109\,
	dataf => \ALT_INV_Equal0~1_OTERM51\,
	combout => \Equal4~1_combout\);

-- Location: LABCELL_X12_Y29_N0
\Equal4~0_RESYN106\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~0_RESYN106_BDD107\ = (!\Add0~13_OTERM15\) # ((\vcount~1_OTERM25DUPLICATE_q\ & \vcount~2_OTERM23DUPLICATE_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110011111100001111001111110000111100111111000011110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_vcount~1_OTERM25DUPLICATE_q\,
	datac => \ALT_INV_Add0~13_OTERM15\,
	datad => \ALT_INV_vcount~2_OTERM23DUPLICATE_q\,
	combout => \Equal4~0_RESYN106_BDD107\);

-- Location: FF_X12_Y29_N7
\vcount[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vcount~7_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vcount[9]~DUPLICATE_q\);

-- Location: LABCELL_X12_Y29_N48
\Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~0_combout\ = ( \vcount[9]~DUPLICATE_q\ & ( vcount(8) & ( (\Equal0~1_OTERM51\ & (\Add0~9_OTERM17\ & (\Equal4~0_RESYN106_BDD107\ & \Equal0~0_OTERM53\))) ) ) ) # ( !\vcount[9]~DUPLICATE_q\ & ( vcount(8) & ( (!\Equal0~1_OTERM51\) # 
-- ((!\Equal0~0_OTERM53\) # ((\Add0~9_OTERM17\ & \Equal4~0_RESYN106_BDD107\))) ) ) ) # ( \vcount[9]~DUPLICATE_q\ & ( !vcount(8) & ( (\Equal0~1_OTERM51\ & (\Add0~9_OTERM17\ & (\Equal4~0_RESYN106_BDD107\ & \Equal0~0_OTERM53\))) ) ) ) # ( 
-- !\vcount[9]~DUPLICATE_q\ & ( !vcount(8) & ( (\Equal0~1_OTERM51\ & (\Add0~9_OTERM17\ & (\Equal4~0_RESYN106_BDD107\ & \Equal0~0_OTERM53\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000111111111101010110000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_OTERM51\,
	datab => \ALT_INV_Add0~9_OTERM17\,
	datac => \ALT_INV_Equal4~0_RESYN106_BDD107\,
	datad => \ALT_INV_Equal0~0_OTERM53\,
	datae => \ALT_INV_vcount[9]~DUPLICATE_q\,
	dataf => ALT_INV_vcount(8),
	combout => \Equal4~0_combout\);

-- Location: LABCELL_X12_Y29_N30
\VGA_VS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_VS~0_combout\ = ( \VGA_VS~reg0_q\ & ( \Equal4~0_combout\ & ( (!\Equal4~2_combout\) # ((!\vcount~3_combout\) # ((!\Equal4~1_combout\) # (\vcount~0_combout\))) ) ) ) # ( !\VGA_VS~reg0_q\ & ( \Equal4~0_combout\ & ( (\Equal4~2_combout\ & 
-- (!\vcount~3_combout\ & (\vcount~0_combout\ & \Equal4~1_combout\))) ) ) ) # ( \VGA_VS~reg0_q\ & ( !\Equal4~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000001001111111111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal4~2_combout\,
	datab => \ALT_INV_vcount~3_combout\,
	datac => \ALT_INV_vcount~0_combout\,
	datad => \ALT_INV_Equal4~1_combout\,
	datae => \ALT_INV_VGA_VS~reg0_q\,
	dataf => \ALT_INV_Equal4~0_combout\,
	combout => \VGA_VS~0_combout\);

-- Location: FF_X12_Y29_N31
\VGA_VS~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_VS~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_VS~reg0_q\);

-- Location: LABCELL_X12_Y29_N18
\LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~0_combout\ = ( \vcount~9_combout\ & ( (\vcount~8_combout\ & (\vcount~11_combout\ & \vcount~10_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~8_combout\,
	datac => \ALT_INV_vcount~11_combout\,
	datad => \ALT_INV_vcount~10_combout\,
	dataf => \ALT_INV_vcount~9_combout\,
	combout => \LessThan3~0_combout\);

-- Location: FF_X12_Y29_N19
\LessThan3~0_NEW_REG26\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \LessThan3~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \LessThan3~0_OTERM27\);

-- Location: FF_X13_Y29_N53
\hcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \hcount~1_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(8));

-- Location: FF_X13_Y29_N44
\hcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \hcount~2_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(9));

-- Location: FF_X13_Y29_N13
\hcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Add1~37_OTERM29\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(7));

-- Location: LABCELL_X13_Y29_N48
\process_0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \process_0~0_combout\ = ( !\vcount[9]~DUPLICATE_q\ & ( hcount(7) & ( (!\LessThan3~0_OTERM27\ & !hcount(9)) ) ) ) # ( !\vcount[9]~DUPLICATE_q\ & ( !hcount(7) & ( (!\LessThan3~0_OTERM27\ & ((!hcount(8)) # (!hcount(9)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011000000000000000000000011001100000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_LessThan3~0_OTERM27\,
	datac => ALT_INV_hcount(8),
	datad => ALT_INV_hcount(9),
	datae => \ALT_INV_vcount[9]~DUPLICATE_q\,
	dataf => ALT_INV_hcount(7),
	combout => \process_0~0_combout\);

-- Location: FF_X13_Y29_N49
\BLANK~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \process_0~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BLANK~reg0_q\);

-- Location: LABCELL_X10_Y29_N39
\Add1~17_NEW_REG38_RTM040\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_NEW_REG38_RTM040_combout\ = ( !\Add1~17_OTERM39DUPLICATE_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add1~17_OTERM39DUPLICATE_q\,
	combout => \Add1~17_NEW_REG38_RTM040_combout\);

-- Location: FF_X10_Y29_N41
\hcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~17_NEW_REG38_RTM040_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(0));

-- Location: FF_X13_Y29_N43
\hcount[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \hcount~2_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \hcount[9]~DUPLICATE_q\);

-- Location: LABCELL_X13_Y29_N0
\X[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[0]~0_combout\ = ( \hcount[9]~DUPLICATE_q\ & ( !\LessThan3~0_OTERM27\ & ( (!hcount(8) & (!hcount(7) & (!\vcount[9]~DUPLICATE_q\ & !\RESET~input_o\))) ) ) ) # ( !\hcount[9]~DUPLICATE_q\ & ( !\LessThan3~0_OTERM27\ & ( (!\vcount[9]~DUPLICATE_q\ & 
-- !\RESET~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_hcount(8),
	datab => ALT_INV_hcount(7),
	datac => \ALT_INV_vcount[9]~DUPLICATE_q\,
	datad => \ALT_INV_RESET~input_o\,
	datae => \ALT_INV_hcount[9]~DUPLICATE_q\,
	dataf => \ALT_INV_LessThan3~0_OTERM27\,
	combout => \X[0]~0_combout\);

-- Location: FF_X13_Y29_N8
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

-- Location: FF_X10_Y29_N32
\hcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Add1~21_OTERM37\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(1));

-- Location: FF_X13_Y29_N4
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

-- Location: FF_X10_Y29_N59
\hcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Add1~25_OTERM35\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(2));

-- Location: FF_X13_Y29_N58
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

-- Location: FF_X10_Y29_N49
\hcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Add1~29_OTERM33\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(3));

-- Location: LABCELL_X13_Y29_N36
\X[3]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[3]~reg0feeder_combout\ = ( hcount(3) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_hcount(3),
	combout => \X[3]~reg0feeder_combout\);

-- Location: FF_X13_Y29_N37
\X[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \X[3]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[3]~reg0_q\);

-- Location: FF_X12_Y29_N10
\hcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Add1~33_OTERM31\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(4));

-- Location: LABCELL_X13_Y29_N54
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

-- Location: FF_X13_Y29_N55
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

-- Location: FF_X11_Y29_N47
\hcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \hcount~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(5));

-- Location: FF_X12_Y29_N55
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

-- Location: FF_X12_Y29_N28
\hcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Add1~5_OTERM47DUPLICATE_q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => hcount(6));

-- Location: LABCELL_X13_Y29_N9
\X[6]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[6]~reg0feeder_combout\ = hcount(6)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_hcount(6),
	combout => \X[6]~reg0feeder_combout\);

-- Location: FF_X13_Y29_N10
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

-- Location: LABCELL_X13_Y29_N6
\X[7]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \X[7]~reg0feeder_combout\ = ( hcount(7) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_hcount(7),
	combout => \X[7]~reg0feeder_combout\);

-- Location: FF_X13_Y29_N7
\X[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \X[7]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[7]~reg0_q\);

-- Location: FF_X13_Y29_N52
\hcount[8]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \hcount~1_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \hcount[8]~DUPLICATE_q\);

-- Location: FF_X13_Y29_N11
\X[8]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \hcount[8]~DUPLICATE_q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[8]~reg0_q\);

-- Location: FF_X13_Y29_N22
\X[9]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \hcount[9]~DUPLICATE_q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \X[9]~reg0_q\);

-- Location: FF_X13_Y29_N28
\Y[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vcount[0]~DUPLICATE_q\,
	sload => VCC,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[0]~reg0_q\);

-- Location: FF_X12_Y29_N4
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

-- Location: FF_X12_Y29_N59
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

-- Location: FF_X13_Y29_N26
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

-- Location: FF_X12_Y29_N1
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

-- Location: FF_X12_Y29_N52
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

-- Location: LABCELL_X13_Y29_N24
\Y[6]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \Y[6]~reg0feeder_combout\ = vcount(6)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_vcount(6),
	combout => \Y[6]~reg0feeder_combout\);

-- Location: FF_X13_Y29_N25
\Y[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Y[6]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[6]~reg0_q\);

-- Location: LABCELL_X13_Y29_N39
\Y[7]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \Y[7]~reg0feeder_combout\ = ( vcount(7) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_vcount(7),
	combout => \Y[7]~reg0feeder_combout\);

-- Location: FF_X13_Y29_N40
\Y[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Y[7]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[7]~reg0_q\);

-- Location: LABCELL_X13_Y29_N27
\Y[8]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \Y[8]~reg0feeder_combout\ = vcount(8)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_vcount(8),
	combout => \Y[8]~reg0feeder_combout\);

-- Location: FF_X13_Y29_N29
\Y[8]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL_inst|vga_pll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Y[8]~reg0feeder_combout\,
	ena => \X[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Y[8]~reg0_q\);

-- Location: LABCELL_X50_Y29_N3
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


