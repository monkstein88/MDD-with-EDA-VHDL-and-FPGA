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

-- DATE "09/07/2022 01:45:24"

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

ENTITY 	vga_mem IS
    PORT (
	CLOCK_50M : IN std_logic;
	PCLOCK : BUFFER std_logic;
	RESET : IN std_logic;
	MEM_ADDR : IN std_logic_vector(14 DOWNTO 0);
	MEM_OUT : OUT std_logic_vector(2 DOWNTO 0);
	MEM_IN : IN std_logic_vector(2 DOWNTO 0);
	MEM_WR : IN std_logic;
	VGA_HS : OUT std_logic;
	VGA_VS : OUT std_logic;
	BLANK : OUT std_logic;
	R : OUT std_logic_vector(7 DOWNTO 0);
	G : OUT std_logic_vector(7 DOWNTO 0);
	B : OUT std_logic_vector(7 DOWNTO 0)
	);
END vga_mem;

-- Design Ports Information
-- PCLOCK	=>  Location: PIN_AJ19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_OUT[0]	=>  Location: PIN_AG8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_OUT[1]	=>  Location: PIN_AF9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_OUT[2]	=>  Location: PIN_AF5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_HS	=>  Location: PIN_AJ1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- VGA_VS	=>  Location: PIN_AH9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- BLANK	=>  Location: PIN_AF6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- R[0]	=>  Location: PIN_AJ5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- R[1]	=>  Location: PIN_AJ10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- R[2]	=>  Location: PIN_AK12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- R[3]	=>  Location: PIN_AK13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- R[4]	=>  Location: PIN_AK11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- R[5]	=>  Location: PIN_AH8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- R[6]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- R[7]	=>  Location: PIN_AD14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- G[0]	=>  Location: PIN_AB13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- G[1]	=>  Location: PIN_AA13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- G[2]	=>  Location: PIN_AH3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- G[3]	=>  Location: PIN_AD12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- G[4]	=>  Location: PIN_AK3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- G[5]	=>  Location: PIN_AG2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- G[6]	=>  Location: PIN_AK2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- G[7]	=>  Location: PIN_AC12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[0]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[1]	=>  Location: PIN_AG10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[2]	=>  Location: PIN_AJ7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[3]	=>  Location: PIN_AK6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[4]	=>  Location: PIN_AG12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[5]	=>  Location: PIN_AG13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[6]	=>  Location: PIN_AF11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B[7]	=>  Location: PIN_AJ6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- RESET	=>  Location: PIN_AA12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_WR	=>  Location: PIN_AE12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[13]	=>  Location: PIN_AD10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[14]	=>  Location: PIN_AF4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_IN[0]	=>  Location: PIN_AH4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[0]	=>  Location: PIN_AG5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[1]	=>  Location: PIN_AD7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[2]	=>  Location: PIN_AH2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[3]	=>  Location: PIN_AB12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[4]	=>  Location: PIN_AG7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[5]	=>  Location: PIN_AG6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[6]	=>  Location: PIN_AG3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[7]	=>  Location: PIN_AJ2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[8]	=>  Location: PIN_AD30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[9]	=>  Location: PIN_AF8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[10]	=>  Location: PIN_AE7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[11]	=>  Location: PIN_AC30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_ADDR[12]	=>  Location: PIN_AH5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_IN[1]	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MEM_IN[2]	=>  Location: PIN_AG1,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF vga_mem IS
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
SIGNAL ww_PCLOCK : std_logic;
SIGNAL ww_RESET : std_logic;
SIGNAL ww_MEM_ADDR : std_logic_vector(14 DOWNTO 0);
SIGNAL ww_MEM_OUT : std_logic_vector(2 DOWNTO 0);
SIGNAL ww_MEM_IN : std_logic_vector(2 DOWNTO 0);
SIGNAL ww_MEM_WR : std_logic;
SIGNAL ww_VGA_HS : std_logic;
SIGNAL ww_VGA_VS : std_logic;
SIGNAL ww_BLANK : std_logic;
SIGNAL ww_R : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_G : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_B : std_logic_vector(7 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\ : std_logic;
SIGNAL \RESET~input_o\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN5\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ : std_logic;
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\ : std_logic;
SIGNAL \MEM_ADDR[13]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[14]~input_o\ : std_logic;
SIGNAL \MEM_WR~input_o\ : std_logic;
SIGNAL \CLOCK_50M~inputCLKENA0_outclk\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \Timing_Circuit:hcount[0]~q\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \Timing_Circuit:hcount[1]~q\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \Timing_Circuit:hcount[2]~q\ : std_logic;
SIGNAL \Add1~14\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \Timing_Circuit:hcount[3]~q\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \Timing_Circuit:hcount[4]~q\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \hcount~2_combout\ : std_logic;
SIGNAL \Timing_Circuit:hcount[5]~q\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \Timing_Circuit:hcount[6]~q\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \Timing_Circuit:hcount[7]~q\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \hcount~1_combout\ : std_logic;
SIGNAL \Timing_Circuit:hcount[8]~q\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \hcount~0_combout\ : std_logic;
SIGNAL \Timing_Circuit:hcount[9]~q\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~2\ : std_logic;
SIGNAL \Add0~5_sumout\ : std_logic;
SIGNAL \vcount~3_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[9]~q\ : std_logic;
SIGNAL \vcount~1_combout\ : std_logic;
SIGNAL \Add0~37_sumout\ : std_logic;
SIGNAL \vcount~12_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[0]~q\ : std_logic;
SIGNAL \Add0~38\ : std_logic;
SIGNAL \Add0~33_sumout\ : std_logic;
SIGNAL \vcount~10_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[1]~q\ : std_logic;
SIGNAL \Add0~34\ : std_logic;
SIGNAL \Add0~21_sumout\ : std_logic;
SIGNAL \vcount~7_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[2]~q\ : std_logic;
SIGNAL \vcount~2_combout\ : std_logic;
SIGNAL \Add0~22\ : std_logic;
SIGNAL \Add0~25_sumout\ : std_logic;
SIGNAL \vcount~8_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[3]~q\ : std_logic;
SIGNAL \Add0~26\ : std_logic;
SIGNAL \Add0~29_sumout\ : std_logic;
SIGNAL \vcount~9_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[4]~q\ : std_logic;
SIGNAL \Add0~30\ : std_logic;
SIGNAL \Add0~17_sumout\ : std_logic;
SIGNAL \vcount~6_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[5]~q\ : std_logic;
SIGNAL \Add0~18\ : std_logic;
SIGNAL \Add0~13_sumout\ : std_logic;
SIGNAL \vcount~5_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[6]~q\ : std_logic;
SIGNAL \Add0~14\ : std_logic;
SIGNAL \Add0~9_sumout\ : std_logic;
SIGNAL \vcount~4_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[7]~q\ : std_logic;
SIGNAL \Add0~10\ : std_logic;
SIGNAL \Add0~1_sumout\ : std_logic;
SIGNAL \vcount~0_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[8]~q\ : std_logic;
SIGNAL \LessThan3~0_combout\ : std_logic;
SIGNAL \Timing_Circuit:vcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \Timing_Circuit~0_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\ : std_logic;
SIGNAL \~GND~combout\ : std_logic;
SIGNAL \paddr[12]~feeder_combout\ : std_logic;
SIGNAL \MEM_IN[0]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[0]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[1]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[2]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[3]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[4]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[5]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[6]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[7]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[8]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[9]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[10]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[11]~input_o\ : std_logic;
SIGNAL \MEM_ADDR[12]~input_o\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \MEM_IN[1]~input_o\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \MEM_IN[2]~input_o\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \hs1~0_combout\ : std_logic;
SIGNAL \hs1~feeder_combout\ : std_logic;
SIGNAL \hs1~q\ : std_logic;
SIGNAL \hs2~q\ : std_logic;
SIGNAL \VGA_HS~0_combout\ : std_logic;
SIGNAL \VGA_HS~reg0_q\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \Equal4~1_combout\ : std_logic;
SIGNAL \Equal4~2_combout\ : std_logic;
SIGNAL \vcount~11_combout\ : std_logic;
SIGNAL \Equal4~0_combout\ : std_logic;
SIGNAL \vs1~0_combout\ : std_logic;
SIGNAL \vs1~q\ : std_logic;
SIGNAL \vs2~q\ : std_logic;
SIGNAL \VGA_VS~0_combout\ : std_logic;
SIGNAL \VGA_VS~reg0_q\ : std_logic;
SIGNAL \b1~q\ : std_logic;
SIGNAL \BLANK~reg0_q\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|address_reg_a[0]~feeder_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|address_reg_b\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|address_reg_a\ : std_logic_vector(1 DOWNTO 0);
SIGNAL paddr : std_logic_vector(14 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|fboutclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_MEM_ADDR[14]~input_o\ : std_logic;
SIGNAL \ALT_INV_MEM_ADDR[13]~input_o\ : std_logic;
SIGNAL \ALT_INV_MEM_WR~input_o\ : std_logic;
SIGNAL \ALT_INV_RESET~input_o\ : std_logic;
SIGNAL \ALT_INV_Equal4~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~1_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~12_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~11_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~2_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~10_combout\ : std_logic;
SIGNAL \ALT_INV_hs1~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~8_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~7_combout\ : std_logic;
SIGNAL \ALT_INV_hcount~2_combout\ : std_logic;
SIGNAL \ALT_INV_hcount~1_combout\ : std_logic;
SIGNAL \ALT_INV_hcount~0_combout\ : std_logic;
SIGNAL \ALT_INV_vcount~2_combout\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_vcount~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:hcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:hcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_vs1~q\ : std_logic;
SIGNAL \ALT_INV_hs1~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:hcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:hcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:hcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:hcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:hcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_LessThan3~0_combout\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:hcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:hcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:hcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_Timing_Circuit:vcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_vs2~q\ : std_logic;
SIGNAL \ALT_INV_hs2~q\ : std_logic;
SIGNAL ALT_INV_paddr : std_logic_vector(14 DOWNTO 13);
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \ALT_INV_VGA_VS~reg0_q\ : std_logic;
SIGNAL \ALT_INV_VGA_HS~reg0_q\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \ALT_INV_Add0~37_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~33_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~37_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~33_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add1~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add0~1_sumout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~portadataout\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~PORTBDATAOUT0\ : std_logic;
SIGNAL \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~portadataout\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
PCLOCK <= ww_PCLOCK;
ww_RESET <= RESET;
ww_MEM_ADDR <= MEM_ADDR;
MEM_OUT <= ww_MEM_OUT;
ww_MEM_IN <= MEM_IN;
ww_MEM_WR <= MEM_WR;
VGA_HS <= ww_VGA_HS;
VGA_VS <= ww_VGA_VS;
BLANK <= ww_BLANK;
R <= ww_R;
G <= ww_G;
B <= ww_B;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAIN_bus\(0) <= \MEM_IN[0]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAIN_bus\(0) <= \MEM_IN[0]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAIN_bus\(0) <= \MEM_IN[0]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAIN_bus\(0) <= \MEM_IN[0]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAIN_bus\(0) <= \MEM_IN[1]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAIN_bus\(0) <= \MEM_IN[1]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAIN_bus\(0) <= \MEM_IN[1]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAIN_bus\(0) <= \MEM_IN[1]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAIN_bus\(0) <= \MEM_IN[2]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAIN_bus\(0) <= \MEM_IN[2]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAIN_bus\(0) <= \MEM_IN[2]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAIN_bus\(0) <= \~GND~combout\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAIN_bus\(0) <= \MEM_IN[2]~input_o\;

\Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTAADDR_bus\ <= (paddr(12) & paddr(11) & paddr(10) & paddr(9) & paddr(8) & paddr(7) & paddr(6) & paddr(5) & paddr(4) & paddr(3) & paddr(2) & paddr(1) & paddr(0));

\Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBADDR_bus\ <= (\MEM_ADDR[12]~input_o\ & \MEM_ADDR[11]~input_o\ & \MEM_ADDR[10]~input_o\ & \MEM_ADDR[9]~input_o\ & \MEM_ADDR[8]~input_o\ & \MEM_ADDR[7]~input_o\ & \MEM_ADDR[6]~input_o\ & 
\MEM_ADDR[5]~input_o\ & \MEM_ADDR[4]~input_o\ & \MEM_ADDR[3]~input_o\ & \MEM_ADDR[2]~input_o\ & \MEM_ADDR[1]~input_o\ & \MEM_ADDR[0]~input_o\);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAOUT_bus\(0);

\Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\ <= \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAOUT_bus\(0);

\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(0);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(1);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(2);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(3);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(4);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(5);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(6);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(7);

\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(0);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(1);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(2);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(3);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(4);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(5);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(6);
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(7);

\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ <= (gnd & gnd & gnd & \CLOCK_50M~input_o\);

\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ <= (\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ & \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ & 
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ & \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ & \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ & 
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ & \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ & \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\);

\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN5\ <= \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\(5);

\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ <= (\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ & \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ & 
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ & \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ & \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ & 
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ & \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ & \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\);
\ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\ <= NOT \Timing_Circuit:vcount[9]~DUPLICATE_q\;
\ALT_INV_Timing_Circuit:vcount[8]~DUPLICATE_q\ <= NOT \Timing_Circuit:vcount[8]~DUPLICATE_q\;
\ALT_INV_MEM_ADDR[14]~input_o\ <= NOT \MEM_ADDR[14]~input_o\;
\ALT_INV_MEM_ADDR[13]~input_o\ <= NOT \MEM_ADDR[13]~input_o\;
\ALT_INV_MEM_WR~input_o\ <= NOT \MEM_WR~input_o\;
\ALT_INV_RESET~input_o\ <= NOT \RESET~input_o\;
\ALT_INV_Equal4~2_combout\ <= NOT \Equal4~2_combout\;
\ALT_INV_Equal4~1_combout\ <= NOT \Equal4~1_combout\;
\ALT_INV_vcount~12_combout\ <= NOT \vcount~12_combout\;
\ALT_INV_Equal4~0_combout\ <= NOT \Equal4~0_combout\;
\ALT_INV_vcount~11_combout\ <= NOT \vcount~11_combout\;
\ALT_INV_Equal0~2_combout\ <= NOT \Equal0~2_combout\;
\ALT_INV_vcount~10_combout\ <= NOT \vcount~10_combout\;
\ALT_INV_hs1~0_combout\ <= NOT \hs1~0_combout\;
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\ALT_INV_vcount~8_combout\ <= NOT \vcount~8_combout\;
\ALT_INV_vcount~7_combout\ <= NOT \vcount~7_combout\;
\ALT_INV_hcount~2_combout\ <= NOT \hcount~2_combout\;
\ALT_INV_hcount~1_combout\ <= NOT \hcount~1_combout\;
\ALT_INV_hcount~0_combout\ <= NOT \hcount~0_combout\;
\ALT_INV_vcount~2_combout\ <= NOT \vcount~2_combout\;
\ALT_INV_Timing_Circuit:vcount[0]~q\ <= NOT \Timing_Circuit:vcount[0]~q\;
\ALT_INV_Timing_Circuit:vcount[1]~q\ <= NOT \Timing_Circuit:vcount[1]~q\;
\ALT_INV_vcount~1_combout\ <= NOT \vcount~1_combout\;
\ALT_INV_Equal0~1_combout\ <= NOT \Equal0~1_combout\;
\ALT_INV_Timing_Circuit:hcount[0]~q\ <= NOT \Timing_Circuit:hcount[0]~q\;
\ALT_INV_Timing_Circuit:hcount[1]~q\ <= NOT \Timing_Circuit:hcount[1]~q\;
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ALT_INV_vs1~q\ <= NOT \vs1~q\;
\ALT_INV_hs1~q\ <= NOT \hs1~q\;
\ALT_INV_Timing_Circuit:vcount[4]~q\ <= NOT \Timing_Circuit:vcount[4]~q\;
\ALT_INV_Timing_Circuit:vcount[3]~q\ <= NOT \Timing_Circuit:vcount[3]~q\;
\ALT_INV_Timing_Circuit:vcount[2]~q\ <= NOT \Timing_Circuit:vcount[2]~q\;
\ALT_INV_Timing_Circuit:hcount[6]~q\ <= NOT \Timing_Circuit:hcount[6]~q\;
\ALT_INV_Timing_Circuit:hcount[5]~q\ <= NOT \Timing_Circuit:hcount[5]~q\;
\ALT_INV_Timing_Circuit:hcount[4]~q\ <= NOT \Timing_Circuit:hcount[4]~q\;
\ALT_INV_Timing_Circuit:hcount[3]~q\ <= NOT \Timing_Circuit:hcount[3]~q\;
\ALT_INV_Timing_Circuit:hcount[2]~q\ <= NOT \Timing_Circuit:hcount[2]~q\;
\ALT_INV_LessThan3~0_combout\ <= NOT \LessThan3~0_combout\;
\ALT_INV_Timing_Circuit:vcount[5]~q\ <= NOT \Timing_Circuit:vcount[5]~q\;
\ALT_INV_Timing_Circuit:vcount[6]~q\ <= NOT \Timing_Circuit:vcount[6]~q\;
\ALT_INV_Timing_Circuit:vcount[7]~q\ <= NOT \Timing_Circuit:vcount[7]~q\;
\ALT_INV_Timing_Circuit:hcount[7]~q\ <= NOT \Timing_Circuit:hcount[7]~q\;
\ALT_INV_Timing_Circuit:hcount[8]~q\ <= NOT \Timing_Circuit:hcount[8]~q\;
\ALT_INV_Timing_Circuit:hcount[9]~q\ <= NOT \Timing_Circuit:hcount[9]~q\;
\ALT_INV_Timing_Circuit:vcount[9]~q\ <= NOT \Timing_Circuit:vcount[9]~q\;
\ALT_INV_Timing_Circuit:vcount[8]~q\ <= NOT \Timing_Circuit:vcount[8]~q\;
\ALT_INV_vs2~q\ <= NOT \vs2~q\;
\ALT_INV_hs2~q\ <= NOT \hs2~q\;
ALT_INV_paddr(13) <= NOT paddr(13);
ALT_INV_paddr(14) <= NOT paddr(14);
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(1) <= NOT \Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1);
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0) <= NOT \Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0);
\ALT_INV_VGA_VS~reg0_q\ <= NOT \VGA_VS~reg0_q\;
\ALT_INV_VGA_HS~reg0_q\ <= NOT \VGA_HS~reg0_q\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(1) <= NOT \Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1);
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(0) <= NOT \Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0);
\ALT_INV_Add0~37_sumout\ <= NOT \Add0~37_sumout\;
\ALT_INV_Add0~33_sumout\ <= NOT \Add0~33_sumout\;
\ALT_INV_Add1~37_sumout\ <= NOT \Add1~37_sumout\;
\ALT_INV_Add1~33_sumout\ <= NOT \Add1~33_sumout\;
\ALT_INV_Add0~29_sumout\ <= NOT \Add0~29_sumout\;
\ALT_INV_Add0~25_sumout\ <= NOT \Add0~25_sumout\;
\ALT_INV_Add0~21_sumout\ <= NOT \Add0~21_sumout\;
\ALT_INV_Add1~29_sumout\ <= NOT \Add1~29_sumout\;
\ALT_INV_Add1~25_sumout\ <= NOT \Add1~25_sumout\;
\ALT_INV_Add1~21_sumout\ <= NOT \Add1~21_sumout\;
\ALT_INV_Add1~17_sumout\ <= NOT \Add1~17_sumout\;
\ALT_INV_Add1~13_sumout\ <= NOT \Add1~13_sumout\;
\ALT_INV_Add0~17_sumout\ <= NOT \Add0~17_sumout\;
\ALT_INV_Add0~13_sumout\ <= NOT \Add0~13_sumout\;
\ALT_INV_Add0~9_sumout\ <= NOT \Add0~9_sumout\;
\ALT_INV_Add1~9_sumout\ <= NOT \Add1~9_sumout\;
\ALT_INV_Add1~5_sumout\ <= NOT \Add1~5_sumout\;
\ALT_INV_Add1~1_sumout\ <= NOT \Add1~1_sumout\;
\ALT_INV_Add0~5_sumout\ <= NOT \Add0~5_sumout\;
\ALT_INV_Add0~1_sumout\ <= NOT \Add0~1_sumout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~PORTBDATAOUT0\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\;
\Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~portadataout\ <= NOT \Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\;

