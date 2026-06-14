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

-- DATE "09/13/2022 21:50:06"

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

ENTITY 	VGA_VRAM IS
    PORT (
	CLOCK_50M : IN std_logic;
	SW : IN std_logic_vector(9 DOWNTO 0);
	KEY : IN std_logic_vector(3 DOWNTO 0);
	VGA_CLK : OUT std_logic;
	VGA_R : OUT std_logic_vector(7 DOWNTO 0);
	VGA_G : OUT std_logic_vector(7 DOWNTO 0);
	VGA_B : OUT std_logic_vector(7 DOWNTO 0);
	VGA_BLANK : OUT std_logic;
	VGA_HS : OUT std_logic;
	VGA_VS : OUT std_logic
	);
END VGA_VRAM;

-- Design Ports Information
-- SW[4]	=>  Location: PIN_W25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_V25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AA30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_CLK	=>  Location: PIN_AK21,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- VGA_BLANK	=>  Location: PIN_AK22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_HS	=>  Location: PIN_AK19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_VS	=>  Location: PIN_AK18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AC29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AD30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AC30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF VGA_VRAM IS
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
SIGNAL ww_SW : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_KEY : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_VGA_CLK : std_logic;
SIGNAL ww_VGA_R : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_VGA_G : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_VGA_B : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_VGA_BLANK : std_logic;
SIGNAL ww_VGA_HS : std_logic;
SIGNAL ww_VGA_VS : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ : std_logic;
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\ : std_logic;
SIGNAL \vga|Add1~33_sumout\ : std_logic;
SIGNAL \vga|Timing_Circuit:hcount[0]~q\ : std_logic;
SIGNAL \vga|Add1~34\ : std_logic;
SIGNAL \vga|Add1~37_sumout\ : std_logic;
SIGNAL \vga|Timing_Circuit:hcount[1]~q\ : std_logic;
SIGNAL \vga|Add1~38\ : std_logic;
SIGNAL \vga|Add1~13_sumout\ : std_logic;
SIGNAL \vga|Timing_Circuit:hcount[2]~q\ : std_logic;
SIGNAL \vga|Add1~14\ : std_logic;
SIGNAL \vga|Add1~17_sumout\ : std_logic;
SIGNAL \vga|Timing_Circuit:hcount[3]~q\ : std_logic;
SIGNAL \vga|Equal0~1_combout\ : std_logic;
SIGNAL \vga|Add1~18\ : std_logic;
SIGNAL \vga|Add1~21_sumout\ : std_logic;
SIGNAL \vga|Timing_Circuit:hcount[4]~q\ : std_logic;
SIGNAL \vga|Add1~22\ : std_logic;
SIGNAL \vga|Add1~25_sumout\ : std_logic;
SIGNAL \vga|hcount~2_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:hcount[5]~q\ : std_logic;
SIGNAL \vga|Add1~26\ : std_logic;
SIGNAL \vga|Add1~29_sumout\ : std_logic;
SIGNAL \vga|Timing_Circuit:hcount[6]~q\ : std_logic;
SIGNAL \vga|Add1~30\ : std_logic;
SIGNAL \vga|Add1~9_sumout\ : std_logic;
SIGNAL \vga|Timing_Circuit:hcount[7]~q\ : std_logic;
SIGNAL \vga|Add1~10\ : std_logic;
SIGNAL \vga|Add1~5_sumout\ : std_logic;
SIGNAL \vga|hcount~1_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:hcount[8]~q\ : std_logic;
SIGNAL \vga|Add1~6\ : std_logic;
SIGNAL \vga|Add1~1_sumout\ : std_logic;
SIGNAL \vga|hcount~0_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:hcount[9]~q\ : std_logic;
SIGNAL \vga|Equal0~0_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[5]~q\ : std_logic;
SIGNAL \vga|Add0~10\ : std_logic;
SIGNAL \vga|Add0~1_sumout\ : std_logic;
SIGNAL \vga|vcount~0_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[8]~q\ : std_logic;
SIGNAL \vga|Add0~37_sumout\ : std_logic;
SIGNAL \vga|vcount~12_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[0]~q\ : std_logic;
SIGNAL \vga|Add0~38\ : std_logic;
SIGNAL \vga|Add0~33_sumout\ : std_logic;
SIGNAL \vga|vcount~10_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[1]~q\ : std_logic;
SIGNAL \vga|Add0~34\ : std_logic;
SIGNAL \vga|Add0~21_sumout\ : std_logic;
SIGNAL \vga|vcount~7_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[2]~q\ : std_logic;
SIGNAL \vga|vcount~2_combout\ : std_logic;
SIGNAL \vga|Add0~2\ : std_logic;
SIGNAL \vga|Add0~5_sumout\ : std_logic;
SIGNAL \vga|vcount~3_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[9]~q\ : std_logic;
SIGNAL \vga|vcount~1_combout\ : std_logic;
SIGNAL \vga|Add0~22\ : std_logic;
SIGNAL \vga|Add0~25_sumout\ : std_logic;
SIGNAL \vga|vcount~8_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[3]~q\ : std_logic;
SIGNAL \vga|Add0~26\ : std_logic;
SIGNAL \vga|Add0~29_sumout\ : std_logic;
SIGNAL \vga|vcount~9_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[4]~q\ : std_logic;
SIGNAL \vga|Add0~30\ : std_logic;
SIGNAL \vga|Add0~17_sumout\ : std_logic;
SIGNAL \vga|vcount~6_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[5]~DUPLICATE_q\ : std_logic;
SIGNAL \vga|Add0~18\ : std_logic;
SIGNAL \vga|Add0~13_sumout\ : std_logic;
SIGNAL \vga|vcount~5_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[6]~q\ : std_logic;
SIGNAL \vga|Add0~14\ : std_logic;
SIGNAL \vga|Add0~9_sumout\ : std_logic;
SIGNAL \vga|vcount~4_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[7]~q\ : std_logic;
SIGNAL \vga|LessThan3~0_combout\ : std_logic;
SIGNAL \vga|Timing_Circuit:vcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \vga|Timing_Circuit~0_combout\ : std_logic;
SIGNAL \CLOCK_50M~inputCLKENA0_outclk\ : std_logic;
SIGNAL \Add3~9_sumout\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \switchcount~3_combout\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[0]~q\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[1]~q\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[2]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~14\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[3]~q\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[4]~q\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[5]~q\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[6]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~41_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[7]~q\ : std_logic;
SIGNAL \Add1~42\ : std_logic;
SIGNAL \Add1~53_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[8]~q\ : std_logic;
SIGNAL \Add1~54\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[9]~q\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~45_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[10]~q\ : std_logic;
SIGNAL \Add1~46\ : std_logic;
SIGNAL \Add1~49_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[11]~q\ : std_logic;
SIGNAL \Add1~50\ : std_logic;
SIGNAL \Add1~57_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[12]~q\ : std_logic;
SIGNAL \Add1~58\ : std_logic;
SIGNAL \Add1~61_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[13]~q\ : std_logic;
SIGNAL \Add1~62\ : std_logic;
SIGNAL \Add1~65_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[14]~q\ : std_logic;
SIGNAL \Add1~66\ : std_logic;
SIGNAL \Add1~69_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[15]~q\ : std_logic;
SIGNAL \Add1~70\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[16]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[17]~q\ : std_logic;
SIGNAL \display_clock:loopcount[16]~q\ : std_logic;
SIGNAL \display_clock:loopcount[11]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \display_clock:loopcount[2]~q\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \display_clock:loopcount[15]~DUPLICATE_q\ : std_logic;
SIGNAL \display_clock:loopcount[12]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \display_clock:loopcount[6]~q\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \LessThan0~4_combout\ : std_logic;
SIGNAL \display_clock:switchcount[2]~q\ : std_logic;
SIGNAL \LessThan1~2_combout\ : std_logic;
SIGNAL \switchcount~1_combout\ : std_logic;
SIGNAL \display_clock:switchcount[0]~q\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \switchcount~2_combout\ : std_logic;
SIGNAL \display_clock:switchcount[3]~q\ : std_logic;
SIGNAL \LessThan1~1_combout\ : std_logic;
SIGNAL \switchcount~0_combout\ : std_logic;
SIGNAL \display_clock:switchcount[1]~q\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \slow_clock~0_combout\ : std_logic;
SIGNAL \slow_clock~q\ : std_logic;
SIGNAL \SV.update2~DUPLICATE_q\ : std_logic;
SIGNAL \SV.draw1~q\ : std_logic;
SIGNAL \SV.draw2~q\ : std_logic;
SIGNAL \Selector27~0_combout\ : std_logic;
SIGNAL \Add2~1_sumout\ : std_logic;
SIGNAL \Add6~1_sumout\ : std_logic;
SIGNAL \BALLx[0]~0_combout\ : std_logic;
SIGNAL \BALLx[0]~_wirecell_combout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\ : std_logic;
SIGNAL \Add2~22\ : std_logic;
SIGNAL \Add2~25_sumout\ : std_logic;
SIGNAL \Add7~10\ : std_logic;
SIGNAL \Add7~13_sumout\ : std_logic;
SIGNAL \BALLy[1]~3_combout\ : std_logic;
SIGNAL \BALLy[1]~DUPLICATE_q\ : std_logic;
SIGNAL \Add7~14\ : std_logic;
SIGNAL \Add7~17_sumout\ : std_logic;
SIGNAL \BALLy[2]~4_combout\ : std_logic;
SIGNAL \Add7~18\ : std_logic;
SIGNAL \Add7~22\ : std_logic;
SIGNAL \Add7~25_sumout\ : std_logic;
SIGNAL \BALLy[4]~6_combout\ : std_logic;
SIGNAL \Add7~26\ : std_logic;
SIGNAL \Add7~5_sumout\ : std_logic;
SIGNAL \BALLy[5]~1_combout\ : std_logic;
SIGNAL \Add7~6\ : std_logic;
SIGNAL \Add7~1_sumout\ : std_logic;
SIGNAL \BALLy[6]~0_combout\ : std_logic;
SIGNAL \BALLy[6]~DUPLICATE_q\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \dir~12_combout\ : std_logic;
SIGNAL \SV.update2~q\ : std_logic;
SIGNAL \dir.dl~DUPLICATE_q\ : std_logic;
SIGNAL \Add6~2\ : std_logic;
SIGNAL \Add6~5_sumout\ : std_logic;
SIGNAL \BALLx[1]~1_combout\ : std_logic;
SIGNAL \Add6~6\ : std_logic;
SIGNAL \Add6~9_sumout\ : std_logic;
SIGNAL \BALLx[2]~2_combout\ : std_logic;
SIGNAL \Add6~10\ : std_logic;
SIGNAL \Add6~13_sumout\ : std_logic;
SIGNAL \BALLx[3]~3_combout\ : std_logic;
SIGNAL \Add6~14\ : std_logic;
SIGNAL \Add6~17_sumout\ : std_logic;
SIGNAL \BALLx[4]~4_combout\ : std_logic;
SIGNAL \Add6~18\ : std_logic;
SIGNAL \Add6~21_sumout\ : std_logic;
SIGNAL \BALLx[5]~5_combout\ : std_logic;
SIGNAL \Add6~22\ : std_logic;
SIGNAL \Add6~26\ : std_logic;
SIGNAL \Add6~29_sumout\ : std_logic;
SIGNAL \BALLx[7]~7_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \dir~11_combout\ : std_logic;
SIGNAL \dir.dr~1_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \dir.dr~0_combout\ : std_logic;
SIGNAL \dir~16_combout\ : std_logic;
SIGNAL \dir.dr~q\ : std_logic;
SIGNAL \dir~15_combout\ : std_logic;
SIGNAL \dir.dr~2_combout\ : std_logic;
SIGNAL \dir.dr~DUPLICATE_q\ : std_logic;
SIGNAL \dir~10_combout\ : std_logic;
SIGNAL \dir~13_combout\ : std_logic;
SIGNAL \dir.ul~q\ : std_logic;
SIGNAL \dir.dl~0_combout\ : std_logic;
SIGNAL \dir.dl~1_combout\ : std_logic;
SIGNAL \dir.dl~2_combout\ : std_logic;
SIGNAL \dir.dl~q\ : std_logic;
SIGNAL \dir~14_combout\ : std_logic;
SIGNAL \dir.ur~q\ : std_logic;
SIGNAL \Add7~21_sumout\ : std_logic;
SIGNAL \BALLy[3]~5_combout\ : std_logic;
SIGNAL \Equal3~0_combout\ : std_logic;
SIGNAL \Equal3~1_combout\ : std_logic;
SIGNAL \dir~8_combout\ : std_logic;
SIGNAL \dir~9_combout\ : std_logic;
SIGNAL \dir.ul~DUPLICATE_q\ : std_logic;
SIGNAL \Add6~25_sumout\ : std_logic;
SIGNAL \BALLx[6]~6_combout\ : std_logic;
SIGNAL \BALLx[6]~_wirecell_combout\ : std_logic;
SIGNAL \WideOr16~0_combout\ : std_logic;
SIGNAL \x[5]~1_combout\ : std_logic;
SIGNAL \Add2~26\ : std_logic;
SIGNAL \Add2~29_sumout\ : std_logic;
SIGNAL \BALLx[7]~_wirecell_combout\ : std_logic;
SIGNAL \LessThan2~0_combout\ : std_logic;
SIGNAL \Selector23~0_combout\ : std_logic;
SIGNAL \SV.clean0~q\ : std_logic;
SIGNAL \SV.clean1~0_combout\ : std_logic;
SIGNAL \SV.clean1~q\ : std_logic;
SIGNAL \SV.clean2~q\ : std_logic;
SIGNAL \x[5]~0_combout\ : std_logic;
SIGNAL \Add2~2\ : std_logic;
SIGNAL \Add2~5_sumout\ : std_logic;
SIGNAL \BALLx[1]~_wirecell_combout\ : std_logic;
SIGNAL \Add2~6\ : std_logic;
SIGNAL \Add2~9_sumout\ : std_logic;
SIGNAL \BALLx[2]~_wirecell_combout\ : std_logic;
SIGNAL \Add2~10\ : std_logic;
SIGNAL \Add2~13_sumout\ : std_logic;
SIGNAL \BALLx[3]~_wirecell_combout\ : std_logic;
SIGNAL \Add2~14\ : std_logic;
SIGNAL \Add2~17_sumout\ : std_logic;
SIGNAL \BALLx[4]~_wirecell_combout\ : std_logic;
SIGNAL \Add2~18\ : std_logic;
SIGNAL \Add2~21_sumout\ : std_logic;
SIGNAL \BALLx[5]~_wirecell_combout\ : std_logic;
SIGNAL \Selector26~0_combout\ : std_logic;
SIGNAL \SV.clean3~DUPLICATE_q\ : std_logic;
SIGNAL \Selector27~1_combout\ : std_logic;
SIGNAL \SV.sync1~q\ : std_logic;
SIGNAL \Selector28~0_combout\ : std_logic;
SIGNAL \SV.sync2~q\ : std_logic;
SIGNAL \Selector29~0_combout\ : std_logic;
SIGNAL \SV.erase1~q\ : std_logic;
SIGNAL \SV.erase2~q\ : std_logic;
SIGNAL \SV.update1~q\ : std_logic;
SIGNAL \BALLy[0]~DUPLICATE_q\ : std_logic;
SIGNAL \Add7~9_sumout\ : std_logic;
SIGNAL \BALLy[0]~2_combout\ : std_logic;
SIGNAL \BALLy[0]~_wirecell_combout\ : std_logic;
SIGNAL \y[6]~0_combout\ : std_logic;
SIGNAL \Add3~10\ : std_logic;
SIGNAL \Add3~13_sumout\ : std_logic;
SIGNAL \BALLy[1]~_wirecell_combout\ : std_logic;
SIGNAL \Add3~14\ : std_logic;
SIGNAL \Add3~17_sumout\ : std_logic;
SIGNAL \BALLy[2]~_wirecell_combout\ : std_logic;
SIGNAL \Add3~18\ : std_logic;
SIGNAL \Add3~21_sumout\ : std_logic;
SIGNAL \BALLy[3]~_wirecell_combout\ : std_logic;
SIGNAL \Add3~22\ : std_logic;
SIGNAL \Add3~25_sumout\ : std_logic;
SIGNAL \BALLy[4]~_wirecell_combout\ : std_logic;
SIGNAL \Add3~26\ : std_logic;
SIGNAL \Add3~5_sumout\ : std_logic;
SIGNAL \BALLy[5]~_wirecell_combout\ : std_logic;
SIGNAL \Add3~6\ : std_logic;
SIGNAL \Add3~1_sumout\ : std_logic;
SIGNAL \BALLy[6]~_wirecell_combout\ : std_logic;
SIGNAL \SV.clean3~q\ : std_logic;
SIGNAL \Selector19~0_combout\ : std_logic;
SIGNAL \Selector19~1_combout\ : std_logic;
SIGNAL \mem_wr~q\ : std_logic;
SIGNAL \vga|paddr[14]~DUPLICATE_q\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\ : std_logic;
SIGNAL \y[6]~DUPLICATE_q\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode247w[2]~0_combout\ : std_logic;
SIGNAL \~GND~combout\ : std_logic;
SIGNAL \vga|paddr[1]~feeder_combout\ : std_logic;
SIGNAL \vga|paddr[2]~feeder_combout\ : std_logic;
SIGNAL \vga|paddr[4]~feeder_combout\ : std_logic;
SIGNAL \vga|paddr[9]~feeder_combout\ : std_logic;
SIGNAL \Selector20~0_combout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \Selector21~0_combout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \Selector22~0_combout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \vga|b1~q\ : std_logic;
SIGNAL \vga|BLANK~q\ : std_logic;
SIGNAL \vga|Equal2~0_combout\ : std_logic;
SIGNAL \vga|hs1~0_combout\ : std_logic;
SIGNAL \vga|hs1~q\ : std_logic;
SIGNAL \vga|hs2~q\ : std_logic;
SIGNAL \vga|VGA_HS~0_combout\ : std_logic;
SIGNAL \vga|VGA_HS~q\ : std_logic;
SIGNAL \vga|Equal0~2_combout\ : std_logic;
SIGNAL \vga|Equal4~2_combout\ : std_logic;
SIGNAL \vga|Equal4~1_combout\ : std_logic;
SIGNAL \vga|vcount~11_combout\ : std_logic;
SIGNAL \vga|Equal4~0_combout\ : std_logic;
SIGNAL \vga|vs1~0_combout\ : std_logic;
SIGNAL \vga|vs1~q\ : std_logic;
SIGNAL \vga|vs2~q\ : std_logic;
SIGNAL \vga|VGA_VS~0_combout\ : std_logic;
SIGNAL \vga|VGA_VS~q\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL y : std_logic_vector(6 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \vga|paddr\ : std_logic_vector(14 DOWNTO 0);
SIGNAL x : std_logic_vector(7 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode233w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL mem_in : std_logic_vector(2 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL BALLy : std_logic_vector(6 DOWNTO 0);
SIGNAL BALLx : std_logic_vector(7 DOWNTO 0);
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|fboutclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~portadataout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[16]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[17]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Add0~37_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add0~33_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add1~37_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add1~33_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~1_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add0~29_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add0~25_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add1~29_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add1~25_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add1~21_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add1~17_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add1~13_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add0~17_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add0~13_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add0~9_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add1~9_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add1~5_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add1~1_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add0~5_sumout\ : std_logic;
SIGNAL \vga|ALT_INV_Add0~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~1_sumout\ : std_logic;
SIGNAL ALT_INV_y : std_logic_vector(6 DOWNTO 0);
SIGNAL ALT_INV_x : std_logic_vector(7 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~portadataout\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~portadataout\ : std_logic;
SIGNAL \ALT_INV_dir.dr~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_dir.dl~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_dir.ul~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_BALLy[1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_BALLy[0]~DUPLICATE_q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[5]~DUPLICATE_q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_SV.update2~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_SV.clean3~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_BALLy[6]~DUPLICATE_q\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a[1]~DUPLICATE_q\ : std_logic;
SIGNAL \vga|ALT_INV_paddr[14]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[15]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[12]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[6]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[2]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[16]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_y[6]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_SW[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[8]~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_dir.dr~1_combout\ : std_logic;
SIGNAL \ALT_INV_dir.dr~0_combout\ : std_logic;
SIGNAL \ALT_INV_dir.dl~1_combout\ : std_logic;
SIGNAL \ALT_INV_dir.dl~0_combout\ : std_logic;
SIGNAL \ALT_INV_dir~16_combout\ : std_logic;
SIGNAL \ALT_INV_dir~15_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~0_combout\ : std_logic;
SIGNAL \ALT_INV_dir~12_combout\ : std_logic;
SIGNAL \ALT_INV_dir~11_combout\ : std_logic;
SIGNAL \ALT_INV_dir~10_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_dir~8_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_dir.dr~q\ : std_logic;
SIGNAL \ALT_INV_dir.dl~q\ : std_logic;
SIGNAL \ALT_INV_Selector27~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~1_combout\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_LessThan0~4_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~0_combout\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_dir.ur~q\ : std_logic;
SIGNAL \ALT_INV_dir.ul~q\ : std_logic;
SIGNAL \vga|ALT_INV_Equal4~2_combout\ : std_logic;
SIGNAL \vga|ALT_INV_Equal4~1_combout\ : std_logic;
SIGNAL \vga|ALT_INV_vcount~12_combout\ : std_logic;
SIGNAL \vga|ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \vga|ALT_INV_vcount~11_combout\ : std_logic;
SIGNAL \vga|ALT_INV_Equal0~2_combout\ : std_logic;
SIGNAL \vga|ALT_INV_vcount~10_combout\ : std_logic;
SIGNAL \vga|ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \vga|ALT_INV_vcount~8_combout\ : std_logic;
SIGNAL \vga|ALT_INV_vcount~7_combout\ : std_logic;
SIGNAL \vga|ALT_INV_hcount~2_combout\ : std_logic;
SIGNAL \vga|ALT_INV_hcount~1_combout\ : std_logic;
SIGNAL \vga|ALT_INV_hcount~0_combout\ : std_logic;
SIGNAL \vga|ALT_INV_vcount~2_combout\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[0]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[1]~q\ : std_logic;
SIGNAL \vga|ALT_INV_vcount~1_combout\ : std_logic;
SIGNAL \vga|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:hcount[0]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:hcount[1]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.sync1~q\ : std_logic;
SIGNAL \ALT_INV_slow_clock~q\ : std_logic;
SIGNAL \vga|ALT_INV_vs1~q\ : std_logic;
SIGNAL \vga|ALT_INV_hs1~q\ : std_logic;
SIGNAL ALT_INV_BALLy : std_logic_vector(6 DOWNTO 0);
SIGNAL ALT_INV_BALLx : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_LessThan2~0_combout\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[4]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[3]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[2]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:hcount[6]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:hcount[5]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:hcount[4]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:hcount[3]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:hcount[2]~q\ : std_logic;
SIGNAL \vga|ALT_INV_LessThan3~0_combout\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[5]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[6]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[7]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:hcount[7]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:hcount[8]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:hcount[9]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[9]~q\ : std_logic;
SIGNAL \vga|ALT_INV_Timing_Circuit:vcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_SV.clean0~q\ : std_logic;
SIGNAL \ALT_INV_Selector19~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.update2~q\ : std_logic;
SIGNAL \ALT_INV_SV.erase2~q\ : std_logic;
SIGNAL \ALT_INV_SV.sync2~q\ : std_logic;
SIGNAL \ALT_INV_SV.clean3~q\ : std_logic;
SIGNAL \ALT_INV_SV.clean1~q\ : std_logic;
SIGNAL \ALT_INV_SV.draw2~q\ : std_logic;
SIGNAL \ALT_INV_SV.clean2~q\ : std_logic;
SIGNAL \ALT_INV_WideOr16~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.draw1~q\ : std_logic;
SIGNAL \ALT_INV_SV.erase1~q\ : std_logic;
SIGNAL \vga|ALT_INV_vs2~q\ : std_logic;
SIGNAL \vga|ALT_INV_hs2~q\ : std_logic;
SIGNAL ALT_INV_mem_in : std_logic_vector(2 DOWNTO 0);
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|decode3|ALT_INV_w_anode224w[2]~0_combout\ : std_logic;
SIGNAL \vga|ALT_INV_paddr\ : std_logic_vector(13 DOWNTO 13);
SIGNAL \ALT_INV_mem_wr~q\ : std_logic;
SIGNAL \vga|ALT_INV_VGA_VS~q\ : std_logic;
SIGNAL \vga|ALT_INV_VGA_HS~q\ : std_logic;
SIGNAL \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \ALT_INV_display_clock:loopcount[15]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[14]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[13]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[12]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[11]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[10]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[5]~q\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_SW <= SW;
ww_KEY <= KEY;
VGA_CLK <= ww_VGA_CLK;
VGA_R <= ww_VGA_R;
VGA_G <= ww_VGA_G;
VGA_B <= ww_VGA_B;
VGA_BLANK <= ww_VGA_BLANK;
VGA_HS <= ww_VGA_HS;
VGA_VS <= ww_VGA_VS;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAIN_bus\(0) <= mem_in(2);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAIN_bus\(0) <= mem_in(2);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAIN_bus\(0) <= mem_in(2);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAIN_bus\(0) <= mem_in(2);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAIN_bus\(0) <= mem_in(1);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAIN_bus\(0) <= mem_in(1);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAIN_bus\(0) <= mem_in(1);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAIN_bus\(0) <= mem_in(1);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAIN_bus\(0) <= mem_in(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAIN_bus\(0) <= mem_in(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAIN_bus\(0) <= mem_in(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAOUT_bus\(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAIN_bus\(0) <= \~GND~combout\;

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAIN_bus\(0) <= mem_in(0);

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTAADDR_bus\ <= (\vga|paddr\(12) & \vga|paddr\(11) & \vga|paddr\(10) & \vga|paddr\(9) & \vga|paddr\(8) & \vga|paddr\(7) & \vga|paddr\(6) & \vga|paddr\(5) & \vga|paddr\(4) & 
\vga|paddr\(3) & \vga|paddr\(2) & \vga|paddr\(1) & \vga|paddr\(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBADDR_bus\ <= (y(4) & y(3) & y(2) & y(1) & y(0) & x(7) & x(6) & x(5) & x(4) & x(3) & x(2) & x(1) & x(0));

\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ <= \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAOUT_bus\(0);

\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(0);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(1);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(2);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(3);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(4);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(5);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(6);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(7);

\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(0);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(1);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(2);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(3);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(4);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(5);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(6);
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(7);

\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ <= (gnd & gnd & gnd & \CLOCK_50M~input_o\);

\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ <= (\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ & \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ & 
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ & \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ & \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ & 
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ & \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ & \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\);

\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ <= \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\(6);

\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ <= (\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ & \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ & 
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ & \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ & \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ & 
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ & \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ & \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\);
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\;
\ALT_INV_display_clock:loopcount[4]~q\ <= NOT \display_clock:loopcount[4]~q\;
\ALT_INV_display_clock:loopcount[3]~q\ <= NOT \display_clock:loopcount[3]~q\;
\ALT_INV_display_clock:loopcount[2]~q\ <= NOT \display_clock:loopcount[2]~q\;
\ALT_INV_display_clock:loopcount[1]~q\ <= NOT \display_clock:loopcount[1]~q\;
\ALT_INV_display_clock:loopcount[16]~q\ <= NOT \display_clock:loopcount[16]~q\;
\ALT_INV_display_clock:loopcount[17]~q\ <= NOT \display_clock:loopcount[17]~q\;
\vga|ALT_INV_Add0~37_sumout\ <= NOT \vga|Add0~37_sumout\;
\vga|ALT_INV_Add0~33_sumout\ <= NOT \vga|Add0~33_sumout\;
\vga|ALT_INV_Add1~37_sumout\ <= NOT \vga|Add1~37_sumout\;
\vga|ALT_INV_Add1~33_sumout\ <= NOT \vga|Add1~33_sumout\;
\ALT_INV_Add7~25_sumout\ <= NOT \Add7~25_sumout\;
\ALT_INV_Add7~21_sumout\ <= NOT \Add7~21_sumout\;
\ALT_INV_Add7~17_sumout\ <= NOT \Add7~17_sumout\;
\ALT_INV_Add7~13_sumout\ <= NOT \Add7~13_sumout\;
\ALT_INV_Add7~9_sumout\ <= NOT \Add7~9_sumout\;
\ALT_INV_Add6~29_sumout\ <= NOT \Add6~29_sumout\;
\ALT_INV_Add6~25_sumout\ <= NOT \Add6~25_sumout\;
\ALT_INV_Add6~21_sumout\ <= NOT \Add6~21_sumout\;
\ALT_INV_Add6~17_sumout\ <= NOT \Add6~17_sumout\;
\ALT_INV_Add6~13_sumout\ <= NOT \Add6~13_sumout\;
\ALT_INV_Add6~9_sumout\ <= NOT \Add6~9_sumout\;
\ALT_INV_Add6~5_sumout\ <= NOT \Add6~5_sumout\;
\ALT_INV_Add6~1_sumout\ <= NOT \Add6~1_sumout\;
\vga|ALT_INV_Add0~29_sumout\ <= NOT \vga|Add0~29_sumout\;
\vga|ALT_INV_Add0~25_sumout\ <= NOT \vga|Add0~25_sumout\;
\vga|ALT_INV_Add0~21_sumout\ <= NOT \vga|Add0~21_sumout\;
\vga|ALT_INV_Add1~29_sumout\ <= NOT \vga|Add1~29_sumout\;
\vga|ALT_INV_Add1~25_sumout\ <= NOT \vga|Add1~25_sumout\;
\vga|ALT_INV_Add1~21_sumout\ <= NOT \vga|Add1~21_sumout\;
\vga|ALT_INV_Add1~17_sumout\ <= NOT \vga|Add1~17_sumout\;
\vga|ALT_INV_Add1~13_sumout\ <= NOT \vga|Add1~13_sumout\;
\vga|ALT_INV_Add0~17_sumout\ <= NOT \vga|Add0~17_sumout\;
\vga|ALT_INV_Add0~13_sumout\ <= NOT \vga|Add0~13_sumout\;
\vga|ALT_INV_Add0~9_sumout\ <= NOT \vga|Add0~9_sumout\;
\vga|ALT_INV_Add1~9_sumout\ <= NOT \vga|Add1~9_sumout\;
\vga|ALT_INV_Add1~5_sumout\ <= NOT \vga|Add1~5_sumout\;
\vga|ALT_INV_Add1~1_sumout\ <= NOT \vga|Add1~1_sumout\;
\vga|ALT_INV_Add0~5_sumout\ <= NOT \vga|Add0~5_sumout\;
\vga|ALT_INV_Add0~1_sumout\ <= NOT \vga|Add0~1_sumout\;
\ALT_INV_Add7~5_sumout\ <= NOT \Add7~5_sumout\;
\ALT_INV_Add7~1_sumout\ <= NOT \Add7~1_sumout\;
ALT_INV_y(4) <= NOT y(4);
ALT_INV_y(3) <= NOT y(3);
ALT_INV_y(2) <= NOT y(2);
ALT_INV_y(1) <= NOT y(1);
ALT_INV_y(0) <= NOT y(0);
ALT_INV_x(7) <= NOT x(7);
ALT_INV_x(6) <= NOT x(6);
ALT_INV_x(5) <= NOT x(5);
ALT_INV_x(4) <= NOT x(4);
ALT_INV_x(3) <= NOT x(3);
ALT_INV_x(2) <= NOT x(2);
ALT_INV_x(1) <= NOT x(1);
ALT_INV_x(0) <= NOT x(0);
ALT_INV_y(5) <= NOT y(5);
ALT_INV_y(6) <= NOT y(6);
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~portadataout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\;
\ALT_INV_dir.dr~DUPLICATE_q\ <= NOT \dir.dr~DUPLICATE_q\;
\ALT_INV_dir.dl~DUPLICATE_q\ <= NOT \dir.dl~DUPLICATE_q\;
\ALT_INV_dir.ul~DUPLICATE_q\ <= NOT \dir.ul~DUPLICATE_q\;
\ALT_INV_BALLy[1]~DUPLICATE_q\ <= NOT \BALLy[1]~DUPLICATE_q\;
\ALT_INV_BALLy[0]~DUPLICATE_q\ <= NOT \BALLy[0]~DUPLICATE_q\;
\vga|ALT_INV_Timing_Circuit:vcount[5]~DUPLICATE_q\ <= NOT \vga|Timing_Circuit:vcount[5]~DUPLICATE_q\;
\vga|ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\ <= NOT \vga|Timing_Circuit:vcount[9]~DUPLICATE_q\;
\ALT_INV_SV.update2~DUPLICATE_q\ <= NOT \SV.update2~DUPLICATE_q\;
\ALT_INV_SV.clean3~DUPLICATE_q\ <= NOT \SV.clean3~DUPLICATE_q\;
\ALT_INV_BALLy[6]~DUPLICATE_q\ <= NOT \BALLy[6]~DUPLICATE_q\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a[1]~DUPLICATE_q\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\;
\vga|ALT_INV_paddr[14]~DUPLICATE_q\ <= NOT \vga|paddr[14]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[15]~DUPLICATE_q\ <= NOT \display_clock:loopcount[15]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[12]~DUPLICATE_q\ <= NOT \display_clock:loopcount[12]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\ <= NOT \display_clock:loopcount[11]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[6]~DUPLICATE_q\ <= NOT \display_clock:loopcount[6]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[2]~DUPLICATE_q\ <= NOT \display_clock:loopcount[2]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[16]~DUPLICATE_q\ <= NOT \display_clock:loopcount[16]~DUPLICATE_q\;
\ALT_INV_y[6]~DUPLICATE_q\ <= NOT \y[6]~DUPLICATE_q\;
\ALT_INV_SW[2]~input_o\ <= NOT \SW[2]~input_o\;
\ALT_INV_SW[3]~input_o\ <= NOT \SW[3]~input_o\;
\ALT_INV_SW[0]~input_o\ <= NOT \SW[0]~input_o\;
\ALT_INV_SW[1]~input_o\ <= NOT \SW[1]~input_o\;
\ALT_INV_SW[7]~input_o\ <= NOT \SW[7]~input_o\;
\ALT_INV_SW[8]~input_o\ <= NOT \SW[8]~input_o\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_dir.dr~1_combout\ <= NOT \dir.dr~1_combout\;
\ALT_INV_dir.dr~0_combout\ <= NOT \dir.dr~0_combout\;
\ALT_INV_dir.dl~1_combout\ <= NOT \dir.dl~1_combout\;
\ALT_INV_dir.dl~0_combout\ <= NOT \dir.dl~0_combout\;
\ALT_INV_dir~16_combout\ <= NOT \dir~16_combout\;
\ALT_INV_dir~15_combout\ <= NOT \dir~15_combout\;
\ALT_INV_Equal1~1_combout\ <= NOT \Equal1~1_combout\;
\ALT_INV_Add0~0_combout\ <= NOT \Add0~0_combout\;
\ALT_INV_dir~12_combout\ <= NOT \dir~12_combout\;
\ALT_INV_dir~11_combout\ <= NOT \dir~11_combout\;
\ALT_INV_dir~10_combout\ <= NOT \dir~10_combout\;
\ALT_INV_Equal2~1_combout\ <= NOT \Equal2~1_combout\;
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\ALT_INV_dir~8_combout\ <= NOT \dir~8_combout\;
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ALT_INV_Equal3~1_combout\ <= NOT \Equal3~1_combout\;
\ALT_INV_Equal3~0_combout\ <= NOT \Equal3~0_combout\;
\ALT_INV_Equal0~1_combout\ <= NOT \Equal0~1_combout\;
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ALT_INV_dir.dr~q\ <= NOT \dir.dr~q\;
\ALT_INV_dir.dl~q\ <= NOT \dir.dl~q\;
\ALT_INV_Selector27~0_combout\ <= NOT \Selector27~0_combout\;
\ALT_INV_LessThan1~2_combout\ <= NOT \LessThan1~2_combout\;
\ALT_INV_LessThan1~1_combout\ <= NOT \LessThan1~1_combout\;
\ALT_INV_display_clock:switchcount[2]~q\ <= NOT \display_clock:switchcount[2]~q\;
\ALT_INV_display_clock:switchcount[3]~q\ <= NOT \display_clock:switchcount[3]~q\;
\ALT_INV_LessThan0~4_combout\ <= NOT \LessThan0~4_combout\;
\ALT_INV_LessThan0~3_combout\ <= NOT \LessThan0~3_combout\;
\ALT_INV_LessThan0~2_combout\ <= NOT \LessThan0~2_combout\;
\ALT_INV_LessThan0~1_combout\ <= NOT \LessThan0~1_combout\;
\ALT_INV_LessThan0~0_combout\ <= NOT \LessThan0~0_combout\;
\ALT_INV_LessThan1~0_combout\ <= NOT \LessThan1~0_combout\;
\ALT_INV_display_clock:switchcount[0]~q\ <= NOT \display_clock:switchcount[0]~q\;
\ALT_INV_display_clock:switchcount[1]~q\ <= NOT \display_clock:switchcount[1]~q\;
\ALT_INV_dir.ur~q\ <= NOT \dir.ur~q\;
\ALT_INV_dir.ul~q\ <= NOT \dir.ul~q\;
\vga|ALT_INV_Equal4~2_combout\ <= NOT \vga|Equal4~2_combout\;
\vga|ALT_INV_Equal4~1_combout\ <= NOT \vga|Equal4~1_combout\;
\vga|ALT_INV_vcount~12_combout\ <= NOT \vga|vcount~12_combout\;
\vga|ALT_INV_Equal4~0_combout\ <= NOT \vga|Equal4~0_combout\;
\vga|ALT_INV_vcount~11_combout\ <= NOT \vga|vcount~11_combout\;
\vga|ALT_INV_Equal0~2_combout\ <= NOT \vga|Equal0~2_combout\;
\vga|ALT_INV_vcount~10_combout\ <= NOT \vga|vcount~10_combout\;
\vga|ALT_INV_Equal2~0_combout\ <= NOT \vga|Equal2~0_combout\;
\vga|ALT_INV_vcount~8_combout\ <= NOT \vga|vcount~8_combout\;
\vga|ALT_INV_vcount~7_combout\ <= NOT \vga|vcount~7_combout\;
\vga|ALT_INV_hcount~2_combout\ <= NOT \vga|hcount~2_combout\;
\vga|ALT_INV_hcount~1_combout\ <= NOT \vga|hcount~1_combout\;
\vga|ALT_INV_hcount~0_combout\ <= NOT \vga|hcount~0_combout\;
\vga|ALT_INV_vcount~2_combout\ <= NOT \vga|vcount~2_combout\;
\vga|ALT_INV_Timing_Circuit:vcount[0]~q\ <= NOT \vga|Timing_Circuit:vcount[0]~q\;
\vga|ALT_INV_Timing_Circuit:vcount[1]~q\ <= NOT \vga|Timing_Circuit:vcount[1]~q\;
\vga|ALT_INV_vcount~1_combout\ <= NOT \vga|vcount~1_combout\;
\vga|ALT_INV_Equal0~1_combout\ <= NOT \vga|Equal0~1_combout\;
\vga|ALT_INV_Timing_Circuit:hcount[0]~q\ <= NOT \vga|Timing_Circuit:hcount[0]~q\;
\vga|ALT_INV_Timing_Circuit:hcount[1]~q\ <= NOT \vga|Timing_Circuit:hcount[1]~q\;
\vga|ALT_INV_Equal0~0_combout\ <= NOT \vga|Equal0~0_combout\;
\ALT_INV_SV.sync1~q\ <= NOT \SV.sync1~q\;
\ALT_INV_slow_clock~q\ <= NOT \slow_clock~q\;
\vga|ALT_INV_vs1~q\ <= NOT \vga|vs1~q\;
\vga|ALT_INV_hs1~q\ <= NOT \vga|hs1~q\;
ALT_INV_BALLy(4) <= NOT BALLy(4);
ALT_INV_BALLy(3) <= NOT BALLy(3);
ALT_INV_BALLy(2) <= NOT BALLy(2);
ALT_INV_BALLy(1) <= NOT BALLy(1);
ALT_INV_BALLy(0) <= NOT BALLy(0);
ALT_INV_BALLx(7) <= NOT BALLx(7);
ALT_INV_BALLx(6) <= NOT BALLx(6);
ALT_INV_BALLx(5) <= NOT BALLx(5);
ALT_INV_BALLx(4) <= NOT BALLx(4);
ALT_INV_BALLx(3) <= NOT BALLx(3);
ALT_INV_BALLx(2) <= NOT BALLx(2);
ALT_INV_BALLx(1) <= NOT BALLx(1);
\ALT_INV_LessThan2~0_combout\ <= NOT \LessThan2~0_combout\;
ALT_INV_BALLx(0) <= NOT BALLx(0);
\vga|ALT_INV_Timing_Circuit:vcount[4]~q\ <= NOT \vga|Timing_Circuit:vcount[4]~q\;
\vga|ALT_INV_Timing_Circuit:vcount[3]~q\ <= NOT \vga|Timing_Circuit:vcount[3]~q\;
\vga|ALT_INV_Timing_Circuit:vcount[2]~q\ <= NOT \vga|Timing_Circuit:vcount[2]~q\;
\vga|ALT_INV_Timing_Circuit:hcount[6]~q\ <= NOT \vga|Timing_Circuit:hcount[6]~q\;
\vga|ALT_INV_Timing_Circuit:hcount[5]~q\ <= NOT \vga|Timing_Circuit:hcount[5]~q\;
\vga|ALT_INV_Timing_Circuit:hcount[4]~q\ <= NOT \vga|Timing_Circuit:hcount[4]~q\;
\vga|ALT_INV_Timing_Circuit:hcount[3]~q\ <= NOT \vga|Timing_Circuit:hcount[3]~q\;
\vga|ALT_INV_Timing_Circuit:hcount[2]~q\ <= NOT \vga|Timing_Circuit:hcount[2]~q\;
\vga|ALT_INV_LessThan3~0_combout\ <= NOT \vga|LessThan3~0_combout\;
\vga|ALT_INV_Timing_Circuit:vcount[5]~q\ <= NOT \vga|Timing_Circuit:vcount[5]~q\;
\vga|ALT_INV_Timing_Circuit:vcount[6]~q\ <= NOT \vga|Timing_Circuit:vcount[6]~q\;
\vga|ALT_INV_Timing_Circuit:vcount[7]~q\ <= NOT \vga|Timing_Circuit:vcount[7]~q\;
\vga|ALT_INV_Timing_Circuit:hcount[7]~q\ <= NOT \vga|Timing_Circuit:hcount[7]~q\;
\vga|ALT_INV_Timing_Circuit:hcount[8]~q\ <= NOT \vga|Timing_Circuit:hcount[8]~q\;
\vga|ALT_INV_Timing_Circuit:hcount[9]~q\ <= NOT \vga|Timing_Circuit:hcount[9]~q\;
\vga|ALT_INV_Timing_Circuit:vcount[9]~q\ <= NOT \vga|Timing_Circuit:vcount[9]~q\;
\vga|ALT_INV_Timing_Circuit:vcount[8]~q\ <= NOT \vga|Timing_Circuit:vcount[8]~q\;
ALT_INV_BALLy(5) <= NOT BALLy(5);
\ALT_INV_SV.clean0~q\ <= NOT \SV.clean0~q\;
\ALT_INV_Selector19~0_combout\ <= NOT \Selector19~0_combout\;
\ALT_INV_SV.update2~q\ <= NOT \SV.update2~q\;
\ALT_INV_SV.erase2~q\ <= NOT \SV.erase2~q\;
\ALT_INV_SV.sync2~q\ <= NOT \SV.sync2~q\;
\ALT_INV_SV.clean3~q\ <= NOT \SV.clean3~q\;
\ALT_INV_SV.clean1~q\ <= NOT \SV.clean1~q\;
\ALT_INV_SV.draw2~q\ <= NOT \SV.draw2~q\;
\ALT_INV_SV.clean2~q\ <= NOT \SV.clean2~q\;
\ALT_INV_WideOr16~0_combout\ <= NOT \WideOr16~0_combout\;
\ALT_INV_SV.draw1~q\ <= NOT \SV.draw1~q\;
\ALT_INV_SV.erase1~q\ <= NOT \SV.erase1~q\;
ALT_INV_BALLy(6) <= NOT BALLy(6);
\vga|ALT_INV_vs2~q\ <= NOT \vga|vs2~q\;
\vga|ALT_INV_hs2~q\ <= NOT \vga|hs2~q\;
ALT_INV_mem_in(0) <= NOT mem_in(0);
ALT_INV_mem_in(1) <= NOT mem_in(1);
\vga|Video_RAM|altsyncram_component|auto_generated|decode3|ALT_INV_w_anode224w[2]~0_combout\ <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\;
ALT_INV_mem_in(2) <= NOT mem_in(2);
\vga|ALT_INV_paddr\(13) <= NOT \vga|paddr\(13);
\ALT_INV_mem_wr~q\ <= NOT \mem_wr~q\;
\vga|ALT_INV_VGA_VS~q\ <= NOT \vga|VGA_VS~q\;
\vga|ALT_INV_VGA_HS~q\ <= NOT \vga|VGA_HS~q\;
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(1) <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1);
\vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0) <= NOT \vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0);
\ALT_INV_display_clock:loopcount[15]~q\ <= NOT \display_clock:loopcount[15]~q\;
\ALT_INV_display_clock:loopcount[14]~q\ <= NOT \display_clock:loopcount[14]~q\;
\ALT_INV_display_clock:loopcount[13]~q\ <= NOT \display_clock:loopcount[13]~q\;
\ALT_INV_display_clock:loopcount[12]~q\ <= NOT \display_clock:loopcount[12]~q\;
\ALT_INV_display_clock:loopcount[8]~q\ <= NOT \display_clock:loopcount[8]~q\;
\ALT_INV_display_clock:loopcount[11]~q\ <= NOT \display_clock:loopcount[11]~q\;
\ALT_INV_display_clock:loopcount[10]~q\ <= NOT \display_clock:loopcount[10]~q\;
\ALT_INV_display_clock:loopcount[7]~q\ <= NOT \display_clock:loopcount[7]~q\;
\ALT_INV_display_clock:loopcount[9]~q\ <= NOT \display_clock:loopcount[9]~q\;
\ALT_INV_display_clock:loopcount[6]~q\ <= NOT \display_clock:loopcount[6]~q\;
\ALT_INV_display_clock:loopcount[0]~q\ <= NOT \display_clock:loopcount[0]~q\;
\ALT_INV_display_clock:loopcount[5]~q\ <= NOT \display_clock:loopcount[5]~q\;

-- Location: IOOBUF_X68_Y0_N36
\VGA_CLK~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	devoe => ww_devoe,
	o => ww_VGA_CLK);

-- Location: IOOBUF_X82_Y0_N93
\VGA_R[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_VGA_B(7));

-- Location: IOOBUF_X68_Y0_N53
\VGA_BLANK~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \vga|BLANK~q\,
	devoe => ww_devoe,
	o => ww_VGA_BLANK);

-- Location: IOOBUF_X60_Y0_N53
\VGA_HS~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \vga|ALT_INV_VGA_HS~q\,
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
	i => \vga|ALT_INV_VGA_VS~q\,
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
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT\ : cyclonev_pll_refclk_select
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
	clkin => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\,
	clkout => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	extswitchbuf => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\);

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
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL\ : cyclonev_fractional_pll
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
	coreclkfb => \vga|VGA_PLL|vgapll_inst|altera_pll_i|fboutclk_wire\(0),
	ecnc1test => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\,
	nresync => \ALT_INV_KEY[0]~input_o\,
	refclkin => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	shift => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftdonein => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	cntnen => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	fbclk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|fboutclk_wire\(0),
	tclk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	vcoph => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\,
	mhi => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\);

-- Location: PLLRECONFIG_X0_Y19_N0
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG\ : cyclonev_pll_reconfig
-- pragma translate_off
GENERIC MAP (
  fractional_pll_index => 0)
-- pragma translate_on
PORT MAP (
	cntnen => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	mhi => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\,
	shift => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftenm => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	shiften => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\);

-- Location: PLLOUTPUTCOUNTER_X0_Y20_N1
\vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER\ : cyclonev_pll_output_counter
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
	nen0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	shift0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\,
	tclk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	up0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	vco0ph => \vga|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\,
	divclk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire\(0));

-- Location: CLKCTRL_G7
\vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire\(0),
	outclk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\);

-- Location: LABCELL_X70_Y4_N30
\vga|Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add1~33_sumout\ = SUM(( \vga|Timing_Circuit:hcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \vga|Add1~34\ = CARRY(( \vga|Timing_Circuit:hcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \vga|ALT_INV_Timing_Circuit:hcount[0]~q\,
	cin => GND,
	sumout => \vga|Add1~33_sumout\,
	cout => \vga|Add1~34\);

-- Location: FF_X70_Y4_N32
\vga|Timing_Circuit:hcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|Add1~33_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:hcount[0]~q\);

-- Location: LABCELL_X70_Y4_N33
\vga|Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add1~37_sumout\ = SUM(( \vga|Timing_Circuit:hcount[1]~q\ ) + ( GND ) + ( \vga|Add1~34\ ))
-- \vga|Add1~38\ = CARRY(( \vga|Timing_Circuit:hcount[1]~q\ ) + ( GND ) + ( \vga|Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \vga|ALT_INV_Timing_Circuit:hcount[1]~q\,
	cin => \vga|Add1~34\,
	sumout => \vga|Add1~37_sumout\,
	cout => \vga|Add1~38\);

-- Location: FF_X70_Y4_N34
\vga|Timing_Circuit:hcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|Add1~37_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:hcount[1]~q\);

-- Location: LABCELL_X70_Y4_N36
\vga|Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add1~13_sumout\ = SUM(( \vga|Timing_Circuit:hcount[2]~q\ ) + ( GND ) + ( \vga|Add1~38\ ))
-- \vga|Add1~14\ = CARRY(( \vga|Timing_Circuit:hcount[2]~q\ ) + ( GND ) + ( \vga|Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \vga|ALT_INV_Timing_Circuit:hcount[2]~q\,
	cin => \vga|Add1~38\,
	sumout => \vga|Add1~13_sumout\,
	cout => \vga|Add1~14\);

-- Location: FF_X70_Y4_N38
\vga|Timing_Circuit:hcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|Add1~13_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:hcount[2]~q\);

-- Location: LABCELL_X70_Y4_N39
\vga|Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add1~17_sumout\ = SUM(( \vga|Timing_Circuit:hcount[3]~q\ ) + ( GND ) + ( \vga|Add1~14\ ))
-- \vga|Add1~18\ = CARRY(( \vga|Timing_Circuit:hcount[3]~q\ ) + ( GND ) + ( \vga|Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \vga|ALT_INV_Timing_Circuit:hcount[3]~q\,
	cin => \vga|Add1~14\,
	sumout => \vga|Add1~17_sumout\,
	cout => \vga|Add1~18\);

-- Location: FF_X70_Y4_N41
\vga|Timing_Circuit:hcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|Add1~17_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:hcount[3]~q\);

-- Location: LABCELL_X70_Y4_N12
\vga|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Equal0~1_combout\ = ( \vga|Timing_Circuit:hcount[0]~q\ & ( (\vga|Timing_Circuit:hcount[3]~q\ & (\vga|Timing_Circuit:hcount[1]~q\ & \vga|Timing_Circuit:hcount[2]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \vga|ALT_INV_Timing_Circuit:hcount[3]~q\,
	datac => \vga|ALT_INV_Timing_Circuit:hcount[1]~q\,
	datad => \vga|ALT_INV_Timing_Circuit:hcount[2]~q\,
	dataf => \vga|ALT_INV_Timing_Circuit:hcount[0]~q\,
	combout => \vga|Equal0~1_combout\);

-- Location: LABCELL_X70_Y4_N42
\vga|Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add1~21_sumout\ = SUM(( \vga|Timing_Circuit:hcount[4]~q\ ) + ( GND ) + ( \vga|Add1~18\ ))
-- \vga|Add1~22\ = CARRY(( \vga|Timing_Circuit:hcount[4]~q\ ) + ( GND ) + ( \vga|Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \vga|ALT_INV_Timing_Circuit:hcount[4]~q\,
	cin => \vga|Add1~18\,
	sumout => \vga|Add1~21_sumout\,
	cout => \vga|Add1~22\);

-- Location: FF_X70_Y4_N44
\vga|Timing_Circuit:hcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|Add1~21_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:hcount[4]~q\);

-- Location: LABCELL_X70_Y4_N45
\vga|Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add1~25_sumout\ = SUM(( \vga|Timing_Circuit:hcount[5]~q\ ) + ( GND ) + ( \vga|Add1~22\ ))
-- \vga|Add1~26\ = CARRY(( \vga|Timing_Circuit:hcount[5]~q\ ) + ( GND ) + ( \vga|Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_Timing_Circuit:hcount[5]~q\,
	cin => \vga|Add1~22\,
	sumout => \vga|Add1~25_sumout\,
	cout => \vga|Add1~26\);

-- Location: LABCELL_X71_Y4_N0
\vga|hcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|hcount~2_combout\ = (\vga|Add1~25_sumout\ & ((!\vga|Equal0~1_combout\) # (!\vga|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111000001110000011100000111000001110000011100000111000001110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal0~1_combout\,
	datab => \vga|ALT_INV_Equal0~0_combout\,
	datac => \vga|ALT_INV_Add1~25_sumout\,
	combout => \vga|hcount~2_combout\);

-- Location: FF_X71_Y4_N2
\vga|Timing_Circuit:hcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|hcount~2_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:hcount[5]~q\);

-- Location: LABCELL_X70_Y4_N48
\vga|Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add1~29_sumout\ = SUM(( \vga|Timing_Circuit:hcount[6]~q\ ) + ( GND ) + ( \vga|Add1~26\ ))
-- \vga|Add1~30\ = CARRY(( \vga|Timing_Circuit:hcount[6]~q\ ) + ( GND ) + ( \vga|Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \vga|ALT_INV_Timing_Circuit:hcount[6]~q\,
	cin => \vga|Add1~26\,
	sumout => \vga|Add1~29_sumout\,
	cout => \vga|Add1~30\);

-- Location: FF_X70_Y4_N50
\vga|Timing_Circuit:hcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|Add1~29_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:hcount[6]~q\);

-- Location: LABCELL_X70_Y4_N51
\vga|Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add1~9_sumout\ = SUM(( \vga|Timing_Circuit:hcount[7]~q\ ) + ( GND ) + ( \vga|Add1~30\ ))
-- \vga|Add1~10\ = CARRY(( \vga|Timing_Circuit:hcount[7]~q\ ) + ( GND ) + ( \vga|Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \vga|ALT_INV_Timing_Circuit:hcount[7]~q\,
	cin => \vga|Add1~30\,
	sumout => \vga|Add1~9_sumout\,
	cout => \vga|Add1~10\);

-- Location: FF_X70_Y4_N53
\vga|Timing_Circuit:hcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|Add1~9_sumout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:hcount[7]~q\);

-- Location: LABCELL_X70_Y4_N54
\vga|Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add1~5_sumout\ = SUM(( \vga|Timing_Circuit:hcount[8]~q\ ) + ( GND ) + ( \vga|Add1~10\ ))
-- \vga|Add1~6\ = CARRY(( \vga|Timing_Circuit:hcount[8]~q\ ) + ( GND ) + ( \vga|Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \vga|ALT_INV_Timing_Circuit:hcount[8]~q\,
	cin => \vga|Add1~10\,
	sumout => \vga|Add1~5_sumout\,
	cout => \vga|Add1~6\);

-- Location: LABCELL_X71_Y4_N48
\vga|hcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|hcount~1_combout\ = (\vga|Add1~5_sumout\ & ((!\vga|Equal0~1_combout\) # (!\vga|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111000001110000011100000111000001110000011100000111000001110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal0~1_combout\,
	datab => \vga|ALT_INV_Equal0~0_combout\,
	datac => \vga|ALT_INV_Add1~5_sumout\,
	combout => \vga|hcount~1_combout\);

-- Location: FF_X71_Y4_N50
\vga|Timing_Circuit:hcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|hcount~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:hcount[8]~q\);

-- Location: LABCELL_X70_Y4_N57
\vga|Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add1~1_sumout\ = SUM(( \vga|Timing_Circuit:hcount[9]~q\ ) + ( GND ) + ( \vga|Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Timing_Circuit:hcount[9]~q\,
	cin => \vga|Add1~6\,
	sumout => \vga|Add1~1_sumout\);

-- Location: LABCELL_X71_Y4_N3
\vga|hcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|hcount~0_combout\ = (\vga|Add1~1_sumout\ & ((!\vga|Equal0~1_combout\) # (!\vga|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111000001110000011100000111000001110000011100000111000001110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal0~1_combout\,
	datab => \vga|ALT_INV_Equal0~0_combout\,
	datac => \vga|ALT_INV_Add1~1_sumout\,
	combout => \vga|hcount~0_combout\);

-- Location: FF_X71_Y4_N5
\vga|Timing_Circuit:hcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|hcount~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:hcount[9]~q\);

-- Location: LABCELL_X70_Y4_N6
\vga|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Equal0~0_combout\ = ( \vga|Timing_Circuit:hcount[9]~q\ & ( !\vga|Timing_Circuit:hcount[7]~q\ & ( (!\vga|Timing_Circuit:hcount[6]~q\ & (\vga|Timing_Circuit:hcount[4]~q\ & (!\vga|Timing_Circuit:hcount[5]~q\ & \vga|Timing_Circuit:hcount[8]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Timing_Circuit:hcount[6]~q\,
	datab => \vga|ALT_INV_Timing_Circuit:hcount[4]~q\,
	datac => \vga|ALT_INV_Timing_Circuit:hcount[5]~q\,
	datad => \vga|ALT_INV_Timing_Circuit:hcount[8]~q\,
	datae => \vga|ALT_INV_Timing_Circuit:hcount[9]~q\,
	dataf => \vga|ALT_INV_Timing_Circuit:hcount[7]~q\,
	combout => \vga|Equal0~0_combout\);

-- Location: FF_X71_Y4_N11
\vga|Timing_Circuit:vcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~6_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[5]~q\);

-- Location: MLABCELL_X72_Y4_N51
\vga|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add0~9_sumout\ = SUM(( \vga|Timing_Circuit:vcount[7]~q\ ) + ( GND ) + ( \vga|Add0~14\ ))
-- \vga|Add0~10\ = CARRY(( \vga|Timing_Circuit:vcount[7]~q\ ) + ( GND ) + ( \vga|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Timing_Circuit:vcount[7]~q\,
	cin => \vga|Add0~14\,
	sumout => \vga|Add0~9_sumout\,
	cout => \vga|Add0~10\);

-- Location: MLABCELL_X72_Y4_N54
\vga|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add0~1_sumout\ = SUM(( \vga|Timing_Circuit:vcount[8]~q\ ) + ( GND ) + ( \vga|Add0~10\ ))
-- \vga|Add0~2\ = CARRY(( \vga|Timing_Circuit:vcount[8]~q\ ) + ( GND ) + ( \vga|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_Timing_Circuit:vcount[8]~q\,
	cin => \vga|Add0~10\,
	sumout => \vga|Add0~1_sumout\,
	cout => \vga|Add0~2\);

-- Location: LABCELL_X71_Y4_N51
\vga|vcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~0_combout\ = ( \vga|Add0~1_sumout\ & ( ((\vga|Equal0~1_combout\ & \vga|Equal0~0_combout\)) # (\vga|Timing_Circuit:vcount[8]~q\) ) ) # ( !\vga|Add0~1_sumout\ & ( (\vga|Timing_Circuit:vcount[8]~q\ & ((!\vga|Equal0~1_combout\) # 
-- (!\vga|Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal0~1_combout\,
	datab => \vga|ALT_INV_Equal0~0_combout\,
	datad => \vga|ALT_INV_Timing_Circuit:vcount[8]~q\,
	dataf => \vga|ALT_INV_Add0~1_sumout\,
	combout => \vga|vcount~0_combout\);

-- Location: FF_X71_Y4_N53
\vga|Timing_Circuit:vcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[8]~q\);

-- Location: MLABCELL_X72_Y4_N30
\vga|Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add0~37_sumout\ = SUM(( \vga|Timing_Circuit:vcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \vga|Add0~38\ = CARRY(( \vga|Timing_Circuit:vcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_Timing_Circuit:vcount[0]~q\,
	cin => GND,
	sumout => \vga|Add0~37_sumout\,
	cout => \vga|Add0~38\);

-- Location: MLABCELL_X72_Y4_N24
\vga|vcount~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~12_combout\ = ( \vga|Timing_Circuit:vcount[0]~q\ & ( \vga|Add0~37_sumout\ & ( (!\vga|vcount~1_combout\) # ((!\vga|Equal0~1_combout\) # ((!\vga|Equal0~0_combout\) # (!\vga|vcount~2_combout\))) ) ) ) # ( !\vga|Timing_Circuit:vcount[0]~q\ & ( 
-- \vga|Add0~37_sumout\ & ( (\vga|Equal0~1_combout\ & (\vga|Equal0~0_combout\ & ((!\vga|vcount~1_combout\) # (!\vga|vcount~2_combout\)))) ) ) ) # ( \vga|Timing_Circuit:vcount[0]~q\ & ( !\vga|Add0~37_sumout\ & ( (!\vga|Equal0~1_combout\) # 
-- (!\vga|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111001111110000000011000000101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_vcount~1_combout\,
	datab => \vga|ALT_INV_Equal0~1_combout\,
	datac => \vga|ALT_INV_Equal0~0_combout\,
	datad => \vga|ALT_INV_vcount~2_combout\,
	datae => \vga|ALT_INV_Timing_Circuit:vcount[0]~q\,
	dataf => \vga|ALT_INV_Add0~37_sumout\,
	combout => \vga|vcount~12_combout\);

-- Location: FF_X72_Y4_N26
\vga|Timing_Circuit:vcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~12_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[0]~q\);

-- Location: MLABCELL_X72_Y4_N33
\vga|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add0~33_sumout\ = SUM(( \vga|Timing_Circuit:vcount[1]~q\ ) + ( GND ) + ( \vga|Add0~38\ ))
-- \vga|Add0~34\ = CARRY(( \vga|Timing_Circuit:vcount[1]~q\ ) + ( GND ) + ( \vga|Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_Timing_Circuit:vcount[1]~q\,
	cin => \vga|Add0~38\,
	sumout => \vga|Add0~33_sumout\,
	cout => \vga|Add0~34\);

-- Location: MLABCELL_X72_Y4_N12
\vga|vcount~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~10_combout\ = ( \vga|Add0~33_sumout\ & ( ((\vga|Equal0~0_combout\ & \vga|Equal0~1_combout\)) # (\vga|Timing_Circuit:vcount[1]~q\) ) ) # ( !\vga|Add0~33_sumout\ & ( (\vga|Timing_Circuit:vcount[1]~q\ & ((!\vga|Equal0~0_combout\) # 
-- (!\vga|Equal0~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal0~0_combout\,
	datab => \vga|ALT_INV_Equal0~1_combout\,
	datad => \vga|ALT_INV_Timing_Circuit:vcount[1]~q\,
	dataf => \vga|ALT_INV_Add0~33_sumout\,
	combout => \vga|vcount~10_combout\);

-- Location: FF_X72_Y4_N14
\vga|Timing_Circuit:vcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~10_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[1]~q\);

-- Location: MLABCELL_X72_Y4_N36
\vga|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add0~21_sumout\ = SUM(( \vga|Timing_Circuit:vcount[2]~q\ ) + ( GND ) + ( \vga|Add0~34\ ))
-- \vga|Add0~22\ = CARRY(( \vga|Timing_Circuit:vcount[2]~q\ ) + ( GND ) + ( \vga|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \vga|ALT_INV_Timing_Circuit:vcount[2]~q\,
	cin => \vga|Add0~34\,
	sumout => \vga|Add0~21_sumout\,
	cout => \vga|Add0~22\);

-- Location: LABCELL_X71_Y4_N27
\vga|vcount~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~7_combout\ = ( \vga|Timing_Circuit:vcount[2]~q\ & ( \vga|Add0~21_sumout\ & ( (!\vga|Equal0~1_combout\) # ((!\vga|Equal0~0_combout\) # ((!\vga|vcount~2_combout\) # (!\vga|vcount~1_combout\))) ) ) ) # ( !\vga|Timing_Circuit:vcount[2]~q\ & ( 
-- \vga|Add0~21_sumout\ & ( (\vga|Equal0~1_combout\ & (\vga|Equal0~0_combout\ & ((!\vga|vcount~2_combout\) # (!\vga|vcount~1_combout\)))) ) ) ) # ( \vga|Timing_Circuit:vcount[2]~q\ & ( !\vga|Add0~21_sumout\ & ( (!\vga|Equal0~1_combout\) # 
-- (!\vga|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111011101110111000010001000100001111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal0~1_combout\,
	datab => \vga|ALT_INV_Equal0~0_combout\,
	datac => \vga|ALT_INV_vcount~2_combout\,
	datad => \vga|ALT_INV_vcount~1_combout\,
	datae => \vga|ALT_INV_Timing_Circuit:vcount[2]~q\,
	dataf => \vga|ALT_INV_Add0~21_sumout\,
	combout => \vga|vcount~7_combout\);

-- Location: FF_X71_Y4_N29
\vga|Timing_Circuit:vcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~7_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[2]~q\);

-- Location: MLABCELL_X72_Y4_N18
\vga|vcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~2_combout\ = ( !\vga|Timing_Circuit:vcount[1]~q\ & ( (\vga|Timing_Circuit:vcount[2]~q\ & (!\vga|Timing_Circuit:vcount[0]~q\ & \vga|Timing_Circuit:vcount[3]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110000000000000011000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \vga|ALT_INV_Timing_Circuit:vcount[2]~q\,
	datac => \vga|ALT_INV_Timing_Circuit:vcount[0]~q\,
	datad => \vga|ALT_INV_Timing_Circuit:vcount[3]~q\,
	dataf => \vga|ALT_INV_Timing_Circuit:vcount[1]~q\,
	combout => \vga|vcount~2_combout\);

-- Location: MLABCELL_X72_Y4_N57
\vga|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add0~5_sumout\ = SUM(( \vga|Timing_Circuit:vcount[9]~q\ ) + ( GND ) + ( \vga|Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_Timing_Circuit:vcount[9]~q\,
	cin => \vga|Add0~2\,
	sumout => \vga|Add0~5_sumout\);

-- Location: LABCELL_X71_Y4_N24
\vga|vcount~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~3_combout\ = ( \vga|Timing_Circuit:vcount[9]~q\ & ( \vga|Add0~5_sumout\ & ( (!\vga|Equal0~1_combout\) # ((!\vga|Equal0~0_combout\) # ((!\vga|vcount~1_combout\) # (!\vga|vcount~2_combout\))) ) ) ) # ( !\vga|Timing_Circuit:vcount[9]~q\ & ( 
-- \vga|Add0~5_sumout\ & ( (\vga|Equal0~1_combout\ & (\vga|Equal0~0_combout\ & ((!\vga|vcount~1_combout\) # (!\vga|vcount~2_combout\)))) ) ) ) # ( \vga|Timing_Circuit:vcount[9]~q\ & ( !\vga|Add0~5_sumout\ & ( (!\vga|Equal0~1_combout\) # 
-- (!\vga|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111011101110111000010001000100001111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal0~1_combout\,
	datab => \vga|ALT_INV_Equal0~0_combout\,
	datac => \vga|ALT_INV_vcount~1_combout\,
	datad => \vga|ALT_INV_vcount~2_combout\,
	datae => \vga|ALT_INV_Timing_Circuit:vcount[9]~q\,
	dataf => \vga|ALT_INV_Add0~5_sumout\,
	combout => \vga|vcount~3_combout\);

-- Location: FF_X71_Y4_N25
\vga|Timing_Circuit:vcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~3_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[9]~q\);

-- Location: MLABCELL_X72_Y4_N0
\vga|vcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~1_combout\ = ( !\vga|Timing_Circuit:vcount[7]~q\ & ( !\vga|Timing_Circuit:vcount[5]~DUPLICATE_q\ & ( (!\vga|Timing_Circuit:vcount[8]~q\ & (!\vga|Timing_Circuit:vcount[6]~q\ & (!\vga|Timing_Circuit:vcount[4]~q\ & 
-- \vga|Timing_Circuit:vcount[9]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Timing_Circuit:vcount[8]~q\,
	datab => \vga|ALT_INV_Timing_Circuit:vcount[6]~q\,
	datac => \vga|ALT_INV_Timing_Circuit:vcount[4]~q\,
	datad => \vga|ALT_INV_Timing_Circuit:vcount[9]~q\,
	datae => \vga|ALT_INV_Timing_Circuit:vcount[7]~q\,
	dataf => \vga|ALT_INV_Timing_Circuit:vcount[5]~DUPLICATE_q\,
	combout => \vga|vcount~1_combout\);

-- Location: MLABCELL_X72_Y4_N39
\vga|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add0~25_sumout\ = SUM(( \vga|Timing_Circuit:vcount[3]~q\ ) + ( GND ) + ( \vga|Add0~22\ ))
-- \vga|Add0~26\ = CARRY(( \vga|Timing_Circuit:vcount[3]~q\ ) + ( GND ) + ( \vga|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_Timing_Circuit:vcount[3]~q\,
	cin => \vga|Add0~22\,
	sumout => \vga|Add0~25_sumout\,
	cout => \vga|Add0~26\);

-- Location: MLABCELL_X72_Y4_N27
\vga|vcount~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~8_combout\ = ( \vga|Timing_Circuit:vcount[3]~q\ & ( \vga|Add0~25_sumout\ & ( (!\vga|vcount~1_combout\) # ((!\vga|Equal0~1_combout\) # ((!\vga|vcount~2_combout\) # (!\vga|Equal0~0_combout\))) ) ) ) # ( !\vga|Timing_Circuit:vcount[3]~q\ & ( 
-- \vga|Add0~25_sumout\ & ( (\vga|Equal0~1_combout\ & (\vga|Equal0~0_combout\ & ((!\vga|vcount~1_combout\) # (!\vga|vcount~2_combout\)))) ) ) ) # ( \vga|Timing_Circuit:vcount[3]~q\ & ( !\vga|Add0~25_sumout\ & ( (!\vga|Equal0~1_combout\) # 
-- (!\vga|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111100110000000000001100101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_vcount~1_combout\,
	datab => \vga|ALT_INV_Equal0~1_combout\,
	datac => \vga|ALT_INV_vcount~2_combout\,
	datad => \vga|ALT_INV_Equal0~0_combout\,
	datae => \vga|ALT_INV_Timing_Circuit:vcount[3]~q\,
	dataf => \vga|ALT_INV_Add0~25_sumout\,
	combout => \vga|vcount~8_combout\);

-- Location: FF_X72_Y4_N29
\vga|Timing_Circuit:vcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~8_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[3]~q\);

-- Location: MLABCELL_X72_Y4_N42
\vga|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add0~29_sumout\ = SUM(( \vga|Timing_Circuit:vcount[4]~q\ ) + ( GND ) + ( \vga|Add0~26\ ))
-- \vga|Add0~30\ = CARRY(( \vga|Timing_Circuit:vcount[4]~q\ ) + ( GND ) + ( \vga|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_Timing_Circuit:vcount[4]~q\,
	cin => \vga|Add0~26\,
	sumout => \vga|Add0~29_sumout\,
	cout => \vga|Add0~30\);

-- Location: LABCELL_X71_Y4_N30
\vga|vcount~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~9_combout\ = (!\vga|Equal0~0_combout\ & (((\vga|Timing_Circuit:vcount[4]~q\)))) # (\vga|Equal0~0_combout\ & ((!\vga|Equal0~1_combout\ & ((\vga|Timing_Circuit:vcount[4]~q\))) # (\vga|Equal0~1_combout\ & (\vga|Add0~29_sumout\))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000111111101000000011111110100000001111111010000000111111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Add0~29_sumout\,
	datab => \vga|ALT_INV_Equal0~0_combout\,
	datac => \vga|ALT_INV_Equal0~1_combout\,
	datad => \vga|ALT_INV_Timing_Circuit:vcount[4]~q\,
	combout => \vga|vcount~9_combout\);

-- Location: FF_X71_Y4_N31
\vga|Timing_Circuit:vcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~9_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[4]~q\);

-- Location: MLABCELL_X72_Y4_N45
\vga|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add0~17_sumout\ = SUM(( \vga|Timing_Circuit:vcount[5]~DUPLICATE_q\ ) + ( GND ) + ( \vga|Add0~30\ ))
-- \vga|Add0~18\ = CARRY(( \vga|Timing_Circuit:vcount[5]~DUPLICATE_q\ ) + ( GND ) + ( \vga|Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_Timing_Circuit:vcount[5]~DUPLICATE_q\,
	cin => \vga|Add0~30\,
	sumout => \vga|Add0~17_sumout\,
	cout => \vga|Add0~18\);

-- Location: LABCELL_X71_Y4_N9
\vga|vcount~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~6_combout\ = ( \vga|Add0~17_sumout\ & ( ((\vga|Equal0~1_combout\ & \vga|Equal0~0_combout\)) # (\vga|Timing_Circuit:vcount[5]~q\) ) ) # ( !\vga|Add0~17_sumout\ & ( (\vga|Timing_Circuit:vcount[5]~q\ & ((!\vga|Equal0~1_combout\) # 
-- (!\vga|Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal0~1_combout\,
	datab => \vga|ALT_INV_Equal0~0_combout\,
	datad => \vga|ALT_INV_Timing_Circuit:vcount[5]~q\,
	dataf => \vga|ALT_INV_Add0~17_sumout\,
	combout => \vga|vcount~6_combout\);

-- Location: FF_X71_Y4_N10
\vga|Timing_Circuit:vcount[5]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~6_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[5]~DUPLICATE_q\);

-- Location: MLABCELL_X72_Y4_N48
\vga|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Add0~13_sumout\ = SUM(( \vga|Timing_Circuit:vcount[6]~q\ ) + ( GND ) + ( \vga|Add0~18\ ))
-- \vga|Add0~14\ = CARRY(( \vga|Timing_Circuit:vcount[6]~q\ ) + ( GND ) + ( \vga|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \vga|ALT_INV_Timing_Circuit:vcount[6]~q\,
	cin => \vga|Add0~18\,
	sumout => \vga|Add0~13_sumout\,
	cout => \vga|Add0~14\);

-- Location: MLABCELL_X72_Y4_N15
\vga|vcount~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~5_combout\ = ( \vga|Add0~13_sumout\ & ( ((\vga|Equal0~0_combout\ & \vga|Equal0~1_combout\)) # (\vga|Timing_Circuit:vcount[6]~q\) ) ) # ( !\vga|Add0~13_sumout\ & ( (\vga|Timing_Circuit:vcount[6]~q\ & ((!\vga|Equal0~0_combout\) # 
-- (!\vga|Equal0~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal0~0_combout\,
	datab => \vga|ALT_INV_Equal0~1_combout\,
	datad => \vga|ALT_INV_Timing_Circuit:vcount[6]~q\,
	dataf => \vga|ALT_INV_Add0~13_sumout\,
	combout => \vga|vcount~5_combout\);

-- Location: FF_X72_Y4_N17
\vga|Timing_Circuit:vcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~5_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[6]~q\);

-- Location: LABCELL_X71_Y4_N6
\vga|vcount~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~4_combout\ = ( \vga|Add0~9_sumout\ & ( ((\vga|Equal0~1_combout\ & \vga|Equal0~0_combout\)) # (\vga|Timing_Circuit:vcount[7]~q\) ) ) # ( !\vga|Add0~9_sumout\ & ( (\vga|Timing_Circuit:vcount[7]~q\ & ((!\vga|Equal0~1_combout\) # 
-- (!\vga|Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal0~1_combout\,
	datab => \vga|ALT_INV_Equal0~0_combout\,
	datad => \vga|ALT_INV_Timing_Circuit:vcount[7]~q\,
	dataf => \vga|ALT_INV_Add0~9_sumout\,
	combout => \vga|vcount~4_combout\);

-- Location: FF_X71_Y4_N7
\vga|Timing_Circuit:vcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~4_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[7]~q\);

-- Location: MLABCELL_X72_Y4_N21
\vga|LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|LessThan3~0_combout\ = ( \vga|Timing_Circuit:vcount[6]~q\ & ( (\vga|Timing_Circuit:vcount[8]~q\ & (\vga|Timing_Circuit:vcount[5]~DUPLICATE_q\ & \vga|Timing_Circuit:vcount[7]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Timing_Circuit:vcount[8]~q\,
	datac => \vga|ALT_INV_Timing_Circuit:vcount[5]~DUPLICATE_q\,
	datad => \vga|ALT_INV_Timing_Circuit:vcount[7]~q\,
	dataf => \vga|ALT_INV_Timing_Circuit:vcount[6]~q\,
	combout => \vga|LessThan3~0_combout\);

-- Location: FF_X71_Y4_N26
\vga|Timing_Circuit:vcount[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vcount~3_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Timing_Circuit:vcount[9]~DUPLICATE_q\);

-- Location: LABCELL_X70_Y4_N0
\vga|Timing_Circuit~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Timing_Circuit~0_combout\ = ( \vga|Timing_Circuit:hcount[9]~q\ & ( !\vga|Timing_Circuit:vcount[9]~DUPLICATE_q\ & ( (!\vga|LessThan3~0_combout\ & (!\vga|Timing_Circuit:hcount[8]~q\ & !\vga|Timing_Circuit:hcount[7]~q\)) ) ) ) # ( 
-- !\vga|Timing_Circuit:hcount[9]~q\ & ( !\vga|Timing_Circuit:vcount[9]~DUPLICATE_q\ & ( !\vga|LessThan3~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010100000001000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_LessThan3~0_combout\,
	datab => \vga|ALT_INV_Timing_Circuit:hcount[8]~q\,
	datac => \vga|ALT_INV_Timing_Circuit:hcount[7]~q\,
	datae => \vga|ALT_INV_Timing_Circuit:hcount[9]~q\,
	dataf => \vga|ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\,
	combout => \vga|Timing_Circuit~0_combout\);

-- Location: FF_X75_Y4_N41
\vga|paddr[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:vcount[7]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(13));

-- Location: FF_X75_Y4_N2
\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|paddr\(13),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0));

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

-- Location: LABCELL_X74_Y6_N0
\Add3~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~9_sumout\ = SUM(( y(0) ) + ( VCC ) + ( !VCC ))
-- \Add3~10\ = CARRY(( y(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_y(0),
	cin => GND,
	sumout => \Add3~9_sumout\,
	cout => \Add3~10\);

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

-- Location: LABCELL_X81_Y16_N48
\switchcount~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~3_combout\ = ( \Add0~0_combout\ & ( (!\display_clock:switchcount[2]~q\ & (((\LessThan1~0_combout\ & \LessThan1~1_combout\)) # (\LessThan1~2_combout\))) ) ) # ( !\Add0~0_combout\ & ( (\display_clock:switchcount[2]~q\ & (((\LessThan1~0_combout\ 
-- & \LessThan1~1_combout\)) # (\LessThan1~2_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000011111000000000001111100011111000000000001111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~0_combout\,
	datab => \ALT_INV_LessThan1~1_combout\,
	datac => \ALT_INV_LessThan1~2_combout\,
	datad => \ALT_INV_display_clock:switchcount[2]~q\,
	dataf => \ALT_INV_Add0~0_combout\,
	combout => \switchcount~3_combout\);

-- Location: LABCELL_X80_Y16_N0
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( \display_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add1~30\ = CARRY(( \display_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[0]~q\,
	cin => GND,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: FF_X80_Y16_N2
\display_clock:loopcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[0]~q\);

-- Location: LABCELL_X80_Y16_N3
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( \display_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~10\ = CARRY(( \display_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[1]~q\,
	cin => \Add1~30\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: FF_X80_Y16_N5
\display_clock:loopcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[1]~q\);

-- Location: LABCELL_X80_Y16_N6
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( \display_clock:loopcount[2]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~14\ = CARRY(( \display_clock:loopcount[2]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[2]~DUPLICATE_q\,
	cin => \Add1~10\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\);

-- Location: FF_X80_Y16_N8
\display_clock:loopcount[2]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[2]~DUPLICATE_q\);

-- Location: LABCELL_X80_Y16_N9
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( \display_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add1~14\ ))
-- \Add1~18\ = CARRY(( \display_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[3]~q\,
	cin => \Add1~14\,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: FF_X80_Y16_N11
\display_clock:loopcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[3]~q\);

-- Location: LABCELL_X80_Y16_N12
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( \display_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~22\ = CARRY(( \display_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[4]~q\,
	cin => \Add1~18\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: FF_X80_Y16_N14
\display_clock:loopcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[4]~q\);

-- Location: LABCELL_X80_Y16_N15
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( \display_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~26\ = CARRY(( \display_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[5]~q\,
	cin => \Add1~22\,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: FF_X80_Y16_N17
\display_clock:loopcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[5]~q\);

-- Location: LABCELL_X80_Y16_N18
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( \display_clock:loopcount[6]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~34\ = CARRY(( \display_clock:loopcount[6]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[6]~DUPLICATE_q\,
	cin => \Add1~26\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: FF_X80_Y16_N20
\display_clock:loopcount[6]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[6]~DUPLICATE_q\);

-- Location: LABCELL_X80_Y16_N21
\Add1~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~41_sumout\ = SUM(( \display_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~42\ = CARRY(( \display_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[7]~q\,
	cin => \Add1~34\,
	sumout => \Add1~41_sumout\,
	cout => \Add1~42\);

-- Location: FF_X80_Y16_N22
\display_clock:loopcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~41_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[7]~q\);

-- Location: LABCELL_X80_Y16_N24
\Add1~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~53_sumout\ = SUM(( \display_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add1~42\ ))
-- \Add1~54\ = CARRY(( \display_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add1~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[8]~q\,
	cin => \Add1~42\,
	sumout => \Add1~53_sumout\,
	cout => \Add1~54\);

-- Location: FF_X80_Y16_N26
\display_clock:loopcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~53_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[8]~q\);

-- Location: LABCELL_X80_Y16_N27
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( \display_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add1~54\ ))
-- \Add1~38\ = CARRY(( \display_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add1~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[9]~q\,
	cin => \Add1~54\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: FF_X80_Y16_N28
\display_clock:loopcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[9]~q\);

-- Location: LABCELL_X80_Y16_N30
\Add1~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~45_sumout\ = SUM(( \display_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~46\ = CARRY(( \display_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[10]~q\,
	cin => \Add1~38\,
	sumout => \Add1~45_sumout\,
	cout => \Add1~46\);

-- Location: FF_X80_Y16_N31
\display_clock:loopcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~45_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[10]~q\);

-- Location: LABCELL_X80_Y16_N33
\Add1~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~49_sumout\ = SUM(( \display_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add1~46\ ))
-- \Add1~50\ = CARRY(( \display_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add1~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[11]~q\,
	cin => \Add1~46\,
	sumout => \Add1~49_sumout\,
	cout => \Add1~50\);

-- Location: FF_X80_Y16_N35
\display_clock:loopcount[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~49_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[11]~q\);

-- Location: LABCELL_X80_Y16_N36
\Add1~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~57_sumout\ = SUM(( \display_clock:loopcount[12]~q\ ) + ( GND ) + ( \Add1~50\ ))
-- \Add1~58\ = CARRY(( \display_clock:loopcount[12]~q\ ) + ( GND ) + ( \Add1~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[12]~q\,
	cin => \Add1~50\,
	sumout => \Add1~57_sumout\,
	cout => \Add1~58\);

-- Location: FF_X80_Y16_N38
\display_clock:loopcount[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~57_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[12]~q\);

-- Location: LABCELL_X80_Y16_N39
\Add1~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~61_sumout\ = SUM(( \display_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add1~58\ ))
-- \Add1~62\ = CARRY(( \display_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add1~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[13]~q\,
	cin => \Add1~58\,
	sumout => \Add1~61_sumout\,
	cout => \Add1~62\);

-- Location: FF_X80_Y16_N41
\display_clock:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~61_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[13]~q\);

-- Location: LABCELL_X80_Y16_N42
\Add1~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~65_sumout\ = SUM(( \display_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add1~62\ ))
-- \Add1~66\ = CARRY(( \display_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add1~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[14]~q\,
	cin => \Add1~62\,
	sumout => \Add1~65_sumout\,
	cout => \Add1~66\);

-- Location: FF_X80_Y16_N43
\display_clock:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~65_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[14]~q\);

-- Location: LABCELL_X80_Y16_N45
\Add1~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~69_sumout\ = SUM(( \display_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add1~66\ ))
-- \Add1~70\ = CARRY(( \display_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add1~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[15]~q\,
	cin => \Add1~66\,
	sumout => \Add1~69_sumout\,
	cout => \Add1~70\);

-- Location: FF_X80_Y16_N47
\display_clock:loopcount[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~69_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[15]~q\);

-- Location: LABCELL_X80_Y16_N48
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( \display_clock:loopcount[16]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~70\ ))
-- \Add1~6\ = CARRY(( \display_clock:loopcount[16]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[16]~DUPLICATE_q\,
	cin => \Add1~70\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: FF_X80_Y16_N50
\display_clock:loopcount[16]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[16]~DUPLICATE_q\);

-- Location: LABCELL_X80_Y16_N51
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( \display_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[17]~q\,
	cin => \Add1~6\,
	sumout => \Add1~1_sumout\);

-- Location: FF_X80_Y16_N52
\display_clock:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[17]~q\);

-- Location: FF_X80_Y16_N49
\display_clock:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[16]~q\);

-- Location: FF_X80_Y16_N34
\display_clock:loopcount[11]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~49_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[11]~DUPLICATE_q\);

-- Location: LABCELL_X81_Y16_N27
\LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = ( \display_clock:loopcount[8]~q\ & ( (\display_clock:loopcount[11]~DUPLICATE_q\ & \display_clock:loopcount[10]~q\) ) ) # ( !\display_clock:loopcount[8]~q\ & ( (\display_clock:loopcount[9]~q\ & 
-- (\display_clock:loopcount[11]~DUPLICATE_q\ & \display_clock:loopcount[10]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101000000000000010100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[9]~q\,
	datac => \ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\,
	datad => \ALT_INV_display_clock:loopcount[10]~q\,
	dataf => \ALT_INV_display_clock:loopcount[8]~q\,
	combout => \LessThan0~2_combout\);

-- Location: FF_X80_Y16_N7
\display_clock:loopcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[2]~q\);

-- Location: LABCELL_X80_Y16_N54
\LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ( \display_clock:loopcount[1]~q\ & ( \display_clock:loopcount[5]~q\ & ( (\display_clock:loopcount[2]~q\ & (\display_clock:loopcount[3]~q\ & (\display_clock:loopcount[0]~q\ & \display_clock:loopcount[4]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[2]~q\,
	datab => \ALT_INV_display_clock:loopcount[3]~q\,
	datac => \ALT_INV_display_clock:loopcount[0]~q\,
	datad => \ALT_INV_display_clock:loopcount[4]~q\,
	datae => \ALT_INV_display_clock:loopcount[1]~q\,
	dataf => \ALT_INV_display_clock:loopcount[5]~q\,
	combout => \LessThan0~0_combout\);

-- Location: FF_X80_Y16_N46
\display_clock:loopcount[15]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~69_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[15]~DUPLICATE_q\);

-- Location: FF_X80_Y16_N37
\display_clock:loopcount[12]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~57_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[12]~DUPLICATE_q\);

-- Location: LABCELL_X81_Y16_N0
\LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = ( !\display_clock:loopcount[14]~q\ & ( !\display_clock:loopcount[13]~q\ & ( (!\display_clock:loopcount[15]~DUPLICATE_q\ & !\display_clock:loopcount[12]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[15]~DUPLICATE_q\,
	datac => \ALT_INV_display_clock:loopcount[12]~DUPLICATE_q\,
	datae => \ALT_INV_display_clock:loopcount[14]~q\,
	dataf => \ALT_INV_display_clock:loopcount[13]~q\,
	combout => \LessThan0~3_combout\);

-- Location: FF_X80_Y16_N19
\display_clock:loopcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[6]~q\);

-- Location: LABCELL_X81_Y16_N24
\LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = ( !\display_clock:loopcount[6]~q\ & ( (!\display_clock:loopcount[9]~q\ & !\display_clock:loopcount[7]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000101000001010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[9]~q\,
	datac => \ALT_INV_display_clock:loopcount[7]~q\,
	dataf => \ALT_INV_display_clock:loopcount[6]~q\,
	combout => \LessThan0~1_combout\);

-- Location: LABCELL_X81_Y16_N6
\LessThan0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~4_combout\ = ( \LessThan0~3_combout\ & ( \LessThan0~1_combout\ & ( (\display_clock:loopcount[17]~q\ & (\display_clock:loopcount[16]~q\ & (\LessThan0~2_combout\ & \LessThan0~0_combout\))) ) ) ) # ( !\LessThan0~3_combout\ & ( 
-- \LessThan0~1_combout\ & ( (\display_clock:loopcount[17]~q\ & \display_clock:loopcount[16]~q\) ) ) ) # ( \LessThan0~3_combout\ & ( !\LessThan0~1_combout\ & ( (\display_clock:loopcount[17]~q\ & (\display_clock:loopcount[16]~q\ & \LessThan0~2_combout\)) ) ) 
-- ) # ( !\LessThan0~3_combout\ & ( !\LessThan0~1_combout\ & ( (\display_clock:loopcount[17]~q\ & \display_clock:loopcount[16]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000000010000000100010001000100010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[17]~q\,
	datab => \ALT_INV_display_clock:loopcount[16]~q\,
	datac => \ALT_INV_LessThan0~2_combout\,
	datad => \ALT_INV_LessThan0~0_combout\,
	datae => \ALT_INV_LessThan0~3_combout\,
	dataf => \ALT_INV_LessThan0~1_combout\,
	combout => \LessThan0~4_combout\);

-- Location: FF_X81_Y16_N50
\display_clock:switchcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~3_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[2]~q\);

-- Location: LABCELL_X81_Y16_N21
\LessThan1~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~2_combout\ = ( \display_clock:switchcount[2]~q\ & ( (!\display_clock:switchcount[3]~q\ & \SW[3]~input_o\) ) ) # ( !\display_clock:switchcount[2]~q\ & ( (!\SW[2]~input_o\ & (!\display_clock:switchcount[3]~q\ & \SW[3]~input_o\)) # 
-- (\SW[2]~input_o\ & ((!\display_clock:switchcount[3]~q\) # (\SW[3]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000011110101010100001111010100000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[2]~input_o\,
	datac => \ALT_INV_display_clock:switchcount[3]~q\,
	datad => \ALT_INV_SW[3]~input_o\,
	dataf => \ALT_INV_display_clock:switchcount[2]~q\,
	combout => \LessThan1~2_combout\);

-- Location: LABCELL_X81_Y16_N45
\switchcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~1_combout\ = ( !\display_clock:switchcount[0]~q\ & ( \LessThan1~0_combout\ & ( (\LessThan1~1_combout\) # (\LessThan1~2_combout\) ) ) ) # ( !\display_clock:switchcount[0]~q\ & ( !\LessThan1~0_combout\ & ( \LessThan1~2_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101000000000000000001011111010111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~2_combout\,
	datac => \ALT_INV_LessThan1~1_combout\,
	datae => \ALT_INV_display_clock:switchcount[0]~q\,
	dataf => \ALT_INV_LessThan1~0_combout\,
	combout => \switchcount~1_combout\);

-- Location: FF_X81_Y16_N47
\display_clock:switchcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~1_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[0]~q\);

-- Location: LABCELL_X81_Y16_N51
\Add0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = ( \display_clock:switchcount[0]~q\ & ( \display_clock:switchcount[1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_display_clock:switchcount[1]~q\,
	dataf => \ALT_INV_display_clock:switchcount[0]~q\,
	combout => \Add0~0_combout\);

-- Location: LABCELL_X81_Y16_N12
\switchcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~2_combout\ = ( \display_clock:switchcount[3]~q\ & ( \display_clock:switchcount[2]~q\ & ( (\SW[3]~input_o\ & (!\Add0~0_combout\ & (\SW[2]~input_o\ & \LessThan1~0_combout\))) ) ) ) # ( !\display_clock:switchcount[3]~q\ & ( 
-- \display_clock:switchcount[2]~q\ & ( (\Add0~0_combout\ & (((\SW[2]~input_o\ & \LessThan1~0_combout\)) # (\SW[3]~input_o\))) ) ) ) # ( \display_clock:switchcount[3]~q\ & ( !\display_clock:switchcount[2]~q\ & ( (\SW[3]~input_o\ & ((\LessThan1~0_combout\) # 
-- (\SW[2]~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001010101010100010001000100110000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[3]~input_o\,
	datab => \ALT_INV_Add0~0_combout\,
	datac => \ALT_INV_SW[2]~input_o\,
	datad => \ALT_INV_LessThan1~0_combout\,
	datae => \ALT_INV_display_clock:switchcount[3]~q\,
	dataf => \ALT_INV_display_clock:switchcount[2]~q\,
	combout => \switchcount~2_combout\);

-- Location: FF_X81_Y16_N14
\display_clock:switchcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~2_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[3]~q\);

-- Location: LABCELL_X81_Y16_N57
\LessThan1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~1_combout\ = ( \SW[3]~input_o\ & ( \display_clock:switchcount[2]~q\ & ( (\SW[2]~input_o\ & \display_clock:switchcount[3]~q\) ) ) ) # ( !\SW[3]~input_o\ & ( \display_clock:switchcount[2]~q\ & ( (\SW[2]~input_o\ & 
-- !\display_clock:switchcount[3]~q\) ) ) ) # ( \SW[3]~input_o\ & ( !\display_clock:switchcount[2]~q\ & ( (!\SW[2]~input_o\ & \display_clock:switchcount[3]~q\) ) ) ) # ( !\SW[3]~input_o\ & ( !\display_clock:switchcount[2]~q\ & ( (!\SW[2]~input_o\ & 
-- !\display_clock:switchcount[3]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000000010100000101001010000010100000000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[2]~input_o\,
	datac => \ALT_INV_display_clock:switchcount[3]~q\,
	datae => \ALT_INV_SW[3]~input_o\,
	dataf => \ALT_INV_display_clock:switchcount[2]~q\,
	combout => \LessThan1~1_combout\);

-- Location: LABCELL_X81_Y16_N36
\switchcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~0_combout\ = ( !\display_clock:switchcount[1]~q\ & ( \display_clock:switchcount[0]~q\ & ( ((\LessThan1~0_combout\ & \LessThan1~1_combout\)) # (\LessThan1~2_combout\) ) ) ) # ( \display_clock:switchcount[1]~q\ & ( 
-- !\display_clock:switchcount[0]~q\ & ( ((\LessThan1~0_combout\ & \LessThan1~1_combout\)) # (\LessThan1~2_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000111110001111100011111000111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~0_combout\,
	datab => \ALT_INV_LessThan1~1_combout\,
	datac => \ALT_INV_LessThan1~2_combout\,
	datae => \ALT_INV_display_clock:switchcount[1]~q\,
	dataf => \ALT_INV_display_clock:switchcount[0]~q\,
	combout => \switchcount~0_combout\);

-- Location: FF_X81_Y16_N38
\display_clock:switchcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~0_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \LessThan0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[1]~q\);

-- Location: LABCELL_X81_Y16_N18
\LessThan1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = ( \display_clock:switchcount[0]~q\ & ( (\SW[1]~input_o\ & !\display_clock:switchcount[1]~q\) ) ) # ( !\display_clock:switchcount[0]~q\ & ( (!\SW[1]~input_o\ & (\SW[0]~input_o\ & !\display_clock:switchcount[1]~q\)) # 
-- (\SW[1]~input_o\ & ((!\display_clock:switchcount[1]~q\) # (\SW[0]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111100000011001111110000001100110011000000000011001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW[1]~input_o\,
	datac => \ALT_INV_SW[0]~input_o\,
	datad => \ALT_INV_display_clock:switchcount[1]~q\,
	dataf => \ALT_INV_display_clock:switchcount[0]~q\,
	combout => \LessThan1~0_combout\);

-- Location: LABCELL_X81_Y16_N30
\slow_clock~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \slow_clock~0_combout\ = ( \slow_clock~q\ & ( \LessThan0~4_combout\ & ( ((\LessThan1~0_combout\ & \LessThan1~1_combout\)) # (\LessThan1~2_combout\) ) ) ) # ( !\slow_clock~q\ & ( \LessThan0~4_combout\ & ( (!\LessThan1~2_combout\ & ((!\LessThan1~0_combout\) 
-- # (!\LessThan1~1_combout\))) ) ) ) # ( \slow_clock~q\ & ( !\LessThan0~4_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111100000111000000001111100011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~0_combout\,
	datab => \ALT_INV_LessThan1~1_combout\,
	datac => \ALT_INV_LessThan1~2_combout\,
	datae => \ALT_INV_slow_clock~q\,
	dataf => \ALT_INV_LessThan0~4_combout\,
	combout => \slow_clock~0_combout\);

-- Location: FF_X81_Y16_N32
slow_clock : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \slow_clock~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \slow_clock~q\);

-- Location: FF_X72_Y5_N1
\SV.update2~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update1~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update2~DUPLICATE_q\);

-- Location: FF_X73_Y6_N59
\SV.draw1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update2~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.draw1~q\);

-- Location: FF_X73_Y6_N35
\SV.draw2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.draw1~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.draw2~q\);

-- Location: LABCELL_X73_Y6_N33
\Selector27~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector27~0_combout\ = ( \slow_clock~q\ & ( (!\SV.sync1~q\ & !\SV.draw2~q\) ) ) # ( !\slow_clock~q\ & ( !\SV.draw2~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SV.sync1~q\,
	datad => \ALT_INV_SV.draw2~q\,
	dataf => \ALT_INV_slow_clock~q\,
	combout => \Selector27~0_combout\);

-- Location: LABCELL_X73_Y5_N0
\Add2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~1_sumout\ = SUM(( x(0) ) + ( VCC ) + ( !VCC ))
-- \Add2~2\ = CARRY(( x(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_x(0),
	cin => GND,
	sumout => \Add2~1_sumout\,
	cout => \Add2~2\);

-- Location: LABCELL_X74_Y5_N0
\Add6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~1_sumout\ = SUM(( !BALLx(0) ) + ( VCC ) + ( !VCC ))
-- \Add6~2\ = CARRY(( !BALLx(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_BALLx(0),
	cin => GND,
	sumout => \Add6~1_sumout\,
	cout => \Add6~2\);

-- Location: LABCELL_X74_Y5_N57
\BALLx[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[0]~0_combout\ = !\Add6~1_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add6~1_sumout\,
	combout => \BALLx[0]~0_combout\);

-- Location: FF_X74_Y5_N58
\BALLx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLx[0]~0_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(0));

-- Location: LABCELL_X73_Y5_N39
\BALLx[0]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[0]~_wirecell_combout\ = ( !BALLx(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_BALLx(0),
	combout => \BALLx[0]~_wirecell_combout\);

-- Location: LABCELL_X74_Y6_N33
\vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\ = ( y(6) & ( y(5) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_y(5),
	dataf => ALT_INV_y(6),
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\);

-- Location: LABCELL_X73_Y5_N15
\Add2~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~21_sumout\ = SUM(( x(5) ) + ( GND ) + ( \Add2~18\ ))
-- \Add2~22\ = CARRY(( x(5) ) + ( GND ) + ( \Add2~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_x(5),
	cin => \Add2~18\,
	sumout => \Add2~21_sumout\,
	cout => \Add2~22\);

-- Location: LABCELL_X73_Y5_N18
\Add2~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~25_sumout\ = SUM(( x(6) ) + ( GND ) + ( \Add2~22\ ))
-- \Add2~26\ = CARRY(( x(6) ) + ( GND ) + ( \Add2~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_x(6),
	cin => \Add2~22\,
	sumout => \Add2~25_sumout\,
	cout => \Add2~26\);

-- Location: LABCELL_X71_Y5_N30
\Add7~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~9_sumout\ = SUM(( !\BALLy[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))
-- \Add7~10\ = CARRY(( !\BALLy[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_BALLy[0]~DUPLICATE_q\,
	cin => GND,
	sumout => \Add7~9_sumout\,
	cout => \Add7~10\);

-- Location: LABCELL_X71_Y5_N33
\Add7~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~13_sumout\ = SUM(( !\BALLy[1]~DUPLICATE_q\ ) + ( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( \Add7~10\ ))
-- \Add7~14\ = CARRY(( !\BALLy[1]~DUPLICATE_q\ ) + ( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( \Add7~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101000001010000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datac => \ALT_INV_dir.ur~q\,
	datad => \ALT_INV_BALLy[1]~DUPLICATE_q\,
	cin => \Add7~10\,
	sumout => \Add7~13_sumout\,
	cout => \Add7~14\);

-- Location: LABCELL_X71_Y5_N3
\BALLy[1]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[1]~3_combout\ = !\Add7~13_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add7~13_sumout\,
	combout => \BALLy[1]~3_combout\);

-- Location: FF_X71_Y5_N5
\BALLy[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLy[1]~3_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BALLy[1]~DUPLICATE_q\);

-- Location: LABCELL_X71_Y5_N36
\Add7~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~17_sumout\ = SUM(( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLy(2) ) + ( \Add7~14\ ))
-- \Add7~18\ = CARRY(( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLy(2) ) + ( \Add7~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_dir.ul~DUPLICATE_q\,
	datad => \ALT_INV_dir.ur~q\,
	dataf => ALT_INV_BALLy(2),
	cin => \Add7~14\,
	sumout => \Add7~17_sumout\,
	cout => \Add7~18\);

-- Location: LABCELL_X71_Y5_N18
\BALLy[2]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[2]~4_combout\ = !\Add7~17_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add7~17_sumout\,
	combout => \BALLy[2]~4_combout\);

-- Location: FF_X71_Y5_N19
\BALLy[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLy[2]~4_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(2));

-- Location: LABCELL_X71_Y5_N39
\Add7~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~21_sumout\ = SUM(( !BALLy(3) ) + ( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( \Add7~18\ ))
-- \Add7~22\ = CARRY(( !BALLy(3) ) + ( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( \Add7~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101000001010000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datac => \ALT_INV_dir.ur~q\,
	datad => ALT_INV_BALLy(3),
	cin => \Add7~18\,
	sumout => \Add7~21_sumout\,
	cout => \Add7~22\);

-- Location: LABCELL_X71_Y5_N42
\Add7~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~25_sumout\ = SUM(( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLy(4) ) + ( \Add7~22\ ))
-- \Add7~26\ = CARRY(( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLy(4) ) + ( \Add7~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datac => ALT_INV_BALLy(4),
	datad => \ALT_INV_dir.ur~q\,
	cin => \Add7~22\,
	sumout => \Add7~25_sumout\,
	cout => \Add7~26\);

-- Location: LABCELL_X71_Y5_N9
\BALLy[4]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[4]~6_combout\ = ( !\Add7~25_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add7~25_sumout\,
	combout => \BALLy[4]~6_combout\);

-- Location: FF_X71_Y5_N10
\BALLy[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLy[4]~6_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(4));

-- Location: LABCELL_X71_Y5_N45
\Add7~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~5_sumout\ = SUM(( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLy(5) ) + ( \Add7~26\ ))
-- \Add7~6\ = CARRY(( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLy(5) ) + ( \Add7~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datad => \ALT_INV_dir.ur~q\,
	dataf => ALT_INV_BALLy(5),
	cin => \Add7~26\,
	sumout => \Add7~5_sumout\,
	cout => \Add7~6\);

-- Location: LABCELL_X71_Y5_N6
\BALLy[5]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[5]~1_combout\ = !\Add7~5_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add7~5_sumout\,
	combout => \BALLy[5]~1_combout\);

-- Location: FF_X71_Y5_N8
\BALLy[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLy[5]~1_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(5));

-- Location: LABCELL_X71_Y5_N48
\Add7~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~1_sumout\ = SUM(( (\dir.ur~q\) # (\dir.ul~DUPLICATE_q\) ) + ( !\BALLy[6]~DUPLICATE_q\ ) + ( \Add7~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datac => \ALT_INV_BALLy[6]~DUPLICATE_q\,
	datad => \ALT_INV_dir.ur~q\,
	cin => \Add7~6\,
	sumout => \Add7~1_sumout\);

-- Location: LABCELL_X71_Y5_N0
\BALLy[6]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[6]~0_combout\ = !\Add7~1_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add7~1_sumout\,
	combout => \BALLy[6]~0_combout\);

-- Location: FF_X71_Y5_N2
\BALLy[6]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLy[6]~0_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BALLy[6]~DUPLICATE_q\);

-- Location: LABCELL_X71_Y5_N57
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( BALLy(2) & ( (BALLy(3) & (BALLy(4) & (BALLy(5) & \BALLy[6]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_BALLy(3),
	datab => ALT_INV_BALLy(4),
	datac => ALT_INV_BALLy(5),
	datad => \ALT_INV_BALLy[6]~DUPLICATE_q\,
	dataf => ALT_INV_BALLy(2),
	combout => \Equal1~0_combout\);

-- Location: LABCELL_X71_Y5_N24
\dir~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir~12_combout\ = ( \Equal1~0_combout\ & ( (\dir.ul~DUPLICATE_q\ & ((!\BALLy[1]~DUPLICATE_q\) # (!\BALLy[0]~DUPLICATE_q\))) ) ) # ( !\Equal1~0_combout\ & ( \dir.ul~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001110000011100000111000001110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_BALLy[1]~DUPLICATE_q\,
	datab => \ALT_INV_BALLy[0]~DUPLICATE_q\,
	datac => \ALT_INV_dir.ul~DUPLICATE_q\,
	dataf => \ALT_INV_Equal1~0_combout\,
	combout => \dir~12_combout\);

-- Location: FF_X72_Y5_N2
\SV.update2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update1~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update2~q\);

-- Location: FF_X72_Y5_N22
\dir.dl~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \dir.dl~2_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.dl~DUPLICATE_q\);

-- Location: LABCELL_X74_Y5_N3
\Add6~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~5_sumout\ = SUM(( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLx(1) ) + ( \Add6~2\ ))
-- \Add6~6\ = CARRY(( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLx(1) ) + ( \Add6~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011001100000000000000000101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datab => ALT_INV_BALLx(1),
	datac => \ALT_INV_dir.dl~DUPLICATE_q\,
	cin => \Add6~2\,
	sumout => \Add6~5_sumout\,
	cout => \Add6~6\);

-- Location: LABCELL_X74_Y5_N30
\BALLx[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[1]~1_combout\ = !\Add6~5_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add6~5_sumout\,
	combout => \BALLx[1]~1_combout\);

-- Location: FF_X74_Y5_N32
\BALLx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLx[1]~1_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(1));

-- Location: LABCELL_X74_Y5_N6
\Add6~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~9_sumout\ = SUM(( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLx(2) ) + ( \Add6~6\ ))
-- \Add6~10\ = CARRY(( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLx(2) ) + ( \Add6~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datad => \ALT_INV_dir.dl~DUPLICATE_q\,
	dataf => ALT_INV_BALLx(2),
	cin => \Add6~6\,
	sumout => \Add6~9_sumout\,
	cout => \Add6~10\);

-- Location: LABCELL_X74_Y5_N39
\BALLx[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[2]~2_combout\ = ( !\Add6~9_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add6~9_sumout\,
	combout => \BALLx[2]~2_combout\);

-- Location: FF_X74_Y5_N41
\BALLx[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLx[2]~2_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(2));

-- Location: LABCELL_X74_Y5_N9
\Add6~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~13_sumout\ = SUM(( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLx(3) ) + ( \Add6~10\ ))
-- \Add6~14\ = CARRY(( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLx(3) ) + ( \Add6~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datac => ALT_INV_BALLx(3),
	datad => \ALT_INV_dir.dl~DUPLICATE_q\,
	cin => \Add6~10\,
	sumout => \Add6~13_sumout\,
	cout => \Add6~14\);

-- Location: LABCELL_X74_Y5_N42
\BALLx[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[3]~3_combout\ = ( !\Add6~13_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add6~13_sumout\,
	combout => \BALLx[3]~3_combout\);

-- Location: FF_X74_Y5_N44
\BALLx[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLx[3]~3_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(3));

-- Location: LABCELL_X74_Y5_N12
\Add6~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~17_sumout\ = SUM(( !BALLx(4) ) + ( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( \Add6~14\ ))
-- \Add6~18\ = CARRY(( !BALLx(4) ) + ( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( \Add6~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000100010001000100000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datab => \ALT_INV_dir.dl~DUPLICATE_q\,
	datad => ALT_INV_BALLx(4),
	cin => \Add6~14\,
	sumout => \Add6~17_sumout\,
	cout => \Add6~18\);

-- Location: LABCELL_X74_Y5_N45
\BALLx[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[4]~4_combout\ = !\Add6~17_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add6~17_sumout\,
	combout => \BALLx[4]~4_combout\);

-- Location: FF_X74_Y5_N47
\BALLx[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLx[4]~4_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(4));

-- Location: LABCELL_X74_Y5_N15
\Add6~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~21_sumout\ = SUM(( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLx(5) ) + ( \Add6~18\ ))
-- \Add6~22\ = CARRY(( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLx(5) ) + ( \Add6~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datab => \ALT_INV_dir.dl~DUPLICATE_q\,
	datac => ALT_INV_BALLx(5),
	cin => \Add6~18\,
	sumout => \Add6~21_sumout\,
	cout => \Add6~22\);

-- Location: LABCELL_X74_Y5_N33
\BALLx[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[5]~5_combout\ = ( !\Add6~21_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add6~21_sumout\,
	combout => \BALLx[5]~5_combout\);

-- Location: FF_X74_Y5_N34
\BALLx[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLx[5]~5_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(5));

-- Location: LABCELL_X74_Y5_N18
\Add6~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~25_sumout\ = SUM(( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLx(6) ) + ( \Add6~22\ ))
-- \Add6~26\ = CARRY(( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( !BALLx(6) ) + ( \Add6~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datac => ALT_INV_BALLx(6),
	datad => \ALT_INV_dir.dl~DUPLICATE_q\,
	cin => \Add6~22\,
	sumout => \Add6~25_sumout\,
	cout => \Add6~26\);

-- Location: LABCELL_X74_Y5_N21
\Add6~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~29_sumout\ = SUM(( !BALLx(7) ) + ( (\dir.dl~DUPLICATE_q\) # (\dir.ul~DUPLICATE_q\) ) + ( \Add6~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101000001010000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~DUPLICATE_q\,
	datac => \ALT_INV_dir.dl~DUPLICATE_q\,
	datad => ALT_INV_BALLx(7),
	cin => \Add6~26\,
	sumout => \Add6~29_sumout\);

-- Location: LABCELL_X74_Y5_N54
\BALLx[7]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[7]~7_combout\ = !\Add6~29_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add6~29_sumout\,
	combout => \BALLx[7]~7_combout\);

-- Location: FF_X74_Y5_N56
\BALLx[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLx[7]~7_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(7));

-- Location: LABCELL_X74_Y5_N48
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( BALLx(3) & ( (BALLx(7) & (BALLx(2) & BALLx(4))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000100010000000000010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_BALLx(7),
	datab => ALT_INV_BALLx(2),
	datad => ALT_INV_BALLx(4),
	dataf => ALT_INV_BALLx(3),
	combout => \Equal0~0_combout\);

-- Location: LABCELL_X74_Y5_N24
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( BALLx(1) & ( (BALLx(0) & (BALLx(5) & (\Equal0~0_combout\ & BALLx(6)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_BALLx(0),
	datab => ALT_INV_BALLx(5),
	datac => \ALT_INV_Equal0~0_combout\,
	datad => ALT_INV_BALLx(6),
	dataf => ALT_INV_BALLx(1),
	combout => \Equal0~1_combout\);

-- Location: LABCELL_X74_Y5_N51
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = ( !BALLx(3) & ( (!BALLx(7) & (!BALLx(2) & !BALLx(4))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_BALLx(7),
	datac => ALT_INV_BALLx(2),
	datad => ALT_INV_BALLx(4),
	dataf => ALT_INV_BALLx(3),
	combout => \Equal2~0_combout\);

-- Location: LABCELL_X74_Y5_N27
\Equal2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = ( \Equal2~0_combout\ & ( (!BALLx(0) & (BALLx(5) & (!BALLx(1) & BALLx(6)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000001000000000000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_BALLx(0),
	datab => ALT_INV_BALLx(5),
	datac => ALT_INV_BALLx(1),
	datad => ALT_INV_BALLx(6),
	dataf => \ALT_INV_Equal2~0_combout\,
	combout => \Equal2~1_combout\);

-- Location: LABCELL_X71_Y5_N27
\dir~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir~11_combout\ = (\dir.dl~DUPLICATE_q\ & (((!\Equal3~0_combout\) # (\BALLy[0]~DUPLICATE_q\)) # (\BALLy[1]~DUPLICATE_q\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000111000011110000011100001111000001110000111100000111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_BALLy[1]~DUPLICATE_q\,
	datab => \ALT_INV_BALLy[0]~DUPLICATE_q\,
	datac => \ALT_INV_dir.dl~DUPLICATE_q\,
	datad => \ALT_INV_Equal3~0_combout\,
	combout => \dir~11_combout\);

-- Location: FF_X71_Y5_N4
\BALLy[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLy[1]~3_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(1));

-- Location: MLABCELL_X72_Y5_N54
\dir.dr~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir.dr~1_combout\ = ( \Equal0~1_combout\ & ( \Equal3~1_combout\ & ( ((\Equal2~1_combout\ & ((!\dir.dr~DUPLICATE_q\) # (\dir.ur~q\)))) # (\dir.dl~q\) ) ) ) # ( !\Equal0~1_combout\ & ( \Equal3~1_combout\ & ( \Equal2~1_combout\ ) ) ) # ( \Equal0~1_combout\ 
-- & ( !\Equal3~1_combout\ & ( (\Equal2~1_combout\ & ((!\dir.dr~DUPLICATE_q\) # ((!\dir.dl~q\ & \dir.ur~q\)))) ) ) ) # ( !\Equal0~1_combout\ & ( !\Equal3~1_combout\ & ( \Equal2~1_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010001000101010001010101010101010100111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~1_combout\,
	datab => \ALT_INV_dir.dr~DUPLICATE_q\,
	datac => \ALT_INV_dir.dl~q\,
	datad => \ALT_INV_dir.ur~q\,
	datae => \ALT_INV_Equal0~1_combout\,
	dataf => \ALT_INV_Equal3~1_combout\,
	combout => \dir.dr~1_combout\);

-- Location: MLABCELL_X72_Y5_N36
\Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = ( BALLy(1) & ( (BALLy(0) & \Equal1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_BALLy(0),
	datad => \ALT_INV_Equal1~0_combout\,
	dataf => ALT_INV_BALLy(1),
	combout => \Equal1~1_combout\);

-- Location: MLABCELL_X72_Y5_N39
\dir.dr~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir.dr~0_combout\ = ( \dir.ul~q\ & ( (!\dir.ur~q\ & ((!\Equal0~1_combout\) # ((!\Equal1~1_combout\ & !\dir.dl~q\)))) ) ) # ( !\dir.ul~q\ & ( (!\dir.ur~q\ & ((!\Equal0~1_combout\) # (!\dir.dl~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011000000110011001100000011001000110000001100100011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal1~1_combout\,
	datab => \ALT_INV_dir.ur~q\,
	datac => \ALT_INV_Equal0~1_combout\,
	datad => \ALT_INV_dir.dl~q\,
	dataf => \ALT_INV_dir.ul~q\,
	combout => \dir.dr~0_combout\);

-- Location: MLABCELL_X72_Y5_N12
\dir~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir~16_combout\ = ( \dir.dr~DUPLICATE_q\ & ( (!\Equal0~1_combout\ & (!\Equal3~1_combout\ & \dir.dl~q\)) ) ) # ( !\dir.dr~DUPLICATE_q\ & ( (!\Equal3~1_combout\ & ((!\Equal2~1_combout\) # ((!\Equal0~1_combout\ & \dir.dl~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000011100000101000001110000000000000110000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~1_combout\,
	datab => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_Equal3~1_combout\,
	datad => \ALT_INV_dir.dl~q\,
	dataf => \ALT_INV_dir.dr~DUPLICATE_q\,
	combout => \dir~16_combout\);

-- Location: FF_X72_Y5_N26
\dir.dr\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \dir.dr~2_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.dr~q\);

-- Location: MLABCELL_X72_Y5_N15
\dir~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir~15_combout\ = ( \dir.ul~q\ & ( (!\Equal1~1_combout\ & ((!\Equal0~1_combout\) # ((!\Equal2~1_combout\ & \dir.ur~q\)))) ) ) # ( !\dir.ul~q\ & ( (!\Equal2~1_combout\ & (\dir.ur~q\ & !\Equal1~1_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000000000000010100000000011001110000000001100111000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~1_combout\,
	datab => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_dir.ur~q\,
	datad => \ALT_INV_Equal1~1_combout\,
	dataf => \ALT_INV_dir.ul~q\,
	combout => \dir~15_combout\);

-- Location: MLABCELL_X72_Y5_N24
\dir.dr~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir.dr~2_combout\ = ( \dir.dr~q\ & ( \dir~15_combout\ ) ) # ( \dir.dr~q\ & ( !\dir~15_combout\ & ( (((!\SV.update2~q\) # (\dir~16_combout\)) # (\dir.dr~0_combout\)) # (\dir.dr~1_combout\) ) ) ) # ( !\dir.dr~q\ & ( !\dir~15_combout\ & ( (\SV.update2~q\ & 
-- (!\dir~16_combout\ & ((\dir.dr~0_combout\) # (\dir.dr~1_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000011100000000111101111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.dr~1_combout\,
	datab => \ALT_INV_dir.dr~0_combout\,
	datac => \ALT_INV_SV.update2~q\,
	datad => \ALT_INV_dir~16_combout\,
	datae => \ALT_INV_dir.dr~q\,
	dataf => \ALT_INV_dir~15_combout\,
	combout => \dir.dr~2_combout\);

-- Location: FF_X72_Y5_N25
\dir.dr~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \dir.dr~2_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.dr~DUPLICATE_q\);

-- Location: LABCELL_X73_Y5_N24
\dir~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir~10_combout\ = ( \Equal3~0_combout\ & ( \dir.dr~DUPLICATE_q\ & ( (!\dir.ur~q\) # ((BALLy(1) & (\Equal1~0_combout\ & BALLy(0)))) ) ) ) # ( !\Equal3~0_combout\ & ( \dir.dr~DUPLICATE_q\ & ( (!\dir.ur~q\) # ((BALLy(1) & (\Equal1~0_combout\ & BALLy(0)))) ) 
-- ) ) # ( \Equal3~0_combout\ & ( !\dir.dr~DUPLICATE_q\ & ( (!\dir.ur~q\ & (!BALLy(1) & !BALLy(0))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000100010000000000010101010101010111010101010101011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ur~q\,
	datab => ALT_INV_BALLy(1),
	datac => \ALT_INV_Equal1~0_combout\,
	datad => ALT_INV_BALLy(0),
	datae => \ALT_INV_Equal3~0_combout\,
	dataf => \ALT_INV_dir.dr~DUPLICATE_q\,
	combout => \dir~10_combout\);

-- Location: MLABCELL_X72_Y5_N3
\dir~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir~13_combout\ = ( \SV.update2~q\ & ( \dir~10_combout\ & ( ((!\dir~12_combout\ & !\dir~11_combout\)) # (\Equal0~1_combout\) ) ) ) # ( \SV.update2~q\ & ( !\dir~10_combout\ & ( (\Equal2~1_combout\ & (((!\dir~12_combout\ & !\dir~11_combout\)) # 
-- (\Equal0~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010000000101010100000000000000001100000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~1_combout\,
	datab => \ALT_INV_dir~12_combout\,
	datac => \ALT_INV_dir~11_combout\,
	datad => \ALT_INV_Equal0~1_combout\,
	datae => \ALT_INV_SV.update2~q\,
	dataf => \ALT_INV_dir~10_combout\,
	combout => \dir~13_combout\);

-- Location: FF_X72_Y5_N8
\dir.ul\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \dir~9_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \dir~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.ul~q\);

-- Location: LABCELL_X73_Y5_N30
\dir.dl~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir.dl~0_combout\ = ( \Equal3~0_combout\ & ( \dir.dr~DUPLICATE_q\ & ( (\dir.ur~q\ & (BALLy(1) & (\Equal1~0_combout\ & BALLy(0)))) ) ) ) # ( !\Equal3~0_combout\ & ( \dir.dr~DUPLICATE_q\ & ( (\dir.ur~q\ & (BALLy(1) & (\Equal1~0_combout\ & BALLy(0)))) ) ) ) 
-- # ( \Equal3~0_combout\ & ( !\dir.dr~DUPLICATE_q\ & ( (BALLy(0)) # (BALLy(1)) ) ) ) # ( !\Equal3~0_combout\ & ( !\dir.dr~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111001100111111111100000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ur~q\,
	datab => ALT_INV_BALLy(1),
	datac => \ALT_INV_Equal1~0_combout\,
	datad => ALT_INV_BALLy(0),
	datae => \ALT_INV_Equal3~0_combout\,
	dataf => \ALT_INV_dir.dr~DUPLICATE_q\,
	combout => \dir.dl~0_combout\);

-- Location: MLABCELL_X72_Y5_N48
\dir.dl~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir.dl~1_combout\ = ( \Equal2~1_combout\ & ( \dir.dr~DUPLICATE_q\ & ( ((!\Equal0~1_combout\ & (\dir.ul~q\ & !\dir.ur~q\))) # (\dir.dl~0_combout\) ) ) ) # ( !\Equal2~1_combout\ & ( \dir.dr~DUPLICATE_q\ & ( (!\Equal0~1_combout\ & (\dir.ul~q\ & 
-- !\dir.ur~q\)) ) ) ) # ( \Equal2~1_combout\ & ( !\dir.dr~DUPLICATE_q\ & ( \dir.dl~0_combout\ ) ) ) # ( !\Equal2~1_combout\ & ( !\dir.dr~DUPLICATE_q\ & ( (!\Equal0~1_combout\ & (\dir.ul~q\ & !\dir.ur~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000000000000011110000111100100010000000000010111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datab => \ALT_INV_dir.ul~q\,
	datac => \ALT_INV_dir.dl~0_combout\,
	datad => \ALT_INV_dir.ur~q\,
	datae => \ALT_INV_Equal2~1_combout\,
	dataf => \ALT_INV_dir.dr~DUPLICATE_q\,
	combout => \dir.dl~1_combout\);

-- Location: MLABCELL_X72_Y5_N21
\dir.dl~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir.dl~2_combout\ = ( \dir~16_combout\ & ( \dir.dl~q\ ) ) # ( !\dir~16_combout\ & ( (!\SV.update2~q\ & (((\dir.dl~q\)))) # (\SV.update2~q\ & ((!\dir~15_combout\ & (\dir.dl~1_combout\)) # (\dir~15_combout\ & ((\dir.dl~q\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000010111111000100001011111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.update2~q\,
	datab => \ALT_INV_dir.dl~1_combout\,
	datac => \ALT_INV_dir~15_combout\,
	datad => \ALT_INV_dir.dl~q\,
	dataf => \ALT_INV_dir~16_combout\,
	combout => \dir.dl~2_combout\);

-- Location: FF_X72_Y5_N23
\dir.dl\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \dir.dl~2_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.dl~q\);

-- Location: MLABCELL_X72_Y5_N42
\dir~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir~14_combout\ = ( \Equal2~1_combout\ & ( \dir.dr~DUPLICATE_q\ & ( (\Equal0~1_combout\ & ((!\dir.dl~q\ & ((\dir~12_combout\))) # (\dir.dl~q\ & (\Equal3~1_combout\)))) ) ) ) # ( !\Equal2~1_combout\ & ( \dir.dr~DUPLICATE_q\ & ( (\Equal0~1_combout\ & 
-- ((!\dir.dl~q\ & ((\dir~12_combout\))) # (\dir.dl~q\ & (\Equal3~1_combout\)))) ) ) ) # ( !\Equal2~1_combout\ & ( !\dir.dr~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000000000000001101010000000000110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal3~1_combout\,
	datab => \ALT_INV_dir~12_combout\,
	datac => \ALT_INV_dir.dl~q\,
	datad => \ALT_INV_Equal0~1_combout\,
	datae => \ALT_INV_Equal2~1_combout\,
	dataf => \ALT_INV_dir.dr~DUPLICATE_q\,
	combout => \dir~14_combout\);

-- Location: FF_X72_Y5_N44
\dir.ur\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \dir~14_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \dir~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.ur~q\);

-- Location: LABCELL_X71_Y5_N21
\BALLy[3]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[3]~5_combout\ = !\Add7~21_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add7~21_sumout\,
	combout => \BALLy[3]~5_combout\);

-- Location: FF_X71_Y5_N23
\BALLy[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLy[3]~5_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(3));

-- Location: LABCELL_X71_Y5_N54
\Equal3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~0_combout\ = ( !BALLy(2) & ( (BALLy(3) & (!BALLy(4) & (!\BALLy[6]~DUPLICATE_q\ & !BALLy(5)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000000000000010000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_BALLy(3),
	datab => ALT_INV_BALLy(4),
	datac => \ALT_INV_BALLy[6]~DUPLICATE_q\,
	datad => ALT_INV_BALLy(5),
	dataf => ALT_INV_BALLy(2),
	combout => \Equal3~0_combout\);

-- Location: MLABCELL_X72_Y5_N18
\Equal3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~1_combout\ = ( !BALLy(1) & ( (!BALLy(0) & \Equal3~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_BALLy(0),
	datad => \ALT_INV_Equal3~0_combout\,
	dataf => ALT_INV_BALLy(1),
	combout => \Equal3~1_combout\);

-- Location: MLABCELL_X72_Y5_N30
\dir~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir~8_combout\ = ( BALLy(0) & ( \dir.ur~q\ & ( (!\dir.dl~q\ & (\dir.dr~DUPLICATE_q\ & ((!BALLy(1)) # (!\Equal1~0_combout\)))) ) ) ) # ( !BALLy(0) & ( \dir.ur~q\ & ( (!\dir.dl~q\ & \dir.dr~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000101010100000000010101000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.dl~q\,
	datab => ALT_INV_BALLy(1),
	datac => \ALT_INV_Equal1~0_combout\,
	datad => \ALT_INV_dir.dr~DUPLICATE_q\,
	datae => ALT_INV_BALLy(0),
	dataf => \ALT_INV_dir.ur~q\,
	combout => \dir~8_combout\);

-- Location: MLABCELL_X72_Y5_N6
\dir~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \dir~9_combout\ = ( \Equal0~1_combout\ & ( \dir.dl~DUPLICATE_q\ & ( (\Equal2~1_combout\ & (((\Equal3~1_combout\ & !\dir.dr~q\)) # (\dir~8_combout\))) ) ) ) # ( !\Equal0~1_combout\ & ( \dir.dl~DUPLICATE_q\ & ( ((\Equal2~1_combout\ & ((\dir~8_combout\) # 
-- (\Equal3~1_combout\)))) # (\dir.dr~q\) ) ) ) # ( \Equal0~1_combout\ & ( !\dir.dl~DUPLICATE_q\ & ( (\Equal2~1_combout\ & (((\Equal3~1_combout\ & !\dir.dr~q\)) # (\dir~8_combout\))) ) ) ) # ( !\Equal0~1_combout\ & ( !\dir.dl~DUPLICATE_q\ & ( 
-- (\Equal2~1_combout\ & (((\Equal3~1_combout\ & !\dir.dr~q\)) # (\dir~8_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001110011000000000111001100001111011111110000000001110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal3~1_combout\,
	datab => \ALT_INV_dir~8_combout\,
	datac => \ALT_INV_dir.dr~q\,
	datad => \ALT_INV_Equal2~1_combout\,
	datae => \ALT_INV_Equal0~1_combout\,
	dataf => \ALT_INV_dir.dl~DUPLICATE_q\,
	combout => \dir~9_combout\);

-- Location: FF_X72_Y5_N7
\dir.ul~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \dir~9_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \dir~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.ul~DUPLICATE_q\);

-- Location: LABCELL_X74_Y5_N36
\BALLx[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[6]~6_combout\ = !\Add6~25_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add6~25_sumout\,
	combout => \BALLx[6]~6_combout\);

-- Location: FF_X74_Y5_N38
\BALLx[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLx[6]~6_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(6));

-- Location: LABCELL_X73_Y5_N36
\BALLx[6]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[6]~_wirecell_combout\ = !BALLx(6)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_BALLx(6),
	combout => \BALLx[6]~_wirecell_combout\);

-- Location: LABCELL_X73_Y6_N3
\WideOr16~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \WideOr16~0_combout\ = (\SV.draw1~q\) # (\SV.erase1~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111011101110111011101110111011101110111011101110111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.erase1~q\,
	datab => \ALT_INV_SV.draw1~q\,
	combout => \WideOr16~0_combout\);

-- Location: LABCELL_X73_Y6_N24
\x[5]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \x[5]~1_combout\ = ( \SV.erase1~q\ & ( (!\SV.clean2~q\) # (\LessThan2~0_combout\) ) ) # ( !\SV.erase1~q\ & ( (!\SV.clean2~q\ & (((\SV.clean1~q\) # (\SV.draw1~q\)))) # (\SV.clean2~q\ & (\LessThan2~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011010111110101001101011111010111110101111101011111010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan2~0_combout\,
	datab => \ALT_INV_SV.draw1~q\,
	datac => \ALT_INV_SV.clean2~q\,
	datad => \ALT_INV_SV.clean1~q\,
	dataf => \ALT_INV_SV.erase1~q\,
	combout => \x[5]~1_combout\);

-- Location: FF_X73_Y5_N19
\x[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add2~25_sumout\,
	asdata => \BALLx[6]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \x[5]~0_combout\,
	sload => \WideOr16~0_combout\,
	ena => \x[5]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(6));

-- Location: LABCELL_X73_Y5_N21
\Add2~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~29_sumout\ = SUM(( x(7) ) + ( GND ) + ( \Add2~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_x(7),
	cin => \Add2~26\,
	sumout => \Add2~29_sumout\);

-- Location: LABCELL_X73_Y5_N54
\BALLx[7]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[7]~_wirecell_combout\ = !BALLx(7)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_BALLx(7),
	combout => \BALLx[7]~_wirecell_combout\);

-- Location: FF_X73_Y5_N23
\x[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add2~29_sumout\,
	asdata => \BALLx[7]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \x[5]~0_combout\,
	sload => \WideOr16~0_combout\,
	ena => \x[5]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(7));

-- Location: LABCELL_X73_Y6_N27
\LessThan2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~0_combout\ = ( x(5) & ( x(7) ) ) # ( !x(5) & ( (x(7) & x(6)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_x(7),
	datad => ALT_INV_x(6),
	dataf => ALT_INV_x(5),
	combout => \LessThan2~0_combout\);

-- Location: LABCELL_X73_Y6_N54
\Selector23~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector23~0_combout\ = ( \SV.clean2~q\ & ( y(4) & ( (\LessThan2~0_combout\ & ((!\SV.clean3~DUPLICATE_q\) # ((\vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\ & y(3))))) ) ) ) # ( !\SV.clean2~q\ & ( y(4) & ( 
-- (!\SV.clean3~DUPLICATE_q\) # ((\vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\ & y(3))) ) ) ) # ( \SV.clean2~q\ & ( !y(4) & ( (!\SV.clean3~DUPLICATE_q\ & \LessThan2~0_combout\) ) ) ) # ( !\SV.clean2~q\ & ( !y(4) & ( 
-- !\SV.clean3~DUPLICATE_q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100000011000000110011001100110111010000110000001101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|ALT_INV_w_anode224w[2]~0_combout\,
	datab => \ALT_INV_SV.clean3~DUPLICATE_q\,
	datac => \ALT_INV_LessThan2~0_combout\,
	datad => ALT_INV_y(3),
	datae => \ALT_INV_SV.clean2~q\,
	dataf => ALT_INV_y(4),
	combout => \Selector23~0_combout\);

-- Location: FF_X73_Y6_N56
\SV.clean0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector23~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.clean0~q\);

-- Location: LABCELL_X73_Y6_N45
\SV.clean1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \SV.clean1~0_combout\ = ( !\SV.clean0~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_SV.clean0~q\,
	combout => \SV.clean1~0_combout\);

-- Location: FF_X73_Y6_N46
\SV.clean1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \SV.clean1~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.clean1~q\);

-- Location: FF_X73_Y6_N38
\SV.clean2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.clean1~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.clean2~q\);

-- Location: LABCELL_X73_Y6_N0
\x[5]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \x[5]~0_combout\ = (!\SV.erase1~q\ & (!\SV.draw1~q\ & \SV.clean2~q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000000010000000100000001000000010000000100000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.erase1~q\,
	datab => \ALT_INV_SV.draw1~q\,
	datac => \ALT_INV_SV.clean2~q\,
	combout => \x[5]~0_combout\);

-- Location: FF_X73_Y5_N1
\x[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add2~1_sumout\,
	asdata => \BALLx[0]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \x[5]~0_combout\,
	sload => \WideOr16~0_combout\,
	ena => \x[5]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(0));

-- Location: LABCELL_X73_Y5_N3
\Add2~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~5_sumout\ = SUM(( x(1) ) + ( GND ) + ( \Add2~2\ ))
-- \Add2~6\ = CARRY(( x(1) ) + ( GND ) + ( \Add2~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_x(1),
	cin => \Add2~2\,
	sumout => \Add2~5_sumout\,
	cout => \Add2~6\);

-- Location: LABCELL_X73_Y5_N42
\BALLx[1]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[1]~_wirecell_combout\ = ( !BALLx(1) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_BALLx(1),
	combout => \BALLx[1]~_wirecell_combout\);

-- Location: FF_X73_Y5_N4
\x[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add2~5_sumout\,
	asdata => \BALLx[1]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \x[5]~0_combout\,
	sload => \WideOr16~0_combout\,
	ena => \x[5]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(1));

-- Location: LABCELL_X73_Y5_N6
\Add2~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~9_sumout\ = SUM(( x(2) ) + ( GND ) + ( \Add2~6\ ))
-- \Add2~10\ = CARRY(( x(2) ) + ( GND ) + ( \Add2~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_x(2),
	cin => \Add2~6\,
	sumout => \Add2~9_sumout\,
	cout => \Add2~10\);

-- Location: LABCELL_X73_Y5_N48
\BALLx[2]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[2]~_wirecell_combout\ = ( !BALLx(2) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_BALLx(2),
	combout => \BALLx[2]~_wirecell_combout\);

-- Location: FF_X73_Y5_N7
\x[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add2~9_sumout\,
	asdata => \BALLx[2]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \x[5]~0_combout\,
	sload => \WideOr16~0_combout\,
	ena => \x[5]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(2));

-- Location: LABCELL_X73_Y5_N9
\Add2~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~13_sumout\ = SUM(( x(3) ) + ( GND ) + ( \Add2~10\ ))
-- \Add2~14\ = CARRY(( x(3) ) + ( GND ) + ( \Add2~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_x(3),
	cin => \Add2~10\,
	sumout => \Add2~13_sumout\,
	cout => \Add2~14\);

-- Location: LABCELL_X73_Y5_N45
\BALLx[3]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[3]~_wirecell_combout\ = !BALLx(3)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_BALLx(3),
	combout => \BALLx[3]~_wirecell_combout\);

-- Location: FF_X73_Y5_N10
\x[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add2~13_sumout\,
	asdata => \BALLx[3]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \x[5]~0_combout\,
	sload => \WideOr16~0_combout\,
	ena => \x[5]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(3));

-- Location: LABCELL_X73_Y5_N12
\Add2~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~17_sumout\ = SUM(( x(4) ) + ( GND ) + ( \Add2~14\ ))
-- \Add2~18\ = CARRY(( x(4) ) + ( GND ) + ( \Add2~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_x(4),
	cin => \Add2~14\,
	sumout => \Add2~17_sumout\,
	cout => \Add2~18\);

-- Location: LABCELL_X73_Y5_N51
\BALLx[4]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[4]~_wirecell_combout\ = ( !BALLx(4) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_BALLx(4),
	combout => \BALLx[4]~_wirecell_combout\);

-- Location: FF_X73_Y5_N13
\x[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add2~17_sumout\,
	asdata => \BALLx[4]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \x[5]~0_combout\,
	sload => \WideOr16~0_combout\,
	ena => \x[5]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(4));

-- Location: LABCELL_X75_Y5_N3
\BALLx[5]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[5]~_wirecell_combout\ = ( !BALLx(5) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => ALT_INV_BALLx(5),
	combout => \BALLx[5]~_wirecell_combout\);

-- Location: FF_X73_Y5_N16
\x[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add2~21_sumout\,
	asdata => \BALLx[5]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \x[5]~0_combout\,
	sload => \WideOr16~0_combout\,
	ena => \x[5]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(5));

-- Location: LABCELL_X73_Y6_N51
\Selector26~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector26~0_combout\ = ( x(6) & ( (x(7) & \SV.clean2~q\) ) ) # ( !x(6) & ( (x(5) & (x(7) & \SV.clean2~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101000000000000010100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(5),
	datac => ALT_INV_x(7),
	datad => \ALT_INV_SV.clean2~q\,
	dataf => ALT_INV_x(6),
	combout => \Selector26~0_combout\);

-- Location: FF_X73_Y6_N52
\SV.clean3~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector26~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.clean3~DUPLICATE_q\);

-- Location: LABCELL_X74_Y6_N48
\Selector27~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector27~1_combout\ = ( y(3) & ( y(4) & ( (!\Selector27~0_combout\) # ((y(6) & (\SV.clean3~DUPLICATE_q\ & y(5)))) ) ) ) # ( !y(3) & ( y(4) & ( !\Selector27~0_combout\ ) ) ) # ( y(3) & ( !y(4) & ( !\Selector27~0_combout\ ) ) ) # ( !y(3) & ( !y(4) & ( 
-- !\Selector27~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(6),
	datab => \ALT_INV_Selector27~0_combout\,
	datac => \ALT_INV_SV.clean3~DUPLICATE_q\,
	datad => ALT_INV_y(5),
	datae => ALT_INV_y(3),
	dataf => ALT_INV_y(4),
	combout => \Selector27~1_combout\);

-- Location: FF_X74_Y6_N49
\SV.sync1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector27~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.sync1~q\);

-- Location: LABCELL_X73_Y6_N21
\Selector28~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector28~0_combout\ = ( !\slow_clock~q\ & ( (\SV.sync2~q\) # (\SV.sync1~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SV.sync1~q\,
	datad => \ALT_INV_SV.sync2~q\,
	dataf => \ALT_INV_slow_clock~q\,
	combout => \Selector28~0_combout\);

-- Location: FF_X73_Y6_N23
\SV.sync2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector28~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.sync2~q\);

-- Location: LABCELL_X73_Y6_N48
\Selector29~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector29~0_combout\ = ( \SV.sync2~q\ & ( \slow_clock~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_slow_clock~q\,
	dataf => \ALT_INV_SV.sync2~q\,
	combout => \Selector29~0_combout\);

-- Location: FF_X73_Y6_N50
\SV.erase1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector29~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.erase1~q\);

-- Location: FF_X73_Y6_N19
\SV.erase2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.erase1~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.erase2~q\);

-- Location: FF_X74_Y5_N20
\SV.update1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.erase2~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update1~q\);

-- Location: FF_X71_Y5_N14
\BALLy[0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLy[0]~2_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BALLy[0]~DUPLICATE_q\);

-- Location: LABCELL_X71_Y5_N12
\BALLy[0]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[0]~2_combout\ = ( !\Add7~9_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add7~9_sumout\,
	combout => \BALLy[0]~2_combout\);

-- Location: FF_X71_Y5_N13
\BALLy[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLy[0]~2_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(0));

-- Location: LABCELL_X75_Y5_N36
\BALLy[0]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[0]~_wirecell_combout\ = ( !BALLy(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_BALLy(0),
	combout => \BALLy[0]~_wirecell_combout\);

-- Location: LABCELL_X73_Y6_N36
\y[6]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \y[6]~0_combout\ = ( \SV.clean2~q\ & ( \SV.erase1~q\ & ( (x(7) & ((x(5)) # (x(6)))) ) ) ) # ( !\SV.clean2~q\ & ( \SV.erase1~q\ ) ) # ( \SV.clean2~q\ & ( !\SV.erase1~q\ & ( (x(7) & ((x(5)) # (x(6)))) ) ) ) # ( !\SV.clean2~q\ & ( !\SV.erase1~q\ & ( 
-- \SV.draw1~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000100110001001111111111111111110001001100010011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(6),
	datab => ALT_INV_x(7),
	datac => ALT_INV_x(5),
	datad => \ALT_INV_SV.draw1~q\,
	datae => \ALT_INV_SV.clean2~q\,
	dataf => \ALT_INV_SV.erase1~q\,
	combout => \y[6]~0_combout\);

-- Location: FF_X74_Y6_N1
\y[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add3~9_sumout\,
	asdata => \BALLy[0]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sload => \WideOr16~0_combout\,
	ena => \y[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(0));

-- Location: LABCELL_X74_Y6_N3
\Add3~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~13_sumout\ = SUM(( y(1) ) + ( GND ) + ( \Add3~10\ ))
-- \Add3~14\ = CARRY(( y(1) ) + ( GND ) + ( \Add3~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_y(1),
	cin => \Add3~10\,
	sumout => \Add3~13_sumout\,
	cout => \Add3~14\);

-- Location: LABCELL_X73_Y5_N57
\BALLy[1]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[1]~_wirecell_combout\ = ( !BALLy(1) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_BALLy(1),
	combout => \BALLy[1]~_wirecell_combout\);

-- Location: FF_X74_Y6_N4
\y[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add3~13_sumout\,
	asdata => \BALLy[1]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sload => \WideOr16~0_combout\,
	ena => \y[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(1));

-- Location: LABCELL_X74_Y6_N6
\Add3~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~17_sumout\ = SUM(( y(2) ) + ( GND ) + ( \Add3~14\ ))
-- \Add3~18\ = CARRY(( y(2) ) + ( GND ) + ( \Add3~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_y(2),
	cin => \Add3~14\,
	sumout => \Add3~17_sumout\,
	cout => \Add3~18\);

-- Location: LABCELL_X73_Y6_N9
\BALLy[2]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[2]~_wirecell_combout\ = ( !BALLy(2) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_BALLy(2),
	combout => \BALLy[2]~_wirecell_combout\);

-- Location: FF_X74_Y6_N8
\y[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add3~17_sumout\,
	asdata => \BALLy[2]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sload => \WideOr16~0_combout\,
	ena => \y[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(2));

-- Location: LABCELL_X74_Y6_N9
\Add3~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~21_sumout\ = SUM(( y(3) ) + ( GND ) + ( \Add3~18\ ))
-- \Add3~22\ = CARRY(( y(3) ) + ( GND ) + ( \Add3~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_y(3),
	cin => \Add3~18\,
	sumout => \Add3~21_sumout\,
	cout => \Add3~22\);

-- Location: LABCELL_X73_Y6_N42
\BALLy[3]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[3]~_wirecell_combout\ = !BALLy(3)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_BALLy(3),
	combout => \BALLy[3]~_wirecell_combout\);

-- Location: FF_X74_Y6_N10
\y[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add3~21_sumout\,
	asdata => \BALLy[3]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sload => \WideOr16~0_combout\,
	ena => \y[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(3));

-- Location: LABCELL_X74_Y6_N12
\Add3~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~25_sumout\ = SUM(( y(4) ) + ( GND ) + ( \Add3~22\ ))
-- \Add3~26\ = CARRY(( y(4) ) + ( GND ) + ( \Add3~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_y(4),
	cin => \Add3~22\,
	sumout => \Add3~25_sumout\,
	cout => \Add3~26\);

-- Location: LABCELL_X70_Y5_N3
\BALLy[4]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[4]~_wirecell_combout\ = ( !BALLy(4) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_BALLy(4),
	combout => \BALLy[4]~_wirecell_combout\);

-- Location: FF_X74_Y6_N13
\y[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add3~25_sumout\,
	asdata => \BALLy[4]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sload => \WideOr16~0_combout\,
	ena => \y[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(4));

-- Location: LABCELL_X74_Y6_N15
\Add3~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~5_sumout\ = SUM(( y(5) ) + ( GND ) + ( \Add3~26\ ))
-- \Add3~6\ = CARRY(( y(5) ) + ( GND ) + ( \Add3~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_y(5),
	cin => \Add3~26\,
	sumout => \Add3~5_sumout\,
	cout => \Add3~6\);

-- Location: LABCELL_X70_Y5_N39
\BALLy[5]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[5]~_wirecell_combout\ = ( !BALLy(5) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => ALT_INV_BALLy(5),
	combout => \BALLy[5]~_wirecell_combout\);

-- Location: FF_X74_Y6_N17
\y[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add3~5_sumout\,
	asdata => \BALLy[5]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sload => \WideOr16~0_combout\,
	ena => \y[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(5));

-- Location: LABCELL_X74_Y6_N18
\Add3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~1_sumout\ = SUM(( y(6) ) + ( GND ) + ( \Add3~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_y(6),
	cin => \Add3~6\,
	sumout => \Add3~1_sumout\);

-- Location: FF_X71_Y5_N1
\BALLy[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \BALLy[6]~0_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.update1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(6));

-- Location: LABCELL_X74_Y6_N54
\BALLy[6]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[6]~_wirecell_combout\ = ( !BALLy(6) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => ALT_INV_BALLy(6),
	combout => \BALLy[6]~_wirecell_combout\);

-- Location: FF_X74_Y6_N20
\y[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add3~1_sumout\,
	asdata => \BALLy[6]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sload => \WideOr16~0_combout\,
	ena => \y[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(6));

-- Location: FF_X73_Y6_N53
\SV.clean3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector26~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.clean3~q\);

-- Location: LABCELL_X73_Y6_N18
\Selector19~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector19~0_combout\ = ( !\SV.clean3~q\ & ( (!\SV.clean1~q\ & (!\SV.update2~DUPLICATE_q\ & (!\SV.sync2~q\ & !\SV.erase2~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.clean1~q\,
	datab => \ALT_INV_SV.update2~DUPLICATE_q\,
	datac => \ALT_INV_SV.sync2~q\,
	datad => \ALT_INV_SV.erase2~q\,
	dataf => \ALT_INV_SV.clean3~q\,
	combout => \Selector19~0_combout\);

-- Location: LABCELL_X73_Y6_N30
\Selector19~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector19~1_combout\ = ( \Selector19~0_combout\ & ( (!\SV.clean0~q\) # (((\SV.draw2~q\ & \mem_wr~q\)) # (\WideOr16~0_combout\)) ) ) # ( !\Selector19~0_combout\ & ( (!\SV.clean0~q\) # ((\mem_wr~q\) # (\WideOr16~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111111111111110011111111111111001111110111111100111111011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.draw2~q\,
	datab => \ALT_INV_SV.clean0~q\,
	datac => \ALT_INV_WideOr16~0_combout\,
	datad => \ALT_INV_mem_wr~q\,
	dataf => \ALT_INV_Selector19~0_combout\,
	combout => \Selector19~1_combout\);

-- Location: FF_X73_Y6_N31
mem_wr : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector19~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \mem_wr~q\);

-- Location: LABCELL_X74_Y6_N45
\vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2) = ( \mem_wr~q\ & ( (y(6) & !y(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000100010001000100010001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(6),
	datab => ALT_INV_y(5),
	dataf => \ALT_INV_mem_wr~q\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2));

-- Location: FF_X75_Y4_N35
\vga|paddr[14]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:vcount[8]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr[14]~DUPLICATE_q\);

-- Location: LABCELL_X75_Y4_N3
\vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\ = ( !\vga|paddr\(13) & ( \vga|paddr[14]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_paddr[14]~DUPLICATE_q\,
	dataf => \vga|ALT_INV_paddr\(13),
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\);

-- Location: FF_X74_Y6_N19
\y[6]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add3~1_sumout\,
	asdata => \BALLy[6]~_wirecell_combout\,
	clrn => \KEY[0]~input_o\,
	sload => \WideOr16~0_combout\,
	ena => \y[6]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \y[6]~DUPLICATE_q\);

-- Location: LABCELL_X74_Y6_N42
\vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode247w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode247w[2]~0_combout\ = ( \y[6]~DUPLICATE_q\ & ( !y(5) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_y(5),
	dataf => \ALT_INV_y[6]~DUPLICATE_q\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode247w[2]~0_combout\);

-- Location: LABCELL_X75_Y4_N18
\~GND\ : cyclonev_lcell_comb
-- Equation(s):
-- \~GND~combout\ = GND

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	combout => \~GND~combout\);

-- Location: FF_X70_Y4_N10
\vga|paddr[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:hcount[2]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(0));

-- Location: LABCELL_X70_Y4_N15
\vga|paddr[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|paddr[1]~feeder_combout\ = \vga|Timing_Circuit:hcount[3]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \vga|ALT_INV_Timing_Circuit:hcount[3]~q\,
	combout => \vga|paddr[1]~feeder_combout\);

-- Location: FF_X70_Y4_N17
\vga|paddr[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|paddr[1]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(1));

-- Location: LABCELL_X70_Y4_N21
\vga|paddr[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|paddr[2]~feeder_combout\ = \vga|Timing_Circuit:hcount[4]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_Timing_Circuit:hcount[4]~q\,
	combout => \vga|paddr[2]~feeder_combout\);

-- Location: FF_X70_Y4_N22
\vga|paddr[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|paddr[2]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(2));

-- Location: FF_X70_Y4_N23
\vga|paddr[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:hcount[5]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(3));

-- Location: LABCELL_X70_Y4_N18
\vga|paddr[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|paddr[4]~feeder_combout\ = \vga|Timing_Circuit:hcount[6]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_Timing_Circuit:hcount[6]~q\,
	combout => \vga|paddr[4]~feeder_combout\);

-- Location: FF_X70_Y4_N20
\vga|paddr[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|paddr[4]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(4));

-- Location: FF_X70_Y4_N28
\vga|paddr[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:hcount[7]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(5));

-- Location: FF_X70_Y4_N16
\vga|paddr[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:hcount[8]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(6));

-- Location: FF_X70_Y4_N19
\vga|paddr[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:hcount[9]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(7));

-- Location: FF_X72_Y4_N56
\vga|paddr[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:vcount[2]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(8));

-- Location: LABCELL_X75_Y4_N45
\vga|paddr[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|paddr[9]~feeder_combout\ = ( \vga|Timing_Circuit:vcount[3]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \vga|ALT_INV_Timing_Circuit:vcount[3]~q\,
	combout => \vga|paddr[9]~feeder_combout\);

-- Location: FF_X75_Y4_N46
\vga|paddr[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|paddr[9]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(9));

-- Location: FF_X75_Y4_N49
\vga|paddr[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:vcount[4]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(10));

-- Location: FF_X72_Y4_N4
\vga|paddr[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:vcount[5]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(11));

-- Location: FF_X72_Y4_N7
\vga|paddr[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:vcount[6]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(12));

-- Location: LABCELL_X73_Y6_N6
\Selector20~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector20~0_combout\ = ( \SV.erase1~q\ & ( \SV.draw1~q\ ) ) # ( !\SV.erase1~q\ & ( ((\SV.clean0~q\ & mem_in(2))) # (\SV.draw1~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100111111001100110011111100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SV.draw1~q\,
	datac => \ALT_INV_SV.clean0~q\,
	datad => ALT_INV_mem_in(2),
	dataf => \ALT_INV_SV.erase1~q\,
	combout => \Selector20~0_combout\);

-- Location: FF_X73_Y6_N8
\mem_in[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector20~0_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mem_in(2));

-- Location: M10K_X69_Y8_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 2,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 2,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\,
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode247w[2]~0_combout\,
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAOUT_bus\);

-- Location: FF_X75_Y4_N34
\vga|paddr[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|Timing_Circuit:vcount[8]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \vga|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|paddr\(14));

-- Location: FF_X75_Y4_N7
\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|paddr\(14),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\);

-- Location: LABCELL_X74_Y6_N36
\vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2) = ( \mem_wr~q\ & ( (y(6) & y(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(6),
	datab => ALT_INV_y(5),
	dataf => \ALT_INV_mem_wr~q\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2));

-- Location: LABCELL_X75_Y4_N36
\vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\ = ( \vga|paddr[14]~DUPLICATE_q\ & ( \vga|paddr\(13) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \vga|ALT_INV_paddr\(13),
	dataf => \vga|ALT_INV_paddr[14]~DUPLICATE_q\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\);

-- Location: M10K_X76_Y5_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 2,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 2,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\,
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\,
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAOUT_bus\);

-- Location: LABCELL_X74_Y6_N39
\vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2) = ( \mem_wr~q\ & ( (!y(6) & y(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000100010001000100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(6),
	datab => ALT_INV_y(5),
	dataf => \ALT_INV_mem_wr~q\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2));

-- Location: LABCELL_X75_Y4_N57
\vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\ = ( !\vga|paddr[14]~DUPLICATE_q\ & ( \vga|paddr\(13) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_paddr\(13),
	dataf => \vga|ALT_INV_paddr[14]~DUPLICATE_q\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\);

-- Location: LABCELL_X74_Y6_N24
\vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\ = (!y(6) & y(5))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000100010001000100010001000100010001000100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(6),
	datab => ALT_INV_y(5),
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\);

-- Location: M10K_X69_Y5_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 2,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 2,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\,
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\,
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAOUT_bus\);

-- Location: LABCELL_X74_Y6_N27
\vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2) = ( \mem_wr~q\ & ( (!y(6) & !y(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010001000100010001000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(6),
	datab => ALT_INV_y(5),
	dataf => \ALT_INV_mem_wr~q\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2));

-- Location: LABCELL_X75_Y4_N30
\vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2) = ( !\vga|paddr[14]~DUPLICATE_q\ & ( !\vga|paddr\(13) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \vga|ALT_INV_paddr\(13),
	dataf => \vga|ALT_INV_paddr[14]~DUPLICATE_q\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2));

-- Location: LABCELL_X74_Y6_N30
\vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode233w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode233w\(2) = ( !y(6) & ( !y(5) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_y(5),
	dataf => ALT_INV_y(6),
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode233w\(2));

-- Location: M10K_X76_Y8_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 2,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 2,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2),
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode233w\(2),
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAOUT_bus\);

-- Location: LABCELL_X75_Y4_N12
\vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\ = ( \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ & ( \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ & ( 
-- (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\) # ((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\)) # 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ((\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\)))) ) ) ) # ( !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ & ( 
-- \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ & ( (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\)) # 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\))) # (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (((\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ & 
-- \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\)))) ) ) ) # ( \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ & ( !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ & 
-- ( (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\ & (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\))) # 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\) # (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\)))) ) ) ) # ( 
-- !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ & ( !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ & ( (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ & 
-- ((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\)) # (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- ((\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000111010100100101011110100010101001111111001011110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0),
	datab => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~portadataout\,
	datac => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a[1]~DUPLICATE_q\,
	datad => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~portadataout\,
	datae => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~portadataout\,
	dataf => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~portadataout\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\);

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

-- Location: LABCELL_X73_Y6_N12
\Selector21~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector21~0_combout\ = ( \SV.erase1~q\ & ( (\SV.draw1~q\ & \SW[8]~input_o\) ) ) # ( !\SV.erase1~q\ & ( (!\SV.draw1~q\ & (\SV.clean0~q\ & ((mem_in(1))))) # (\SV.draw1~q\ & (((\SW[8]~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001101000111000000110100011100000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.clean0~q\,
	datab => \ALT_INV_SV.draw1~q\,
	datac => \ALT_INV_SW[8]~input_o\,
	datad => ALT_INV_mem_in(1),
	dataf => \ALT_INV_SV.erase1~q\,
	combout => \Selector21~0_combout\);

-- Location: FF_X73_Y6_N14
\mem_in[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector21~0_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mem_in(1));

-- Location: M10K_X69_Y6_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 1,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 1,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\,
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode247w[2]~0_combout\,
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAOUT_bus\);

-- Location: M10K_X69_Y3_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 1,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 1,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\,
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\,
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAOUT_bus\);

-- Location: M10K_X76_Y6_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 1,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 1,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2),
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode233w\(2),
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAOUT_bus\);

-- Location: M10K_X76_Y3_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 1,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 1,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\,
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\,
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAOUT_bus\);

-- Location: LABCELL_X75_Y4_N51
\vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\ = ( \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ & ( \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ & 
-- ( (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ & (((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0)) # (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\)))) # 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ & (((\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))) # (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\))) ) ) ) # ( 
-- !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ & ( \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ & ( (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ & 
-- (((\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ & \vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))))) # (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ & 
-- (((\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))) # (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\))) ) ) ) # ( \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ & ( 
-- !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ & ( (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ & (((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0)) # 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\)))) # (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ & (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\ & 
-- ((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))))) ) ) ) # ( !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ & ( !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ & ( 
-- (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ & (((\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ & \vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))))) # 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]~DUPLICATE_q\ & (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\ & ((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100001010101110110000101000010001010111111011101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a[1]~DUPLICATE_q\,
	datab => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~portadataout\,
	datac => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~portadataout\,
	datad => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0),
	datae => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~portadataout\,
	dataf => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~portadataout\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\);

-- Location: FF_X75_Y4_N8
\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|paddr\(14),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1));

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

-- Location: LABCELL_X73_Y6_N15
\Selector22~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector22~0_combout\ = ( \SV.erase1~q\ & ( (\SV.draw1~q\ & \SW[7]~input_o\) ) ) # ( !\SV.erase1~q\ & ( (!\SV.draw1~q\ & (\SV.clean0~q\ & ((mem_in(0))))) # (\SV.draw1~q\ & (((\SW[7]~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001101000111000000110100011100000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.clean0~q\,
	datab => \ALT_INV_SV.draw1~q\,
	datac => \ALT_INV_SW[7]~input_o\,
	datad => ALT_INV_mem_in(0),
	dataf => \ALT_INV_SV.erase1~q\,
	combout => \Selector22~0_combout\);

-- Location: FF_X73_Y6_N17
\mem_in[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector22~0_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mem_in(0));

-- Location: M10K_X76_Y7_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 0,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 0,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2),
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode233w\(2),
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAOUT_bus\);

-- Location: M10K_X69_Y7_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 0,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 0,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\,
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_b|w_anode247w[2]~0_combout\,
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAOUT_bus\);

-- Location: M10K_X76_Y4_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 0,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 0,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\,
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\,
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAOUT_bus\);

-- Location: M10K_X69_Y4_N0
\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:vga|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "bidir_dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 13,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 1,
	port_a_first_address => 0,
	port_a_first_bit_number => 0,
	port_a_last_address => 8191,
	port_a_logical_ram_depth => 32768,
	port_a_logical_ram_width => 3,
	port_a_read_during_write_mode => "new_data_no_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock1",
	port_b_address_width => 13,
	port_b_data_in_clock => "clock1",
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "none",
	port_b_data_width => 1,
	port_b_first_address => 0,
	port_b_first_bit_number => 0,
	port_b_last_address => 8191,
	port_b_logical_ram_depth => 32768,
	port_b_logical_ram_width => 3,
	port_b_read_during_write_mode => "new_data_no_nbe_read",
	port_b_read_enable_clock => "clock1",
	port_b_write_enable_clock => "clock1",
	ram_block_type => "M20K")
-- pragma translate_on
PORT MAP (
	portawe => GND,
	portare => VCC,
	portbwe => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2),
	portbre => VCC,
	clk0 => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \vga|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\,
	ena1 => \vga|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\,
	portadatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAIN_bus\,
	portbdatain => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAIN_bus\,
	portaaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTAADDR_bus\,
	portbaddr => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAOUT_bus\);

-- Location: LABCELL_X75_Y4_N9
\vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\ = ( \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\ & ( 
-- ((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\)) # (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- ((\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\)))) # (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0)) ) ) ) # ( !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( 
-- \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\ & ( (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\)) # (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ((\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\))))) # 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1))) ) ) ) # ( \vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( 
-- !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\ & ( (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\)) # (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ((\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\))))) # 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1))) ) ) ) # ( !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( 
-- !\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\ & ( (!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ((!\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\)) # (\vga|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ((\vga|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000101010000110010011101101001100011011100101110101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0),
	datab => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(1),
	datac => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~portadataout\,
	datad => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~portadataout\,
	datae => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~portadataout\,
	dataf => \vga|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~portadataout\,
	combout => \vga|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\);

-- Location: FF_X70_Y4_N2
\vga|b1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|Timing_Circuit~0_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|b1~q\);

-- Location: FF_X70_Y4_N4
\vga|BLANK\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|b1~q\,
	sload => VCC,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|BLANK~q\);

-- Location: LABCELL_X70_Y4_N24
\vga|Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Equal2~0_combout\ = ( !\vga|Add1~13_sumout\ & ( !\vga|Add1~17_sumout\ & ( (!\vga|Add1~37_sumout\ & (\vga|Add1~21_sumout\ & (\vga|Add1~9_sumout\ & !\vga|Add1~33_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Add1~37_sumout\,
	datab => \vga|ALT_INV_Add1~21_sumout\,
	datac => \vga|ALT_INV_Add1~9_sumout\,
	datad => \vga|ALT_INV_Add1~33_sumout\,
	datae => \vga|ALT_INV_Add1~13_sumout\,
	dataf => \vga|ALT_INV_Add1~17_sumout\,
	combout => \vga|Equal2~0_combout\);

-- Location: LABCELL_X71_Y4_N36
\vga|hs1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|hs1~0_combout\ = ( \vga|hs1~q\ & ( \vga|hcount~1_combout\ ) ) # ( \vga|hs1~q\ & ( !\vga|hcount~1_combout\ & ( (!\vga|hcount~0_combout\) # (((!\vga|Equal2~0_combout\) # (\vga|hcount~2_combout\)) # (\vga|Add1~29_sumout\)) ) ) ) # ( !\vga|hs1~q\ & ( 
-- !\vga|hcount~1_combout\ & ( (\vga|hcount~0_combout\ & (\vga|Add1~29_sumout\ & (\vga|hcount~2_combout\ & \vga|Equal2~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001111111111011111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_hcount~0_combout\,
	datab => \vga|ALT_INV_Add1~29_sumout\,
	datac => \vga|ALT_INV_hcount~2_combout\,
	datad => \vga|ALT_INV_Equal2~0_combout\,
	datae => \vga|ALT_INV_hs1~q\,
	dataf => \vga|ALT_INV_hcount~1_combout\,
	combout => \vga|hs1~0_combout\);

-- Location: FF_X71_Y4_N38
\vga|hs1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|hs1~0_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|hs1~q\);

-- Location: FF_X71_Y4_N40
\vga|hs2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|hs1~q\,
	sload => VCC,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|hs2~q\);

-- Location: LABCELL_X75_Y4_N54
\vga|VGA_HS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|VGA_HS~0_combout\ = ( !\vga|hs2~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \vga|ALT_INV_hs2~q\,
	combout => \vga|VGA_HS~0_combout\);

-- Location: FF_X75_Y4_N55
\vga|VGA_HS\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|VGA_HS~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|VGA_HS~q\);

-- Location: LABCELL_X71_Y4_N18
\vga|Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Equal0~2_combout\ = (\vga|Equal0~0_combout\ & \vga|Equal0~1_combout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001100000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \vga|ALT_INV_Equal0~0_combout\,
	datac => \vga|ALT_INV_Equal0~1_combout\,
	combout => \vga|Equal0~2_combout\);

-- Location: MLABCELL_X72_Y4_N6
\vga|Equal4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Equal4~2_combout\ = ( \vga|Timing_Circuit:vcount[7]~q\ & ( \vga|Add0~9_sumout\ & ( (\vga|vcount~8_combout\ & ((!\vga|Equal0~2_combout\ & ((\vga|Timing_Circuit:vcount[6]~q\))) # (\vga|Equal0~2_combout\ & (\vga|Add0~13_sumout\)))) ) ) ) # ( 
-- !\vga|Timing_Circuit:vcount[7]~q\ & ( \vga|Add0~9_sumout\ & ( (\vga|vcount~8_combout\ & (\vga|Equal0~2_combout\ & \vga|Add0~13_sumout\)) ) ) ) # ( \vga|Timing_Circuit:vcount[7]~q\ & ( !\vga|Add0~9_sumout\ & ( (\vga|vcount~8_combout\ & 
-- (!\vga|Equal0~2_combout\ & \vga|Timing_Circuit:vcount[6]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000100010000000001000000010000000101000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_vcount~8_combout\,
	datab => \vga|ALT_INV_Equal0~2_combout\,
	datac => \vga|ALT_INV_Add0~13_sumout\,
	datad => \vga|ALT_INV_Timing_Circuit:vcount[6]~q\,
	datae => \vga|ALT_INV_Timing_Circuit:vcount[7]~q\,
	dataf => \vga|ALT_INV_Add0~9_sumout\,
	combout => \vga|Equal4~2_combout\);

-- Location: LABCELL_X71_Y4_N54
\vga|Equal4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Equal4~1_combout\ = ( \vga|Timing_Circuit:vcount[4]~q\ & ( \vga|Add0~17_sumout\ & ( (!\vga|Add0~29_sumout\ & (\vga|Equal0~2_combout\ & !\vga|vcount~12_combout\)) ) ) ) # ( !\vga|Timing_Circuit:vcount[4]~q\ & ( \vga|Add0~17_sumout\ & ( 
-- (!\vga|vcount~12_combout\ & ((!\vga|Equal0~2_combout\ & ((\vga|Timing_Circuit:vcount[5]~q\))) # (\vga|Equal0~2_combout\ & (!\vga|Add0~29_sumout\)))) ) ) ) # ( !\vga|Timing_Circuit:vcount[4]~q\ & ( !\vga|Add0~17_sumout\ & ( 
-- (\vga|Timing_Circuit:vcount[5]~q\ & (!\vga|Equal0~2_combout\ & !\vga|vcount~12_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000000000000000000000000000111010000000000000101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Add0~29_sumout\,
	datab => \vga|ALT_INV_Timing_Circuit:vcount[5]~q\,
	datac => \vga|ALT_INV_Equal0~2_combout\,
	datad => \vga|ALT_INV_vcount~12_combout\,
	datae => \vga|ALT_INV_Timing_Circuit:vcount[4]~q\,
	dataf => \vga|ALT_INV_Add0~17_sumout\,
	combout => \vga|Equal4~1_combout\);

-- Location: LABCELL_X71_Y4_N21
\vga|vcount~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vcount~11_combout\ = (\vga|vcount~1_combout\ & \vga|vcount~2_combout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010100000101000001010000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_vcount~1_combout\,
	datac => \vga|ALT_INV_vcount~2_combout\,
	combout => \vga|vcount~11_combout\);

-- Location: LABCELL_X71_Y4_N12
\vga|Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|Equal4~0_combout\ = ( \vga|vcount~11_combout\ & ( \vga|Add0~1_sumout\ & ( ((!\vga|Timing_Circuit:vcount[9]~DUPLICATE_q\ & \vga|Timing_Circuit:vcount[8]~q\)) # (\vga|Equal0~2_combout\) ) ) ) # ( !\vga|vcount~11_combout\ & ( \vga|Add0~1_sumout\ & ( 
-- (!\vga|Equal0~2_combout\ & (!\vga|Timing_Circuit:vcount[9]~DUPLICATE_q\ & ((\vga|Timing_Circuit:vcount[8]~q\)))) # (\vga|Equal0~2_combout\ & (((!\vga|Add0~5_sumout\)))) ) ) ) # ( \vga|vcount~11_combout\ & ( !\vga|Add0~1_sumout\ & ( 
-- (!\vga|Timing_Circuit:vcount[9]~DUPLICATE_q\ & (\vga|Timing_Circuit:vcount[8]~q\ & !\vga|Equal0~2_combout\)) ) ) ) # ( !\vga|vcount~11_combout\ & ( !\vga|Add0~1_sumout\ & ( (!\vga|Timing_Circuit:vcount[9]~DUPLICATE_q\ & (\vga|Timing_Circuit:vcount[8]~q\ & 
-- !\vga|Equal0~2_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000000000000010100000000000001010110011000000101011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\,
	datab => \vga|ALT_INV_Add0~5_sumout\,
	datac => \vga|ALT_INV_Timing_Circuit:vcount[8]~q\,
	datad => \vga|ALT_INV_Equal0~2_combout\,
	datae => \vga|ALT_INV_vcount~11_combout\,
	dataf => \vga|ALT_INV_Add0~1_sumout\,
	combout => \vga|Equal4~0_combout\);

-- Location: LABCELL_X71_Y4_N42
\vga|vs1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|vs1~0_combout\ = ( \vga|vs1~q\ & ( \vga|Equal4~0_combout\ & ( (!\vga|Equal4~2_combout\) # ((!\vga|Equal4~1_combout\) # ((!\vga|vcount~10_combout\) # (\vga|vcount~7_combout\))) ) ) ) # ( !\vga|vs1~q\ & ( \vga|Equal4~0_combout\ & ( 
-- (\vga|Equal4~2_combout\ & (\vga|Equal4~1_combout\ & (\vga|vcount~7_combout\ & !\vga|vcount~10_combout\))) ) ) ) # ( \vga|vs1~q\ & ( !\vga|Equal4~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000001000000001111111111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \vga|ALT_INV_Equal4~2_combout\,
	datab => \vga|ALT_INV_Equal4~1_combout\,
	datac => \vga|ALT_INV_vcount~7_combout\,
	datad => \vga|ALT_INV_vcount~10_combout\,
	datae => \vga|ALT_INV_vs1~q\,
	dataf => \vga|ALT_INV_Equal4~0_combout\,
	combout => \vga|vs1~0_combout\);

-- Location: FF_X71_Y4_N43
\vga|vs1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|vs1~0_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|vs1~q\);

-- Location: FF_X71_Y4_N17
\vga|vs2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vga|vs1~q\,
	sload => VCC,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|vs2~q\);

-- Location: LABCELL_X71_Y4_N33
\vga|VGA_VS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vga|VGA_VS~0_combout\ = !\vga|vs2~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \vga|ALT_INV_vs2~q\,
	combout => \vga|VGA_VS~0_combout\);

-- Location: FF_X71_Y4_N35
\vga|VGA_VS\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \vga|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vga|VGA_VS~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vga|VGA_VS~q\);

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


pll_reconfig_inst_tasks : altera_pll_reconfig_tasks
-- pragma translate_off
GENERIC MAP (
      number_of_fplls => 1);
-- pragma translate_on
END structure;