-- Location: IOOBUF_X60_Y0_N36
\PCLOCK~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	devoe => ww_devoe,
	o => ww_PCLOCK);

-- Location: IOOBUF_X8_Y0_N53
\MEM_OUT[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_MEM_OUT(0));

-- Location: IOOBUF_X8_Y0_N36
\MEM_OUT[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_MEM_OUT(1));

-- Location: IOOBUF_X8_Y0_N19
\MEM_OUT[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_MEM_OUT(2));

-- Location: IOOBUF_X14_Y0_N2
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

-- Location: IOOBUF_X18_Y0_N93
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

-- Location: IOOBUF_X12_Y0_N36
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

-- Location: IOOBUF_X24_Y0_N36
\R[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_R(0));

-- Location: IOOBUF_X34_Y0_N93
\R[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_R(1));

-- Location: IOOBUF_X36_Y0_N36
\R[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_R(2));

-- Location: IOOBUF_X36_Y0_N53
\R[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_R(3));

-- Location: IOOBUF_X34_Y0_N59
\R[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_R(4));

-- Location: IOOBUF_X32_Y0_N53
\R[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_R(5));

-- Location: IOOBUF_X36_Y0_N19
\R[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_R(6));

-- Location: IOOBUF_X24_Y0_N2
\R[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_R(7));

-- Location: IOOBUF_X20_Y0_N19
\G[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_G(0));

-- Location: IOOBUF_X20_Y0_N2
\G[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_G(1));

-- Location: IOOBUF_X16_Y0_N53
\G[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_G(2));

-- Location: IOOBUF_X16_Y0_N19
\G[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_G(3));

-- Location: IOOBUF_X20_Y0_N53
\G[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_G(4));

-- Location: IOOBUF_X16_Y0_N36
\G[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_G(5));

-- Location: IOOBUF_X20_Y0_N36
\G[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_G(6));

-- Location: IOOBUF_X16_Y0_N2
\G[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_G(7));

-- Location: IOOBUF_X22_Y0_N53
\B[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_B(0));

-- Location: IOOBUF_X18_Y0_N76
\B[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_B(1));

-- Location: IOOBUF_X26_Y0_N93
\B[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_B(2));

-- Location: IOOBUF_X24_Y0_N53
\B[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_B(3));

-- Location: IOOBUF_X26_Y0_N42
\B[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_B(4));

-- Location: IOOBUF_X26_Y0_N59
\B[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_B(5));

-- Location: IOOBUF_X18_Y0_N42
\B[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_B(6));

-- Location: IOOBUF_X26_Y0_N76
\B[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
	devoe => ww_devoe,
	o => ww_B(7));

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
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT\ : cyclonev_pll_refclk_select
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
	clkin => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\,
	clkout => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	extswitchbuf => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\);

-- Location: IOIBUF_X12_Y0_N1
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
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL\ : cyclonev_fractional_pll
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
	coreclkfb => \VGA_PLL|vgapll_inst|altera_pll_i|fboutclk_wire\(0),
	ecnc1test => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\,
	nresync => \RESET~input_o\,
	refclkin => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	shift => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftdonein => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	cntnen => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	fbclk => \VGA_PLL|vgapll_inst|altera_pll_i|fboutclk_wire\(0),
	tclk => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	vcoph => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\,
	mhi => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\);

-- Location: PLLRECONFIG_X0_Y19_N0
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG\ : cyclonev_pll_reconfig
-- pragma translate_off
GENERIC MAP (
  fractional_pll_index => 0)
-- pragma translate_on
PORT MAP (
	cntnen => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	mhi => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\,
	shift => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftenm => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	shiften => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\);

-- Location: PLLOUTPUTCOUNTER_X0_Y19_N1
\VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER\ : cyclonev_pll_output_counter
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
	nen0 => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	shift0 => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN5\,
	tclk0 => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	up0 => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	vco0ph => \VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\,
	divclk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire\(0));

-- Location: CLKCTRL_G7
\VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire\(0),
	outclk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\);

-- Location: IOIBUF_X4_Y0_N18
\MEM_ADDR[13]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(13),
	o => \MEM_ADDR[13]~input_o\);

-- Location: IOIBUF_X8_Y0_N1
\MEM_ADDR[14]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(14),
	o => \MEM_ADDR[14]~input_o\);

-- Location: IOIBUF_X2_Y0_N58
\MEM_WR~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_WR,
	o => \MEM_WR~input_o\);

-- Location: MLABCELL_X8_Y32_N45
\Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2) = ( \MEM_WR~input_o\ & ( (!\MEM_ADDR[13]~input_o\ & \MEM_ADDR[14]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000100010001000100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_MEM_ADDR[13]~input_o\,
	datab => \ALT_INV_MEM_ADDR[14]~input_o\,
	dataf => \ALT_INV_MEM_WR~input_o\,
	combout => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2));

-- Location: CLKCTRL_G5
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

-- Location: LABCELL_X13_Y32_N0
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( \Timing_Circuit:hcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add1~34\ = CARRY(( \Timing_Circuit:hcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Timing_Circuit:hcount[0]~q\,
	cin => GND,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: FF_X13_Y32_N1
\Timing_Circuit:hcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:hcount[0]~q\);

-- Location: LABCELL_X13_Y32_N3
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( \Timing_Circuit:hcount[1]~q\ ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~38\ = CARRY(( \Timing_Circuit:hcount[1]~q\ ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Timing_Circuit:hcount[1]~q\,
	cin => \Add1~34\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: FF_X13_Y32_N4
\Timing_Circuit:hcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~37_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:hcount[1]~q\);

-- Location: LABCELL_X13_Y32_N6
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( \Timing_Circuit:hcount[2]~q\ ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~14\ = CARRY(( \Timing_Circuit:hcount[2]~q\ ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Timing_Circuit:hcount[2]~q\,
	cin => \Add1~38\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\);

-- Location: FF_X13_Y32_N8
\Timing_Circuit:hcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~13_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:hcount[2]~q\);

-- Location: LABCELL_X13_Y32_N9
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( \Timing_Circuit:hcount[3]~q\ ) + ( GND ) + ( \Add1~14\ ))
-- \Add1~18\ = CARRY(( \Timing_Circuit:hcount[3]~q\ ) + ( GND ) + ( \Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Timing_Circuit:hcount[3]~q\,
	cin => \Add1~14\,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: FF_X13_Y32_N11
\Timing_Circuit:hcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~17_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:hcount[3]~q\);

-- Location: LABCELL_X13_Y32_N54
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( \Timing_Circuit:hcount[3]~q\ & ( (\Timing_Circuit:hcount[1]~q\ & (\Timing_Circuit:hcount[2]~q\ & \Timing_Circuit:hcount[0]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Timing_Circuit:hcount[1]~q\,
	datab => \ALT_INV_Timing_Circuit:hcount[2]~q\,
	datac => \ALT_INV_Timing_Circuit:hcount[0]~q\,
	dataf => \ALT_INV_Timing_Circuit:hcount[3]~q\,
	combout => \Equal0~1_combout\);

-- Location: LABCELL_X13_Y32_N12
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( \Timing_Circuit:hcount[4]~q\ ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~22\ = CARRY(( \Timing_Circuit:hcount[4]~q\ ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Timing_Circuit:hcount[4]~q\,
	cin => \Add1~18\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: FF_X13_Y32_N14
\Timing_Circuit:hcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~21_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:hcount[4]~q\);

-- Location: LABCELL_X13_Y32_N15
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( \Timing_Circuit:hcount[5]~q\ ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~26\ = CARRY(( \Timing_Circuit:hcount[5]~q\ ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Timing_Circuit:hcount[5]~q\,
	cin => \Add1~22\,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: LABCELL_X13_Y32_N57
\hcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \hcount~2_combout\ = ( \Equal0~0_combout\ & ( (\Add1~25_sumout\ & !\Equal0~1_combout\) ) ) # ( !\Equal0~0_combout\ & ( \Add1~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add1~25_sumout\,
	datad => \ALT_INV_Equal0~1_combout\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \hcount~2_combout\);

-- Location: FF_X13_Y32_N59
\Timing_Circuit:hcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \hcount~2_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:hcount[5]~q\);

-- Location: LABCELL_X13_Y32_N18
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( \Timing_Circuit:hcount[6]~q\ ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~30\ = CARRY(( \Timing_Circuit:hcount[6]~q\ ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Timing_Circuit:hcount[6]~q\,
	cin => \Add1~26\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: FF_X13_Y32_N20
\Timing_Circuit:hcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~29_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:hcount[6]~q\);

-- Location: LABCELL_X13_Y32_N21
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( \Timing_Circuit:hcount[7]~q\ ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~10\ = CARRY(( \Timing_Circuit:hcount[7]~q\ ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Timing_Circuit:hcount[7]~q\,
	cin => \Add1~30\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: FF_X13_Y32_N23
\Timing_Circuit:hcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Add1~9_sumout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:hcount[7]~q\);

-- Location: LABCELL_X13_Y32_N24
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( \Timing_Circuit:hcount[8]~q\ ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~6\ = CARRY(( \Timing_Circuit:hcount[8]~q\ ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Timing_Circuit:hcount[8]~q\,
	cin => \Add1~10\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: LABCELL_X13_Y32_N51
\hcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \hcount~1_combout\ = ( \Equal0~0_combout\ & ( (\Add1~5_sumout\ & !\Equal0~1_combout\) ) ) # ( !\Equal0~0_combout\ & ( \Add1~5_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add1~5_sumout\,
	datad => \ALT_INV_Equal0~1_combout\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \hcount~1_combout\);

-- Location: FF_X13_Y32_N53
\Timing_Circuit:hcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \hcount~1_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:hcount[8]~q\);

-- Location: LABCELL_X13_Y32_N27
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( \Timing_Circuit:hcount[9]~q\ ) + ( GND ) + ( \Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Timing_Circuit:hcount[9]~q\,
	cin => \Add1~6\,
	sumout => \Add1~1_sumout\);

-- Location: LABCELL_X13_Y32_N48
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

-- Location: FF_X13_Y32_N50
\Timing_Circuit:hcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \hcount~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:hcount[9]~q\);

-- Location: LABCELL_X13_Y32_N36
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( \Timing_Circuit:hcount[9]~q\ & ( !\Timing_Circuit:hcount[6]~q\ & ( (\Timing_Circuit:hcount[8]~q\ & (!\Timing_Circuit:hcount[5]~q\ & (!\Timing_Circuit:hcount[7]~q\ & \Timing_Circuit:hcount[4]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Timing_Circuit:hcount[8]~q\,
	datab => \ALT_INV_Timing_Circuit:hcount[5]~q\,
	datac => \ALT_INV_Timing_Circuit:hcount[7]~q\,
	datad => \ALT_INV_Timing_Circuit:hcount[4]~q\,
	datae => \ALT_INV_Timing_Circuit:hcount[9]~q\,
	dataf => \ALT_INV_Timing_Circuit:hcount[6]~q\,
	combout => \Equal0~0_combout\);

-- Location: FF_X12_Y32_N10
\Timing_Circuit:vcount[8]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[8]~DUPLICATE_q\);

-- Location: LABCELL_X11_Y32_N24
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_sumout\ = SUM(( \Timing_Circuit:vcount[8]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~10\ ))
-- \Add0~2\ = CARRY(( \Timing_Circuit:vcount[8]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Timing_Circuit:vcount[8]~DUPLICATE_q\,
	cin => \Add0~10\,
	sumout => \Add0~1_sumout\,
	cout => \Add0~2\);

-- Location: LABCELL_X11_Y32_N27
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_sumout\ = SUM(( \Timing_Circuit:vcount[9]~q\ ) + ( GND ) + ( \Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Timing_Circuit:vcount[9]~q\,
	cin => \Add0~2\,
	sumout => \Add0~5_sumout\);

-- Location: LABCELL_X11_Y32_N39
\vcount~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~3_combout\ = ( \Timing_Circuit:vcount[9]~q\ & ( \Add0~5_sumout\ & ( (!\vcount~2_combout\) # ((!\vcount~1_combout\) # ((!\Equal0~0_combout\) # (!\Equal0~1_combout\))) ) ) ) # ( !\Timing_Circuit:vcount[9]~q\ & ( \Add0~5_sumout\ & ( 
-- (\Equal0~0_combout\ & (\Equal0~1_combout\ & ((!\vcount~2_combout\) # (!\vcount~1_combout\)))) ) ) ) # ( \Timing_Circuit:vcount[9]~q\ & ( !\Add0~5_sumout\ & ( (!\Equal0~0_combout\) # (!\Equal0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111000000000000000011101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~2_combout\,
	datab => \ALT_INV_vcount~1_combout\,
	datac => \ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_Equal0~1_combout\,
	datae => \ALT_INV_Timing_Circuit:vcount[9]~q\,
	dataf => \ALT_INV_Add0~5_sumout\,
	combout => \vcount~3_combout\);

-- Location: FF_X11_Y32_N41
\Timing_Circuit:vcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~3_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[9]~q\);

-- Location: LABCELL_X11_Y32_N30
\vcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~1_combout\ = ( !\Timing_Circuit:vcount[5]~q\ & ( !\Timing_Circuit:vcount[8]~DUPLICATE_q\ & ( (!\Timing_Circuit:vcount[7]~q\ & (!\Timing_Circuit:vcount[4]~q\ & (!\Timing_Circuit:vcount[6]~q\ & \Timing_Circuit:vcount[9]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Timing_Circuit:vcount[7]~q\,
	datab => \ALT_INV_Timing_Circuit:vcount[4]~q\,
	datac => \ALT_INV_Timing_Circuit:vcount[6]~q\,
	datad => \ALT_INV_Timing_Circuit:vcount[9]~q\,
	datae => \ALT_INV_Timing_Circuit:vcount[5]~q\,
	dataf => \ALT_INV_Timing_Circuit:vcount[8]~DUPLICATE_q\,
	combout => \vcount~1_combout\);

-- Location: LABCELL_X11_Y32_N0
\Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~37_sumout\ = SUM(( \Timing_Circuit:vcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add0~38\ = CARRY(( \Timing_Circuit:vcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Timing_Circuit:vcount[0]~q\,
	cin => GND,
	sumout => \Add0~37_sumout\,
	cout => \Add0~38\);

-- Location: LABCELL_X11_Y32_N45
\vcount~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~12_combout\ = ( \Timing_Circuit:vcount[0]~q\ & ( \Add0~37_sumout\ & ( (!\vcount~2_combout\) # ((!\vcount~1_combout\) # ((!\Equal0~0_combout\) # (!\Equal0~1_combout\))) ) ) ) # ( !\Timing_Circuit:vcount[0]~q\ & ( \Add0~37_sumout\ & ( 
-- (\Equal0~0_combout\ & (\Equal0~1_combout\ & ((!\vcount~2_combout\) # (!\vcount~1_combout\)))) ) ) ) # ( \Timing_Circuit:vcount[0]~q\ & ( !\Add0~37_sumout\ & ( (!\Equal0~0_combout\) # (!\Equal0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111000000000000000011101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~2_combout\,
	datab => \ALT_INV_vcount~1_combout\,
	datac => \ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_Equal0~1_combout\,
	datae => \ALT_INV_Timing_Circuit:vcount[0]~q\,
	dataf => \ALT_INV_Add0~37_sumout\,
	combout => \vcount~12_combout\);

-- Location: FF_X11_Y32_N47
\Timing_Circuit:vcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~12_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[0]~q\);

-- Location: LABCELL_X11_Y32_N3
\Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~33_sumout\ = SUM(( \Timing_Circuit:vcount[1]~q\ ) + ( GND ) + ( \Add0~38\ ))
-- \Add0~34\ = CARRY(( \Timing_Circuit:vcount[1]~q\ ) + ( GND ) + ( \Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Timing_Circuit:vcount[1]~q\,
	cin => \Add0~38\,
	sumout => \Add0~33_sumout\,
	cout => \Add0~34\);

-- Location: LABCELL_X11_Y32_N51
\vcount~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~10_combout\ = ( \Add0~33_sumout\ & ( ((\Equal0~1_combout\ & \Equal0~0_combout\)) # (\Timing_Circuit:vcount[1]~q\) ) ) # ( !\Add0~33_sumout\ & ( (\Timing_Circuit:vcount[1]~q\ & ((!\Equal0~1_combout\) # (!\Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111010000000001111101000000101111111110000010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_Timing_Circuit:vcount[1]~q\,
	dataf => \ALT_INV_Add0~33_sumout\,
	combout => \vcount~10_combout\);

-- Location: FF_X11_Y32_N53
\Timing_Circuit:vcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~10_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[1]~q\);

-- Location: LABCELL_X11_Y32_N6
\Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~21_sumout\ = SUM(( \Timing_Circuit:vcount[2]~q\ ) + ( GND ) + ( \Add0~34\ ))
-- \Add0~22\ = CARRY(( \Timing_Circuit:vcount[2]~q\ ) + ( GND ) + ( \Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Timing_Circuit:vcount[2]~q\,
	cin => \Add0~34\,
	sumout => \Add0~21_sumout\,
	cout => \Add0~22\);

-- Location: LABCELL_X11_Y32_N36
\vcount~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~7_combout\ = ( \Timing_Circuit:vcount[2]~q\ & ( \Add0~21_sumout\ & ( (!\vcount~2_combout\) # ((!\vcount~1_combout\) # ((!\Equal0~1_combout\) # (!\Equal0~0_combout\))) ) ) ) # ( !\Timing_Circuit:vcount[2]~q\ & ( \Add0~21_sumout\ & ( 
-- (\Equal0~1_combout\ & (\Equal0~0_combout\ & ((!\vcount~2_combout\) # (!\vcount~1_combout\)))) ) ) ) # ( \Timing_Circuit:vcount[2]~q\ & ( !\Add0~21_sumout\ & ( (!\Equal0~1_combout\) # (!\Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111000000000000000011101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~2_combout\,
	datab => \ALT_INV_vcount~1_combout\,
	datac => \ALT_INV_Equal0~1_combout\,
	datad => \ALT_INV_Equal0~0_combout\,
	datae => \ALT_INV_Timing_Circuit:vcount[2]~q\,
	dataf => \ALT_INV_Add0~21_sumout\,
	combout => \vcount~7_combout\);

-- Location: FF_X11_Y32_N38
\Timing_Circuit:vcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~7_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[2]~q\);

-- Location: LABCELL_X11_Y32_N54
\vcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~2_combout\ = ( !\Timing_Circuit:vcount[1]~q\ & ( (\Timing_Circuit:vcount[3]~q\ & (\Timing_Circuit:vcount[2]~q\ & !\Timing_Circuit:vcount[0]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000000000000110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Timing_Circuit:vcount[3]~q\,
	datac => \ALT_INV_Timing_Circuit:vcount[2]~q\,
	datad => \ALT_INV_Timing_Circuit:vcount[0]~q\,
	dataf => \ALT_INV_Timing_Circuit:vcount[1]~q\,
	combout => \vcount~2_combout\);

-- Location: LABCELL_X11_Y32_N9
\Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~25_sumout\ = SUM(( \Timing_Circuit:vcount[3]~q\ ) + ( GND ) + ( \Add0~22\ ))
-- \Add0~26\ = CARRY(( \Timing_Circuit:vcount[3]~q\ ) + ( GND ) + ( \Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Timing_Circuit:vcount[3]~q\,
	cin => \Add0~22\,
	sumout => \Add0~25_sumout\,
	cout => \Add0~26\);

-- Location: LABCELL_X11_Y32_N42
\vcount~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~8_combout\ = ( \Timing_Circuit:vcount[3]~q\ & ( \Add0~25_sumout\ & ( (!\vcount~2_combout\) # ((!\vcount~1_combout\) # ((!\Equal0~1_combout\) # (!\Equal0~0_combout\))) ) ) ) # ( !\Timing_Circuit:vcount[3]~q\ & ( \Add0~25_sumout\ & ( 
-- (\Equal0~1_combout\ & (\Equal0~0_combout\ & ((!\vcount~2_combout\) # (!\vcount~1_combout\)))) ) ) ) # ( \Timing_Circuit:vcount[3]~q\ & ( !\Add0~25_sumout\ & ( (!\Equal0~1_combout\) # (!\Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111000000000000000011101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~2_combout\,
	datab => \ALT_INV_vcount~1_combout\,
	datac => \ALT_INV_Equal0~1_combout\,
	datad => \ALT_INV_Equal0~0_combout\,
	datae => \ALT_INV_Timing_Circuit:vcount[3]~q\,
	dataf => \ALT_INV_Add0~25_sumout\,
	combout => \vcount~8_combout\);

-- Location: FF_X11_Y32_N44
\Timing_Circuit:vcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~8_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[3]~q\);

-- Location: LABCELL_X11_Y32_N12
\Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~29_sumout\ = SUM(( \Timing_Circuit:vcount[4]~q\ ) + ( GND ) + ( \Add0~26\ ))
-- \Add0~30\ = CARRY(( \Timing_Circuit:vcount[4]~q\ ) + ( GND ) + ( \Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Timing_Circuit:vcount[4]~q\,
	cin => \Add0~26\,
	sumout => \Add0~29_sumout\,
	cout => \Add0~30\);

-- Location: LABCELL_X11_Y32_N48
\vcount~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~9_combout\ = ( \Add0~29_sumout\ & ( ((\Equal0~1_combout\ & \Equal0~0_combout\)) # (\Timing_Circuit:vcount[4]~q\) ) ) # ( !\Add0~29_sumout\ & ( (\Timing_Circuit:vcount[4]~q\ & ((!\Equal0~1_combout\) # (!\Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datab => \ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_Timing_Circuit:vcount[4]~q\,
	dataf => \ALT_INV_Add0~29_sumout\,
	combout => \vcount~9_combout\);

-- Location: FF_X11_Y32_N49
\Timing_Circuit:vcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~9_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[4]~q\);

-- Location: LABCELL_X11_Y32_N15
\Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~17_sumout\ = SUM(( \Timing_Circuit:vcount[5]~q\ ) + ( GND ) + ( \Add0~30\ ))
-- \Add0~18\ = CARRY(( \Timing_Circuit:vcount[5]~q\ ) + ( GND ) + ( \Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Timing_Circuit:vcount[5]~q\,
	cin => \Add0~30\,
	sumout => \Add0~17_sumout\,
	cout => \Add0~18\);

-- Location: LABCELL_X12_Y32_N6
\vcount~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~6_combout\ = ( \Add0~17_sumout\ & ( ((\Equal0~1_combout\ & \Equal0~0_combout\)) # (\Timing_Circuit:vcount[5]~q\) ) ) # ( !\Add0~17_sumout\ & ( (\Timing_Circuit:vcount[5]~q\ & ((!\Equal0~1_combout\) # (!\Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101110000000001110111000010001111111110001000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datab => \ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_Timing_Circuit:vcount[5]~q\,
	dataf => \ALT_INV_Add0~17_sumout\,
	combout => \vcount~6_combout\);

-- Location: FF_X12_Y32_N7
\Timing_Circuit:vcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~6_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[5]~q\);

-- Location: LABCELL_X11_Y32_N18
\Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~13_sumout\ = SUM(( \Timing_Circuit:vcount[6]~q\ ) + ( GND ) + ( \Add0~18\ ))
-- \Add0~14\ = CARRY(( \Timing_Circuit:vcount[6]~q\ ) + ( GND ) + ( \Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Timing_Circuit:vcount[6]~q\,
	cin => \Add0~18\,
	sumout => \Add0~13_sumout\,
	cout => \Add0~14\);

-- Location: LABCELL_X12_Y32_N51
\vcount~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~5_combout\ = ( \Add0~13_sumout\ & ( ((\Equal0~1_combout\ & \Equal0~0_combout\)) # (\Timing_Circuit:vcount[6]~q\) ) ) # ( !\Add0~13_sumout\ & ( (\Timing_Circuit:vcount[6]~q\ & ((!\Equal0~1_combout\) # (!\Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111010000000001111101000000101111111110000010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_Timing_Circuit:vcount[6]~q\,
	dataf => \ALT_INV_Add0~13_sumout\,
	combout => \vcount~5_combout\);

-- Location: FF_X12_Y32_N53
\Timing_Circuit:vcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~5_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[6]~q\);

-- Location: LABCELL_X11_Y32_N21
\Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~9_sumout\ = SUM(( \Timing_Circuit:vcount[7]~q\ ) + ( GND ) + ( \Add0~14\ ))
-- \Add0~10\ = CARRY(( \Timing_Circuit:vcount[7]~q\ ) + ( GND ) + ( \Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Timing_Circuit:vcount[7]~q\,
	cin => \Add0~14\,
	sumout => \Add0~9_sumout\,
	cout => \Add0~10\);

-- Location: LABCELL_X12_Y32_N42
\vcount~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~4_combout\ = (!\Equal0~1_combout\ & (((\Timing_Circuit:vcount[7]~q\)))) # (\Equal0~1_combout\ & ((!\Equal0~0_combout\ & ((\Timing_Circuit:vcount[7]~q\))) # (\Equal0~0_combout\ & (\Add0~9_sumout\))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000111101111000000011110111100000001111011110000000111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datab => \ALT_INV_Equal0~0_combout\,
	datac => \ALT_INV_Add0~9_sumout\,
	datad => \ALT_INV_Timing_Circuit:vcount[7]~q\,
	combout => \vcount~4_combout\);

-- Location: FF_X12_Y32_N43
\Timing_Circuit:vcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~4_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[7]~q\);

-- Location: LABCELL_X12_Y32_N9
\vcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~0_combout\ = (!\Equal0~1_combout\ & (((\Timing_Circuit:vcount[8]~q\)))) # (\Equal0~1_combout\ & ((!\Equal0~0_combout\ & ((\Timing_Circuit:vcount[8]~q\))) # (\Equal0~0_combout\ & (\Add0~1_sumout\))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000111101111000000011110111100000001111011110000000111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datab => \ALT_INV_Equal0~0_combout\,
	datac => \ALT_INV_Add0~1_sumout\,
	datad => \ALT_INV_Timing_Circuit:vcount[8]~q\,
	combout => \vcount~0_combout\);

-- Location: FF_X12_Y32_N11
\Timing_Circuit:vcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[8]~q\);

-- Location: LABCELL_X12_Y32_N48
\LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~0_combout\ = ( \Timing_Circuit:vcount[6]~q\ & ( (\Timing_Circuit:vcount[7]~q\ & (\Timing_Circuit:vcount[5]~q\ & \Timing_Circuit:vcount[8]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Timing_Circuit:vcount[7]~q\,
	datac => \ALT_INV_Timing_Circuit:vcount[5]~q\,
	datad => \ALT_INV_Timing_Circuit:vcount[8]~DUPLICATE_q\,
	dataf => \ALT_INV_Timing_Circuit:vcount[6]~q\,
	combout => \LessThan3~0_combout\);

-- Location: FF_X11_Y32_N40
\Timing_Circuit:vcount[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vcount~3_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Timing_Circuit:vcount[9]~DUPLICATE_q\);

-- Location: LABCELL_X12_Y32_N0
\Timing_Circuit~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Timing_Circuit~0_combout\ = ( \Timing_Circuit:hcount[7]~q\ & ( \Timing_Circuit:hcount[8]~q\ & ( (!\LessThan3~0_combout\ & (!\Timing_Circuit:hcount[9]~q\ & !\Timing_Circuit:vcount[9]~DUPLICATE_q\)) ) ) ) # ( !\Timing_Circuit:hcount[7]~q\ & ( 
-- \Timing_Circuit:hcount[8]~q\ & ( (!\LessThan3~0_combout\ & (!\Timing_Circuit:hcount[9]~q\ & !\Timing_Circuit:vcount[9]~DUPLICATE_q\)) ) ) ) # ( \Timing_Circuit:hcount[7]~q\ & ( !\Timing_Circuit:hcount[8]~q\ & ( (!\LessThan3~0_combout\ & 
-- (!\Timing_Circuit:hcount[9]~q\ & !\Timing_Circuit:vcount[9]~DUPLICATE_q\)) ) ) ) # ( !\Timing_Circuit:hcount[7]~q\ & ( !\Timing_Circuit:hcount[8]~q\ & ( (!\LessThan3~0_combout\ & !\Timing_Circuit:vcount[9]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000100000001000000010000000100000001000000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan3~0_combout\,
	datab => \ALT_INV_Timing_Circuit:hcount[9]~q\,
	datac => \ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\,
	datae => \ALT_INV_Timing_Circuit:hcount[7]~q\,
	dataf => \ALT_INV_Timing_Circuit:hcount[8]~q\,
	combout => \Timing_Circuit~0_combout\);

-- Location: FF_X12_Y32_N38
\paddr[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:vcount[8]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(14));

-- Location: FF_X12_Y32_N13
\paddr[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:vcount[7]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(13));

-- Location: LABCELL_X12_Y32_N21
\Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\ = ( !paddr(13) & ( paddr(14) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_paddr(14),
	dataf => ALT_INV_paddr(13),
	combout => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\);

-- Location: MLABCELL_X8_Y32_N18
\Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\ = (!\MEM_ADDR[13]~input_o\ & \MEM_ADDR[14]~input_o\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000100010001000100010001000100010001000100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_MEM_ADDR[13]~input_o\,
	datab => \ALT_INV_MEM_ADDR[14]~input_o\,
	combout => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\);

-- Location: LABCELL_X13_Y35_N30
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

-- Location: FF_X13_Y32_N32
\paddr[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:hcount[2]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(0));

-- Location: FF_X13_Y32_N38
\paddr[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:hcount[3]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(1));

-- Location: FF_X13_Y32_N40
\paddr[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:hcount[4]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(2));

-- Location: FF_X13_Y32_N46
\paddr[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:hcount[5]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(3));

-- Location: FF_X12_Y32_N23
\paddr[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:hcount[6]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(4));

-- Location: FF_X12_Y32_N58
\paddr[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:hcount[7]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(5));

-- Location: FF_X13_Y32_N44
\paddr[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:hcount[8]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(6));

-- Location: FF_X12_Y32_N20
\paddr[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:hcount[9]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(7));

-- Location: FF_X11_Y32_N34
\paddr[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:vcount[2]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(8));

-- Location: FF_X11_Y32_N29
\paddr[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:vcount[3]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(9));

-- Location: FF_X11_Y32_N2
\paddr[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:vcount[4]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(10));

-- Location: FF_X12_Y32_N41
\paddr[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit:vcount[5]~q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(11));

-- Location: LABCELL_X12_Y32_N18
\paddr[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \paddr[12]~feeder_combout\ = \Timing_Circuit:vcount[6]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Timing_Circuit:vcount[6]~q\,
	combout => \paddr[12]~feeder_combout\);

-- Location: FF_X12_Y32_N19
\paddr[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \paddr[12]~feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	ena => \Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => paddr(12));

-- Location: IOIBUF_X6_Y0_N52
\MEM_IN[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_IN(0),
	o => \MEM_IN[0]~input_o\);

-- Location: IOIBUF_X14_Y0_N35
\MEM_ADDR[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(0),
	o => \MEM_ADDR[0]~input_o\);

-- Location: IOIBUF_X6_Y0_N1
\MEM_ADDR[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(1),
	o => \MEM_ADDR[1]~input_o\);

-- Location: IOIBUF_X10_Y0_N58
\MEM_ADDR[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(2),
	o => \MEM_ADDR[2]~input_o\);

-- Location: IOIBUF_X12_Y0_N18
\MEM_ADDR[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(3),
	o => \MEM_ADDR[3]~input_o\);

-- Location: IOIBUF_X10_Y0_N92
\MEM_ADDR[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(4),
	o => \MEM_ADDR[4]~input_o\);

-- Location: IOIBUF_X12_Y0_N52
\MEM_ADDR[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(5),
	o => \MEM_ADDR[5]~input_o\);

-- Location: IOIBUF_X6_Y0_N35
\MEM_ADDR[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(6),
	o => \MEM_ADDR[6]~input_o\);

-- Location: IOIBUF_X14_Y0_N18
\MEM_ADDR[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(7),
	o => \MEM_ADDR[7]~input_o\);

-- Location: IOIBUF_X89_Y25_N38
\MEM_ADDR[8]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(8),
	o => \MEM_ADDR[8]~input_o\);

-- Location: IOIBUF_X10_Y0_N75
\MEM_ADDR[9]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(9),
	o => \MEM_ADDR[9]~input_o\);

-- Location: IOIBUF_X6_Y0_N18
\MEM_ADDR[10]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(10),
	o => \MEM_ADDR[10]~input_o\);

-- Location: IOIBUF_X89_Y25_N55
\MEM_ADDR[11]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(11),
	o => \MEM_ADDR[11]~input_o\);

-- Location: IOIBUF_X14_Y0_N52
\MEM_ADDR[12]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_ADDR(12),
	o => \MEM_ADDR[12]~input_o\);

-- Location: M10K_X5_Y34_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a6\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\,
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAOUT_bus\);

-- Location: FF_X8_Y32_N32
\Video_RAM|altsyncram_component|auto_generated|address_reg_b[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \MEM_ADDR[13]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0));

-- Location: MLABCELL_X8_Y32_N39
\Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2) = ( \MEM_ADDR[13]~input_o\ & ( !\MEM_ADDR[14]~input_o\ & ( \MEM_WR~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_MEM_WR~input_o\,
	datae => \ALT_INV_MEM_ADDR[13]~input_o\,
	dataf => \ALT_INV_MEM_ADDR[14]~input_o\,
	combout => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2));

-- Location: MLABCELL_X15_Y32_N36
\Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\ = ( paddr(13) & ( !paddr(14) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_paddr(14),
	dataf => ALT_INV_paddr(13),
	combout => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\);

-- Location: MLABCELL_X8_Y32_N42
\Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\ = (\MEM_ADDR[13]~input_o\ & !\MEM_ADDR[14]~input_o\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001000100010001000100010001000100010001000100010001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_MEM_ADDR[13]~input_o\,
	datab => \ALT_INV_MEM_ADDR[14]~input_o\,
	combout => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\);

-- Location: M10K_X14_Y31_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a3\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\,
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAOUT_bus\);

-- Location: MLABCELL_X8_Y32_N21
\Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2) = ( \MEM_WR~input_o\ & ( (\MEM_ADDR[13]~input_o\ & \MEM_ADDR[14]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_MEM_ADDR[13]~input_o\,
	datab => \ALT_INV_MEM_ADDR[14]~input_o\,
	dataf => \ALT_INV_MEM_WR~input_o\,
	combout => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2));

-- Location: MLABCELL_X15_Y32_N3
\Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\ = ( paddr(13) & ( paddr(14) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_paddr(14),
	dataf => ALT_INV_paddr(13),
	combout => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\);

-- Location: MLABCELL_X8_Y32_N54
\Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\ = ( \MEM_ADDR[13]~input_o\ & ( \MEM_ADDR[14]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_MEM_ADDR[13]~input_o\,
	dataf => \ALT_INV_MEM_ADDR[14]~input_o\,
	combout => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\);

-- Location: M10K_X5_Y35_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a9\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\,
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAOUT_bus\);

-- Location: MLABCELL_X8_Y32_N27
\Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2) = ( !\MEM_ADDR[13]~input_o\ & ( !\MEM_ADDR[14]~input_o\ & ( \MEM_WR~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_MEM_WR~input_o\,
	datae => \ALT_INV_MEM_ADDR[13]~input_o\,
	dataf => \ALT_INV_MEM_ADDR[14]~input_o\,
	combout => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2));

-- Location: MLABCELL_X15_Y32_N9
\Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2) = ( !paddr(13) & ( !paddr(14) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_paddr(14),
	dataf => ALT_INV_paddr(13),
	combout => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2));

-- Location: MLABCELL_X8_Y32_N3
\Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\ = ( !\MEM_ADDR[13]~input_o\ & ( !\MEM_ADDR[14]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_MEM_ADDR[13]~input_o\,
	dataf => \ALT_INV_MEM_ADDR[14]~input_o\,
	combout => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\);

-- Location: M10K_X14_Y28_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a0\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2),
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAOUT_bus\);

-- Location: FF_X8_Y32_N8
\Video_RAM|altsyncram_component|auto_generated|address_reg_b[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \MEM_ADDR[14]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1));

-- Location: MLABCELL_X8_Y32_N12
\Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\ = ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\ & ( \Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (\Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\)) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- ((\Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\))) ) ) ) # ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\ & ( \Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (\Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\)) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- ((\Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\))) ) ) ) # ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\ & ( !\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0)) # (\Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\) ) ) ) # ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\ & ( 
-- !\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & \Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011110011111100111101000100011101110100010001110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~PORTBDATAOUT0\,
	datab => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(0),
	datac => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~PORTBDATAOUT0\,
	datad => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~PORTBDATAOUT0\,
	datae => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~PORTBDATAOUT0\,
	dataf => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(1),
	combout => \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\);

-- Location: IOIBUF_X89_Y25_N21
\MEM_IN[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_IN(1),
	o => \MEM_IN[1]~input_o\);

-- Location: M10K_X14_Y34_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a7\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\,
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAOUT_bus\);

-- Location: M10K_X14_Y33_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a4\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\,
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAOUT_bus\);

-- Location: M10K_X14_Y30_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a1\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2),
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAOUT_bus\);

-- Location: M10K_X14_Y35_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a10\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\,
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAOUT_bus\);

-- Location: MLABCELL_X8_Y32_N48
\Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\ = ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\ & ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ & ( 
-- (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (((!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))) # (\Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\))) # 
-- (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (((\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1)) # (\Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\)))) ) ) ) # ( 
-- !\Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\ & ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ & ( (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- (\Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\ & ((\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- (((\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1)) # (\Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\)))) ) ) ) # ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\ & ( 
-- !\Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ & ( (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (((!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))) # 
-- (\Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (((\Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\ & 
-- !\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))))) ) ) ) # ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\ & ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ & ( 
-- (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (\Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\ & ((\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))))) # 
-- (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (((\Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\ & !\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001101000100110011110100010000000011011101111100111101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~PORTBDATAOUT0\,
	datab => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(0),
	datac => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~PORTBDATAOUT0\,
	datad => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(1),
	datae => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~PORTBDATAOUT0\,
	dataf => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~PORTBDATAOUT0\,
	combout => \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\);

-- Location: IOIBUF_X10_Y0_N41
\MEM_IN[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MEM_IN(2),
	o => \MEM_IN[2]~input_o\);

-- Location: M10K_X5_Y33_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a11\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\,
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAOUT_bus\);

-- Location: M10K_X14_Y29_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a2\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2),
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAOUT_bus\);

-- Location: M10K_X14_Y32_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a5\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\,
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAOUT_bus\);

-- Location: M10K_X5_Y32_N0
\Video_RAM|altsyncram_component|auto_generated|ram_block1a8\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2),
	portbre => VCC,
	clk0 => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\,
	ena1 => \Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\,
	portadatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAIN_bus\,
	portbdatain => \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAIN_bus\,
	portaaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTAADDR_bus\,
	portbaddr => \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAOUT_bus\,
	portbdataout => \Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAOUT_bus\);

-- Location: MLABCELL_X8_Y32_N9
\Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\ = ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\ & ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\ & ( 
-- (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & (((\Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0))))) # 
-- (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & (((!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0))) # (\Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\))) ) ) ) # ( 
-- !\Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\ & ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\ & ( (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & 
-- (((!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & \Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\)))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & 
-- (((!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0))) # (\Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\))) ) ) ) # ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\ & ( 
-- !\Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\ & ( (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & (((\Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\) # 
-- (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0))))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & (\Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\ & 
-- (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0)))) ) ) ) # ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\ & ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\ & ( 
-- (!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & (((!\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & \Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\)))) # 
-- (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & (\Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\ & (\Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000111000001000011011100110100110001111100010011110111111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~PORTBDATAOUT0\,
	datab => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(1),
	datac => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(0),
	datad => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~PORTBDATAOUT0\,
	datae => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~PORTBDATAOUT0\,
	dataf => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~PORTBDATAOUT0\,
	combout => \Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\);

-- Location: LABCELL_X13_Y32_N42
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = ( !\Add1~33_sumout\ & ( \Add1~9_sumout\ & ( (!\Add1~13_sumout\ & (\Add1~21_sumout\ & (!\Add1~37_sumout\ & !\Add1~17_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000100000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~13_sumout\,
	datab => \ALT_INV_Add1~21_sumout\,
	datac => \ALT_INV_Add1~37_sumout\,
	datad => \ALT_INV_Add1~17_sumout\,
	datae => \ALT_INV_Add1~33_sumout\,
	dataf => \ALT_INV_Add1~9_sumout\,
	combout => \Equal2~0_combout\);

-- Location: LABCELL_X13_Y32_N30
\hs1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \hs1~0_combout\ = ( \hcount~1_combout\ & ( \hcount~0_combout\ & ( \hs1~q\ ) ) ) # ( !\hcount~1_combout\ & ( \hcount~0_combout\ & ( (!\Add1~29_sumout\ & (\hs1~q\ & ((!\Equal2~0_combout\) # (\hcount~2_combout\)))) # (\Add1~29_sumout\ & (((\Equal2~0_combout\ 
-- & \hcount~2_combout\)) # (\hs1~q\))) ) ) ) # ( \hcount~1_combout\ & ( !\hcount~0_combout\ & ( \hs1~q\ ) ) ) # ( !\hcount~1_combout\ & ( !\hcount~0_combout\ & ( \hs1~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000001110111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~29_sumout\,
	datab => \ALT_INV_Equal2~0_combout\,
	datac => \ALT_INV_hcount~2_combout\,
	datad => \ALT_INV_hs1~q\,
	datae => \ALT_INV_hcount~1_combout\,
	dataf => \ALT_INV_hcount~0_combout\,
	combout => \hs1~0_combout\);

-- Location: MLABCELL_X15_Y32_N45
\hs1~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \hs1~feeder_combout\ = ( \hs1~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_hs1~0_combout\,
	combout => \hs1~feeder_combout\);

-- Location: FF_X15_Y32_N47
hs1 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \hs1~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \hs1~q\);

-- Location: FF_X15_Y32_N59
hs2 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \hs1~q\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \hs2~q\);

-- Location: MLABCELL_X15_Y32_N0
\VGA_HS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_HS~0_combout\ = ( !\hs2~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_hs2~q\,
	combout => \VGA_HS~0_combout\);

-- Location: FF_X15_Y32_N1
\VGA_HS~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_HS~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_HS~reg0_q\);

-- Location: LABCELL_X12_Y32_N45
\Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = (\Equal0~1_combout\ & \Equal0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010100000101000001010000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_Equal0~0_combout\,
	combout => \Equal0~2_combout\);

-- Location: LABCELL_X12_Y32_N36
\Equal4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~1_combout\ = ( \Timing_Circuit:vcount[4]~q\ & ( \Timing_Circuit:vcount[5]~q\ & ( (!\vcount~12_combout\ & (\Add0~17_sumout\ & (!\Add0~29_sumout\ & \Equal0~2_combout\))) ) ) ) # ( !\Timing_Circuit:vcount[4]~q\ & ( \Timing_Circuit:vcount[5]~q\ & ( 
-- (!\vcount~12_combout\ & ((!\Equal0~2_combout\) # ((\Add0~17_sumout\ & !\Add0~29_sumout\)))) ) ) ) # ( \Timing_Circuit:vcount[4]~q\ & ( !\Timing_Circuit:vcount[5]~q\ & ( (!\vcount~12_combout\ & (\Add0~17_sumout\ & (!\Add0~29_sumout\ & \Equal0~2_combout\))) 
-- ) ) ) # ( !\Timing_Circuit:vcount[4]~q\ & ( !\Timing_Circuit:vcount[5]~q\ & ( (!\vcount~12_combout\ & (\Add0~17_sumout\ & (!\Add0~29_sumout\ & \Equal0~2_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100000000000000010000010101010001000000000000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~12_combout\,
	datab => \ALT_INV_Add0~17_sumout\,
	datac => \ALT_INV_Add0~29_sumout\,
	datad => \ALT_INV_Equal0~2_combout\,
	datae => \ALT_INV_Timing_Circuit:vcount[4]~q\,
	dataf => \ALT_INV_Timing_Circuit:vcount[5]~q\,
	combout => \Equal4~1_combout\);

-- Location: LABCELL_X12_Y32_N24
\Equal4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~2_combout\ = ( \Timing_Circuit:vcount[7]~q\ & ( \Add0~13_sumout\ & ( (\vcount~8_combout\ & ((!\Equal0~2_combout\ & (\Timing_Circuit:vcount[6]~q\)) # (\Equal0~2_combout\ & ((\Add0~9_sumout\))))) ) ) ) # ( !\Timing_Circuit:vcount[7]~q\ & ( 
-- \Add0~13_sumout\ & ( (\vcount~8_combout\ & (\Add0~9_sumout\ & \Equal0~2_combout\)) ) ) ) # ( \Timing_Circuit:vcount[7]~q\ & ( !\Add0~13_sumout\ & ( (\Timing_Circuit:vcount[6]~q\ & (\vcount~8_combout\ & !\Equal0~2_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000100010000000000000000000000110001000100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Timing_Circuit:vcount[6]~q\,
	datab => \ALT_INV_vcount~8_combout\,
	datac => \ALT_INV_Add0~9_sumout\,
	datad => \ALT_INV_Equal0~2_combout\,
	datae => \ALT_INV_Timing_Circuit:vcount[7]~q\,
	dataf => \ALT_INV_Add0~13_sumout\,
	combout => \Equal4~2_combout\);

-- Location: LABCELL_X11_Y32_N57
\vcount~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \vcount~11_combout\ = ( \vcount~1_combout\ & ( \vcount~2_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~2_combout\,
	dataf => \ALT_INV_vcount~1_combout\,
	combout => \vcount~11_combout\);

-- Location: LABCELL_X12_Y32_N54
\Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~0_combout\ = ( \Equal0~2_combout\ & ( \Timing_Circuit:vcount[9]~DUPLICATE_q\ & ( (\Add0~1_sumout\ & ((!\Add0~5_sumout\) # (\vcount~11_combout\))) ) ) ) # ( \Equal0~2_combout\ & ( !\Timing_Circuit:vcount[9]~DUPLICATE_q\ & ( (\Add0~1_sumout\ & 
-- ((!\Add0~5_sumout\) # (\vcount~11_combout\))) ) ) ) # ( !\Equal0~2_combout\ & ( !\Timing_Circuit:vcount[9]~DUPLICATE_q\ & ( \Timing_Circuit:vcount[8]~DUPLICATE_q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101001100000011001100000000000000000011000000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Timing_Circuit:vcount[8]~DUPLICATE_q\,
	datab => \ALT_INV_Add0~1_sumout\,
	datac => \ALT_INV_Add0~5_sumout\,
	datad => \ALT_INV_vcount~11_combout\,
	datae => \ALT_INV_Equal0~2_combout\,
	dataf => \ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\,
	combout => \Equal4~0_combout\);

-- Location: LABCELL_X12_Y32_N30
\vs1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \vs1~0_combout\ = ( \vs1~q\ & ( \Equal4~0_combout\ & ( ((!\Equal4~1_combout\) # ((!\Equal4~2_combout\) # (!\vcount~10_combout\))) # (\vcount~7_combout\) ) ) ) # ( !\vs1~q\ & ( \Equal4~0_combout\ & ( (\vcount~7_combout\ & (\Equal4~1_combout\ & 
-- (\Equal4~2_combout\ & !\vcount~10_combout\))) ) ) ) # ( \vs1~q\ & ( !\Equal4~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000001000000001111111111111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_vcount~7_combout\,
	datab => \ALT_INV_Equal4~1_combout\,
	datac => \ALT_INV_Equal4~2_combout\,
	datad => \ALT_INV_vcount~10_combout\,
	datae => \ALT_INV_vs1~q\,
	dataf => \ALT_INV_Equal4~0_combout\,
	combout => \vs1~0_combout\);

-- Location: FF_X12_Y32_N31
vs1 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \vs1~0_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vs1~q\);

-- Location: FF_X15_Y32_N7
vs2 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \vs1~q\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \vs2~q\);

-- Location: MLABCELL_X15_Y32_N39
\VGA_VS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_VS~0_combout\ = ( !\vs2~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_vs2~q\,
	combout => \VGA_VS~0_combout\);

-- Location: FF_X15_Y32_N40
\VGA_VS~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_VS~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_VS~reg0_q\);

-- Location: FF_X12_Y32_N34
b1 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \Timing_Circuit~0_combout\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \b1~q\);

-- Location: FF_X12_Y32_N4
\BLANK~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \b1~q\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BLANK~reg0_q\);

-- Location: MLABCELL_X15_Y32_N12
\Video_RAM|altsyncram_component|auto_generated|address_reg_a[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|address_reg_a[0]~feeder_combout\ = ( paddr(13) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_paddr(13),
	combout => \Video_RAM|altsyncram_component|auto_generated|address_reg_a[0]~feeder_combout\);

-- Location: FF_X15_Y32_N14
\Video_RAM|altsyncram_component|auto_generated|address_reg_a[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \Video_RAM|altsyncram_component|auto_generated|address_reg_a[0]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0));

-- Location: FF_X15_Y32_N50
\Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => paddr(14),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1));

-- Location: MLABCELL_X15_Y32_N54
\Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\ = ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ & ( \Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ( 
-- (!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ((\Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- (\Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\)) ) ) ) # ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ & ( \Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ( 
-- (!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ((\Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- (\Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\)) ) ) ) # ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ & ( !\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ( 
-- (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0)) # (\Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\) ) ) ) # ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ & ( 
-- !\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ( (\Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ & !\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001000100011101110111011100000011110011110000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~portadataout\,
	datab => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0),
	datac => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~portadataout\,
	datad => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~portadataout\,
	datae => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~portadataout\,
	dataf => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(1),
	combout => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\);

-- Location: MLABCELL_X15_Y32_N33
\Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\ = ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ & ( \Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ( 
-- (!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1)) # (\Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\) ) ) ) # ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ & ( 
-- \Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ( (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & \Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\) ) ) ) # ( 
-- \Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ & ( !\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ( (!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (\Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\)) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ((\Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\))) ) ) ) # ( 
-- !\Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ & ( !\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ( (!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (\Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\)) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ((\Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001001110111001000100111011100000101000001011010111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(1),
	datab => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~portadataout\,
	datac => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~portadataout\,
	datad => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~portadataout\,
	datae => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~portadataout\,
	dataf => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0),
	combout => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\);

-- Location: MLABCELL_X15_Y32_N51
\Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\ = ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ & ( 
-- ((!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ((\Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- (\Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1)) ) ) ) # ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( 
-- \Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ & ( (!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ((!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- ((\Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (\Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\)))) # 
-- (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))) ) ) ) # ( \Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( 
-- !\Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ & ( (!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ((!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- ((\Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (\Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\)))) # 
-- (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))) ) ) ) # ( !\Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( 
-- !\Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ & ( (!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ((!\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- ((\Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\))) # (\Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (\Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001010001010000100111001101101000110110011100101011111011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(1),
	datab => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0),
	datac => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~portadataout\,
	datad => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~portadataout\,
	datae => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~portadataout\,
	dataf => \Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~portadataout\,
	combout => \Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\);


pll_reconfig_inst_tasks : altera_pll_reconfig_tasks
-- pragma translate_off
GENERIC MAP (
      number_of_fplls => 1);
-- pragma translate_on
END structure;


