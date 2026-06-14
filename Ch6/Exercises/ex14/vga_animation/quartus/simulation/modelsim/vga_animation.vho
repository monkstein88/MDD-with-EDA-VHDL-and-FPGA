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

-- DATE "10/20/2022 23:53:57"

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

ENTITY 	VGA_Animation IS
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
	VGA_VS : OUT std_logic;
	HEX0 : OUT std_logic_vector(6 DOWNTO 0);
	HEX1 : OUT std_logic_vector(6 DOWNTO 0);
	HEX2 : OUT std_logic_vector(6 DOWNTO 0);
	HEX3 : OUT std_logic_vector(6 DOWNTO 0);
	PS2_CLK : IN std_logic;
	PS2_DAT : IN std_logic
	);
END VGA_Animation;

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
-- HEX0[0]	=>  Location: PIN_W17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[1]	=>  Location: PIN_V18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[2]	=>  Location: PIN_AG17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[3]	=>  Location: PIN_AG16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[4]	=>  Location: PIN_AH17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[5]	=>  Location: PIN_AG18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[6]	=>  Location: PIN_AH18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[0]	=>  Location: PIN_AF16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[1]	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[2]	=>  Location: PIN_AE16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[3]	=>  Location: PIN_AD17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[4]	=>  Location: PIN_AE18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[5]	=>  Location: PIN_AE17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[6]	=>  Location: PIN_V17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[0]	=>  Location: PIN_AA21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[1]	=>  Location: PIN_AB17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[2]	=>  Location: PIN_AA18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[3]	=>  Location: PIN_Y17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[4]	=>  Location: PIN_Y18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[5]	=>  Location: PIN_AF18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[6]	=>  Location: PIN_W16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[0]	=>  Location: PIN_Y19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[1]	=>  Location: PIN_W19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[2]	=>  Location: PIN_AD19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[3]	=>  Location: PIN_AA20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[4]	=>  Location: PIN_AC20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[5]	=>  Location: PIN_AA19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[6]	=>  Location: PIN_AD20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AC29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AD30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- PS2_DAT	=>  Location: PIN_AA25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- PS2_CLK	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AC30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB30,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF VGA_Animation IS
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
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_PS2_CLK : std_logic;
SIGNAL ww_PS2_DAT : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAIN_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTAADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBADDR_bus\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAOUT_bus\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ : std_logic;
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\ : std_logic;
SIGNAL \CLOCK_50M~inputCLKENA0_outclk\ : std_logic;
SIGNAL \VGA_interface|Add1~33_sumout\ : std_logic;
SIGNAL \KEY[0]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:hcount[0]~q\ : std_logic;
SIGNAL \VGA_interface|Add1~34\ : std_logic;
SIGNAL \VGA_interface|Add1~37_sumout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:hcount[1]~q\ : std_logic;
SIGNAL \VGA_interface|Add1~38\ : std_logic;
SIGNAL \VGA_interface|Add1~13_sumout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:hcount[2]~q\ : std_logic;
SIGNAL \VGA_interface|Add1~14\ : std_logic;
SIGNAL \VGA_interface|Add1~17_sumout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:hcount[3]~q\ : std_logic;
SIGNAL \VGA_interface|Equal0~1_combout\ : std_logic;
SIGNAL \VGA_interface|Add1~18\ : std_logic;
SIGNAL \VGA_interface|Add1~21_sumout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:hcount[4]~q\ : std_logic;
SIGNAL \VGA_interface|Add1~22\ : std_logic;
SIGNAL \VGA_interface|Add1~25_sumout\ : std_logic;
SIGNAL \VGA_interface|hcount~2_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:hcount[5]~q\ : std_logic;
SIGNAL \VGA_interface|Add1~26\ : std_logic;
SIGNAL \VGA_interface|Add1~29_sumout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:hcount[6]~q\ : std_logic;
SIGNAL \VGA_interface|Add1~30\ : std_logic;
SIGNAL \VGA_interface|Add1~9_sumout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:hcount[7]~q\ : std_logic;
SIGNAL \VGA_interface|Add1~10\ : std_logic;
SIGNAL \VGA_interface|Add1~5_sumout\ : std_logic;
SIGNAL \VGA_interface|hcount~1_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:hcount[8]~q\ : std_logic;
SIGNAL \VGA_interface|Add1~6\ : std_logic;
SIGNAL \VGA_interface|Add1~1_sumout\ : std_logic;
SIGNAL \VGA_interface|hcount~0_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:hcount[9]~q\ : std_logic;
SIGNAL \VGA_interface|Equal0~0_combout\ : std_logic;
SIGNAL \VGA_interface|Add0~37_sumout\ : std_logic;
SIGNAL \VGA_interface|vcount~12_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[0]~q\ : std_logic;
SIGNAL \VGA_interface|Add0~38\ : std_logic;
SIGNAL \VGA_interface|Add0~33_sumout\ : std_logic;
SIGNAL \VGA_interface|vcount~10_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[1]~q\ : std_logic;
SIGNAL \VGA_interface|Add0~34\ : std_logic;
SIGNAL \VGA_interface|Add0~21_sumout\ : std_logic;
SIGNAL \VGA_interface|vcount~7_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[2]~q\ : std_logic;
SIGNAL \VGA_interface|vcount~2_combout\ : std_logic;
SIGNAL \VGA_interface|Add0~2\ : std_logic;
SIGNAL \VGA_interface|Add0~5_sumout\ : std_logic;
SIGNAL \VGA_interface|vcount~3_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[9]~q\ : std_logic;
SIGNAL \VGA_interface|vcount~1_combout\ : std_logic;
SIGNAL \VGA_interface|Add0~22\ : std_logic;
SIGNAL \VGA_interface|Add0~25_sumout\ : std_logic;
SIGNAL \VGA_interface|vcount~8_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[3]~q\ : std_logic;
SIGNAL \VGA_interface|Add0~26\ : std_logic;
SIGNAL \VGA_interface|Add0~29_sumout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[4]~q\ : std_logic;
SIGNAL \VGA_interface|vcount~9_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[4]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA_interface|Add0~30\ : std_logic;
SIGNAL \VGA_interface|Add0~17_sumout\ : std_logic;
SIGNAL \VGA_interface|vcount~6_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[5]~q\ : std_logic;
SIGNAL \VGA_interface|Add0~18\ : std_logic;
SIGNAL \VGA_interface|Add0~13_sumout\ : std_logic;
SIGNAL \VGA_interface|vcount~5_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[6]~q\ : std_logic;
SIGNAL \VGA_interface|Add0~14\ : std_logic;
SIGNAL \VGA_interface|Add0~9_sumout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[7]~q\ : std_logic;
SIGNAL \VGA_interface|vcount~4_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA_interface|Add0~10\ : std_logic;
SIGNAL \VGA_interface|Add0~1_sumout\ : std_logic;
SIGNAL \VGA_interface|vcount~0_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[8]~q\ : std_logic;
SIGNAL \VGA_interface|paddr[14]~feeder_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit:vcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA_interface|LessThan3~0_combout\ : std_logic;
SIGNAL \VGA_interface|Timing_Circuit~0_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\ : std_logic;
SIGNAL \SV.erase2~feeder_combout\ : std_logic;
SIGNAL \SV.erase2~q\ : std_logic;
SIGNAL \SV.bupdate~q\ : std_logic;
SIGNAL \BALLy[4]~DUPLICATE_q\ : std_logic;
SIGNAL \Add8~10\ : std_logic;
SIGNAL \Add8~13_sumout\ : std_logic;
SIGNAL \BALLy[1]~DUPLICATE_q\ : std_logic;
SIGNAL \Add8~14\ : std_logic;
SIGNAL \Add8~18\ : std_logic;
SIGNAL \Add8~21_sumout\ : std_logic;
SIGNAL \BALLy[3]~DUPLICATE_q\ : std_logic;
SIGNAL \Add8~22\ : std_logic;
SIGNAL \Add8~25_sumout\ : std_logic;
SIGNAL \SV.draw1~DUPLICATE_q\ : std_logic;
SIGNAL \y[1]~1_combout\ : std_logic;
SIGNAL \SV.draw1~q\ : std_logic;
SIGNAL \Selector62~0_combout\ : std_logic;
SIGNAL \Add8~17_sumout\ : std_logic;
SIGNAL \Add9~9_sumout\ : std_logic;
SIGNAL \Selector67~0_combout\ : std_logic;
SIGNAL \WideOr32~0_combout\ : std_logic;
SIGNAL \PS2_CLK~input_o\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|init_state~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|init_state~q\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|shift~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|shift[1]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|shift~1_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|shift~2_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|shift~3_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|shift[4]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|is_LOW~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|output_deb~q\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|output~combout\ : std_logic;
SIGNAL \PS2_DAT~input_o\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[2]~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[0]~q\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[4]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[5]~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[5]~3_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[5]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|scan_code[5]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|scan_code[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[4]~4_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[4]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|scan_code[4]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[6]~2_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[3]~5_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[3]~feeder_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[0]~1_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|scan_code[0]~feeder_combout\ : std_logic;
SIGNAL \Equal3~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[7]~6_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[1]~8_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[1]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|rxbuf[2]~7_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \Equal3~1_combout\ : std_logic;
SIGNAL \go~0_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|done~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|done~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ready~feeder_combout\ : std_logic;
SIGNAL \KSV.ack1~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \KSV.rdy1~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \ack~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ready~q\ : std_logic;
SIGNAL \KSV~12_combout\ : std_logic;
SIGNAL \KSV.chk1~q\ : std_logic;
SIGNAL \KSV.chk2~feeder_combout\ : std_logic;
SIGNAL \KSV.chk2~q\ : std_logic;
SIGNAL \go~1_combout\ : std_logic;
SIGNAL \go~q\ : std_logic;
SIGNAL \Add12~22\ : std_logic;
SIGNAL \Add12~25_sumout\ : std_logic;
SIGNAL \Add7~2\ : std_logic;
SIGNAL \Add7~6\ : std_logic;
SIGNAL \Add7~10\ : std_logic;
SIGNAL \Add7~14\ : std_logic;
SIGNAL \Add7~17_sumout\ : std_logic;
SIGNAL \dlv[2]~feeder_combout\ : std_logic;
SIGNAL \dlv[2]~0_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\ : std_logic;
SIGNAL \~GND~combout\ : std_logic;
SIGNAL \Add7~5_sumout\ : std_logic;
SIGNAL \Equal3~2_combout\ : std_logic;
SIGNAL \pdir~0_combout\ : std_logic;
SIGNAL \Equal4~0_combout\ : std_logic;
SIGNAL \pdir~1_combout\ : std_logic;
SIGNAL \pdir~q\ : std_logic;
SIGNAL \Add6~29_sumout\ : std_logic;
SIGNAL \Px[0]~5_combout\ : std_logic;
SIGNAL \Px[7]~0_combout\ : std_logic;
SIGNAL \Add6~2\ : std_logic;
SIGNAL \Add6~9_sumout\ : std_logic;
SIGNAL \LessThan10~0_combout\ : std_logic;
SIGNAL \LessThan11~1_combout\ : std_logic;
SIGNAL \Px[7]~1_combout\ : std_logic;
SIGNAL \Add6~30\ : std_logic;
SIGNAL \Add6~25_sumout\ : std_logic;
SIGNAL \Px[1]~4_combout\ : std_logic;
SIGNAL \Add6~26\ : std_logic;
SIGNAL \Add6~21_sumout\ : std_logic;
SIGNAL \Add6~22\ : std_logic;
SIGNAL \Add6~17_sumout\ : std_logic;
SIGNAL \Px[3]~3_combout\ : std_logic;
SIGNAL \Add6~18\ : std_logic;
SIGNAL \Add6~13_sumout\ : std_logic;
SIGNAL \Add6~14\ : std_logic;
SIGNAL \Add6~5_sumout\ : std_logic;
SIGNAL \Add6~6\ : std_logic;
SIGNAL \Add6~1_sumout\ : std_logic;
SIGNAL \Px[6]~2_combout\ : std_logic;
SIGNAL \LessThan11~0_combout\ : std_logic;
SIGNAL \x[1]~1_combout\ : std_logic;
SIGNAL \Add4~2\ : std_logic;
SIGNAL \Add4~5_sumout\ : std_logic;
SIGNAL \Add10~1_sumout\ : std_logic;
SIGNAL \Selector60~1_combout\ : std_logic;
SIGNAL \x[1]~0_combout\ : std_logic;
SIGNAL \Selector60~0_combout\ : std_logic;
SIGNAL \Add7~1_sumout\ : std_logic;
SIGNAL \Selector61~0_combout\ : std_logic;
SIGNAL \Add2~1_sumout\ : std_logic;
SIGNAL \Selector61~5_combout\ : std_logic;
SIGNAL \main~1_combout\ : std_logic;
SIGNAL \main~0_combout\ : std_logic;
SIGNAL \Add4~1_sumout\ : std_logic;
SIGNAL \Selector61~4_combout\ : std_logic;
SIGNAL \Selector61~3_combout\ : std_logic;
SIGNAL \Selector61~2_combout\ : std_logic;
SIGNAL \Selector61~1_combout\ : std_logic;
SIGNAL \Add2~2\ : std_logic;
SIGNAL \Add2~5_sumout\ : std_logic;
SIGNAL \Selector60~2_combout\ : std_logic;
SIGNAL \SV.update5~q\ : std_logic;
SIGNAL \WideOr30~0_combout\ : std_logic;
SIGNAL \x[1]~2_combout\ : std_logic;
SIGNAL \Add2~6\ : std_logic;
SIGNAL \Add2~9_sumout\ : std_logic;
SIGNAL \Px[2]~DUPLICATE_q\ : std_logic;
SIGNAL \Add4~6\ : std_logic;
SIGNAL \Add4~9_sumout\ : std_logic;
SIGNAL \Selector59~1_combout\ : std_logic;
SIGNAL \Add7~9_sumout\ : std_logic;
SIGNAL \Add10~2\ : std_logic;
SIGNAL \Add10~5_sumout\ : std_logic;
SIGNAL \Selector59~0_combout\ : std_logic;
SIGNAL \Selector59~2_combout\ : std_logic;
SIGNAL \Px[3]~DUPLICATE_q\ : std_logic;
SIGNAL \Px[5]~DUPLICATE_q\ : std_logic;
SIGNAL \Add4~10\ : std_logic;
SIGNAL \Add4~14\ : std_logic;
SIGNAL \Add4~18\ : std_logic;
SIGNAL \Add4~22\ : std_logic;
SIGNAL \Add4~25_sumout\ : std_logic;
SIGNAL \Add7~13_sumout\ : std_logic;
SIGNAL \Add2~10\ : std_logic;
SIGNAL \Add2~13_sumout\ : std_logic;
SIGNAL \Add4~13_sumout\ : std_logic;
SIGNAL \Selector58~1_combout\ : std_logic;
SIGNAL \Add10~6\ : std_logic;
SIGNAL \Add10~9_sumout\ : std_logic;
SIGNAL \Selector58~0_combout\ : std_logic;
SIGNAL \Selector58~2_combout\ : std_logic;
SIGNAL \x[3]~DUPLICATE_q\ : std_logic;
SIGNAL \Add10~10\ : std_logic;
SIGNAL \Add10~13_sumout\ : std_logic;
SIGNAL \Selector57~0_combout\ : std_logic;
SIGNAL \Add4~17_sumout\ : std_logic;
SIGNAL \Selector57~1_combout\ : std_logic;
SIGNAL \Add2~14\ : std_logic;
SIGNAL \Add2~17_sumout\ : std_logic;
SIGNAL \Selector57~2_combout\ : std_logic;
SIGNAL \x[4]~DUPLICATE_q\ : std_logic;
SIGNAL \Add10~14\ : std_logic;
SIGNAL \Add10~18\ : std_logic;
SIGNAL \Add10~21_sumout\ : std_logic;
SIGNAL \Selector55~1_combout\ : std_logic;
SIGNAL \Add2~18\ : std_logic;
SIGNAL \Add2~22\ : std_logic;
SIGNAL \Add2~25_sumout\ : std_logic;
SIGNAL \Selector55~0_combout\ : std_logic;
SIGNAL \Selector55~2_combout\ : std_logic;
SIGNAL \LessThan2~0_combout\ : std_logic;
SIGNAL \LessThan2~1_combout\ : std_logic;
SIGNAL \main~2_combout\ : std_logic;
SIGNAL \LessThan2~5_combout\ : std_logic;
SIGNAL \LessThan2~2_combout\ : std_logic;
SIGNAL \LessThan2~4_combout\ : std_logic;
SIGNAL \Add3~9_sumout\ : std_logic;
SIGNAL \Selector68~0_combout\ : std_logic;
SIGNAL \Add8~9_sumout\ : std_logic;
SIGNAL \Selector68~1_combout\ : std_logic;
SIGNAL \main~3_combout\ : std_logic;
SIGNAL \y[2]~DUPLICATE_q\ : std_logic;
SIGNAL \main~4_combout\ : std_logic;
SIGNAL \LessThan2~3_combout\ : std_logic;
SIGNAL \main~5_combout\ : std_logic;
SIGNAL \main~6_combout\ : std_logic;
SIGNAL \Add4~21_sumout\ : std_logic;
SIGNAL \LessThan3~5_combout\ : std_logic;
SIGNAL \LessThan3~4_combout\ : std_logic;
SIGNAL \Add4~26\ : std_logic;
SIGNAL \Add4~29_sumout\ : std_logic;
SIGNAL \LessThan3~2_combout\ : std_logic;
SIGNAL \main~11_combout\ : std_logic;
SIGNAL \main~12_combout\ : std_logic;
SIGNAL \LessThan3~3_combout\ : std_logic;
SIGNAL \main~9_combout\ : std_logic;
SIGNAL \Selector25~0_combout\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \Selector26~0_combout\ : std_logic;
SIGNAL \LessThan3~0_combout\ : std_logic;
SIGNAL \LessThan3~1_combout\ : std_logic;
SIGNAL \main~7_combout\ : std_logic;
SIGNAL \main~10_combout\ : std_logic;
SIGNAL \Selector26~1_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \Equal7~0_combout\ : std_logic;
SIGNAL \ulv[2]~0_combout\ : std_logic;
SIGNAL \Equal8~0_combout\ : std_logic;
SIGNAL \dir.dl~DUPLICATE_q\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \dir.ur~DUPLICATE_q\ : std_logic;
SIGNAL \Selector6~1_combout\ : std_logic;
SIGNAL \dir.dr~q\ : std_logic;
SIGNAL \Selector6~0_combout\ : std_logic;
SIGNAL \Selector6~2_combout\ : std_logic;
SIGNAL \dir.dr~DUPLICATE_q\ : std_logic;
SIGNAL \Selector7~1_combout\ : std_logic;
SIGNAL \Selector5~1_combout\ : std_logic;
SIGNAL \dir.ur~q\ : std_logic;
SIGNAL \BALLx[3]~0_combout\ : std_logic;
SIGNAL \BALLx[4]~DUPLICATE_q\ : std_logic;
SIGNAL \Add7~18\ : std_logic;
SIGNAL \Add7~22\ : std_logic;
SIGNAL \Add7~25_sumout\ : std_logic;
SIGNAL \Add12~26\ : std_logic;
SIGNAL \Add12~29_sumout\ : std_logic;
SIGNAL \Add7~26\ : std_logic;
SIGNAL \Add7~29_sumout\ : std_logic;
SIGNAL \Add10~22\ : std_logic;
SIGNAL \Add10~25_sumout\ : std_logic;
SIGNAL \Selector54~0_combout\ : std_logic;
SIGNAL \Selector54~1_combout\ : std_logic;
SIGNAL \Add2~26\ : std_logic;
SIGNAL \Add2~29_sumout\ : std_logic;
SIGNAL \Selector54~2_combout\ : std_logic;
SIGNAL \y[1]~2_combout\ : std_logic;
SIGNAL \y[1]~3_combout\ : std_logic;
SIGNAL \Add3~10\ : std_logic;
SIGNAL \Add3~13_sumout\ : std_logic;
SIGNAL \Selector67~1_combout\ : std_logic;
SIGNAL \y[1]~DUPLICATE_q\ : std_logic;
SIGNAL \Add9~10\ : std_logic;
SIGNAL \Add9~13_sumout\ : std_logic;
SIGNAL \Selector66~0_combout\ : std_logic;
SIGNAL \Add3~14\ : std_logic;
SIGNAL \Add3~17_sumout\ : std_logic;
SIGNAL \Selector66~1_combout\ : std_logic;
SIGNAL \Add9~14\ : std_logic;
SIGNAL \Add9~17_sumout\ : std_logic;
SIGNAL \Selector65~0_combout\ : std_logic;
SIGNAL \Add3~18\ : std_logic;
SIGNAL \Add3~21_sumout\ : std_logic;
SIGNAL \Selector65~1_combout\ : std_logic;
SIGNAL \y[3]~DUPLICATE_q\ : std_logic;
SIGNAL \Add9~18\ : std_logic;
SIGNAL \Add9~21_sumout\ : std_logic;
SIGNAL \Selector64~0_combout\ : std_logic;
SIGNAL \SV.perase1~q\ : std_logic;
SIGNAL \Add3~22\ : std_logic;
SIGNAL \Add3~25_sumout\ : std_logic;
SIGNAL \Selector64~1_combout\ : std_logic;
SIGNAL \Selector64~2_combout\ : std_logic;
SIGNAL \y[4]~DUPLICATE_q\ : std_logic;
SIGNAL \Selector31~0_combout\ : std_logic;
SIGNAL \LessThan4~0_combout\ : std_logic;
SIGNAL \Selector27~0_combout\ : std_logic;
SIGNAL \SV.clean0~q\ : std_logic;
SIGNAL \SV.clean1~0_combout\ : std_logic;
SIGNAL \SV.clean1~q\ : std_logic;
SIGNAL \SV.clean2~q\ : std_logic;
SIGNAL \Selector23~0_combout\ : std_logic;
SIGNAL \Selector23~1_combout\ : std_logic;
SIGNAL \Selector23~2_combout\ : std_logic;
SIGNAL \mem_wr~q\ : std_logic;
SIGNAL \Selector24~0_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \drv[2]~0_combout\ : std_logic;
SIGNAL \Equal9~0_combout\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \Selector4~1_combout\ : std_logic;
SIGNAL \dir.ul~q\ : std_logic;
SIGNAL \Add12~1_sumout\ : std_logic;
SIGNAL \Selector15~0_combout\ : std_logic;
SIGNAL \Add12~2\ : std_logic;
SIGNAL \Add12~5_sumout\ : std_logic;
SIGNAL \Add12~6\ : std_logic;
SIGNAL \Add12~9_sumout\ : std_logic;
SIGNAL \Add12~10\ : std_logic;
SIGNAL \Add12~13_sumout\ : std_logic;
SIGNAL \Add12~14\ : std_logic;
SIGNAL \Add12~17_sumout\ : std_logic;
SIGNAL \Add12~18\ : std_logic;
SIGNAL \Add12~21_sumout\ : std_logic;
SIGNAL \Add7~21_sumout\ : std_logic;
SIGNAL \Add2~21_sumout\ : std_logic;
SIGNAL \Selector56~0_combout\ : std_logic;
SIGNAL \Add10~17_sumout\ : std_logic;
SIGNAL \Selector56~1_combout\ : std_logic;
SIGNAL \Selector56~2_combout\ : std_logic;
SIGNAL \Selector30~0_combout\ : std_logic;
SIGNAL \SV.clean3~q\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[0]~q\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[1]~q\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[2]~q\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[3]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[4]~q\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[5]~q\ : std_logic;
SIGNAL \Add1~14\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[6]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[7]~q\ : std_logic;
SIGNAL \display_clock:loopcount[6]~q\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \display_clock:loopcount[8]~q\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[9]~q\ : std_logic;
SIGNAL \Add1~2\ : std_logic;
SIGNAL \Add1~45_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[10]~q\ : std_logic;
SIGNAL \Add1~46\ : std_logic;
SIGNAL \Add1~41_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[11]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~42\ : std_logic;
SIGNAL \Add1~61_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[12]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~62\ : std_logic;
SIGNAL \Add1~57_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[13]~q\ : std_logic;
SIGNAL \Add1~58\ : std_logic;
SIGNAL \Add1~53_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[14]~q\ : std_logic;
SIGNAL \display_clock:loopcount[15]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~54\ : std_logic;
SIGNAL \Add1~49_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[15]~q\ : std_logic;
SIGNAL \display_clock:loopcount[12]~q\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \display_clock:loopcount[11]~q\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \display_clock:loopcount[3]~q\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \LessThan0~4_combout\ : std_logic;
SIGNAL \LessThan0~6_combout\ : std_logic;
SIGNAL \display_clock:loopcount[16]~q\ : std_logic;
SIGNAL \Add1~50\ : std_logic;
SIGNAL \Add1~69_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[16]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~70\ : std_logic;
SIGNAL \Add1~65_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[17]~q\ : std_logic;
SIGNAL \LessThan0~5_combout\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \switchcount~2_combout\ : std_logic;
SIGNAL \display_clock:switchcount[1]~q\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \switchcount~1_combout\ : std_logic;
SIGNAL \display_clock:switchcount[2]~q\ : std_logic;
SIGNAL \switchcount~0_combout\ : std_logic;
SIGNAL \display_clock:switchcount[3]~q\ : std_logic;
SIGNAL \switchcount~3_combout\ : std_logic;
SIGNAL \display_clock:switchcount[0]~q\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \slow_clock~0_combout\ : std_logic;
SIGNAL \slow_clock~q\ : std_logic;
SIGNAL \SV.draw2~q\ : std_logic;
SIGNAL \Selector31~1_combout\ : std_logic;
SIGNAL \SV.sync1~q\ : std_logic;
SIGNAL \Selector32~0_combout\ : std_logic;
SIGNAL \SV.sync2~q\ : std_logic;
SIGNAL \Selector33~0_combout\ : std_logic;
SIGNAL \SV.perase1~DUPLICATE_q\ : std_logic;
SIGNAL \SV.perase2~q\ : std_logic;
SIGNAL \SV.pupdate~q\ : std_logic;
SIGNAL \SV.pdraw1~q\ : std_logic;
SIGNAL \SV.pdraw2~feeder_combout\ : std_logic;
SIGNAL \SV.pdraw2~q\ : std_logic;
SIGNAL \SV.update1~feeder_combout\ : std_logic;
SIGNAL \SV.update1~q\ : std_logic;
SIGNAL \SV.update2~q\ : std_logic;
SIGNAL \SV.update3~q\ : std_logic;
SIGNAL \SV.update4~q\ : std_logic;
SIGNAL \SV.update5~DUPLICATE_q\ : std_logic;
SIGNAL \SV.update6~q\ : std_logic;
SIGNAL \SV.update7~q\ : std_logic;
SIGNAL \SV.update8~q\ : std_logic;
SIGNAL \SV.update9~q\ : std_logic;
SIGNAL \SV.update10~q\ : std_logic;
SIGNAL \SV.erase1~q\ : std_logic;
SIGNAL \Selector63~0_combout\ : std_logic;
SIGNAL \y[1]~0_combout\ : std_logic;
SIGNAL \Add9~22\ : std_logic;
SIGNAL \Add9~6\ : std_logic;
SIGNAL \Add9~1_sumout\ : std_logic;
SIGNAL \Add13~6\ : std_logic;
SIGNAL \Add13~1_sumout\ : std_logic;
SIGNAL \Add8~26\ : std_logic;
SIGNAL \Add8~6\ : std_logic;
SIGNAL \Add8~1_sumout\ : std_logic;
SIGNAL \Selector62~2_combout\ : std_logic;
SIGNAL \Add3~26\ : std_logic;
SIGNAL \Add3~6\ : std_logic;
SIGNAL \Add3~1_sumout\ : std_logic;
SIGNAL \Selector62~1_combout\ : std_logic;
SIGNAL \y[6]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \Selector25~1_combout\ : std_logic;
SIGNAL \mem_in~0_combout\ : std_logic;
SIGNAL \mem_in~1_combout\ : std_logic;
SIGNAL \LessThan4~1_combout\ : std_logic;
SIGNAL \mem_in~2_combout\ : std_logic;
SIGNAL \LessThan6~0_combout\ : std_logic;
SIGNAL \mem_in~3_combout\ : std_logic;
SIGNAL \main~8_combout\ : std_logic;
SIGNAL \Selector25~2_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \urv[0]~0_combout\ : std_logic;
SIGNAL \Equal6~0_combout\ : std_logic;
SIGNAL \Selector7~0_combout\ : std_logic;
SIGNAL \Selector7~2_combout\ : std_logic;
SIGNAL \dir.dl~q\ : std_logic;
SIGNAL \BALLy[3]~0_combout\ : std_logic;
SIGNAL \Add13~9_sumout\ : std_logic;
SIGNAL \Selector22~0_combout\ : std_logic;
SIGNAL \Add13~10\ : std_logic;
SIGNAL \Add13~13_sumout\ : std_logic;
SIGNAL \Add13~14\ : std_logic;
SIGNAL \Add13~17_sumout\ : std_logic;
SIGNAL \Add13~18\ : std_logic;
SIGNAL \Add13~21_sumout\ : std_logic;
SIGNAL \Add13~22\ : std_logic;
SIGNAL \Add13~25_sumout\ : std_logic;
SIGNAL \Add13~26\ : std_logic;
SIGNAL \Add13~5_sumout\ : std_logic;
SIGNAL \Add8~5_sumout\ : std_logic;
SIGNAL \Add9~5_sumout\ : std_logic;
SIGNAL \Selector63~1_combout\ : std_logic;
SIGNAL \Add3~5_sumout\ : std_logic;
SIGNAL \Selector63~2_combout\ : std_logic;
SIGNAL \Selector63~3_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \VGA_interface|b1~q\ : std_logic;
SIGNAL \VGA_interface|BLANK~q\ : std_logic;
SIGNAL \VGA_interface|Equal2~0_combout\ : std_logic;
SIGNAL \VGA_interface|hs1~0_combout\ : std_logic;
SIGNAL \VGA_interface|hs1~q\ : std_logic;
SIGNAL \VGA_interface|hs2~feeder_combout\ : std_logic;
SIGNAL \VGA_interface|hs2~q\ : std_logic;
SIGNAL \VGA_interface|VGA_HS~0_combout\ : std_logic;
SIGNAL \VGA_interface|VGA_HS~q\ : std_logic;
SIGNAL \VGA_interface|Equal0~2_combout\ : std_logic;
SIGNAL \VGA_interface|vcount~11_combout\ : std_logic;
SIGNAL \VGA_interface|Equal4~0_combout\ : std_logic;
SIGNAL \VGA_interface|Equal4~2_combout\ : std_logic;
SIGNAL \VGA_interface|Equal4~1_combout\ : std_logic;
SIGNAL \VGA_interface|vs1~0_combout\ : std_logic;
SIGNAL \VGA_interface|vs1~q\ : std_logic;
SIGNAL \VGA_interface|vs2~q\ : std_logic;
SIGNAL \VGA_interface|VGA_VS~0_combout\ : std_logic;
SIGNAL \VGA_interface|VGA_VS~q\ : std_logic;
SIGNAL \OP_num~2_combout\ : std_logic;
SIGNAL \OP_num[0]~1_combout\ : std_logic;
SIGNAL \OP_num~0_combout\ : std_logic;
SIGNAL \dsp0|Equal13~0_combout\ : std_logic;
SIGNAL \dsp0|Equal7~0_combout\ : std_logic;
SIGNAL BALLy : std_logic_vector(6 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL BALLx : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL y : std_logic_vector(6 DOWNTO 0);
SIGNAL OP_num : std_logic_vector(1 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL mem_in : std_logic_vector(2 DOWNTO 0);
SIGNAL \VGA_interface|paddr\ : std_logic_vector(14 DOWNTO 0);
SIGNAL x : std_logic_vector(7 DOWNTO 0);
SIGNAL urv : std_logic_vector(2 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\ : std_logic_vector(2 DOWNTO 0);
SIGNAL dlv : std_logic_vector(2 DOWNTO 0);
SIGNAL \ps2keyboard_interface|scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard_interface|rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL Px : std_logic_vector(7 DOWNTO 0);
SIGNAL drv : std_logic_vector(2 DOWNTO 0);
SIGNAL ulv : std_logic_vector(2 DOWNTO 0);
SIGNAL \ps2keyboard_interface|clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|fboutclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \ALT_INV_dir.ur~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_dir.dl~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_dir.dr~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_SV.update5~DUPLICATE_q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[4]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_SV.draw1~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Px[2]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Px[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Px[5]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_SV.perase1~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_y[4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_y[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_y[2]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_y[1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_x[4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_x[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_y[6]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[16]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[12]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[15]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[6]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_BALLy[4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_BALLy[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_BALLy[1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_BALLx[4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_SW[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_PS2_CLK~input_o\ : std_logic;
SIGNAL \ALT_INV_PS2_DAT~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[8]~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_main~12_combout\ : std_logic;
SIGNAL \ALT_INV_main~11_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~5_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~4_combout\ : std_logic;
SIGNAL \ALT_INV_Selector61~5_combout\ : std_logic;
SIGNAL \ALT_INV_Selector61~4_combout\ : std_logic;
SIGNAL \ALT_INV_Selector61~3_combout\ : std_logic;
SIGNAL \ALT_INV_Selector61~2_combout\ : std_logic;
SIGNAL \ALT_INV_Selector62~2_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|ALT_INV_shift~3_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|ALT_INV_shift~0_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|ALT_INV_l2_w2_n0_mux_dataout~0_combout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \ALT_INV_Add0~0_combout\ : std_logic;
SIGNAL \ALT_INV_KSV.ack1~q\ : std_logic;
SIGNAL \ALT_INV_ack~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_done~q\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|ALT_INV_is_LOW~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|ALT_INV_output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_Selector4~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector5~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector7~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector7~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal8~0_combout\ : std_logic;
SIGNAL ALT_INV_ulv : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_Selector6~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector6~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal6~0_combout\ : std_logic;
SIGNAL ALT_INV_urv : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_Equal7~0_combout\ : std_logic;
SIGNAL ALT_INV_dlv : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_Equal9~0_combout\ : std_logic;
SIGNAL ALT_INV_drv : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_SV.update9~q\ : std_logic;
SIGNAL \ALT_INV_LessThan0~5_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~4_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~0_combout\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_KSV.rdy1~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_ready~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_rxbuf[1]~8_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_rxbuf[3]~5_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_rxbuf[4]~4_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_rxbuf[5]~3_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \ps2keyboard_interface|clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_rxbuf[5]~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Equal4~2_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Equal4~1_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_vcount~12_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_vcount~11_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Equal0~2_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_vcount~10_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_dir.ul~q\ : std_logic;
SIGNAL \ALT_INV_BALLx[3]~0_combout\ : std_logic;
SIGNAL \ALT_INV_dir.ur~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_vcount~8_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_vcount~7_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_hcount~2_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_hcount~1_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_hcount~0_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_vcount~2_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[0]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[1]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_vcount~1_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:hcount[0]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:hcount[1]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_BALLy[3]~0_combout\ : std_logic;
SIGNAL \ALT_INV_dir.dl~q\ : std_logic;
SIGNAL \ALT_INV_dir.dr~q\ : std_logic;
SIGNAL \ALT_INV_SV.pdraw2~q\ : std_logic;
SIGNAL \ALT_INV_SV.draw2~q\ : std_logic;
SIGNAL \ALT_INV_Selector31~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.clean3~q\ : std_logic;
SIGNAL \ALT_INV_Px[7]~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.pupdate~q\ : std_logic;
SIGNAL \ALT_INV_go~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.sync2~q\ : std_logic;
SIGNAL \ALT_INV_slow_clock~q\ : std_logic;
SIGNAL \ALT_INV_KSV.chk1~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_vs1~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_hs1~q\ : std_logic;
SIGNAL \ALT_INV_Selector26~0_combout\ : std_logic;
SIGNAL \ALT_INV_main~10_combout\ : std_logic;
SIGNAL \ALT_INV_Selector25~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector25~0_combout\ : std_logic;
SIGNAL \ALT_INV_mem_in~3_combout\ : std_logic;
SIGNAL \ALT_INV_mem_in~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan4~1_combout\ : std_logic;
SIGNAL \ALT_INV_mem_in~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan4~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan6~0_combout\ : std_logic;
SIGNAL \ALT_INV_mem_in~0_combout\ : std_logic;
SIGNAL \ALT_INV_main~9_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~2_combout\ : std_logic;
SIGNAL \ALT_INV_main~8_combout\ : std_logic;
SIGNAL \ALT_INV_main~7_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~1_combout\ : std_logic;
SIGNAL \ALT_INV_main~6_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~5_combout\ : std_logic;
SIGNAL \ALT_INV_main~5_combout\ : std_logic;
SIGNAL \ALT_INV_main~4_combout\ : std_logic;
SIGNAL \ALT_INV_main~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~4_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~3_combout\ : std_logic;
SIGNAL \ALT_INV_main~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan2~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan3~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector64~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector64~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector65~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector66~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector67~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector68~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector30~0_combout\ : std_logic;
SIGNAL ALT_INV_BALLy : std_logic_vector(6 DOWNTO 0);
SIGNAL \ALT_INV_Selector54~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector54~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector55~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector55~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector56~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector56~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector57~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector57~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector58~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector58~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector59~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector59~0_combout\ : std_logic;
SIGNAL \ALT_INV_WideOr30~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector60~1_combout\ : std_logic;
SIGNAL \ALT_INV_x[1]~1_combout\ : std_logic;
SIGNAL \ALT_INV_SV.update5~q\ : std_logic;
SIGNAL \ALT_INV_Selector60~0_combout\ : std_logic;
SIGNAL \ALT_INV_x[1]~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector61~0_combout\ : std_logic;
SIGNAL ALT_INV_BALLx : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_SV.clean1~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[4]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[3]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[2]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:hcount[6]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:hcount[5]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:hcount[4]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:hcount[3]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:hcount[2]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_LessThan3~0_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[5]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[6]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[7]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:hcount[7]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:hcount[8]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:hcount[9]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[9]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Timing_Circuit:vcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_Selector63~2_combout\ : std_logic;
SIGNAL \ALT_INV_Selector63~1_combout\ : std_logic;
SIGNAL \ALT_INV_WideOr32~0_combout\ : std_logic;
SIGNAL \ALT_INV_y[1]~2_combout\ : std_logic;
SIGNAL \ALT_INV_SV.update7~q\ : std_logic;
SIGNAL \ALT_INV_SV.update3~q\ : std_logic;
SIGNAL \ALT_INV_Selector62~0_combout\ : std_logic;
SIGNAL \ALT_INV_y[1]~1_combout\ : std_logic;
SIGNAL \ALT_INV_y[1]~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector23~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector23~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.update1~q\ : std_logic;
SIGNAL \ALT_INV_SV.clean2~q\ : std_logic;
SIGNAL \ALT_INV_SV.bupdate~q\ : std_logic;
SIGNAL \ALT_INV_SV.sync1~q\ : std_logic;
SIGNAL \ALT_INV_Selector63~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.draw1~q\ : std_logic;
SIGNAL \ALT_INV_SV.erase1~q\ : std_logic;
SIGNAL \ALT_INV_SV.clean0~q\ : std_logic;
SIGNAL \ALT_INV_SV.pdraw1~q\ : std_logic;
SIGNAL \ALT_INV_main~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan11~1_combout\ : std_logic;
SIGNAL ALT_INV_Px : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_main~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan10~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan11~0_combout\ : std_logic;
SIGNAL \ALT_INV_go~q\ : std_logic;
SIGNAL \ALT_INV_SV.perase1~q\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ALT_INV_KSV.chk2~q\ : std_logic;
SIGNAL \ALT_INV_pdir~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard_interface|ALT_INV_scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~0_combout\ : std_logic;
SIGNAL \ALT_INV_pdir~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_vs2~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_hs2~q\ : std_logic;
SIGNAL ALT_INV_mem_in : std_logic_vector(2 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|ALT_INV_w_anode224w[2]~0_combout\ : std_logic;
SIGNAL ALT_INV_y : std_logic_vector(6 DOWNTO 0);
SIGNAL ALT_INV_x : std_logic_vector(7 DOWNTO 0);
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|ALT_INV_w_anode195w[2]~0_combout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_paddr\ : std_logic_vector(14 DOWNTO 13);
SIGNAL \ALT_INV_mem_wr~q\ : std_logic;
SIGNAL \dsp0|ALT_INV_Equal13~0_combout\ : std_logic;
SIGNAL ALT_INV_OP_num : std_logic_vector(1 DOWNTO 0);
SIGNAL \VGA_interface|ALT_INV_VGA_VS~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_VGA_HS~q\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \ALT_INV_display_clock:loopcount[16]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[17]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[12]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[13]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[14]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[15]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[10]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[11]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[9]~q\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add0~37_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add0~33_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add1~37_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add1~33_sumout\ : std_logic;
SIGNAL \ALT_INV_Add13~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add12~1_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add0~29_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add0~25_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add1~29_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add1~25_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add1~21_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add1~17_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add1~13_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add0~17_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add0~13_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add0~9_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add1~9_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add1~5_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add1~1_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add0~5_sumout\ : std_logic;
SIGNAL \VGA_interface|ALT_INV_Add0~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add6~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add9~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add8~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add8~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add9~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add8~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add9~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add8~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add9~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add8~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add10~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~29_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add10~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~25_sumout\ : std_logic;
SIGNAL \ALT_INV_Add10~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~21_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add10~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~17_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add10~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~13_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add10~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~9_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add10~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add7~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add2~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add4~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add9~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add8~5_sumout\ : std_logic;
SIGNAL \ALT_INV_Add9~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add8~1_sumout\ : std_logic;
SIGNAL \ALT_INV_Add3~1_sumout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~portadataout\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~PORTBDATAOUT0\ : std_logic;
SIGNAL \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~portadataout\ : std_logic;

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
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
ww_PS2_CLK <= PS2_CLK;
ww_PS2_DAT <= PS2_DAT;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAIN_bus\(0) <= mem_in(2);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & \y[1]~DUPLICATE_q\ & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & x(0)
);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAIN_bus\(0) <= mem_in(2);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & \y[1]~DUPLICATE_q\ & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & x(0)
);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAIN_bus\(0) <= mem_in(2);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & \y[1]~DUPLICATE_q\ & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & x(0)
);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAIN_bus\(0) <= mem_in(2);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & \y[1]~DUPLICATE_q\ & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & 
x(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAIN_bus\(0) <= mem_in(1);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBADDR_bus\ <= (\y[4]~DUPLICATE_q\ & y(3) & \y[2]~DUPLICATE_q\ & y(1) & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & x(0)
);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAIN_bus\(0) <= mem_in(1);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & \y[1]~DUPLICATE_q\ & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & x(0)
);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAIN_bus\(0) <= mem_in(1);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & \y[1]~DUPLICATE_q\ & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & x(0)
);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAIN_bus\(0) <= mem_in(1);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & \y[1]~DUPLICATE_q\ & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & 
x(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAIN_bus\(0) <= mem_in(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & y(1) & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & x(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAIN_bus\(0) <= mem_in(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & \y[1]~DUPLICATE_q\ & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & x(0)
);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAIN_bus\(0) <= mem_in(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & \y[1]~DUPLICATE_q\ & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & x(0)
);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAIN_bus\(0) <= \~GND~combout\;

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAIN_bus\(0) <= mem_in(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTAADDR_bus\ <= (\VGA_interface|paddr\(12) & \VGA_interface|paddr\(11) & \VGA_interface|paddr\(10) & \VGA_interface|paddr\(9) & \VGA_interface|paddr\(8) & 
\VGA_interface|paddr\(7) & \VGA_interface|paddr\(6) & \VGA_interface|paddr\(5) & \VGA_interface|paddr\(4) & \VGA_interface|paddr\(3) & \VGA_interface|paddr\(2) & \VGA_interface|paddr\(1) & \VGA_interface|paddr\(0));

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBADDR_bus\ <= (y(4) & y(3) & \y[2]~DUPLICATE_q\ & \y[1]~DUPLICATE_q\ & y(0) & x(7) & x(6) & x(5) & \x[4]~DUPLICATE_q\ & \x[3]~DUPLICATE_q\ & x(2) & x(1) & x(0)
);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAOUT_bus\(0);

\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\ <= \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAOUT_bus\(0);

\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(0);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(1);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(2);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(3);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(4);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(5);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(6);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\(7);

\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(0);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(1);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(2);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(3);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(4);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(5);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(6);
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\(7);

\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\ <= (gnd & gnd & gnd & \CLOCK_50M~input_o\);

\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\ <= (\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI7\ & 
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI6\ & \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI5\ & 
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI4\ & \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI3\ & 
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI2\ & \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI1\ & 
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_MHI0\);

\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\ <= \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\(6);

\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\ <= (\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH7\ & 
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH6\ & \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH5\ & 
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH4\ & \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH3\ & 
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH2\ & \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH1\ & 
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_VCOPH0\);
\ALT_INV_dir.ur~DUPLICATE_q\ <= NOT \dir.ur~DUPLICATE_q\;
\ALT_INV_dir.dl~DUPLICATE_q\ <= NOT \dir.dl~DUPLICATE_q\;
\ALT_INV_dir.dr~DUPLICATE_q\ <= NOT \dir.dr~DUPLICATE_q\;
\ALT_INV_SV.update5~DUPLICATE_q\ <= NOT \SV.update5~DUPLICATE_q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[4]~DUPLICATE_q\ <= NOT \VGA_interface|Timing_Circuit:vcount[4]~DUPLICATE_q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[7]~DUPLICATE_q\ <= NOT \VGA_interface|Timing_Circuit:vcount[7]~DUPLICATE_q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\ <= NOT \VGA_interface|Timing_Circuit:vcount[9]~DUPLICATE_q\;
\ALT_INV_SV.draw1~DUPLICATE_q\ <= NOT \SV.draw1~DUPLICATE_q\;
\ALT_INV_Px[2]~DUPLICATE_q\ <= NOT \Px[2]~DUPLICATE_q\;
\ALT_INV_Px[3]~DUPLICATE_q\ <= NOT \Px[3]~DUPLICATE_q\;
\ALT_INV_Px[5]~DUPLICATE_q\ <= NOT \Px[5]~DUPLICATE_q\;
\ALT_INV_SV.perase1~DUPLICATE_q\ <= NOT \SV.perase1~DUPLICATE_q\;
\ALT_INV_y[4]~DUPLICATE_q\ <= NOT \y[4]~DUPLICATE_q\;
\ALT_INV_y[3]~DUPLICATE_q\ <= NOT \y[3]~DUPLICATE_q\;
\ALT_INV_y[2]~DUPLICATE_q\ <= NOT \y[2]~DUPLICATE_q\;
\ALT_INV_y[1]~DUPLICATE_q\ <= NOT \y[1]~DUPLICATE_q\;
\ALT_INV_x[4]~DUPLICATE_q\ <= NOT \x[4]~DUPLICATE_q\;
\ALT_INV_x[3]~DUPLICATE_q\ <= NOT \x[3]~DUPLICATE_q\;
\ALT_INV_y[6]~DUPLICATE_q\ <= NOT \y[6]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[16]~DUPLICATE_q\ <= NOT \display_clock:loopcount[16]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[12]~DUPLICATE_q\ <= NOT \display_clock:loopcount[12]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[15]~DUPLICATE_q\ <= NOT \display_clock:loopcount[15]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\ <= NOT \display_clock:loopcount[11]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[6]~DUPLICATE_q\ <= NOT \display_clock:loopcount[6]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[3]~DUPLICATE_q\ <= NOT \display_clock:loopcount[3]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[8]~DUPLICATE_q\ <= NOT \display_clock:loopcount[8]~DUPLICATE_q\;
\ALT_INV_BALLy[4]~DUPLICATE_q\ <= NOT \BALLy[4]~DUPLICATE_q\;
\ALT_INV_BALLy[3]~DUPLICATE_q\ <= NOT \BALLy[3]~DUPLICATE_q\;
\ALT_INV_BALLy[1]~DUPLICATE_q\ <= NOT \BALLy[1]~DUPLICATE_q\;
\ALT_INV_BALLx[4]~DUPLICATE_q\ <= NOT \BALLx[4]~DUPLICATE_q\;
\ALT_INV_SW[0]~input_o\ <= NOT \SW[0]~input_o\;
\ALT_INV_SW[1]~input_o\ <= NOT \SW[1]~input_o\;
\ALT_INV_SW[2]~input_o\ <= NOT \SW[2]~input_o\;
\ALT_INV_SW[3]~input_o\ <= NOT \SW[3]~input_o\;
\ALT_INV_PS2_CLK~input_o\ <= NOT \PS2_CLK~input_o\;
\ALT_INV_PS2_DAT~input_o\ <= NOT \PS2_DAT~input_o\;
\ALT_INV_SW[7]~input_o\ <= NOT \SW[7]~input_o\;
\ALT_INV_SW[8]~input_o\ <= NOT \SW[8]~input_o\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_main~12_combout\ <= NOT \main~12_combout\;
\ALT_INV_main~11_combout\ <= NOT \main~11_combout\;
\ALT_INV_LessThan3~5_combout\ <= NOT \LessThan3~5_combout\;
\ALT_INV_LessThan3~4_combout\ <= NOT \LessThan3~4_combout\;
\ALT_INV_Selector61~5_combout\ <= NOT \Selector61~5_combout\;
\ALT_INV_Selector61~4_combout\ <= NOT \Selector61~4_combout\;
\ALT_INV_Selector61~3_combout\ <= NOT \Selector61~3_combout\;
\ALT_INV_Selector61~2_combout\ <= NOT \Selector61~2_combout\;
\ALT_INV_Selector62~2_combout\ <= NOT \Selector62~2_combout\;
\ps2keyboard_interface|ALT_INV_Equal1~1_combout\ <= NOT \ps2keyboard_interface|Equal1~1_combout\;
\ps2keyboard_interface|ALT_INV_Equal0~1_combout\ <= NOT \ps2keyboard_interface|Equal0~1_combout\;
\ps2keyboard_interface|clk_debounce|ALT_INV_shift~3_combout\ <= NOT \ps2keyboard_interface|clk_debounce|shift~3_combout\;
\ps2keyboard_interface|clk_debounce|ALT_INV_shift~0_combout\ <= NOT \ps2keyboard_interface|clk_debounce|shift~0_combout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|ALT_INV_l2_w2_n0_mux_dataout~0_combout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(1) <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1);
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(0) <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0);
\ALT_INV_Add0~0_combout\ <= NOT \Add0~0_combout\;
\ALT_INV_KSV.ack1~q\ <= NOT \KSV.ack1~q\;
\ALT_INV_ack~q\ <= NOT \ack~q\;
\ps2keyboard_interface|ALT_INV_done~q\ <= NOT \ps2keyboard_interface|done~q\;
\ps2keyboard_interface|clk_debounce|ALT_INV_is_LOW~0_combout\ <= NOT \ps2keyboard_interface|clk_debounce|is_LOW~0_combout\;
\ps2keyboard_interface|clk_debounce|ALT_INV_output_deb~0_combout\ <= NOT \ps2keyboard_interface|clk_debounce|output_deb~0_combout\;
\ps2keyboard_interface|clk_debounce|ALT_INV_shift\(4) <= NOT \ps2keyboard_interface|clk_debounce|shift\(4);
\ps2keyboard_interface|clk_debounce|ALT_INV_shift\(3) <= NOT \ps2keyboard_interface|clk_debounce|shift\(3);
\ps2keyboard_interface|clk_debounce|ALT_INV_shift\(2) <= NOT \ps2keyboard_interface|clk_debounce|shift\(2);
\ps2keyboard_interface|clk_debounce|ALT_INV_shift\(1) <= NOT \ps2keyboard_interface|clk_debounce|shift\(1);
\ps2keyboard_interface|clk_debounce|ALT_INV_shift\(0) <= NOT \ps2keyboard_interface|clk_debounce|shift\(0);
\ALT_INV_Selector4~0_combout\ <= NOT \Selector4~0_combout\;
\ALT_INV_Selector5~0_combout\ <= NOT \Selector5~0_combout\;
\ALT_INV_Selector7~1_combout\ <= NOT \Selector7~1_combout\;
\ALT_INV_Selector7~0_combout\ <= NOT \Selector7~0_combout\;
\ALT_INV_Equal8~0_combout\ <= NOT \Equal8~0_combout\;
ALT_INV_ulv(0) <= NOT ulv(0);
ALT_INV_ulv(1) <= NOT ulv(1);
ALT_INV_ulv(2) <= NOT ulv(2);
\ALT_INV_Selector6~1_combout\ <= NOT \Selector6~1_combout\;
\ALT_INV_Selector6~0_combout\ <= NOT \Selector6~0_combout\;
\ALT_INV_Equal6~0_combout\ <= NOT \Equal6~0_combout\;
ALT_INV_urv(1) <= NOT urv(1);
ALT_INV_urv(2) <= NOT urv(2);
ALT_INV_urv(0) <= NOT urv(0);
\ALT_INV_Equal7~0_combout\ <= NOT \Equal7~0_combout\;
ALT_INV_dlv(0) <= NOT dlv(0);
ALT_INV_dlv(1) <= NOT dlv(1);
ALT_INV_dlv(2) <= NOT dlv(2);
\ALT_INV_Equal9~0_combout\ <= NOT \Equal9~0_combout\;
ALT_INV_drv(0) <= NOT drv(0);
ALT_INV_drv(1) <= NOT drv(1);
ALT_INV_drv(2) <= NOT drv(2);
\ALT_INV_SV.update9~q\ <= NOT \SV.update9~q\;
\ALT_INV_LessThan0~5_combout\ <= NOT \LessThan0~5_combout\;
\ALT_INV_LessThan0~4_combout\ <= NOT \LessThan0~4_combout\;
\ALT_INV_LessThan0~3_combout\ <= NOT \LessThan0~3_combout\;
\ALT_INV_LessThan0~2_combout\ <= NOT \LessThan0~2_combout\;
\ALT_INV_LessThan0~1_combout\ <= NOT \LessThan0~1_combout\;
\ALT_INV_LessThan0~0_combout\ <= NOT \LessThan0~0_combout\;
\ALT_INV_LessThan1~0_combout\ <= NOT \LessThan1~0_combout\;
\ALT_INV_display_clock:switchcount[0]~q\ <= NOT \display_clock:switchcount[0]~q\;
\ALT_INV_display_clock:switchcount[1]~q\ <= NOT \display_clock:switchcount[1]~q\;
\ALT_INV_display_clock:switchcount[2]~q\ <= NOT \display_clock:switchcount[2]~q\;
\ALT_INV_display_clock:switchcount[3]~q\ <= NOT \display_clock:switchcount[3]~q\;
\ALT_INV_KSV.rdy1~q\ <= NOT \KSV.rdy1~q\;
\ps2keyboard_interface|ALT_INV_ready~q\ <= NOT \ps2keyboard_interface|ready~q\;
\ps2keyboard_interface|ALT_INV_rxbuf[1]~8_combout\ <= NOT \ps2keyboard_interface|rxbuf[1]~8_combout\;
\ps2keyboard_interface|ALT_INV_rxbuf[3]~5_combout\ <= NOT \ps2keyboard_interface|rxbuf[3]~5_combout\;
\ps2keyboard_interface|ALT_INV_Equal0~0_combout\ <= NOT \ps2keyboard_interface|Equal0~0_combout\;
\ps2keyboard_interface|ALT_INV_rxbuf[4]~4_combout\ <= NOT \ps2keyboard_interface|rxbuf[4]~4_combout\;
\ps2keyboard_interface|ALT_INV_rxbuf[5]~3_combout\ <= NOT \ps2keyboard_interface|rxbuf[5]~3_combout\;
\ps2keyboard_interface|ALT_INV_receiver:index[4]~0_combout\ <= NOT \ps2keyboard_interface|receiver:index[4]~0_combout\;
\ps2keyboard_interface|clk_debounce|ALT_INV_init_state~q\ <= NOT \ps2keyboard_interface|clk_debounce|init_state~q\;
\ps2keyboard_interface|clk_debounce|ALT_INV_output_deb~q\ <= NOT \ps2keyboard_interface|clk_debounce|output_deb~q\;
\ps2keyboard_interface|ALT_INV_rxbuf[5]~0_combout\ <= NOT \ps2keyboard_interface|rxbuf[5]~0_combout\;
\ps2keyboard_interface|ALT_INV_Equal1~0_combout\ <= NOT \ps2keyboard_interface|Equal1~0_combout\;
\VGA_interface|ALT_INV_Equal4~2_combout\ <= NOT \VGA_interface|Equal4~2_combout\;
\VGA_interface|ALT_INV_Equal4~1_combout\ <= NOT \VGA_interface|Equal4~1_combout\;
\VGA_interface|ALT_INV_vcount~12_combout\ <= NOT \VGA_interface|vcount~12_combout\;
\VGA_interface|ALT_INV_Equal4~0_combout\ <= NOT \VGA_interface|Equal4~0_combout\;
\VGA_interface|ALT_INV_vcount~11_combout\ <= NOT \VGA_interface|vcount~11_combout\;
\VGA_interface|ALT_INV_Equal0~2_combout\ <= NOT \VGA_interface|Equal0~2_combout\;
\VGA_interface|ALT_INV_vcount~10_combout\ <= NOT \VGA_interface|vcount~10_combout\;
\VGA_interface|ALT_INV_Equal2~0_combout\ <= NOT \VGA_interface|Equal2~0_combout\;
\ALT_INV_dir.ul~q\ <= NOT \dir.ul~q\;
\ALT_INV_BALLx[3]~0_combout\ <= NOT \BALLx[3]~0_combout\;
\ALT_INV_dir.ur~q\ <= NOT \dir.ur~q\;
\VGA_interface|ALT_INV_vcount~8_combout\ <= NOT \VGA_interface|vcount~8_combout\;
\VGA_interface|ALT_INV_vcount~7_combout\ <= NOT \VGA_interface|vcount~7_combout\;
\VGA_interface|ALT_INV_hcount~2_combout\ <= NOT \VGA_interface|hcount~2_combout\;
\VGA_interface|ALT_INV_hcount~1_combout\ <= NOT \VGA_interface|hcount~1_combout\;
\VGA_interface|ALT_INV_hcount~0_combout\ <= NOT \VGA_interface|hcount~0_combout\;
\VGA_interface|ALT_INV_vcount~2_combout\ <= NOT \VGA_interface|vcount~2_combout\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[0]~q\ <= NOT \VGA_interface|Timing_Circuit:vcount[0]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[1]~q\ <= NOT \VGA_interface|Timing_Circuit:vcount[1]~q\;
\VGA_interface|ALT_INV_vcount~1_combout\ <= NOT \VGA_interface|vcount~1_combout\;
\VGA_interface|ALT_INV_Equal0~1_combout\ <= NOT \VGA_interface|Equal0~1_combout\;
\VGA_interface|ALT_INV_Timing_Circuit:hcount[0]~q\ <= NOT \VGA_interface|Timing_Circuit:hcount[0]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:hcount[1]~q\ <= NOT \VGA_interface|Timing_Circuit:hcount[1]~q\;
\VGA_interface|ALT_INV_Equal0~0_combout\ <= NOT \VGA_interface|Equal0~0_combout\;
\ALT_INV_BALLy[3]~0_combout\ <= NOT \BALLy[3]~0_combout\;
\ALT_INV_dir.dl~q\ <= NOT \dir.dl~q\;
\ALT_INV_dir.dr~q\ <= NOT \dir.dr~q\;
\ALT_INV_SV.pdraw2~q\ <= NOT \SV.pdraw2~q\;
\ALT_INV_SV.draw2~q\ <= NOT \SV.draw2~q\;
\ALT_INV_Selector31~0_combout\ <= NOT \Selector31~0_combout\;
\ALT_INV_SV.clean3~q\ <= NOT \SV.clean3~q\;
\ALT_INV_Px[7]~0_combout\ <= NOT \Px[7]~0_combout\;
\ALT_INV_SV.pupdate~q\ <= NOT \SV.pupdate~q\;
\ALT_INV_go~0_combout\ <= NOT \go~0_combout\;
\ALT_INV_SV.sync2~q\ <= NOT \SV.sync2~q\;
\ALT_INV_slow_clock~q\ <= NOT \slow_clock~q\;
\ALT_INV_KSV.chk1~q\ <= NOT \KSV.chk1~q\;
\ps2keyboard_interface|ALT_INV_rxbuf\(1) <= NOT \ps2keyboard_interface|rxbuf\(1);
\ps2keyboard_interface|ALT_INV_rxbuf\(2) <= NOT \ps2keyboard_interface|rxbuf\(2);
\ps2keyboard_interface|ALT_INV_rxbuf\(7) <= NOT \ps2keyboard_interface|rxbuf\(7);
\ps2keyboard_interface|ALT_INV_rxbuf\(3) <= NOT \ps2keyboard_interface|rxbuf\(3);
\ps2keyboard_interface|ALT_INV_rxbuf\(4) <= NOT \ps2keyboard_interface|rxbuf\(4);
\ps2keyboard_interface|ALT_INV_rxbuf\(5) <= NOT \ps2keyboard_interface|rxbuf\(5);
\ps2keyboard_interface|ALT_INV_rxbuf\(6) <= NOT \ps2keyboard_interface|rxbuf\(6);
\ps2keyboard_interface|ALT_INV_receiver:index[1]~q\ <= NOT \ps2keyboard_interface|receiver:index[1]~q\;
\ps2keyboard_interface|ALT_INV_receiver:index[2]~q\ <= NOT \ps2keyboard_interface|receiver:index[2]~q\;
\ps2keyboard_interface|ALT_INV_receiver:index[3]~q\ <= NOT \ps2keyboard_interface|receiver:index[3]~q\;
\ps2keyboard_interface|ALT_INV_receiver:index[4]~q\ <= NOT \ps2keyboard_interface|receiver:index[4]~q\;
\ps2keyboard_interface|ALT_INV_receiver:index[0]~q\ <= NOT \ps2keyboard_interface|receiver:index[0]~q\;
\ps2keyboard_interface|ALT_INV_rxbuf\(0) <= NOT \ps2keyboard_interface|rxbuf\(0);
\VGA_interface|ALT_INV_vs1~q\ <= NOT \VGA_interface|vs1~q\;
\VGA_interface|ALT_INV_hs1~q\ <= NOT \VGA_interface|hs1~q\;
\ALT_INV_Selector26~0_combout\ <= NOT \Selector26~0_combout\;
\ALT_INV_main~10_combout\ <= NOT \main~10_combout\;
\ALT_INV_Selector25~1_combout\ <= NOT \Selector25~1_combout\;
\ALT_INV_Selector25~0_combout\ <= NOT \Selector25~0_combout\;
\ALT_INV_mem_in~3_combout\ <= NOT \mem_in~3_combout\;
\ALT_INV_mem_in~2_combout\ <= NOT \mem_in~2_combout\;
\ALT_INV_LessThan4~1_combout\ <= NOT \LessThan4~1_combout\;
\ALT_INV_mem_in~1_combout\ <= NOT \mem_in~1_combout\;
\ALT_INV_LessThan4~0_combout\ <= NOT \LessThan4~0_combout\;
\ALT_INV_LessThan6~0_combout\ <= NOT \LessThan6~0_combout\;
\ALT_INV_mem_in~0_combout\ <= NOT \mem_in~0_combout\;
\ALT_INV_main~9_combout\ <= NOT \main~9_combout\;
\ALT_INV_LessThan3~3_combout\ <= NOT \LessThan3~3_combout\;
\ALT_INV_LessThan3~2_combout\ <= NOT \LessThan3~2_combout\;
\ALT_INV_main~8_combout\ <= NOT \main~8_combout\;
\ALT_INV_main~7_combout\ <= NOT \main~7_combout\;
\ALT_INV_LessThan3~1_combout\ <= NOT \LessThan3~1_combout\;
\ALT_INV_main~6_combout\ <= NOT \main~6_combout\;
\ALT_INV_LessThan2~5_combout\ <= NOT \LessThan2~5_combout\;
\ALT_INV_main~5_combout\ <= NOT \main~5_combout\;
\ALT_INV_main~4_combout\ <= NOT \main~4_combout\;
\ALT_INV_main~3_combout\ <= NOT \main~3_combout\;
\ALT_INV_LessThan2~4_combout\ <= NOT \LessThan2~4_combout\;
\ALT_INV_LessThan2~3_combout\ <= NOT \LessThan2~3_combout\;
\ALT_INV_main~2_combout\ <= NOT \main~2_combout\;
\ALT_INV_LessThan2~2_combout\ <= NOT \LessThan2~2_combout\;
\ALT_INV_LessThan2~1_combout\ <= NOT \LessThan2~1_combout\;
\ALT_INV_LessThan2~0_combout\ <= NOT \LessThan2~0_combout\;
\ALT_INV_LessThan3~0_combout\ <= NOT \LessThan3~0_combout\;
\ALT_INV_Selector64~1_combout\ <= NOT \Selector64~1_combout\;
\ALT_INV_Selector64~0_combout\ <= NOT \Selector64~0_combout\;
\ALT_INV_Selector65~0_combout\ <= NOT \Selector65~0_combout\;
\ALT_INV_Selector66~0_combout\ <= NOT \Selector66~0_combout\;
\ALT_INV_Selector67~0_combout\ <= NOT \Selector67~0_combout\;
\ALT_INV_Selector68~0_combout\ <= NOT \Selector68~0_combout\;
\ALT_INV_Selector30~0_combout\ <= NOT \Selector30~0_combout\;
ALT_INV_BALLy(0) <= NOT BALLy(0);
\ALT_INV_Selector54~1_combout\ <= NOT \Selector54~1_combout\;
\ALT_INV_Selector54~0_combout\ <= NOT \Selector54~0_combout\;
\ALT_INV_Selector55~1_combout\ <= NOT \Selector55~1_combout\;
\ALT_INV_Selector55~0_combout\ <= NOT \Selector55~0_combout\;
\ALT_INV_Selector56~1_combout\ <= NOT \Selector56~1_combout\;
\ALT_INV_Selector56~0_combout\ <= NOT \Selector56~0_combout\;
\ALT_INV_Selector57~1_combout\ <= NOT \Selector57~1_combout\;
\ALT_INV_Selector57~0_combout\ <= NOT \Selector57~0_combout\;
\ALT_INV_Selector58~1_combout\ <= NOT \Selector58~1_combout\;
\ALT_INV_Selector58~0_combout\ <= NOT \Selector58~0_combout\;
\ALT_INV_Selector59~1_combout\ <= NOT \Selector59~1_combout\;
\ALT_INV_Selector59~0_combout\ <= NOT \Selector59~0_combout\;
\ALT_INV_WideOr30~0_combout\ <= NOT \WideOr30~0_combout\;
\ALT_INV_Selector60~1_combout\ <= NOT \Selector60~1_combout\;
\ALT_INV_x[1]~1_combout\ <= NOT \x[1]~1_combout\;
\ALT_INV_SV.update5~q\ <= NOT \SV.update5~q\;
\ALT_INV_Selector60~0_combout\ <= NOT \Selector60~0_combout\;
\ALT_INV_x[1]~0_combout\ <= NOT \x[1]~0_combout\;
\ALT_INV_Selector61~0_combout\ <= NOT \Selector61~0_combout\;
ALT_INV_BALLx(0) <= NOT BALLx(0);
\ALT_INV_SV.clean1~q\ <= NOT \SV.clean1~q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[4]~q\ <= NOT \VGA_interface|Timing_Circuit:vcount[4]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[3]~q\ <= NOT \VGA_interface|Timing_Circuit:vcount[3]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[2]~q\ <= NOT \VGA_interface|Timing_Circuit:vcount[2]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:hcount[6]~q\ <= NOT \VGA_interface|Timing_Circuit:hcount[6]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:hcount[5]~q\ <= NOT \VGA_interface|Timing_Circuit:hcount[5]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:hcount[4]~q\ <= NOT \VGA_interface|Timing_Circuit:hcount[4]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:hcount[3]~q\ <= NOT \VGA_interface|Timing_Circuit:hcount[3]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:hcount[2]~q\ <= NOT \VGA_interface|Timing_Circuit:hcount[2]~q\;
\VGA_interface|ALT_INV_LessThan3~0_combout\ <= NOT \VGA_interface|LessThan3~0_combout\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[5]~q\ <= NOT \VGA_interface|Timing_Circuit:vcount[5]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[6]~q\ <= NOT \VGA_interface|Timing_Circuit:vcount[6]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[7]~q\ <= NOT \VGA_interface|Timing_Circuit:vcount[7]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:hcount[7]~q\ <= NOT \VGA_interface|Timing_Circuit:hcount[7]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:hcount[8]~q\ <= NOT \VGA_interface|Timing_Circuit:hcount[8]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:hcount[9]~q\ <= NOT \VGA_interface|Timing_Circuit:hcount[9]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[9]~q\ <= NOT \VGA_interface|Timing_Circuit:vcount[9]~q\;
\VGA_interface|ALT_INV_Timing_Circuit:vcount[8]~q\ <= NOT \VGA_interface|Timing_Circuit:vcount[8]~q\;
\ALT_INV_Selector63~2_combout\ <= NOT \Selector63~2_combout\;
\ALT_INV_Selector63~1_combout\ <= NOT \Selector63~1_combout\;
\ALT_INV_WideOr32~0_combout\ <= NOT \WideOr32~0_combout\;
\ALT_INV_y[1]~2_combout\ <= NOT \y[1]~2_combout\;
\ALT_INV_SV.update7~q\ <= NOT \SV.update7~q\;
\ALT_INV_SV.update3~q\ <= NOT \SV.update3~q\;
\ALT_INV_Selector62~0_combout\ <= NOT \Selector62~0_combout\;
\ALT_INV_y[1]~1_combout\ <= NOT \y[1]~1_combout\;
\ALT_INV_y[1]~0_combout\ <= NOT \y[1]~0_combout\;
\ALT_INV_Selector23~1_combout\ <= NOT \Selector23~1_combout\;
\ALT_INV_Selector23~0_combout\ <= NOT \Selector23~0_combout\;
\ALT_INV_SV.update1~q\ <= NOT \SV.update1~q\;
\ALT_INV_SV.clean2~q\ <= NOT \SV.clean2~q\;
\ALT_INV_SV.bupdate~q\ <= NOT \SV.bupdate~q\;
\ALT_INV_SV.sync1~q\ <= NOT \SV.sync1~q\;
\ALT_INV_Selector63~0_combout\ <= NOT \Selector63~0_combout\;
\ALT_INV_SV.draw1~q\ <= NOT \SV.draw1~q\;
\ALT_INV_SV.erase1~q\ <= NOT \SV.erase1~q\;
\ALT_INV_SV.clean0~q\ <= NOT \SV.clean0~q\;
\ALT_INV_SV.pdraw1~q\ <= NOT \SV.pdraw1~q\;
\ALT_INV_main~1_combout\ <= NOT \main~1_combout\;
\ALT_INV_LessThan11~1_combout\ <= NOT \LessThan11~1_combout\;
ALT_INV_Px(0) <= NOT Px(0);
\ALT_INV_main~0_combout\ <= NOT \main~0_combout\;
\ALT_INV_LessThan10~0_combout\ <= NOT \LessThan10~0_combout\;
ALT_INV_Px(1) <= NOT Px(1);
ALT_INV_Px(2) <= NOT Px(2);
ALT_INV_Px(3) <= NOT Px(3);
ALT_INV_Px(4) <= NOT Px(4);
ALT_INV_Px(7) <= NOT Px(7);
\ALT_INV_LessThan11~0_combout\ <= NOT \LessThan11~0_combout\;
ALT_INV_Px(5) <= NOT Px(5);
ALT_INV_Px(6) <= NOT Px(6);
\ALT_INV_go~q\ <= NOT \go~q\;
\ALT_INV_SV.perase1~q\ <= NOT \SV.perase1~q\;
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\ALT_INV_Equal1~1_combout\ <= NOT \Equal1~1_combout\;
\ALT_INV_Equal0~1_combout\ <= NOT \Equal0~1_combout\;
\ALT_INV_KSV.chk2~q\ <= NOT \KSV.chk2~q\;
\ALT_INV_pdir~0_combout\ <= NOT \pdir~0_combout\;
\ALT_INV_Equal4~0_combout\ <= NOT \Equal4~0_combout\;
\ALT_INV_Equal3~2_combout\ <= NOT \Equal3~2_combout\;
\ALT_INV_Equal3~1_combout\ <= NOT \Equal3~1_combout\;
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ps2keyboard_interface|ALT_INV_scan_code\(1) <= NOT \ps2keyboard_interface|scan_code\(1);
\ps2keyboard_interface|ALT_INV_scan_code\(2) <= NOT \ps2keyboard_interface|scan_code\(2);
\ps2keyboard_interface|ALT_INV_scan_code\(7) <= NOT \ps2keyboard_interface|scan_code\(7);
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ps2keyboard_interface|ALT_INV_scan_code\(3) <= NOT \ps2keyboard_interface|scan_code\(3);
\ps2keyboard_interface|ALT_INV_scan_code\(4) <= NOT \ps2keyboard_interface|scan_code\(4);
\ALT_INV_Equal3~0_combout\ <= NOT \Equal3~0_combout\;
\ps2keyboard_interface|ALT_INV_scan_code\(5) <= NOT \ps2keyboard_interface|scan_code\(5);
\ps2keyboard_interface|ALT_INV_scan_code\(6) <= NOT \ps2keyboard_interface|scan_code\(6);
\ps2keyboard_interface|ALT_INV_scan_code\(0) <= NOT \ps2keyboard_interface|scan_code\(0);
\ALT_INV_pdir~q\ <= NOT \pdir~q\;
\VGA_interface|ALT_INV_vs2~q\ <= NOT \VGA_interface|vs2~q\;
\VGA_interface|ALT_INV_hs2~q\ <= NOT \VGA_interface|hs2~q\;
ALT_INV_mem_in(0) <= NOT mem_in(0);
ALT_INV_mem_in(1) <= NOT mem_in(1);
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|ALT_INV_w_anode224w[2]~0_combout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\;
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
ALT_INV_mem_in(2) <= NOT mem_in(2);
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|ALT_INV_w_anode195w[2]~0_combout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\;
\VGA_interface|ALT_INV_paddr\(13) <= NOT \VGA_interface|paddr\(13);
\VGA_interface|ALT_INV_paddr\(14) <= NOT \VGA_interface|paddr\(14);
ALT_INV_y(5) <= NOT y(5);
ALT_INV_y(6) <= NOT y(6);
\ALT_INV_mem_wr~q\ <= NOT \mem_wr~q\;
\dsp0|ALT_INV_Equal13~0_combout\ <= NOT \dsp0|Equal13~0_combout\;
ALT_INV_OP_num(1) <= NOT OP_num(1);
ALT_INV_OP_num(0) <= NOT OP_num(0);
\VGA_interface|ALT_INV_VGA_VS~q\ <= NOT \VGA_interface|VGA_VS~q\;
\VGA_interface|ALT_INV_VGA_HS~q\ <= NOT \VGA_interface|VGA_HS~q\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(1) <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1);
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0) <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0);
\ALT_INV_display_clock:loopcount[16]~q\ <= NOT \display_clock:loopcount[16]~q\;
\ALT_INV_display_clock:loopcount[17]~q\ <= NOT \display_clock:loopcount[17]~q\;
\ALT_INV_display_clock:loopcount[12]~q\ <= NOT \display_clock:loopcount[12]~q\;
\ALT_INV_display_clock:loopcount[13]~q\ <= NOT \display_clock:loopcount[13]~q\;
\ALT_INV_display_clock:loopcount[14]~q\ <= NOT \display_clock:loopcount[14]~q\;
\ALT_INV_display_clock:loopcount[15]~q\ <= NOT \display_clock:loopcount[15]~q\;
\ALT_INV_display_clock:loopcount[10]~q\ <= NOT \display_clock:loopcount[10]~q\;
\ALT_INV_display_clock:loopcount[11]~q\ <= NOT \display_clock:loopcount[11]~q\;
\ALT_INV_display_clock:loopcount[7]~q\ <= NOT \display_clock:loopcount[7]~q\;
\ALT_INV_display_clock:loopcount[6]~q\ <= NOT \display_clock:loopcount[6]~q\;
\ALT_INV_display_clock:loopcount[1]~q\ <= NOT \display_clock:loopcount[1]~q\;
\ALT_INV_display_clock:loopcount[0]~q\ <= NOT \display_clock:loopcount[0]~q\;
\ALT_INV_display_clock:loopcount[3]~q\ <= NOT \display_clock:loopcount[3]~q\;
\ALT_INV_display_clock:loopcount[4]~q\ <= NOT \display_clock:loopcount[4]~q\;
\ALT_INV_display_clock:loopcount[5]~q\ <= NOT \display_clock:loopcount[5]~q\;
\ALT_INV_display_clock:loopcount[2]~q\ <= NOT \display_clock:loopcount[2]~q\;
\ALT_INV_display_clock:loopcount[8]~q\ <= NOT \display_clock:loopcount[8]~q\;
\ALT_INV_display_clock:loopcount[9]~q\ <= NOT \display_clock:loopcount[9]~q\;
\VGA_interface|ALT_INV_Add0~37_sumout\ <= NOT \VGA_interface|Add0~37_sumout\;
\VGA_interface|ALT_INV_Add0~33_sumout\ <= NOT \VGA_interface|Add0~33_sumout\;
\VGA_interface|ALT_INV_Add1~37_sumout\ <= NOT \VGA_interface|Add1~37_sumout\;
\VGA_interface|ALT_INV_Add1~33_sumout\ <= NOT \VGA_interface|Add1~33_sumout\;
\ALT_INV_Add13~9_sumout\ <= NOT \Add13~9_sumout\;
\ALT_INV_Add12~1_sumout\ <= NOT \Add12~1_sumout\;
\VGA_interface|ALT_INV_Add0~29_sumout\ <= NOT \VGA_interface|Add0~29_sumout\;
\VGA_interface|ALT_INV_Add0~25_sumout\ <= NOT \VGA_interface|Add0~25_sumout\;
\VGA_interface|ALT_INV_Add0~21_sumout\ <= NOT \VGA_interface|Add0~21_sumout\;
\VGA_interface|ALT_INV_Add1~29_sumout\ <= NOT \VGA_interface|Add1~29_sumout\;
\VGA_interface|ALT_INV_Add1~25_sumout\ <= NOT \VGA_interface|Add1~25_sumout\;
\VGA_interface|ALT_INV_Add1~21_sumout\ <= NOT \VGA_interface|Add1~21_sumout\;
\VGA_interface|ALT_INV_Add1~17_sumout\ <= NOT \VGA_interface|Add1~17_sumout\;
\VGA_interface|ALT_INV_Add1~13_sumout\ <= NOT \VGA_interface|Add1~13_sumout\;
\VGA_interface|ALT_INV_Add0~17_sumout\ <= NOT \VGA_interface|Add0~17_sumout\;
\VGA_interface|ALT_INV_Add0~13_sumout\ <= NOT \VGA_interface|Add0~13_sumout\;
\VGA_interface|ALT_INV_Add0~9_sumout\ <= NOT \VGA_interface|Add0~9_sumout\;
\VGA_interface|ALT_INV_Add1~9_sumout\ <= NOT \VGA_interface|Add1~9_sumout\;
\VGA_interface|ALT_INV_Add1~5_sumout\ <= NOT \VGA_interface|Add1~5_sumout\;
\VGA_interface|ALT_INV_Add1~1_sumout\ <= NOT \VGA_interface|Add1~1_sumout\;
\VGA_interface|ALT_INV_Add0~5_sumout\ <= NOT \VGA_interface|Add0~5_sumout\;
\VGA_interface|ALT_INV_Add0~1_sumout\ <= NOT \VGA_interface|Add0~1_sumout\;
\ALT_INV_Add6~29_sumout\ <= NOT \Add6~29_sumout\;
\ALT_INV_Add6~25_sumout\ <= NOT \Add6~25_sumout\;
\ALT_INV_Add6~17_sumout\ <= NOT \Add6~17_sumout\;
\ALT_INV_Add6~1_sumout\ <= NOT \Add6~1_sumout\;
\ALT_INV_Add3~25_sumout\ <= NOT \Add3~25_sumout\;
\ALT_INV_Add9~21_sumout\ <= NOT \Add9~21_sumout\;
\ALT_INV_Add8~25_sumout\ <= NOT \Add8~25_sumout\;
ALT_INV_BALLy(4) <= NOT BALLy(4);
\ALT_INV_Add8~21_sumout\ <= NOT \Add8~21_sumout\;
\ALT_INV_Add9~17_sumout\ <= NOT \Add9~17_sumout\;
\ALT_INV_Add3~21_sumout\ <= NOT \Add3~21_sumout\;
ALT_INV_BALLy(3) <= NOT BALLy(3);
\ALT_INV_Add8~17_sumout\ <= NOT \Add8~17_sumout\;
\ALT_INV_Add9~13_sumout\ <= NOT \Add9~13_sumout\;
\ALT_INV_Add3~17_sumout\ <= NOT \Add3~17_sumout\;
ALT_INV_BALLy(2) <= NOT BALLy(2);
\ALT_INV_Add8~13_sumout\ <= NOT \Add8~13_sumout\;
\ALT_INV_Add9~9_sumout\ <= NOT \Add9~9_sumout\;
\ALT_INV_Add3~13_sumout\ <= NOT \Add3~13_sumout\;
ALT_INV_BALLy(1) <= NOT BALLy(1);
\ALT_INV_Add3~9_sumout\ <= NOT \Add3~9_sumout\;
\ALT_INV_Add8~9_sumout\ <= NOT \Add8~9_sumout\;
\ALT_INV_Add4~29_sumout\ <= NOT \Add4~29_sumout\;
\ALT_INV_Add10~25_sumout\ <= NOT \Add10~25_sumout\;
ALT_INV_BALLx(7) <= NOT BALLx(7);
\ALT_INV_Add2~29_sumout\ <= NOT \Add2~29_sumout\;
\ALT_INV_Add7~29_sumout\ <= NOT \Add7~29_sumout\;
\ALT_INV_Add4~25_sumout\ <= NOT \Add4~25_sumout\;
\ALT_INV_Add10~21_sumout\ <= NOT \Add10~21_sumout\;
ALT_INV_BALLx(6) <= NOT BALLx(6);
\ALT_INV_Add2~25_sumout\ <= NOT \Add2~25_sumout\;
\ALT_INV_Add7~25_sumout\ <= NOT \Add7~25_sumout\;
\ALT_INV_Add10~17_sumout\ <= NOT \Add10~17_sumout\;
ALT_INV_BALLx(5) <= NOT BALLx(5);
\ALT_INV_Add4~21_sumout\ <= NOT \Add4~21_sumout\;
\ALT_INV_Add2~21_sumout\ <= NOT \Add2~21_sumout\;
\ALT_INV_Add7~21_sumout\ <= NOT \Add7~21_sumout\;
\ALT_INV_Add4~17_sumout\ <= NOT \Add4~17_sumout\;
\ALT_INV_Add10~13_sumout\ <= NOT \Add10~13_sumout\;
ALT_INV_BALLx(4) <= NOT BALLx(4);
\ALT_INV_Add2~17_sumout\ <= NOT \Add2~17_sumout\;
\ALT_INV_Add7~17_sumout\ <= NOT \Add7~17_sumout\;
\ALT_INV_Add4~13_sumout\ <= NOT \Add4~13_sumout\;
\ALT_INV_Add10~9_sumout\ <= NOT \Add10~9_sumout\;
ALT_INV_BALLx(3) <= NOT BALLx(3);
\ALT_INV_Add2~13_sumout\ <= NOT \Add2~13_sumout\;
\ALT_INV_Add7~13_sumout\ <= NOT \Add7~13_sumout\;
\ALT_INV_Add4~9_sumout\ <= NOT \Add4~9_sumout\;
\ALT_INV_Add10~5_sumout\ <= NOT \Add10~5_sumout\;
ALT_INV_BALLx(2) <= NOT BALLx(2);
\ALT_INV_Add2~9_sumout\ <= NOT \Add2~9_sumout\;
\ALT_INV_Add7~9_sumout\ <= NOT \Add7~9_sumout\;
\ALT_INV_Add4~5_sumout\ <= NOT \Add4~5_sumout\;
\ALT_INV_Add10~1_sumout\ <= NOT \Add10~1_sumout\;
ALT_INV_BALLx(1) <= NOT BALLx(1);
\ALT_INV_Add2~5_sumout\ <= NOT \Add2~5_sumout\;
\ALT_INV_Add7~5_sumout\ <= NOT \Add7~5_sumout\;
\ALT_INV_Add7~1_sumout\ <= NOT \Add7~1_sumout\;
\ALT_INV_Add2~1_sumout\ <= NOT \Add2~1_sumout\;
\ALT_INV_Add4~1_sumout\ <= NOT \Add4~1_sumout\;
\ALT_INV_Add3~5_sumout\ <= NOT \Add3~5_sumout\;
\ALT_INV_Add9~5_sumout\ <= NOT \Add9~5_sumout\;
\ALT_INV_Add8~5_sumout\ <= NOT \Add8~5_sumout\;
ALT_INV_BALLy(5) <= NOT BALLy(5);
\ALT_INV_Add9~1_sumout\ <= NOT \Add9~1_sumout\;
ALT_INV_BALLy(6) <= NOT BALLy(6);
\ALT_INV_Add8~1_sumout\ <= NOT \Add8~1_sumout\;
\ALT_INV_Add3~1_sumout\ <= NOT \Add3~1_sumout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~PORTBDATAOUT0\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\;
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~portadataout\ <= NOT \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\;

-- Location: IOOBUF_X68_Y0_N36
\VGA_CLK~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\,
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
	i => \VGA_interface|BLANK~q\,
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
	i => \VGA_interface|ALT_INV_VGA_HS~q\,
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
	i => \VGA_interface|ALT_INV_VGA_VS~q\,
	devoe => ww_devoe,
	o => ww_VGA_VS);

-- Location: IOOBUF_X60_Y0_N19
\HEX0[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(0));

-- Location: IOOBUF_X80_Y0_N2
\HEX0[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(1));

-- Location: IOOBUF_X50_Y0_N93
\HEX0[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_HEX0(2));

-- Location: IOOBUF_X50_Y0_N76
\HEX0[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_OP_num(0),
	devoe => ww_devoe,
	o => ww_HEX0(3));

-- Location: IOOBUF_X56_Y0_N36
\HEX0[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_HEX0(4));

-- Location: IOOBUF_X58_Y0_N76
\HEX0[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|Equal7~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(5));

-- Location: IOOBUF_X56_Y0_N53
\HEX0[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => OP_num(0),
	devoe => ww_devoe,
	o => ww_HEX0(6));

-- Location: IOOBUF_X52_Y0_N53
\HEX1[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(0));

-- Location: IOOBUF_X52_Y0_N2
\HEX1[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(1));

-- Location: IOOBUF_X52_Y0_N36
\HEX1[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(2));

-- Location: IOOBUF_X64_Y0_N19
\HEX1[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_HEX1(3));

-- Location: IOOBUF_X66_Y0_N42
\HEX1[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(4));

-- Location: IOOBUF_X50_Y0_N42
\HEX1[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(5));

-- Location: IOOBUF_X60_Y0_N2
\HEX1[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|ALT_INV_Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(6));

-- Location: IOOBUF_X88_Y0_N3
\HEX2[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|ALT_INV_Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(0));

-- Location: IOOBUF_X56_Y0_N19
\HEX2[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|ALT_INV_Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(1));

-- Location: IOOBUF_X68_Y0_N19
\HEX2[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|ALT_INV_Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(2));

-- Location: IOOBUF_X68_Y0_N2
\HEX2[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_HEX2(3));

-- Location: IOOBUF_X72_Y0_N2
\HEX2[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_HEX2(4));

-- Location: IOOBUF_X50_Y0_N59
\HEX2[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_HEX2(5));

-- Location: IOOBUF_X52_Y0_N19
\HEX2[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(6));

-- Location: IOOBUF_X84_Y0_N2
\HEX3[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_HEX3(0));

-- Location: IOOBUF_X80_Y0_N19
\HEX3[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \dsp0|ALT_INV_Equal13~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(1));

-- Location: IOOBUF_X76_Y0_N19
\HEX3[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_HEX3(2));

-- Location: IOOBUF_X84_Y0_N19
\HEX3[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_HEX3(3));

-- Location: IOOBUF_X76_Y0_N2
\HEX3[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_HEX3(4));

-- Location: IOOBUF_X72_Y0_N19
\HEX3[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_HEX3(5));

-- Location: IOOBUF_X82_Y0_N42
\HEX3[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_HEX3(6));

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
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT\ : cyclonev_pll_refclk_select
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
	clkin => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_CLKIN_bus\,
	clkout => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	extswitchbuf => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\);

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
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL\ : cyclonev_fractional_pll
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
	coreclkfb => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|fboutclk_wire\(0),
	ecnc1test => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_EXTSWITCHBUF\,
	nresync => \ALT_INV_KEY[0]~input_o\,
	refclkin => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_REFCLK_SELECT_O_CLKOUT\,
	shift => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftdonein => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	cntnen => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	fbclk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|fboutclk_wire\(0),
	tclk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	vcoph => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_VCOPH_bus\,
	mhi => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_MHI_bus\);

-- Location: PLLRECONFIG_X0_Y19_N0
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG\ : cyclonev_pll_reconfig
-- pragma translate_off
GENERIC MAP (
  fractional_pll_index => 0)
-- pragma translate_on
PORT MAP (
	cntnen => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	mhi => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_MHI_bus\,
	shift => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiftenm => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFTENM\,
	up => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	shiften => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_SHIFTEN_bus\);

-- Location: PLLOUTPUTCOUNTER_X0_Y20_N1
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER\ : cyclonev_pll_output_counter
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
	nen0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_CNTNEN\,
	shift0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_SHIFT\,
	shiften => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIGSHIFTEN6\,
	tclk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~FRACTIONAL_PLL_O_TCLK\,
	up0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_RECONFIG_O_UP\,
	vco0ph => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|general[0].gpll~PLL_OUTPUT_COUNTER_VCO0PH_bus\,
	divclk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire\(0));

-- Location: CLKCTRL_G7
\VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire\(0),
	outclk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\);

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

-- Location: FF_X68_Y7_N2
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => y(5),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0));

-- Location: MLABCELL_X65_Y4_N0
\VGA_interface|Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add1~33_sumout\ = SUM(( \VGA_interface|Timing_Circuit:hcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \VGA_interface|Add1~34\ = CARRY(( \VGA_interface|Timing_Circuit:hcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA_interface|ALT_INV_Timing_Circuit:hcount[0]~q\,
	cin => GND,
	sumout => \VGA_interface|Add1~33_sumout\,
	cout => \VGA_interface|Add1~34\);

-- Location: CLKCTRL_G10
\KEY[0]~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \KEY[0]~input_o\,
	outclk => \KEY[0]~inputCLKENA0_outclk\);

-- Location: FF_X65_Y4_N1
\VGA_interface|Timing_Circuit:hcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|Add1~33_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:hcount[0]~q\);

-- Location: MLABCELL_X65_Y4_N3
\VGA_interface|Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add1~37_sumout\ = SUM(( \VGA_interface|Timing_Circuit:hcount[1]~q\ ) + ( GND ) + ( \VGA_interface|Add1~34\ ))
-- \VGA_interface|Add1~38\ = CARRY(( \VGA_interface|Timing_Circuit:hcount[1]~q\ ) + ( GND ) + ( \VGA_interface|Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA_interface|ALT_INV_Timing_Circuit:hcount[1]~q\,
	cin => \VGA_interface|Add1~34\,
	sumout => \VGA_interface|Add1~37_sumout\,
	cout => \VGA_interface|Add1~38\);

-- Location: FF_X65_Y4_N4
\VGA_interface|Timing_Circuit:hcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|Add1~37_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:hcount[1]~q\);

-- Location: MLABCELL_X65_Y4_N6
\VGA_interface|Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add1~13_sumout\ = SUM(( \VGA_interface|Timing_Circuit:hcount[2]~q\ ) + ( GND ) + ( \VGA_interface|Add1~38\ ))
-- \VGA_interface|Add1~14\ = CARRY(( \VGA_interface|Timing_Circuit:hcount[2]~q\ ) + ( GND ) + ( \VGA_interface|Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA_interface|ALT_INV_Timing_Circuit:hcount[2]~q\,
	cin => \VGA_interface|Add1~38\,
	sumout => \VGA_interface|Add1~13_sumout\,
	cout => \VGA_interface|Add1~14\);

-- Location: FF_X65_Y4_N8
\VGA_interface|Timing_Circuit:hcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|Add1~13_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:hcount[2]~q\);

-- Location: MLABCELL_X65_Y4_N9
\VGA_interface|Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add1~17_sumout\ = SUM(( \VGA_interface|Timing_Circuit:hcount[3]~q\ ) + ( GND ) + ( \VGA_interface|Add1~14\ ))
-- \VGA_interface|Add1~18\ = CARRY(( \VGA_interface|Timing_Circuit:hcount[3]~q\ ) + ( GND ) + ( \VGA_interface|Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA_interface|ALT_INV_Timing_Circuit:hcount[3]~q\,
	cin => \VGA_interface|Add1~14\,
	sumout => \VGA_interface|Add1~17_sumout\,
	cout => \VGA_interface|Add1~18\);

-- Location: FF_X65_Y4_N11
\VGA_interface|Timing_Circuit:hcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|Add1~17_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:hcount[3]~q\);

-- Location: MLABCELL_X65_Y4_N54
\VGA_interface|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Equal0~1_combout\ = ( \VGA_interface|Timing_Circuit:hcount[2]~q\ & ( (\VGA_interface|Timing_Circuit:hcount[3]~q\ & (\VGA_interface|Timing_Circuit:hcount[1]~q\ & \VGA_interface|Timing_Circuit:hcount[0]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA_interface|ALT_INV_Timing_Circuit:hcount[3]~q\,
	datac => \VGA_interface|ALT_INV_Timing_Circuit:hcount[1]~q\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:hcount[0]~q\,
	dataf => \VGA_interface|ALT_INV_Timing_Circuit:hcount[2]~q\,
	combout => \VGA_interface|Equal0~1_combout\);

-- Location: MLABCELL_X65_Y4_N12
\VGA_interface|Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add1~21_sumout\ = SUM(( \VGA_interface|Timing_Circuit:hcount[4]~q\ ) + ( GND ) + ( \VGA_interface|Add1~18\ ))
-- \VGA_interface|Add1~22\ = CARRY(( \VGA_interface|Timing_Circuit:hcount[4]~q\ ) + ( GND ) + ( \VGA_interface|Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA_interface|ALT_INV_Timing_Circuit:hcount[4]~q\,
	cin => \VGA_interface|Add1~18\,
	sumout => \VGA_interface|Add1~21_sumout\,
	cout => \VGA_interface|Add1~22\);

-- Location: FF_X65_Y4_N14
\VGA_interface|Timing_Circuit:hcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|Add1~21_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:hcount[4]~q\);

-- Location: MLABCELL_X65_Y4_N15
\VGA_interface|Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add1~25_sumout\ = SUM(( \VGA_interface|Timing_Circuit:hcount[5]~q\ ) + ( GND ) + ( \VGA_interface|Add1~22\ ))
-- \VGA_interface|Add1~26\ = CARRY(( \VGA_interface|Timing_Circuit:hcount[5]~q\ ) + ( GND ) + ( \VGA_interface|Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Timing_Circuit:hcount[5]~q\,
	cin => \VGA_interface|Add1~22\,
	sumout => \VGA_interface|Add1~25_sumout\,
	cout => \VGA_interface|Add1~26\);

-- Location: LABCELL_X66_Y4_N30
\VGA_interface|hcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|hcount~2_combout\ = ( \VGA_interface|Equal0~0_combout\ & ( (!\VGA_interface|Equal0~1_combout\ & \VGA_interface|Add1~25_sumout\) ) ) # ( !\VGA_interface|Equal0~0_combout\ & ( \VGA_interface|Add1~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100100010001000100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datab => \VGA_interface|ALT_INV_Add1~25_sumout\,
	dataf => \VGA_interface|ALT_INV_Equal0~0_combout\,
	combout => \VGA_interface|hcount~2_combout\);

-- Location: FF_X66_Y4_N32
\VGA_interface|Timing_Circuit:hcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|hcount~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:hcount[5]~q\);

-- Location: MLABCELL_X65_Y4_N18
\VGA_interface|Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add1~29_sumout\ = SUM(( \VGA_interface|Timing_Circuit:hcount[6]~q\ ) + ( GND ) + ( \VGA_interface|Add1~26\ ))
-- \VGA_interface|Add1~30\ = CARRY(( \VGA_interface|Timing_Circuit:hcount[6]~q\ ) + ( GND ) + ( \VGA_interface|Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA_interface|ALT_INV_Timing_Circuit:hcount[6]~q\,
	cin => \VGA_interface|Add1~26\,
	sumout => \VGA_interface|Add1~29_sumout\,
	cout => \VGA_interface|Add1~30\);

-- Location: FF_X65_Y4_N20
\VGA_interface|Timing_Circuit:hcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|Add1~29_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:hcount[6]~q\);

-- Location: MLABCELL_X65_Y4_N21
\VGA_interface|Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add1~9_sumout\ = SUM(( \VGA_interface|Timing_Circuit:hcount[7]~q\ ) + ( GND ) + ( \VGA_interface|Add1~30\ ))
-- \VGA_interface|Add1~10\ = CARRY(( \VGA_interface|Timing_Circuit:hcount[7]~q\ ) + ( GND ) + ( \VGA_interface|Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \VGA_interface|ALT_INV_Timing_Circuit:hcount[7]~q\,
	cin => \VGA_interface|Add1~30\,
	sumout => \VGA_interface|Add1~9_sumout\,
	cout => \VGA_interface|Add1~10\);

-- Location: FF_X65_Y4_N23
\VGA_interface|Timing_Circuit:hcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|Add1~9_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:hcount[7]~q\);

-- Location: MLABCELL_X65_Y4_N24
\VGA_interface|Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add1~5_sumout\ = SUM(( \VGA_interface|Timing_Circuit:hcount[8]~q\ ) + ( GND ) + ( \VGA_interface|Add1~10\ ))
-- \VGA_interface|Add1~6\ = CARRY(( \VGA_interface|Timing_Circuit:hcount[8]~q\ ) + ( GND ) + ( \VGA_interface|Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_Timing_Circuit:hcount[8]~q\,
	cin => \VGA_interface|Add1~10\,
	sumout => \VGA_interface|Add1~5_sumout\,
	cout => \VGA_interface|Add1~6\);

-- Location: LABCELL_X66_Y4_N9
\VGA_interface|hcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|hcount~1_combout\ = ( \VGA_interface|Equal0~0_combout\ & ( (!\VGA_interface|Equal0~1_combout\ & \VGA_interface|Add1~5_sumout\) ) ) # ( !\VGA_interface|Equal0~0_combout\ & ( \VGA_interface|Add1~5_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datac => \VGA_interface|ALT_INV_Add1~5_sumout\,
	dataf => \VGA_interface|ALT_INV_Equal0~0_combout\,
	combout => \VGA_interface|hcount~1_combout\);

-- Location: FF_X66_Y4_N11
\VGA_interface|Timing_Circuit:hcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|hcount~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:hcount[8]~q\);

-- Location: MLABCELL_X65_Y4_N27
\VGA_interface|Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add1~1_sumout\ = SUM(( \VGA_interface|Timing_Circuit:hcount[9]~q\ ) + ( GND ) + ( \VGA_interface|Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_Timing_Circuit:hcount[9]~q\,
	cin => \VGA_interface|Add1~6\,
	sumout => \VGA_interface|Add1~1_sumout\);

-- Location: MLABCELL_X65_Y4_N57
\VGA_interface|hcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|hcount~0_combout\ = ( \VGA_interface|Equal0~1_combout\ & ( (\VGA_interface|Add1~1_sumout\ & !\VGA_interface|Equal0~0_combout\) ) ) # ( !\VGA_interface|Equal0~1_combout\ & ( \VGA_interface|Add1~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Add1~1_sumout\,
	datac => \VGA_interface|ALT_INV_Equal0~0_combout\,
	dataf => \VGA_interface|ALT_INV_Equal0~1_combout\,
	combout => \VGA_interface|hcount~0_combout\);

-- Location: FF_X65_Y4_N59
\VGA_interface|Timing_Circuit:hcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|hcount~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:hcount[9]~q\);

-- Location: MLABCELL_X65_Y4_N36
\VGA_interface|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Equal0~0_combout\ = ( \VGA_interface|Timing_Circuit:hcount[8]~q\ & ( \VGA_interface|Timing_Circuit:hcount[4]~q\ & ( (!\VGA_interface|Timing_Circuit:hcount[5]~q\ & (\VGA_interface|Timing_Circuit:hcount[9]~q\ & 
-- (!\VGA_interface|Timing_Circuit:hcount[7]~q\ & !\VGA_interface|Timing_Circuit:hcount[6]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Timing_Circuit:hcount[5]~q\,
	datab => \VGA_interface|ALT_INV_Timing_Circuit:hcount[9]~q\,
	datac => \VGA_interface|ALT_INV_Timing_Circuit:hcount[7]~q\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:hcount[6]~q\,
	datae => \VGA_interface|ALT_INV_Timing_Circuit:hcount[8]~q\,
	dataf => \VGA_interface|ALT_INV_Timing_Circuit:hcount[4]~q\,
	combout => \VGA_interface|Equal0~0_combout\);

-- Location: LABCELL_X67_Y4_N0
\VGA_interface|Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add0~37_sumout\ = SUM(( \VGA_interface|Timing_Circuit:vcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \VGA_interface|Add0~38\ = CARRY(( \VGA_interface|Timing_Circuit:vcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_Timing_Circuit:vcount[0]~q\,
	cin => GND,
	sumout => \VGA_interface|Add0~37_sumout\,
	cout => \VGA_interface|Add0~38\);

-- Location: LABCELL_X67_Y4_N48
\VGA_interface|vcount~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~12_combout\ = ( \VGA_interface|Timing_Circuit:vcount[0]~q\ & ( \VGA_interface|Add0~37_sumout\ & ( (!\VGA_interface|vcount~2_combout\) # ((!\VGA_interface|Equal0~0_combout\) # ((!\VGA_interface|Equal0~1_combout\) # 
-- (!\VGA_interface|vcount~1_combout\))) ) ) ) # ( !\VGA_interface|Timing_Circuit:vcount[0]~q\ & ( \VGA_interface|Add0~37_sumout\ & ( (\VGA_interface|Equal0~0_combout\ & (\VGA_interface|Equal0~1_combout\ & ((!\VGA_interface|vcount~2_combout\) # 
-- (!\VGA_interface|vcount~1_combout\)))) ) ) ) # ( \VGA_interface|Timing_Circuit:vcount[0]~q\ & ( !\VGA_interface|Add0~37_sumout\ & ( (!\VGA_interface|Equal0~0_combout\) # (!\VGA_interface|Equal0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111001111110000000011000000101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_vcount~2_combout\,
	datab => \VGA_interface|ALT_INV_Equal0~0_combout\,
	datac => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datad => \VGA_interface|ALT_INV_vcount~1_combout\,
	datae => \VGA_interface|ALT_INV_Timing_Circuit:vcount[0]~q\,
	dataf => \VGA_interface|ALT_INV_Add0~37_sumout\,
	combout => \VGA_interface|vcount~12_combout\);

-- Location: FF_X67_Y4_N50
\VGA_interface|Timing_Circuit:vcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~12_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[0]~q\);

-- Location: LABCELL_X67_Y4_N3
\VGA_interface|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add0~33_sumout\ = SUM(( \VGA_interface|Timing_Circuit:vcount[1]~q\ ) + ( GND ) + ( \VGA_interface|Add0~38\ ))
-- \VGA_interface|Add0~34\ = CARRY(( \VGA_interface|Timing_Circuit:vcount[1]~q\ ) + ( GND ) + ( \VGA_interface|Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_Timing_Circuit:vcount[1]~q\,
	cin => \VGA_interface|Add0~38\,
	sumout => \VGA_interface|Add0~33_sumout\,
	cout => \VGA_interface|Add0~34\);

-- Location: LABCELL_X66_Y4_N6
\VGA_interface|vcount~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~10_combout\ = ( \VGA_interface|Equal0~0_combout\ & ( (!\VGA_interface|Equal0~1_combout\ & ((\VGA_interface|Timing_Circuit:vcount[1]~q\))) # (\VGA_interface|Equal0~1_combout\ & (\VGA_interface|Add0~33_sumout\)) ) ) # ( 
-- !\VGA_interface|Equal0~0_combout\ & ( \VGA_interface|Timing_Circuit:vcount[1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000101101011110000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datac => \VGA_interface|ALT_INV_Add0~33_sumout\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:vcount[1]~q\,
	dataf => \VGA_interface|ALT_INV_Equal0~0_combout\,
	combout => \VGA_interface|vcount~10_combout\);

-- Location: FF_X66_Y4_N8
\VGA_interface|Timing_Circuit:vcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~10_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[1]~q\);

-- Location: LABCELL_X67_Y4_N6
\VGA_interface|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add0~21_sumout\ = SUM(( \VGA_interface|Timing_Circuit:vcount[2]~q\ ) + ( GND ) + ( \VGA_interface|Add0~34\ ))
-- \VGA_interface|Add0~22\ = CARRY(( \VGA_interface|Timing_Circuit:vcount[2]~q\ ) + ( GND ) + ( \VGA_interface|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_Timing_Circuit:vcount[2]~q\,
	cin => \VGA_interface|Add0~34\,
	sumout => \VGA_interface|Add0~21_sumout\,
	cout => \VGA_interface|Add0~22\);

-- Location: LABCELL_X67_Y4_N54
\VGA_interface|vcount~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~7_combout\ = ( \VGA_interface|Timing_Circuit:vcount[2]~q\ & ( \VGA_interface|Add0~21_sumout\ & ( (!\VGA_interface|vcount~1_combout\) # ((!\VGA_interface|Equal0~0_combout\) # ((!\VGA_interface|Equal0~1_combout\) # 
-- (!\VGA_interface|vcount~2_combout\))) ) ) ) # ( !\VGA_interface|Timing_Circuit:vcount[2]~q\ & ( \VGA_interface|Add0~21_sumout\ & ( (\VGA_interface|Equal0~0_combout\ & (\VGA_interface|Equal0~1_combout\ & ((!\VGA_interface|vcount~1_combout\) # 
-- (!\VGA_interface|vcount~2_combout\)))) ) ) ) # ( \VGA_interface|Timing_Circuit:vcount[2]~q\ & ( !\VGA_interface|Add0~21_sumout\ & ( (!\VGA_interface|Equal0~0_combout\) # (!\VGA_interface|Equal0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111001111110000000011000000101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_vcount~1_combout\,
	datab => \VGA_interface|ALT_INV_Equal0~0_combout\,
	datac => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datad => \VGA_interface|ALT_INV_vcount~2_combout\,
	datae => \VGA_interface|ALT_INV_Timing_Circuit:vcount[2]~q\,
	dataf => \VGA_interface|ALT_INV_Add0~21_sumout\,
	combout => \VGA_interface|vcount~7_combout\);

-- Location: FF_X67_Y4_N56
\VGA_interface|Timing_Circuit:vcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~7_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[2]~q\);

-- Location: LABCELL_X67_Y4_N36
\VGA_interface|vcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~2_combout\ = ( \VGA_interface|Timing_Circuit:vcount[2]~q\ & ( (!\VGA_interface|Timing_Circuit:vcount[0]~q\ & (!\VGA_interface|Timing_Circuit:vcount[1]~q\ & \VGA_interface|Timing_Circuit:vcount[3]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001000100000000000000000000000000010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Timing_Circuit:vcount[0]~q\,
	datab => \VGA_interface|ALT_INV_Timing_Circuit:vcount[1]~q\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:vcount[3]~q\,
	datae => \VGA_interface|ALT_INV_Timing_Circuit:vcount[2]~q\,
	combout => \VGA_interface|vcount~2_combout\);

-- Location: LABCELL_X67_Y4_N24
\VGA_interface|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add0~1_sumout\ = SUM(( \VGA_interface|Timing_Circuit:vcount[8]~q\ ) + ( GND ) + ( \VGA_interface|Add0~10\ ))
-- \VGA_interface|Add0~2\ = CARRY(( \VGA_interface|Timing_Circuit:vcount[8]~q\ ) + ( GND ) + ( \VGA_interface|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA_interface|ALT_INV_Timing_Circuit:vcount[8]~q\,
	cin => \VGA_interface|Add0~10\,
	sumout => \VGA_interface|Add0~1_sumout\,
	cout => \VGA_interface|Add0~2\);

-- Location: LABCELL_X67_Y4_N27
\VGA_interface|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add0~5_sumout\ = SUM(( \VGA_interface|Timing_Circuit:vcount[9]~q\ ) + ( GND ) + ( \VGA_interface|Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Timing_Circuit:vcount[9]~q\,
	cin => \VGA_interface|Add0~2\,
	sumout => \VGA_interface|Add0~5_sumout\);

-- Location: LABCELL_X67_Y4_N51
\VGA_interface|vcount~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~3_combout\ = ( \VGA_interface|Timing_Circuit:vcount[9]~q\ & ( \VGA_interface|Add0~5_sumout\ & ( (!\VGA_interface|vcount~2_combout\) # ((!\VGA_interface|Equal0~0_combout\) # ((!\VGA_interface|vcount~1_combout\) # 
-- (!\VGA_interface|Equal0~1_combout\))) ) ) ) # ( !\VGA_interface|Timing_Circuit:vcount[9]~q\ & ( \VGA_interface|Add0~5_sumout\ & ( (\VGA_interface|Equal0~0_combout\ & (\VGA_interface|Equal0~1_combout\ & ((!\VGA_interface|vcount~2_combout\) # 
-- (!\VGA_interface|vcount~1_combout\)))) ) ) ) # ( \VGA_interface|Timing_Circuit:vcount[9]~q\ & ( !\VGA_interface|Add0~5_sumout\ & ( (!\VGA_interface|Equal0~0_combout\) # (!\VGA_interface|Equal0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111100110000000000001100101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_vcount~2_combout\,
	datab => \VGA_interface|ALT_INV_Equal0~0_combout\,
	datac => \VGA_interface|ALT_INV_vcount~1_combout\,
	datad => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datae => \VGA_interface|ALT_INV_Timing_Circuit:vcount[9]~q\,
	dataf => \VGA_interface|ALT_INV_Add0~5_sumout\,
	combout => \VGA_interface|vcount~3_combout\);

-- Location: FF_X67_Y4_N53
\VGA_interface|Timing_Circuit:vcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[9]~q\);

-- Location: LABCELL_X67_Y4_N30
\VGA_interface|vcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~1_combout\ = ( !\VGA_interface|Timing_Circuit:vcount[4]~DUPLICATE_q\ & ( \VGA_interface|Timing_Circuit:vcount[9]~q\ & ( (!\VGA_interface|Timing_Circuit:vcount[7]~DUPLICATE_q\ & (!\VGA_interface|Timing_Circuit:vcount[5]~q\ & 
-- (!\VGA_interface|Timing_Circuit:vcount[6]~q\ & !\VGA_interface|Timing_Circuit:vcount[8]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Timing_Circuit:vcount[7]~DUPLICATE_q\,
	datab => \VGA_interface|ALT_INV_Timing_Circuit:vcount[5]~q\,
	datac => \VGA_interface|ALT_INV_Timing_Circuit:vcount[6]~q\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:vcount[8]~q\,
	datae => \VGA_interface|ALT_INV_Timing_Circuit:vcount[4]~DUPLICATE_q\,
	dataf => \VGA_interface|ALT_INV_Timing_Circuit:vcount[9]~q\,
	combout => \VGA_interface|vcount~1_combout\);

-- Location: LABCELL_X67_Y4_N9
\VGA_interface|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add0~25_sumout\ = SUM(( \VGA_interface|Timing_Circuit:vcount[3]~q\ ) + ( GND ) + ( \VGA_interface|Add0~22\ ))
-- \VGA_interface|Add0~26\ = CARRY(( \VGA_interface|Timing_Circuit:vcount[3]~q\ ) + ( GND ) + ( \VGA_interface|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_Timing_Circuit:vcount[3]~q\,
	cin => \VGA_interface|Add0~22\,
	sumout => \VGA_interface|Add0~25_sumout\,
	cout => \VGA_interface|Add0~26\);

-- Location: LABCELL_X67_Y4_N57
\VGA_interface|vcount~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~8_combout\ = ( \VGA_interface|Timing_Circuit:vcount[3]~q\ & ( \VGA_interface|Add0~25_sumout\ & ( (!\VGA_interface|vcount~1_combout\) # ((!\VGA_interface|Equal0~0_combout\) # ((!\VGA_interface|vcount~2_combout\) # 
-- (!\VGA_interface|Equal0~1_combout\))) ) ) ) # ( !\VGA_interface|Timing_Circuit:vcount[3]~q\ & ( \VGA_interface|Add0~25_sumout\ & ( (\VGA_interface|Equal0~0_combout\ & (\VGA_interface|Equal0~1_combout\ & ((!\VGA_interface|vcount~1_combout\) # 
-- (!\VGA_interface|vcount~2_combout\)))) ) ) ) # ( \VGA_interface|Timing_Circuit:vcount[3]~q\ & ( !\VGA_interface|Add0~25_sumout\ & ( (!\VGA_interface|Equal0~0_combout\) # (!\VGA_interface|Equal0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111100110000000000001100101111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_vcount~1_combout\,
	datab => \VGA_interface|ALT_INV_Equal0~0_combout\,
	datac => \VGA_interface|ALT_INV_vcount~2_combout\,
	datad => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datae => \VGA_interface|ALT_INV_Timing_Circuit:vcount[3]~q\,
	dataf => \VGA_interface|ALT_INV_Add0~25_sumout\,
	combout => \VGA_interface|vcount~8_combout\);

-- Location: FF_X67_Y4_N59
\VGA_interface|Timing_Circuit:vcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~8_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[3]~q\);

-- Location: LABCELL_X67_Y4_N12
\VGA_interface|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add0~29_sumout\ = SUM(( \VGA_interface|Timing_Circuit:vcount[4]~DUPLICATE_q\ ) + ( GND ) + ( \VGA_interface|Add0~26\ ))
-- \VGA_interface|Add0~30\ = CARRY(( \VGA_interface|Timing_Circuit:vcount[4]~DUPLICATE_q\ ) + ( GND ) + ( \VGA_interface|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_Timing_Circuit:vcount[4]~DUPLICATE_q\,
	cin => \VGA_interface|Add0~26\,
	sumout => \VGA_interface|Add0~29_sumout\,
	cout => \VGA_interface|Add0~30\);

-- Location: FF_X66_Y4_N23
\VGA_interface|Timing_Circuit:vcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~9_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[4]~q\);

-- Location: LABCELL_X66_Y4_N21
\VGA_interface|vcount~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~9_combout\ = ( \VGA_interface|Equal0~0_combout\ & ( (!\VGA_interface|Equal0~1_combout\ & ((\VGA_interface|Timing_Circuit:vcount[4]~q\))) # (\VGA_interface|Equal0~1_combout\ & (\VGA_interface|Add0~29_sumout\)) ) ) # ( 
-- !\VGA_interface|Equal0~0_combout\ & ( \VGA_interface|Timing_Circuit:vcount[4]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000101101011110000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datac => \VGA_interface|ALT_INV_Add0~29_sumout\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:vcount[4]~q\,
	dataf => \VGA_interface|ALT_INV_Equal0~0_combout\,
	combout => \VGA_interface|vcount~9_combout\);

-- Location: FF_X66_Y4_N22
\VGA_interface|Timing_Circuit:vcount[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~9_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[4]~DUPLICATE_q\);

-- Location: LABCELL_X67_Y4_N15
\VGA_interface|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add0~17_sumout\ = SUM(( \VGA_interface|Timing_Circuit:vcount[5]~q\ ) + ( GND ) + ( \VGA_interface|Add0~30\ ))
-- \VGA_interface|Add0~18\ = CARRY(( \VGA_interface|Timing_Circuit:vcount[5]~q\ ) + ( GND ) + ( \VGA_interface|Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_Timing_Circuit:vcount[5]~q\,
	cin => \VGA_interface|Add0~30\,
	sumout => \VGA_interface|Add0~17_sumout\,
	cout => \VGA_interface|Add0~18\);

-- Location: LABCELL_X66_Y4_N18
\VGA_interface|vcount~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~6_combout\ = ( \VGA_interface|Equal0~0_combout\ & ( (!\VGA_interface|Equal0~1_combout\ & ((\VGA_interface|Timing_Circuit:vcount[5]~q\))) # (\VGA_interface|Equal0~1_combout\ & (\VGA_interface|Add0~17_sumout\)) ) ) # ( 
-- !\VGA_interface|Equal0~0_combout\ & ( \VGA_interface|Timing_Circuit:vcount[5]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000101101011110000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datac => \VGA_interface|ALT_INV_Add0~17_sumout\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:vcount[5]~q\,
	dataf => \VGA_interface|ALT_INV_Equal0~0_combout\,
	combout => \VGA_interface|vcount~6_combout\);

-- Location: FF_X66_Y4_N19
\VGA_interface|Timing_Circuit:vcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~6_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[5]~q\);

-- Location: LABCELL_X67_Y4_N18
\VGA_interface|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add0~13_sumout\ = SUM(( \VGA_interface|Timing_Circuit:vcount[6]~q\ ) + ( GND ) + ( \VGA_interface|Add0~18\ ))
-- \VGA_interface|Add0~14\ = CARRY(( \VGA_interface|Timing_Circuit:vcount[6]~q\ ) + ( GND ) + ( \VGA_interface|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_Timing_Circuit:vcount[6]~q\,
	cin => \VGA_interface|Add0~18\,
	sumout => \VGA_interface|Add0~13_sumout\,
	cout => \VGA_interface|Add0~14\);

-- Location: LABCELL_X66_Y4_N15
\VGA_interface|vcount~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~5_combout\ = ( \VGA_interface|Equal0~0_combout\ & ( (!\VGA_interface|Equal0~1_combout\ & ((\VGA_interface|Timing_Circuit:vcount[6]~q\))) # (\VGA_interface|Equal0~1_combout\ & (\VGA_interface|Add0~13_sumout\)) ) ) # ( 
-- !\VGA_interface|Equal0~0_combout\ & ( \VGA_interface|Timing_Circuit:vcount[6]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000101101011110000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datac => \VGA_interface|ALT_INV_Add0~13_sumout\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:vcount[6]~q\,
	dataf => \VGA_interface|ALT_INV_Equal0~0_combout\,
	combout => \VGA_interface|vcount~5_combout\);

-- Location: FF_X66_Y4_N17
\VGA_interface|Timing_Circuit:vcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~5_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[6]~q\);

-- Location: LABCELL_X67_Y4_N21
\VGA_interface|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Add0~9_sumout\ = SUM(( \VGA_interface|Timing_Circuit:vcount[7]~DUPLICATE_q\ ) + ( GND ) + ( \VGA_interface|Add0~14\ ))
-- \VGA_interface|Add0~10\ = CARRY(( \VGA_interface|Timing_Circuit:vcount[7]~DUPLICATE_q\ ) + ( GND ) + ( \VGA_interface|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Timing_Circuit:vcount[7]~DUPLICATE_q\,
	cin => \VGA_interface|Add0~14\,
	sumout => \VGA_interface|Add0~9_sumout\,
	cout => \VGA_interface|Add0~10\);

-- Location: FF_X66_Y4_N14
\VGA_interface|Timing_Circuit:vcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[7]~q\);

-- Location: LABCELL_X66_Y4_N12
\VGA_interface|vcount~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~4_combout\ = ( \VGA_interface|Equal0~0_combout\ & ( (!\VGA_interface|Equal0~1_combout\ & ((\VGA_interface|Timing_Circuit:vcount[7]~q\))) # (\VGA_interface|Equal0~1_combout\ & (\VGA_interface|Add0~9_sumout\)) ) ) # ( 
-- !\VGA_interface|Equal0~0_combout\ & ( \VGA_interface|Timing_Circuit:vcount[7]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000101101011110000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datac => \VGA_interface|ALT_INV_Add0~9_sumout\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:vcount[7]~q\,
	dataf => \VGA_interface|ALT_INV_Equal0~0_combout\,
	combout => \VGA_interface|vcount~4_combout\);

-- Location: FF_X66_Y4_N13
\VGA_interface|Timing_Circuit:vcount[7]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[7]~DUPLICATE_q\);

-- Location: LABCELL_X66_Y4_N33
\VGA_interface|vcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~0_combout\ = ( \VGA_interface|Equal0~0_combout\ & ( (!\VGA_interface|Equal0~1_combout\ & ((\VGA_interface|Timing_Circuit:vcount[8]~q\))) # (\VGA_interface|Equal0~1_combout\ & (\VGA_interface|Add0~1_sumout\)) ) ) # ( 
-- !\VGA_interface|Equal0~0_combout\ & ( \VGA_interface|Timing_Circuit:vcount[8]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000101101011110000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Equal0~1_combout\,
	datac => \VGA_interface|ALT_INV_Add0~1_sumout\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:vcount[8]~q\,
	dataf => \VGA_interface|ALT_INV_Equal0~0_combout\,
	combout => \VGA_interface|vcount~0_combout\);

-- Location: FF_X66_Y4_N34
\VGA_interface|Timing_Circuit:vcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[8]~q\);

-- Location: LABCELL_X71_Y5_N30
\VGA_interface|paddr[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|paddr[14]~feeder_combout\ = ( \VGA_interface|Timing_Circuit:vcount[8]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \VGA_interface|ALT_INV_Timing_Circuit:vcount[8]~q\,
	combout => \VGA_interface|paddr[14]~feeder_combout\);

-- Location: FF_X67_Y4_N52
\VGA_interface|Timing_Circuit:vcount[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vcount~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Timing_Circuit:vcount[9]~DUPLICATE_q\);

-- Location: LABCELL_X66_Y4_N39
\VGA_interface|LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|LessThan3~0_combout\ = (\VGA_interface|Timing_Circuit:vcount[5]~q\ & (\VGA_interface|Timing_Circuit:vcount[6]~q\ & (\VGA_interface|Timing_Circuit:vcount[7]~q\ & \VGA_interface|Timing_Circuit:vcount[8]~q\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000100000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Timing_Circuit:vcount[5]~q\,
	datab => \VGA_interface|ALT_INV_Timing_Circuit:vcount[6]~q\,
	datac => \VGA_interface|ALT_INV_Timing_Circuit:vcount[7]~q\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:vcount[8]~q\,
	combout => \VGA_interface|LessThan3~0_combout\);

-- Location: MLABCELL_X65_Y4_N48
\VGA_interface|Timing_Circuit~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Timing_Circuit~0_combout\ = ( \VGA_interface|Timing_Circuit:hcount[8]~q\ & ( !\VGA_interface|LessThan3~0_combout\ & ( (!\VGA_interface|Timing_Circuit:vcount[9]~DUPLICATE_q\ & !\VGA_interface|Timing_Circuit:hcount[9]~q\) ) ) ) # ( 
-- !\VGA_interface|Timing_Circuit:hcount[8]~q\ & ( !\VGA_interface|LessThan3~0_combout\ & ( (!\VGA_interface|Timing_Circuit:vcount[9]~DUPLICATE_q\ & ((!\VGA_interface|Timing_Circuit:hcount[9]~q\) # (!\VGA_interface|Timing_Circuit:hcount[7]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010100010101000100010001000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\,
	datab => \VGA_interface|ALT_INV_Timing_Circuit:hcount[9]~q\,
	datac => \VGA_interface|ALT_INV_Timing_Circuit:hcount[7]~q\,
	datae => \VGA_interface|ALT_INV_Timing_Circuit:hcount[8]~q\,
	dataf => \VGA_interface|ALT_INV_LessThan3~0_combout\,
	combout => \VGA_interface|Timing_Circuit~0_combout\);

-- Location: FF_X71_Y5_N32
\VGA_interface|paddr[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|paddr[14]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(14));

-- Location: FF_X66_Y4_N1
\VGA_interface|paddr[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:vcount[7]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(13));

-- Location: LABCELL_X71_Y5_N3
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\ = ( !\VGA_interface|paddr\(13) & ( \VGA_interface|paddr\(14) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000000000000000000001111000011110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_paddr\(14),
	datae => \VGA_interface|ALT_INV_paddr\(13),
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\);

-- Location: LABCELL_X71_Y7_N39
\SV.erase2~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \SV.erase2~feeder_combout\ = ( \SV.erase1~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_SV.erase1~q\,
	combout => \SV.erase2~feeder_combout\);

-- Location: FF_X71_Y7_N41
\SV.erase2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \SV.erase2~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.erase2~q\);

-- Location: FF_X70_Y7_N5
\SV.bupdate\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.erase2~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.bupdate~q\);

-- Location: FF_X73_Y7_N14
\BALLy[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add13~25_sumout\,
	asdata => \Add8~25_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLy[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BALLy[4]~DUPLICATE_q\);

-- Location: LABCELL_X73_Y7_N30
\Add8~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add8~9_sumout\ = SUM(( !BALLy(0) ) + ( VCC ) + ( !VCC ))
-- \Add8~10\ = CARRY(( !BALLy(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_BALLy(0),
	cin => GND,
	sumout => \Add8~9_sumout\,
	cout => \Add8~10\);

-- Location: LABCELL_X73_Y7_N33
\Add8~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add8~13_sumout\ = SUM(( \BALLy[1]~DUPLICATE_q\ ) + ( VCC ) + ( \Add8~10\ ))
-- \Add8~14\ = CARRY(( \BALLy[1]~DUPLICATE_q\ ) + ( VCC ) + ( \Add8~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_BALLy[1]~DUPLICATE_q\,
	cin => \Add8~10\,
	sumout => \Add8~13_sumout\,
	cout => \Add8~14\);

-- Location: FF_X73_Y7_N5
\BALLy[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add13~13_sumout\,
	asdata => \Add8~13_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLy[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BALLy[1]~DUPLICATE_q\);

-- Location: LABCELL_X73_Y7_N36
\Add8~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add8~17_sumout\ = SUM(( BALLy(2) ) + ( VCC ) + ( \Add8~14\ ))
-- \Add8~18\ = CARRY(( BALLy(2) ) + ( VCC ) + ( \Add8~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_BALLy(2),
	cin => \Add8~14\,
	sumout => \Add8~17_sumout\,
	cout => \Add8~18\);

-- Location: LABCELL_X73_Y7_N39
\Add8~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add8~21_sumout\ = SUM(( \BALLy[3]~DUPLICATE_q\ ) + ( VCC ) + ( \Add8~18\ ))
-- \Add8~22\ = CARRY(( \BALLy[3]~DUPLICATE_q\ ) + ( VCC ) + ( \Add8~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_BALLy[3]~DUPLICATE_q\,
	cin => \Add8~18\,
	sumout => \Add8~21_sumout\,
	cout => \Add8~22\);

-- Location: FF_X73_Y7_N11
\BALLy[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add13~21_sumout\,
	asdata => \Add8~21_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLy[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BALLy[3]~DUPLICATE_q\);

-- Location: LABCELL_X73_Y7_N42
\Add8~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add8~25_sumout\ = SUM(( \BALLy[4]~DUPLICATE_q\ ) + ( VCC ) + ( \Add8~22\ ))
-- \Add8~26\ = CARRY(( \BALLy[4]~DUPLICATE_q\ ) + ( VCC ) + ( \Add8~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_BALLy[4]~DUPLICATE_q\,
	cin => \Add8~22\,
	sumout => \Add8~25_sumout\,
	cout => \Add8~26\);

-- Location: FF_X73_Y8_N58
\SV.draw1~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.bupdate~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.draw1~DUPLICATE_q\);

-- Location: LABCELL_X73_Y8_N6
\y[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \y[1]~1_combout\ = ( \SV.clean2~q\ & ( \SV.update1~q\ & ( (!\SV.erase1~q\ & (!\SV.draw1~DUPLICATE_q\ & ((\SV.perase1~DUPLICATE_q\) # (\SV.pdraw1~q\)))) ) ) ) # ( !\SV.clean2~q\ & ( \SV.update1~q\ & ( (!\SV.erase1~q\ & (!\SV.draw1~DUPLICATE_q\ & 
-- ((\SV.perase1~DUPLICATE_q\) # (\SV.pdraw1~q\)))) ) ) ) # ( \SV.clean2~q\ & ( !\SV.update1~q\ & ( (!\SV.erase1~q\ & (!\SV.draw1~DUPLICATE_q\ & ((\SV.perase1~DUPLICATE_q\) # (\SV.pdraw1~q\)))) ) ) ) # ( !\SV.clean2~q\ & ( !\SV.update1~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000010001000100000001000100010000000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.erase1~q\,
	datab => \ALT_INV_SV.draw1~DUPLICATE_q\,
	datac => \ALT_INV_SV.pdraw1~q\,
	datad => \ALT_INV_SV.perase1~DUPLICATE_q\,
	datae => \ALT_INV_SV.clean2~q\,
	dataf => \ALT_INV_SV.update1~q\,
	combout => \y[1]~1_combout\);

-- Location: FF_X73_Y8_N59
\SV.draw1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.bupdate~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.draw1~q\);

-- Location: LABCELL_X73_Y8_N51
\Selector62~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector62~0_combout\ = ( \SV.erase1~q\ & ( !\SV.clean2~q\ ) ) # ( !\SV.erase1~q\ & ( (!\SV.clean2~q\ & (((!\SV.pdraw1~q\ & !\SV.perase1~DUPLICATE_q\)) # (\SV.draw1~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000011110000100000001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.pdraw1~q\,
	datab => \ALT_INV_SV.perase1~DUPLICATE_q\,
	datac => \ALT_INV_SV.clean2~q\,
	datad => \ALT_INV_SV.draw1~q\,
	dataf => \ALT_INV_SV.erase1~q\,
	combout => \Selector62~0_combout\);

-- Location: LABCELL_X74_Y7_N30
\Add9~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add9~9_sumout\ = SUM(( \y[1]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))
-- \Add9~10\ = CARRY(( \y[1]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_y[1]~DUPLICATE_q\,
	cin => GND,
	sumout => \Add9~9_sumout\,
	cout => \Add9~10\);

-- Location: LABCELL_X73_Y7_N27
\Selector67~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector67~0_combout\ = ( \Add8~13_sumout\ & ( (\Selector62~0_combout\ & ((!\y[1]~1_combout\) # (\Add9~9_sumout\))) ) ) # ( !\Add8~13_sumout\ & ( (\y[1]~1_combout\ & (\Selector62~0_combout\ & \Add9~9_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101000000000000010100001010000011110000101000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[1]~1_combout\,
	datac => \ALT_INV_Selector62~0_combout\,
	datad => \ALT_INV_Add9~9_sumout\,
	dataf => \ALT_INV_Add8~13_sumout\,
	combout => \Selector67~0_combout\);

-- Location: LABCELL_X73_Y8_N18
\WideOr32~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \WideOr32~0_combout\ = ( !\SV.perase1~DUPLICATE_q\ & ( !\SV.update1~q\ & ( (!\SV.erase1~q\ & (!\SV.draw1~DUPLICATE_q\ & (!\SV.pdraw1~q\ & !\SV.clean2~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.erase1~q\,
	datab => \ALT_INV_SV.draw1~DUPLICATE_q\,
	datac => \ALT_INV_SV.pdraw1~q\,
	datad => \ALT_INV_SV.clean2~q\,
	datae => \ALT_INV_SV.perase1~DUPLICATE_q\,
	dataf => \ALT_INV_SV.update1~q\,
	combout => \WideOr32~0_combout\);

-- Location: IOIBUF_X89_Y11_N61
\PS2_CLK~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_PS2_CLK,
	o => \PS2_CLK~input_o\);

-- Location: FF_X71_Y4_N59
\ps2keyboard_interface|clk_debounce|shift[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \PS2_CLK~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|clk_debounce|shift\(0));

-- Location: LABCELL_X71_Y4_N42
\ps2keyboard_interface|clk_debounce|init_state~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|init_state~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	combout => \ps2keyboard_interface|clk_debounce|init_state~feeder_combout\);

-- Location: FF_X71_Y4_N44
\ps2keyboard_interface|clk_debounce|init_state\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard_interface|clk_debounce|init_state~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|clk_debounce|init_state~q\);

-- Location: LABCELL_X71_Y4_N36
\ps2keyboard_interface|clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|shift~0_combout\ = ( \PS2_CLK~input_o\ & ( (!\ps2keyboard_interface|clk_debounce|init_state~q\) # (\ps2keyboard_interface|clk_debounce|shift\(0)) ) ) # ( !\PS2_CLK~input_o\ & ( 
-- (\ps2keyboard_interface|clk_debounce|shift\(0) & \ps2keyboard_interface|clk_debounce|init_state~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001111110011111100111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(0),
	datac => \ps2keyboard_interface|clk_debounce|ALT_INV_init_state~q\,
	dataf => \ALT_INV_PS2_CLK~input_o\,
	combout => \ps2keyboard_interface|clk_debounce|shift~0_combout\);

-- Location: LABCELL_X68_Y4_N39
\ps2keyboard_interface|clk_debounce|shift[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|shift[1]~feeder_combout\ = ( \ps2keyboard_interface|clk_debounce|shift~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard_interface|clk_debounce|ALT_INV_shift~0_combout\,
	combout => \ps2keyboard_interface|clk_debounce|shift[1]~feeder_combout\);

-- Location: FF_X68_Y4_N41
\ps2keyboard_interface|clk_debounce|shift[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard_interface|clk_debounce|shift[1]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|clk_debounce|shift\(1));

-- Location: LABCELL_X71_Y4_N51
\ps2keyboard_interface|clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|shift~1_combout\ = ( \PS2_CLK~input_o\ & ( (!\ps2keyboard_interface|clk_debounce|init_state~q\) # (\ps2keyboard_interface|clk_debounce|shift\(1)) ) ) # ( !\PS2_CLK~input_o\ & ( 
-- (\ps2keyboard_interface|clk_debounce|shift\(1) & \ps2keyboard_interface|clk_debounce|init_state~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010111111111010101011111111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(1),
	datad => \ps2keyboard_interface|clk_debounce|ALT_INV_init_state~q\,
	dataf => \ALT_INV_PS2_CLK~input_o\,
	combout => \ps2keyboard_interface|clk_debounce|shift~1_combout\);

-- Location: FF_X70_Y4_N14
\ps2keyboard_interface|clk_debounce|shift[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard_interface|clk_debounce|shift~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|clk_debounce|shift\(2));

-- Location: LABCELL_X71_Y4_N30
\ps2keyboard_interface|clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|shift~2_combout\ = ( \ps2keyboard_interface|clk_debounce|shift\(2) & ( \ps2keyboard_interface|clk_debounce|init_state~q\ ) ) # ( \ps2keyboard_interface|clk_debounce|shift\(2) & ( 
-- !\ps2keyboard_interface|clk_debounce|init_state~q\ & ( \PS2_CLK~input_o\ ) ) ) # ( !\ps2keyboard_interface|clk_debounce|shift\(2) & ( !\ps2keyboard_interface|clk_debounce|init_state~q\ & ( \PS2_CLK~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_PS2_CLK~input_o\,
	datae => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(2),
	dataf => \ps2keyboard_interface|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard_interface|clk_debounce|shift~2_combout\);

-- Location: FF_X71_Y4_N32
\ps2keyboard_interface|clk_debounce|shift[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard_interface|clk_debounce|shift~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|clk_debounce|shift\(3));

-- Location: LABCELL_X71_Y4_N15
\ps2keyboard_interface|clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|shift~3_combout\ = ( \PS2_CLK~input_o\ & ( (!\ps2keyboard_interface|clk_debounce|init_state~q\) # (\ps2keyboard_interface|clk_debounce|shift\(3)) ) ) # ( !\PS2_CLK~input_o\ & ( 
-- (\ps2keyboard_interface|clk_debounce|shift\(3) & \ps2keyboard_interface|clk_debounce|init_state~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001111110011111100111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(3),
	datac => \ps2keyboard_interface|clk_debounce|ALT_INV_init_state~q\,
	dataf => \ALT_INV_PS2_CLK~input_o\,
	combout => \ps2keyboard_interface|clk_debounce|shift~3_combout\);

-- Location: LABCELL_X68_Y4_N45
\ps2keyboard_interface|clk_debounce|shift[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|shift[4]~feeder_combout\ = ( \ps2keyboard_interface|clk_debounce|shift~3_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard_interface|clk_debounce|ALT_INV_shift~3_combout\,
	combout => \ps2keyboard_interface|clk_debounce|shift[4]~feeder_combout\);

-- Location: FF_X68_Y4_N47
\ps2keyboard_interface|clk_debounce|shift[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard_interface|clk_debounce|shift[4]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|clk_debounce|shift\(4));

-- Location: LABCELL_X71_Y4_N45
\ps2keyboard_interface|clk_debounce|is_LOW~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|is_LOW~0_combout\ = ( !\ps2keyboard_interface|clk_debounce|shift\(3) & ( (!\ps2keyboard_interface|clk_debounce|shift\(1) & (!\ps2keyboard_interface|clk_debounce|shift\(0) & 
-- (!\ps2keyboard_interface|clk_debounce|shift\(4) & !\ps2keyboard_interface|clk_debounce|shift\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(1),
	datab => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(0),
	datac => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(4),
	datad => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(2),
	dataf => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(3),
	combout => \ps2keyboard_interface|clk_debounce|is_LOW~0_combout\);

-- Location: LABCELL_X71_Y4_N12
\ps2keyboard_interface|clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|output_deb~0_combout\ = ( \ps2keyboard_interface|clk_debounce|shift\(4) & ( (\ps2keyboard_interface|clk_debounce|shift\(2) & (\ps2keyboard_interface|clk_debounce|shift\(3) & 
-- (\ps2keyboard_interface|clk_debounce|shift\(1) & \ps2keyboard_interface|clk_debounce|shift\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(2),
	datab => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(3),
	datac => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(1),
	datad => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(0),
	dataf => \ps2keyboard_interface|clk_debounce|ALT_INV_shift\(4),
	combout => \ps2keyboard_interface|clk_debounce|output_deb~0_combout\);

-- Location: LABCELL_X71_Y4_N21
\ps2keyboard_interface|clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|output_deb~1_combout\ = ( \ps2keyboard_interface|clk_debounce|output_deb~q\ & ( \ps2keyboard_interface|clk_debounce|output_deb~0_combout\ & ( (!\ps2keyboard_interface|clk_debounce|init_state~q\ & ((\PS2_CLK~input_o\))) 
-- # (\ps2keyboard_interface|clk_debounce|init_state~q\ & (!\ps2keyboard_interface|clk_debounce|is_LOW~0_combout\)) ) ) ) # ( !\ps2keyboard_interface|clk_debounce|output_deb~q\ & ( \ps2keyboard_interface|clk_debounce|output_deb~0_combout\ & ( 
-- (!\ps2keyboard_interface|clk_debounce|init_state~q\ & ((\PS2_CLK~input_o\))) # (\ps2keyboard_interface|clk_debounce|init_state~q\ & (!\ps2keyboard_interface|clk_debounce|is_LOW~0_combout\)) ) ) ) # ( \ps2keyboard_interface|clk_debounce|output_deb~q\ & ( 
-- !\ps2keyboard_interface|clk_debounce|output_deb~0_combout\ & ( (!\ps2keyboard_interface|clk_debounce|init_state~q\ & ((\PS2_CLK~input_o\))) # (\ps2keyboard_interface|clk_debounce|init_state~q\ & (!\ps2keyboard_interface|clk_debounce|is_LOW~0_combout\)) ) 
-- ) ) # ( !\ps2keyboard_interface|clk_debounce|output_deb~q\ & ( !\ps2keyboard_interface|clk_debounce|output_deb~0_combout\ & ( (!\ps2keyboard_interface|clk_debounce|init_state~q\ & \PS2_CLK~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000011001111110000001100111111000000110011111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard_interface|clk_debounce|ALT_INV_is_LOW~0_combout\,
	datac => \ps2keyboard_interface|clk_debounce|ALT_INV_init_state~q\,
	datad => \ALT_INV_PS2_CLK~input_o\,
	datae => \ps2keyboard_interface|clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ps2keyboard_interface|clk_debounce|ALT_INV_output_deb~0_combout\,
	combout => \ps2keyboard_interface|clk_debounce|output_deb~1_combout\);

-- Location: FF_X71_Y4_N23
\ps2keyboard_interface|clk_debounce|output_deb\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard_interface|clk_debounce|output_deb~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|clk_debounce|output_deb~q\);

-- Location: LABCELL_X71_Y4_N54
\ps2keyboard_interface|clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|clk_debounce|output~combout\ = LCELL(( \ps2keyboard_interface|clk_debounce|output_deb~q\ & ( \ps2keyboard_interface|clk_debounce|init_state~q\ ) ) # ( \ps2keyboard_interface|clk_debounce|output_deb~q\ & ( 
-- !\ps2keyboard_interface|clk_debounce|init_state~q\ & ( \PS2_CLK~input_o\ ) ) ) # ( !\ps2keyboard_interface|clk_debounce|output_deb~q\ & ( !\ps2keyboard_interface|clk_debounce|init_state~q\ & ( \PS2_CLK~input_o\ ) ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_PS2_CLK~input_o\,
	datae => \ps2keyboard_interface|clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ps2keyboard_interface|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard_interface|clk_debounce|output~combout\);

-- Location: IOIBUF_X89_Y9_N38
\PS2_DAT~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_PS2_DAT,
	o => \PS2_DAT~input_o\);

-- Location: MLABCELL_X72_Y4_N39
\ps2keyboard_interface|receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|receiver:index[3]~0_combout\ = ( \PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[3]~q\ & ( (((!\ps2keyboard_interface|receiver:index[4]~q\) # (\ps2keyboard_interface|receiver:index[1]~q\)) # 
-- (\ps2keyboard_interface|receiver:index[2]~q\)) # (\ps2keyboard_interface|receiver:index[0]~q\) ) ) ) # ( !\PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[3]~q\ & ( (((!\ps2keyboard_interface|receiver:index[4]~q\) # 
-- (\ps2keyboard_interface|receiver:index[1]~q\)) # (\ps2keyboard_interface|receiver:index[2]~q\)) # (\ps2keyboard_interface|receiver:index[0]~q\) ) ) ) # ( !\PS2_DAT~input_o\ & ( !\ps2keyboard_interface|receiver:index[3]~q\ & ( 
-- (!\ps2keyboard_interface|receiver:index[0]~q\ & (!\ps2keyboard_interface|receiver:index[2]~q\ & (!\ps2keyboard_interface|receiver:index[1]~q\ & !\ps2keyboard_interface|receiver:index[4]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000011111111011111111111111101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_PS2_DAT~input_o\,
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard_interface|receiver:index[3]~0_combout\);

-- Location: FF_X72_Y4_N44
\ps2keyboard_interface|receiver:index[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|receiver:index[3]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|receiver:index[3]~q\);

-- Location: MLABCELL_X72_Y4_N0
\ps2keyboard_interface|receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|receiver:index[2]~0_combout\ = ( \PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[3]~q\ & ( !\ps2keyboard_interface|receiver:index[2]~q\ $ ((((!\ps2keyboard_interface|receiver:index[4]~q\) # 
-- (\ps2keyboard_interface|receiver:index[0]~q\)) # (\ps2keyboard_interface|receiver:index[1]~q\))) ) ) ) # ( !\PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[3]~q\ & ( !\ps2keyboard_interface|receiver:index[2]~q\ $ 
-- ((((!\ps2keyboard_interface|receiver:index[4]~q\) # (\ps2keyboard_interface|receiver:index[0]~q\)) # (\ps2keyboard_interface|receiver:index[1]~q\))) ) ) ) # ( \PS2_DAT~input_o\ & ( !\ps2keyboard_interface|receiver:index[3]~q\ & ( 
-- (\ps2keyboard_interface|receiver:index[2]~q\ & ((!\ps2keyboard_interface|receiver:index[1]~q\) # ((!\ps2keyboard_interface|receiver:index[4]~q\) # (\ps2keyboard_interface|receiver:index[0]~q\)))) ) ) ) # ( !\PS2_DAT~input_o\ & ( 
-- !\ps2keyboard_interface|receiver:index[3]~q\ & ( ((!\ps2keyboard_interface|receiver:index[1]~q\ & (!\ps2keyboard_interface|receiver:index[4]~q\ & !\ps2keyboard_interface|receiver:index[0]~q\))) # (\ps2keyboard_interface|receiver:index[2]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000011111111000000001110111100100000110111110010000011011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_PS2_DAT~input_o\,
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard_interface|receiver:index[2]~0_combout\);

-- Location: FF_X72_Y4_N8
\ps2keyboard_interface|receiver:index[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|receiver:index[2]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|receiver:index[2]~q\);

-- Location: MLABCELL_X72_Y4_N24
\ps2keyboard_interface|receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|receiver:index[0]~0_combout\ = ( \PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[3]~q\ & ( !\ps2keyboard_interface|receiver:index[4]~q\ $ (!\ps2keyboard_interface|receiver:index[0]~q\) ) ) ) # ( !\PS2_DAT~input_o\ & ( 
-- \ps2keyboard_interface|receiver:index[3]~q\ & ( !\ps2keyboard_interface|receiver:index[4]~q\ $ (!\ps2keyboard_interface|receiver:index[0]~q\) ) ) ) # ( \PS2_DAT~input_o\ & ( !\ps2keyboard_interface|receiver:index[3]~q\ & ( 
-- (\ps2keyboard_interface|receiver:index[0]~q\ & ((!\ps2keyboard_interface|receiver:index[1]~q\) # ((!\ps2keyboard_interface|receiver:index[4]~q\) # (!\ps2keyboard_interface|receiver:index[2]~q\)))) ) ) ) # ( !\PS2_DAT~input_o\ & ( 
-- !\ps2keyboard_interface|receiver:index[3]~q\ & ( (!\ps2keyboard_interface|receiver:index[1]~q\ & (((!\ps2keyboard_interface|receiver:index[4]~q\ & !\ps2keyboard_interface|receiver:index[2]~q\)) # (\ps2keyboard_interface|receiver:index[0]~q\))) # 
-- (\ps2keyboard_interface|receiver:index[1]~q\ & (\ps2keyboard_interface|receiver:index[0]~q\ & ((!\ps2keyboard_interface|receiver:index[4]~q\) # (!\ps2keyboard_interface|receiver:index[2]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000111100001110000011110000111000111100001111000011110000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_PS2_DAT~input_o\,
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard_interface|receiver:index[0]~0_combout\);

-- Location: FF_X71_Y4_N38
\ps2keyboard_interface|receiver:index[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|receiver:index[0]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|receiver:index[0]~q\);

-- Location: MLABCELL_X72_Y4_N42
\ps2keyboard_interface|receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|receiver:index[1]~0_combout\ = ( \ps2keyboard_interface|receiver:index[3]~q\ & ( \ps2keyboard_interface|receiver:index[2]~q\ & ( !\ps2keyboard_interface|receiver:index[1]~q\ $ (((!\ps2keyboard_interface|receiver:index[4]~q\) # 
-- (\ps2keyboard_interface|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard_interface|receiver:index[3]~q\ & ( \ps2keyboard_interface|receiver:index[2]~q\ & ( (\ps2keyboard_interface|receiver:index[1]~q\ & ((!\PS2_DAT~input_o\) # 
-- ((!\ps2keyboard_interface|receiver:index[4]~q\) # (\ps2keyboard_interface|receiver:index[0]~q\)))) ) ) ) # ( \ps2keyboard_interface|receiver:index[3]~q\ & ( !\ps2keyboard_interface|receiver:index[2]~q\ & ( !\ps2keyboard_interface|receiver:index[1]~q\ $ 
-- (((!\ps2keyboard_interface|receiver:index[4]~q\) # (\ps2keyboard_interface|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard_interface|receiver:index[3]~q\ & ( !\ps2keyboard_interface|receiver:index[2]~q\ & ( ((!\PS2_DAT~input_o\ & 
-- (!\ps2keyboard_interface|receiver:index[0]~q\ & !\ps2keyboard_interface|receiver:index[4]~q\))) # (\ps2keyboard_interface|receiver:index[1]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101011010010101010101010001010101010110100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_PS2_DAT~input_o\,
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard_interface|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard_interface|receiver:index[1]~0_combout\);

-- Location: FF_X72_Y4_N11
\ps2keyboard_interface|receiver:index[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|receiver:index[1]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|receiver:index[1]~q\);

-- Location: MLABCELL_X72_Y4_N18
\ps2keyboard_interface|receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|receiver:index[4]~0_combout\ = ( \PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[3]~q\ & ( \ps2keyboard_interface|receiver:index[4]~q\ ) ) ) # ( !\PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[3]~q\ & ( 
-- \ps2keyboard_interface|receiver:index[4]~q\ ) ) ) # ( \PS2_DAT~input_o\ & ( !\ps2keyboard_interface|receiver:index[3]~q\ & ( (\ps2keyboard_interface|receiver:index[4]~q\ & ((!\ps2keyboard_interface|receiver:index[1]~q\) # 
-- ((!\ps2keyboard_interface|receiver:index[2]~q\) # (\ps2keyboard_interface|receiver:index[0]~q\)))) ) ) ) # ( !\PS2_DAT~input_o\ & ( !\ps2keyboard_interface|receiver:index[3]~q\ & ( ((!\ps2keyboard_interface|receiver:index[1]~q\ & 
-- (!\ps2keyboard_interface|receiver:index[0]~q\ & !\ps2keyboard_interface|receiver:index[2]~q\))) # (\ps2keyboard_interface|receiver:index[4]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100110011001100110010001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_PS2_DAT~input_o\,
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard_interface|receiver:index[4]~0_combout\);

-- Location: LABCELL_X71_Y4_N0
\ps2keyboard_interface|receiver:index[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|receiver:index[4]~feeder_combout\ = ( \ps2keyboard_interface|receiver:index[4]~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[4]~0_combout\,
	combout => \ps2keyboard_interface|receiver:index[4]~feeder_combout\);

-- Location: FF_X71_Y4_N2
\ps2keyboard_interface|receiver:index[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	d => \ps2keyboard_interface|receiver:index[4]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|receiver:index[4]~q\);

-- Location: MLABCELL_X72_Y4_N51
\ps2keyboard_interface|rxbuf[5]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[5]~0_combout\ = (\ps2keyboard_interface|receiver:index[4]~q\ & \ps2keyboard_interface|receiver:index[3]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[4]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard_interface|rxbuf[5]~0_combout\);

-- Location: MLABCELL_X72_Y4_N12
\ps2keyboard_interface|rxbuf[5]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[5]~3_combout\ = ( \PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[2]~q\ & ( \ps2keyboard_interface|rxbuf\(5) ) ) ) # ( !\PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[2]~q\ & ( 
-- \ps2keyboard_interface|rxbuf\(5) ) ) ) # ( \PS2_DAT~input_o\ & ( !\ps2keyboard_interface|receiver:index[2]~q\ & ( ((\ps2keyboard_interface|rxbuf[5]~0_combout\ & (!\ps2keyboard_interface|receiver:index[0]~q\ & \ps2keyboard_interface|receiver:index[1]~q\))) 
-- # (\ps2keyboard_interface|rxbuf\(5)) ) ) ) # ( !\PS2_DAT~input_o\ & ( !\ps2keyboard_interface|receiver:index[2]~q\ & ( (\ps2keyboard_interface|rxbuf\(5) & ((!\ps2keyboard_interface|rxbuf[5]~0_combout\) # ((!\ps2keyboard_interface|receiver:index[1]~q\) # 
-- (\ps2keyboard_interface|receiver:index[0]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100100011001100110111001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_rxbuf[5]~0_combout\,
	datab => \ps2keyboard_interface|ALT_INV_rxbuf\(5),
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	datae => \ALT_INV_PS2_DAT~input_o\,
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard_interface|rxbuf[5]~3_combout\);

-- Location: LABCELL_X71_Y4_N6
\ps2keyboard_interface|rxbuf[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[5]~feeder_combout\ = ( \ps2keyboard_interface|rxbuf[5]~3_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf[5]~3_combout\,
	combout => \ps2keyboard_interface|rxbuf[5]~feeder_combout\);

-- Location: FF_X71_Y4_N8
\ps2keyboard_interface|rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	d => \ps2keyboard_interface|rxbuf[5]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|rxbuf\(5));

-- Location: LABCELL_X71_Y4_N27
\ps2keyboard_interface|scan_code[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|scan_code[5]~feeder_combout\ = ( \ps2keyboard_interface|rxbuf\(5) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf\(5),
	combout => \ps2keyboard_interface|scan_code[5]~feeder_combout\);

-- Location: MLABCELL_X72_Y4_N30
\ps2keyboard_interface|scan_code[7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|scan_code[7]~0_combout\ = ( \PS2_DAT~input_o\ & ( !\ps2keyboard_interface|receiver:index[3]~q\ & ( (\ps2keyboard_interface|receiver:index[1]~q\ & (\ps2keyboard_interface|receiver:index[4]~q\ & 
-- (!\ps2keyboard_interface|receiver:index[0]~q\ & \ps2keyboard_interface|receiver:index[2]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000001000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_PS2_DAT~input_o\,
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard_interface|scan_code[7]~0_combout\);

-- Location: FF_X71_Y4_N29
\ps2keyboard_interface|scan_code[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	d => \ps2keyboard_interface|scan_code[5]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard_interface|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|scan_code\(5));

-- Location: LABCELL_X70_Y4_N30
\ps2keyboard_interface|rxbuf[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[4]~4_combout\ = ( \ps2keyboard_interface|receiver:index[1]~q\ & ( \PS2_DAT~input_o\ & ( ((\ps2keyboard_interface|rxbuf[5]~0_combout\ & (!\ps2keyboard_interface|receiver:index[2]~q\ & 
-- \ps2keyboard_interface|receiver:index[0]~q\))) # (\ps2keyboard_interface|rxbuf\(4)) ) ) ) # ( !\ps2keyboard_interface|receiver:index[1]~q\ & ( \PS2_DAT~input_o\ & ( \ps2keyboard_interface|rxbuf\(4) ) ) ) # ( \ps2keyboard_interface|receiver:index[1]~q\ & ( 
-- !\PS2_DAT~input_o\ & ( (\ps2keyboard_interface|rxbuf\(4) & ((!\ps2keyboard_interface|rxbuf[5]~0_combout\) # ((!\ps2keyboard_interface|receiver:index[0]~q\) # (\ps2keyboard_interface|receiver:index[2]~q\)))) ) ) ) # ( 
-- !\ps2keyboard_interface|receiver:index[1]~q\ & ( !\PS2_DAT~input_o\ & ( \ps2keyboard_interface|rxbuf\(4) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000101100001111000011110000111101001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_rxbuf[5]~0_combout\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard_interface|ALT_INV_rxbuf\(4),
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_PS2_DAT~input_o\,
	combout => \ps2keyboard_interface|rxbuf[4]~4_combout\);

-- Location: LABCELL_X70_Y4_N48
\ps2keyboard_interface|rxbuf[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[4]~feeder_combout\ = ( \ps2keyboard_interface|rxbuf[4]~4_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf[4]~4_combout\,
	combout => \ps2keyboard_interface|rxbuf[4]~feeder_combout\);

-- Location: FF_X70_Y4_N50
\ps2keyboard_interface|rxbuf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	d => \ps2keyboard_interface|rxbuf[4]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|rxbuf\(4));

-- Location: LABCELL_X71_Y4_N24
\ps2keyboard_interface|scan_code[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|scan_code[4]~feeder_combout\ = ( \ps2keyboard_interface|rxbuf\(4) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf\(4),
	combout => \ps2keyboard_interface|scan_code[4]~feeder_combout\);

-- Location: FF_X71_Y4_N26
\ps2keyboard_interface|scan_code[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	d => \ps2keyboard_interface|scan_code[4]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard_interface|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|scan_code\(4));

-- Location: MLABCELL_X72_Y4_N54
\ps2keyboard_interface|rxbuf[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[6]~2_combout\ = ( \PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[1]~q\ & ( \ps2keyboard_interface|rxbuf\(6) ) ) ) # ( !\PS2_DAT~input_o\ & ( \ps2keyboard_interface|receiver:index[1]~q\ & ( 
-- \ps2keyboard_interface|rxbuf\(6) ) ) ) # ( \PS2_DAT~input_o\ & ( !\ps2keyboard_interface|receiver:index[1]~q\ & ( ((\ps2keyboard_interface|rxbuf[5]~0_combout\ & (\ps2keyboard_interface|receiver:index[0]~q\ & !\ps2keyboard_interface|receiver:index[2]~q\))) 
-- # (\ps2keyboard_interface|rxbuf\(6)) ) ) ) # ( !\PS2_DAT~input_o\ & ( !\ps2keyboard_interface|receiver:index[1]~q\ & ( (\ps2keyboard_interface|rxbuf\(6) & ((!\ps2keyboard_interface|rxbuf[5]~0_combout\) # ((!\ps2keyboard_interface|receiver:index[0]~q\) # 
-- (\ps2keyboard_interface|receiver:index[2]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001000110011001101110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_rxbuf[5]~0_combout\,
	datab => \ps2keyboard_interface|ALT_INV_rxbuf\(6),
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_PS2_DAT~input_o\,
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard_interface|rxbuf[6]~2_combout\);

-- Location: FF_X72_Y4_N47
\ps2keyboard_interface|rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|rxbuf[6]~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|rxbuf\(6));

-- Location: FF_X72_Y4_N23
\ps2keyboard_interface|scan_code[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|rxbuf\(6),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard_interface|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|scan_code\(6));

-- Location: LABCELL_X70_Y4_N42
\ps2keyboard_interface|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|Equal0~0_combout\ = (!\ps2keyboard_interface|receiver:index[1]~q\ & !\ps2keyboard_interface|receiver:index[0]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010001000100010001000100010001000100010001000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard_interface|Equal0~0_combout\);

-- Location: LABCELL_X70_Y4_N9
\ps2keyboard_interface|rxbuf[3]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[3]~5_combout\ = ( \ps2keyboard_interface|rxbuf[5]~0_combout\ & ( (!\ps2keyboard_interface|receiver:index[2]~q\ & (((\ps2keyboard_interface|rxbuf\(3))))) # (\ps2keyboard_interface|receiver:index[2]~q\ & 
-- ((!\ps2keyboard_interface|Equal0~0_combout\ & ((\ps2keyboard_interface|rxbuf\(3)))) # (\ps2keyboard_interface|Equal0~0_combout\ & (\PS2_DAT~input_o\)))) ) ) # ( !\ps2keyboard_interface|rxbuf[5]~0_combout\ & ( \ps2keyboard_interface|rxbuf\(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000001111111010000000111111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_PS2_DAT~input_o\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard_interface|ALT_INV_Equal0~0_combout\,
	datad => \ps2keyboard_interface|ALT_INV_rxbuf\(3),
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf[5]~0_combout\,
	combout => \ps2keyboard_interface|rxbuf[3]~5_combout\);

-- Location: LABCELL_X71_Y4_N9
\ps2keyboard_interface|rxbuf[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[3]~feeder_combout\ = ( \ps2keyboard_interface|rxbuf[3]~5_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf[3]~5_combout\,
	combout => \ps2keyboard_interface|rxbuf[3]~feeder_combout\);

-- Location: FF_X71_Y4_N11
\ps2keyboard_interface|rxbuf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	d => \ps2keyboard_interface|rxbuf[3]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|rxbuf\(3));

-- Location: FF_X70_Y4_N41
\ps2keyboard_interface|scan_code[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|rxbuf\(3),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard_interface|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|scan_code\(3));

-- Location: LABCELL_X73_Y4_N24
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( \ps2keyboard_interface|scan_code\(6) & ( !\ps2keyboard_interface|scan_code\(3) & ( (\ps2keyboard_interface|scan_code\(5) & \ps2keyboard_interface|scan_code\(4)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000100010001000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_scan_code\(5),
	datab => \ps2keyboard_interface|ALT_INV_scan_code\(4),
	datae => \ps2keyboard_interface|ALT_INV_scan_code\(6),
	dataf => \ps2keyboard_interface|ALT_INV_scan_code\(3),
	combout => \Equal0~0_combout\);

-- Location: LABCELL_X70_Y4_N45
\ps2keyboard_interface|Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|Equal1~0_combout\ = (\ps2keyboard_interface|receiver:index[1]~q\ & \ps2keyboard_interface|receiver:index[2]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010100000101000001010000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard_interface|Equal1~0_combout\);

-- Location: LABCELL_X70_Y4_N57
\ps2keyboard_interface|rxbuf[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[0]~1_combout\ = ( \ps2keyboard_interface|rxbuf\(0) & ( ((!\ps2keyboard_interface|receiver:index[0]~q\) # ((!\ps2keyboard_interface|Equal1~0_combout\) # (!\ps2keyboard_interface|rxbuf[5]~0_combout\))) # (\PS2_DAT~input_o\) ) ) 
-- # ( !\ps2keyboard_interface|rxbuf\(0) & ( (\PS2_DAT~input_o\ & (\ps2keyboard_interface|receiver:index[0]~q\ & (\ps2keyboard_interface|Equal1~0_combout\ & \ps2keyboard_interface|rxbuf[5]~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000111111111111111011111111111111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_PS2_DAT~input_o\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard_interface|ALT_INV_Equal1~0_combout\,
	datad => \ps2keyboard_interface|ALT_INV_rxbuf[5]~0_combout\,
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf\(0),
	combout => \ps2keyboard_interface|rxbuf[0]~1_combout\);

-- Location: FF_X71_Y4_N41
\ps2keyboard_interface|rxbuf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|rxbuf[0]~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|rxbuf\(0));

-- Location: LABCELL_X70_Y4_N3
\ps2keyboard_interface|scan_code[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|scan_code[0]~feeder_combout\ = ( \ps2keyboard_interface|rxbuf\(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf\(0),
	combout => \ps2keyboard_interface|scan_code[0]~feeder_combout\);

-- Location: FF_X70_Y4_N5
\ps2keyboard_interface|scan_code[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	d => \ps2keyboard_interface|scan_code[0]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard_interface|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|scan_code\(0));

-- Location: LABCELL_X73_Y4_N18
\Equal3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~0_combout\ = ( \ps2keyboard_interface|scan_code\(6) & ( \ps2keyboard_interface|scan_code\(5) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard_interface|ALT_INV_scan_code\(5),
	datae => \ps2keyboard_interface|ALT_INV_scan_code\(6),
	combout => \Equal3~0_combout\);

-- Location: LABCELL_X70_Y4_N6
\ps2keyboard_interface|rxbuf[7]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[7]~6_combout\ = ( \ps2keyboard_interface|rxbuf\(7) & ( (((!\ps2keyboard_interface|rxbuf[5]~0_combout\) # (!\ps2keyboard_interface|Equal0~0_combout\)) # (\ps2keyboard_interface|receiver:index[2]~q\)) # (\PS2_DAT~input_o\) ) ) # 
-- ( !\ps2keyboard_interface|rxbuf\(7) & ( (\PS2_DAT~input_o\ & (!\ps2keyboard_interface|receiver:index[2]~q\ & (\ps2keyboard_interface|rxbuf[5]~0_combout\ & \ps2keyboard_interface|Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010011111111111101111111111111110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_PS2_DAT~input_o\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard_interface|ALT_INV_rxbuf[5]~0_combout\,
	datad => \ps2keyboard_interface|ALT_INV_Equal0~0_combout\,
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf\(7),
	combout => \ps2keyboard_interface|rxbuf[7]~6_combout\);

-- Location: FF_X71_Y4_N53
\ps2keyboard_interface|rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|rxbuf[7]~6_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|rxbuf\(7));

-- Location: FF_X70_Y4_N44
\ps2keyboard_interface|scan_code[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|rxbuf\(7),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard_interface|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|scan_code\(7));

-- Location: LABCELL_X70_Y4_N54
\ps2keyboard_interface|rxbuf[1]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[1]~8_combout\ = ( \ps2keyboard_interface|rxbuf[5]~0_combout\ & ( (!\ps2keyboard_interface|receiver:index[0]~q\ & ((!\ps2keyboard_interface|Equal1~0_combout\ & ((\ps2keyboard_interface|rxbuf\(1)))) # 
-- (\ps2keyboard_interface|Equal1~0_combout\ & (\PS2_DAT~input_o\)))) # (\ps2keyboard_interface|receiver:index[0]~q\ & (((\ps2keyboard_interface|rxbuf\(1))))) ) ) # ( !\ps2keyboard_interface|rxbuf[5]~0_combout\ & ( \ps2keyboard_interface|rxbuf\(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111010001110000111101000111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_PS2_DAT~input_o\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard_interface|ALT_INV_rxbuf\(1),
	datad => \ps2keyboard_interface|ALT_INV_Equal1~0_combout\,
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf[5]~0_combout\,
	combout => \ps2keyboard_interface|rxbuf[1]~8_combout\);

-- Location: LABCELL_X71_Y4_N3
\ps2keyboard_interface|rxbuf[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[1]~feeder_combout\ = ( \ps2keyboard_interface|rxbuf[1]~8_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard_interface|ALT_INV_rxbuf[1]~8_combout\,
	combout => \ps2keyboard_interface|rxbuf[1]~feeder_combout\);

-- Location: FF_X71_Y4_N5
\ps2keyboard_interface|rxbuf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	d => \ps2keyboard_interface|rxbuf[1]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|rxbuf\(1));

-- Location: FF_X71_Y4_N17
\ps2keyboard_interface|scan_code[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|rxbuf\(1),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard_interface|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|scan_code\(1));

-- Location: LABCELL_X70_Y4_N36
\ps2keyboard_interface|rxbuf[2]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|rxbuf[2]~7_combout\ = ( \ps2keyboard_interface|receiver:index[0]~q\ & ( \PS2_DAT~input_o\ & ( ((!\ps2keyboard_interface|receiver:index[1]~q\ & (\ps2keyboard_interface|rxbuf[5]~0_combout\ & 
-- \ps2keyboard_interface|receiver:index[2]~q\))) # (\ps2keyboard_interface|rxbuf\(2)) ) ) ) # ( !\ps2keyboard_interface|receiver:index[0]~q\ & ( \PS2_DAT~input_o\ & ( \ps2keyboard_interface|rxbuf\(2) ) ) ) # ( \ps2keyboard_interface|receiver:index[0]~q\ & ( 
-- !\PS2_DAT~input_o\ & ( (\ps2keyboard_interface|rxbuf\(2) & (((!\ps2keyboard_interface|rxbuf[5]~0_combout\) # (!\ps2keyboard_interface|receiver:index[2]~q\)) # (\ps2keyboard_interface|receiver:index[1]~q\))) ) ) ) # ( 
-- !\ps2keyboard_interface|receiver:index[0]~q\ & ( !\PS2_DAT~input_o\ & ( \ps2keyboard_interface|rxbuf\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011000100110011001100110011001100111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard_interface|ALT_INV_rxbuf\(2),
	datac => \ps2keyboard_interface|ALT_INV_rxbuf[5]~0_combout\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	datae => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_PS2_DAT~input_o\,
	combout => \ps2keyboard_interface|rxbuf[2]~7_combout\);

-- Location: FF_X71_Y4_N50
\ps2keyboard_interface|rxbuf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|rxbuf[2]~7_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|rxbuf\(2));

-- Location: FF_X72_Y4_N50
\ps2keyboard_interface|scan_code[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|rxbuf\(2),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard_interface|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|scan_code\(2));

-- Location: LABCELL_X68_Y4_N15
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( \ps2keyboard_interface|scan_code\(2) & ( (!\ps2keyboard_interface|scan_code\(7) & !\ps2keyboard_interface|scan_code\(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010100000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_scan_code\(7),
	datac => \ps2keyboard_interface|ALT_INV_scan_code\(1),
	dataf => \ps2keyboard_interface|ALT_INV_scan_code\(2),
	combout => \Equal1~0_combout\);

-- Location: LABCELL_X68_Y4_N21
\Equal3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~1_combout\ = ( \ps2keyboard_interface|scan_code\(0) & ( !\ps2keyboard_interface|scan_code\(2) & ( (!\ps2keyboard_interface|scan_code\(7) & (!\ps2keyboard_interface|scan_code\(4) & (\ps2keyboard_interface|scan_code\(1) & 
-- \ps2keyboard_interface|scan_code\(3)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_scan_code\(7),
	datab => \ps2keyboard_interface|ALT_INV_scan_code\(4),
	datac => \ps2keyboard_interface|ALT_INV_scan_code\(1),
	datad => \ps2keyboard_interface|ALT_INV_scan_code\(3),
	datae => \ps2keyboard_interface|ALT_INV_scan_code\(0),
	dataf => \ps2keyboard_interface|ALT_INV_scan_code\(2),
	combout => \Equal3~1_combout\);

-- Location: LABCELL_X73_Y4_N6
\go~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \go~0_combout\ = ( \Equal3~1_combout\ & ( ((\Equal0~0_combout\ & (!\ps2keyboard_interface|scan_code\(0) & \Equal1~0_combout\))) # (\Equal3~0_combout\) ) ) # ( !\Equal3~1_combout\ & ( (\Equal0~0_combout\ & (!\ps2keyboard_interface|scan_code\(0) & 
-- \Equal1~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000100000000000100010000001111010011110000111101001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datab => \ps2keyboard_interface|ALT_INV_scan_code\(0),
	datac => \ALT_INV_Equal3~0_combout\,
	datad => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_Equal3~1_combout\,
	combout => \go~0_combout\);

-- Location: LABCELL_X68_Y4_N0
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( !\ps2keyboard_interface|scan_code\(1) & ( (!\ps2keyboard_interface|scan_code\(0) & (!\ps2keyboard_interface|scan_code\(2) & (\Equal0~0_combout\ & \ps2keyboard_interface|scan_code\(7)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000000000000000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_scan_code\(0),
	datab => \ps2keyboard_interface|ALT_INV_scan_code\(2),
	datac => \ALT_INV_Equal0~0_combout\,
	datad => \ps2keyboard_interface|ALT_INV_scan_code\(7),
	dataf => \ps2keyboard_interface|ALT_INV_scan_code\(1),
	combout => \Equal0~1_combout\);

-- Location: LABCELL_X68_Y4_N3
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = ( !\ps2keyboard_interface|scan_code\(7) & ( (!\ps2keyboard_interface|scan_code\(0) & (!\ps2keyboard_interface|scan_code\(2) & (\ps2keyboard_interface|scan_code\(1) & \Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000000000000000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_scan_code\(0),
	datab => \ps2keyboard_interface|ALT_INV_scan_code\(2),
	datac => \ps2keyboard_interface|ALT_INV_scan_code\(1),
	datad => \ALT_INV_Equal0~0_combout\,
	dataf => \ps2keyboard_interface|ALT_INV_scan_code\(7),
	combout => \Equal2~0_combout\);

-- Location: LABCELL_X73_Y4_N30
\Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = ( \Equal0~0_combout\ & ( (\ps2keyboard_interface|scan_code\(0) & \Equal1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard_interface|ALT_INV_scan_code\(0),
	datac => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \Equal1~1_combout\);

-- Location: MLABCELL_X72_Y4_N6
\ps2keyboard_interface|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|Equal0~1_combout\ = ( !\ps2keyboard_interface|receiver:index[1]~q\ & ( (!\ps2keyboard_interface|receiver:index[4]~q\ & (!\ps2keyboard_interface|receiver:index[3]~q\ & (!\ps2keyboard_interface|receiver:index[0]~q\ & 
-- !\ps2keyboard_interface|receiver:index[2]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[4]~q\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard_interface|Equal0~1_combout\);

-- Location: MLABCELL_X72_Y4_N9
\ps2keyboard_interface|Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|Equal1~1_combout\ = ( \ps2keyboard_interface|receiver:index[2]~q\ & ( (\ps2keyboard_interface|receiver:index[4]~q\ & (!\ps2keyboard_interface|receiver:index[3]~q\ & \ps2keyboard_interface|receiver:index[1]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000010001000000000001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_receiver:index[4]~q\,
	datab => \ps2keyboard_interface|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard_interface|ALT_INV_receiver:index[1]~q\,
	dataf => \ps2keyboard_interface|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard_interface|Equal1~1_combout\);

-- Location: MLABCELL_X72_Y4_N48
\ps2keyboard_interface|done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|done~0_combout\ = ( \ps2keyboard_interface|Equal1~1_combout\ & ( (!\ps2keyboard_interface|Equal0~1_combout\ & (((\PS2_DAT~input_o\ & !\ps2keyboard_interface|receiver:index[0]~q\)) # (\ps2keyboard_interface|done~q\))) ) ) # ( 
-- !\ps2keyboard_interface|Equal1~1_combout\ & ( (!\ps2keyboard_interface|Equal0~1_combout\ & \ps2keyboard_interface|done~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010000000001010101000100000101010100010000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_Equal0~1_combout\,
	datab => \ALT_INV_PS2_DAT~input_o\,
	datac => \ps2keyboard_interface|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard_interface|ALT_INV_done~q\,
	dataf => \ps2keyboard_interface|ALT_INV_Equal1~1_combout\,
	combout => \ps2keyboard_interface|done~0_combout\);

-- Location: FF_X72_Y4_N38
\ps2keyboard_interface|done\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|clk_debounce|output~combout\,
	asdata => \ps2keyboard_interface|done~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|done~q\);

-- Location: LABCELL_X73_Y4_N54
\ps2keyboard_interface|ready~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard_interface|ready~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	combout => \ps2keyboard_interface|ready~feeder_combout\);

-- Location: FF_X73_Y4_N25
\KSV.ack1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \KSV.chk2~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KSV.ack1~q\);

-- Location: LABCELL_X73_Y4_N51
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = ( !\KSV.ack1~q\ & ( (\KSV.rdy1~q\) # (\ps2keyboard_interface|ready~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001111111111001100111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard_interface|ALT_INV_ready~q\,
	datad => \ALT_INV_KSV.rdy1~q\,
	dataf => \ALT_INV_KSV.ack1~q\,
	combout => \Selector0~0_combout\);

-- Location: FF_X73_Y4_N53
\KSV.rdy1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector0~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KSV.rdy1~q\);

-- Location: LABCELL_X73_Y4_N57
\Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = ( \KSV.chk2~q\ & ( (\ack~q\ & ((\ps2keyboard_interface|ready~q\) # (\KSV.rdy1~q\))) ) ) # ( !\KSV.chk2~q\ & ( (!\KSV.rdy1~q\ & (\ps2keyboard_interface|ready~q\ & (\ack~q\))) # (\KSV.rdy1~q\ & (((!\KSV.chk1~q\) # (\ack~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101011100000111010101110000011100000111000001110000011100000111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KSV.rdy1~q\,
	datab => \ps2keyboard_interface|ALT_INV_ready~q\,
	datac => \ALT_INV_ack~q\,
	datad => \ALT_INV_KSV.chk1~q\,
	dataf => \ALT_INV_KSV.chk2~q\,
	combout => \Selector3~0_combout\);

-- Location: FF_X73_Y4_N29
ack : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Selector3~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ack~q\);

-- Location: FF_X73_Y4_N55
\ps2keyboard_interface|ready\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard_interface|done~q\,
	d => \ps2keyboard_interface|ready~feeder_combout\,
	clrn => \ALT_INV_ack~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard_interface|ready~q\);

-- Location: LABCELL_X73_Y4_N48
\KSV~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \KSV~12_combout\ = ( !\KSV.rdy1~q\ & ( \ps2keyboard_interface|ready~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard_interface|ALT_INV_ready~q\,
	dataf => \ALT_INV_KSV.rdy1~q\,
	combout => \KSV~12_combout\);

-- Location: FF_X73_Y4_N49
\KSV.chk1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \KSV~12_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KSV.chk1~q\);

-- Location: LABCELL_X85_Y4_N3
\KSV.chk2~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \KSV.chk2~feeder_combout\ = ( \KSV.chk1~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_KSV.chk1~q\,
	combout => \KSV.chk2~feeder_combout\);

-- Location: FF_X85_Y4_N4
\KSV.chk2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \KSV.chk2~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KSV.chk2~q\);

-- Location: LABCELL_X73_Y4_N12
\go~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \go~1_combout\ = ( \go~q\ & ( \KSV.chk2~q\ & ( ((!\Equal2~0_combout\) # (\Equal1~1_combout\)) # (\Equal0~1_combout\) ) ) ) # ( !\go~q\ & ( \KSV.chk2~q\ & ( (!\Equal0~1_combout\ & (((\go~0_combout\ & !\Equal2~0_combout\)) # (\Equal1~1_combout\))) ) ) ) # ( 
-- \go~q\ & ( !\KSV.chk2~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111101000000110011001111001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_go~0_combout\,
	datab => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_Equal2~0_combout\,
	datad => \ALT_INV_Equal1~1_combout\,
	datae => \ALT_INV_go~q\,
	dataf => \ALT_INV_KSV.chk2~q\,
	combout => \go~1_combout\);

-- Location: FF_X73_Y4_N13
go : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \go~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \go~q\);

-- Location: LABCELL_X75_Y6_N15
\Add12~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add12~21_sumout\ = SUM(( BALLx(5) ) + ( GND ) + ( \Add12~18\ ))
-- \Add12~22\ = CARRY(( BALLx(5) ) + ( GND ) + ( \Add12~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLx(5),
	cin => \Add12~18\,
	sumout => \Add12~21_sumout\,
	cout => \Add12~22\);

-- Location: LABCELL_X75_Y6_N18
\Add12~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add12~25_sumout\ = SUM(( BALLx(6) ) + ( GND ) + ( \Add12~22\ ))
-- \Add12~26\ = CARRY(( BALLx(6) ) + ( GND ) + ( \Add12~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLx(6),
	cin => \Add12~22\,
	sumout => \Add12~25_sumout\,
	cout => \Add12~26\);

-- Location: LABCELL_X75_Y6_N30
\Add7~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~1_sumout\ = SUM(( !BALLx(0) ) + ( VCC ) + ( !VCC ))
-- \Add7~2\ = CARRY(( !BALLx(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_BALLx(0),
	cin => GND,
	sumout => \Add7~1_sumout\,
	cout => \Add7~2\);

-- Location: LABCELL_X75_Y6_N33
\Add7~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~5_sumout\ = SUM(( BALLx(1) ) + ( VCC ) + ( \Add7~2\ ))
-- \Add7~6\ = CARRY(( BALLx(1) ) + ( VCC ) + ( \Add7~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_BALLx(1),
	cin => \Add7~2\,
	sumout => \Add7~5_sumout\,
	cout => \Add7~6\);

-- Location: LABCELL_X75_Y6_N36
\Add7~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~9_sumout\ = SUM(( BALLx(2) ) + ( VCC ) + ( \Add7~6\ ))
-- \Add7~10\ = CARRY(( BALLx(2) ) + ( VCC ) + ( \Add7~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_BALLx(2),
	cin => \Add7~6\,
	sumout => \Add7~9_sumout\,
	cout => \Add7~10\);

-- Location: LABCELL_X75_Y6_N39
\Add7~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~13_sumout\ = SUM(( BALLx(3) ) + ( VCC ) + ( \Add7~10\ ))
-- \Add7~14\ = CARRY(( BALLx(3) ) + ( VCC ) + ( \Add7~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_BALLx(3),
	cin => \Add7~10\,
	sumout => \Add7~13_sumout\,
	cout => \Add7~14\);

-- Location: LABCELL_X75_Y6_N42
\Add7~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~17_sumout\ = SUM(( \BALLx[4]~DUPLICATE_q\ ) + ( VCC ) + ( \Add7~14\ ))
-- \Add7~18\ = CARRY(( \BALLx[4]~DUPLICATE_q\ ) + ( VCC ) + ( \Add7~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_BALLx[4]~DUPLICATE_q\,
	cin => \Add7~14\,
	sumout => \Add7~17_sumout\,
	cout => \Add7~18\);

-- Location: LABCELL_X70_Y5_N39
\dlv[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \dlv[2]~feeder_combout\ = ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|ALT_INV_l2_w2_n0_mux_dataout~0_combout\,
	combout => \dlv[2]~feeder_combout\);

-- Location: LABCELL_X70_Y5_N42
\dlv[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \dlv[2]~0_combout\ = (\KEY[0]~input_o\ & \SV.update5~DUPLICATE_q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100000000010101010000000001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datad => \ALT_INV_SV.update5~DUPLICATE_q\,
	combout => \dlv[2]~0_combout\);

-- Location: FF_X70_Y5_N41
\dlv[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \dlv[2]~feeder_combout\,
	ena => \dlv[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => dlv(2));

-- Location: LABCELL_X71_Y7_N33
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2) = ( \mem_wr~q\ & ( (!\y[6]~DUPLICATE_q\ & !y(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_y[6]~DUPLICATE_q\,
	datad => ALT_INV_y(5),
	dataf => \ALT_INV_mem_wr~q\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2));

-- Location: LABCELL_X71_Y5_N39
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2) = ( !\VGA_interface|paddr\(14) & ( !\VGA_interface|paddr\(13) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_paddr\(13),
	dataf => \VGA_interface|ALT_INV_paddr\(14),
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2));

-- Location: FF_X74_Y7_N2
\y[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector62~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(6));

-- Location: LABCELL_X74_Y7_N6
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\ = ( !y(5) & ( !y(6) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_y(6),
	dataf => ALT_INV_y(5),
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\);

-- Location: LABCELL_X71_Y5_N27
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

-- Location: FF_X68_Y6_N1
\VGA_interface|paddr[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:hcount[2]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(0));

-- Location: FF_X70_Y6_N58
\VGA_interface|paddr[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:hcount[3]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(1));

-- Location: FF_X65_Y4_N40
\VGA_interface|paddr[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:hcount[4]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(2));

-- Location: FF_X67_Y4_N32
\VGA_interface|paddr[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:hcount[5]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(3));

-- Location: FF_X67_Y4_N40
\VGA_interface|paddr[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:hcount[6]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(4));

-- Location: FF_X67_Y3_N31
\VGA_interface|paddr[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:hcount[7]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(5));

-- Location: FF_X66_Y4_N38
\VGA_interface|paddr[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:hcount[8]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(6));

-- Location: FF_X65_Y4_N46
\VGA_interface|paddr[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:hcount[9]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(7));

-- Location: FF_X67_Y4_N46
\VGA_interface|paddr[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:vcount[2]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(8));

-- Location: FF_X67_Y4_N34
\VGA_interface|paddr[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:vcount[3]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(9));

-- Location: FF_X66_Y4_N46
\VGA_interface|paddr[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:vcount[4]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(10));

-- Location: FF_X66_Y4_N5
\VGA_interface|paddr[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:vcount[5]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(11));

-- Location: FF_X66_Y4_N52
\VGA_interface|paddr[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|Timing_Circuit:vcount[6]~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \VGA_interface|Timing_Circuit~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|paddr\(12));

-- Location: LABCELL_X73_Y4_N33
\Equal3~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~2_combout\ = ( \Equal3~0_combout\ & ( \Equal3~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Equal3~1_combout\,
	dataf => \ALT_INV_Equal3~0_combout\,
	combout => \Equal3~2_combout\);

-- Location: LABCELL_X68_Y4_N27
\pdir~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \pdir~0_combout\ = ( \ps2keyboard_interface|scan_code\(0) & ( \ps2keyboard_interface|scan_code\(2) & ( (!\ps2keyboard_interface|scan_code\(7) & (!\ps2keyboard_interface|scan_code\(1) & \Equal0~0_combout\)) ) ) ) # ( !\ps2keyboard_interface|scan_code\(0) & 
-- ( !\ps2keyboard_interface|scan_code\(2) & ( (!\ps2keyboard_interface|scan_code\(7) & (\ps2keyboard_interface|scan_code\(1) & \Equal0~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001010000000000000000000000000000000000000000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard_interface|ALT_INV_scan_code\(7),
	datac => \ps2keyboard_interface|ALT_INV_scan_code\(1),
	datad => \ALT_INV_Equal0~0_combout\,
	datae => \ps2keyboard_interface|ALT_INV_scan_code\(0),
	dataf => \ps2keyboard_interface|ALT_INV_scan_code\(2),
	combout => \pdir~0_combout\);

-- Location: LABCELL_X73_Y4_N9
\Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~0_combout\ = (\Equal0~0_combout\ & (!\ps2keyboard_interface|scan_code\(0) & \Equal1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000100000000000100010000000000010001000000000001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datab => \ps2keyboard_interface|ALT_INV_scan_code\(0),
	datad => \ALT_INV_Equal1~0_combout\,
	combout => \Equal4~0_combout\);

-- Location: LABCELL_X73_Y4_N42
\pdir~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \pdir~1_combout\ = ( \pdir~q\ & ( \KSV.chk2~q\ & ( (!\Equal3~2_combout\) # ((\pdir~0_combout\) # (\Equal0~1_combout\)) ) ) ) # ( !\pdir~q\ & ( \KSV.chk2~q\ & ( (!\Equal3~2_combout\ & (!\Equal0~1_combout\ & (!\pdir~0_combout\ & \Equal4~0_combout\))) ) ) ) 
-- # ( \pdir~q\ & ( !\KSV.chk2~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000100000001011111110111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal3~2_combout\,
	datab => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_pdir~0_combout\,
	datad => \ALT_INV_Equal4~0_combout\,
	datae => \ALT_INV_pdir~q\,
	dataf => \ALT_INV_KSV.chk2~q\,
	combout => \pdir~1_combout\);

-- Location: FF_X73_Y4_N43
pdir : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \pdir~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \pdir~q\);

-- Location: LABCELL_X73_Y6_N0
\Add6~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~29_sumout\ = SUM(( !Px(0) ) + ( VCC ) + ( !VCC ))
-- \Add6~30\ = CARRY(( !Px(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_Px(0),
	cin => GND,
	sumout => \Add6~29_sumout\,
	cout => \Add6~30\);

-- Location: LABCELL_X77_Y6_N42
\Px[0]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Px[0]~5_combout\ = ( !\Add6~29_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add6~29_sumout\,
	combout => \Px[0]~5_combout\);

-- Location: LABCELL_X73_Y6_N36
\Px[7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Px[7]~0_combout\ = (\go~q\ & \SV.pupdate~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100000000010101010000000001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_go~q\,
	datad => \ALT_INV_SV.pupdate~q\,
	combout => \Px[7]~0_combout\);

-- Location: LABCELL_X73_Y6_N18
\Add6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~1_sumout\ = SUM(( !Px(6) ) + ( !\pdir~q\ ) + ( \Add6~6\ ))
-- \Add6~2\ = CARRY(( !Px(6) ) + ( !\pdir~q\ ) + ( \Add6~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_pdir~q\,
	datad => ALT_INV_Px(6),
	cin => \Add6~6\,
	sumout => \Add6~1_sumout\,
	cout => \Add6~2\);

-- Location: LABCELL_X73_Y6_N21
\Add6~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~9_sumout\ = SUM(( Px(7) ) + ( !\pdir~q\ ) + ( \Add6~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_pdir~q\,
	datad => ALT_INV_Px(7),
	cin => \Add6~2\,
	sumout => \Add6~9_sumout\);

-- Location: FF_X73_Y6_N22
\Px[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~9_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Px(7));

-- Location: LABCELL_X73_Y6_N33
\LessThan10~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan10~0_combout\ = ( Px(1) & ( (!Px(2) & (!Px(4) & (!Px(7) & Px(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000100000000000000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_Px(2),
	datab => ALT_INV_Px(4),
	datac => ALT_INV_Px(7),
	datad => ALT_INV_Px(3),
	dataf => ALT_INV_Px(1),
	combout => \LessThan10~0_combout\);

-- Location: LABCELL_X73_Y6_N30
\LessThan11~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan11~1_combout\ = ( Px(1) & ( (Px(4) & ((!Px(3)) # ((Px(2) & !Px(0))))) ) ) # ( !Px(1) & ( (Px(4) & ((!Px(3)) # (Px(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000100110001001100010011000100110001001100000011000100110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_Px(2),
	datab => ALT_INV_Px(4),
	datac => ALT_INV_Px(3),
	datad => ALT_INV_Px(0),
	dataf => ALT_INV_Px(1),
	combout => \LessThan11~1_combout\);

-- Location: LABCELL_X73_Y6_N42
\Px[7]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Px[7]~1_combout\ = ( \pdir~q\ & ( Px(7) & ( (\Px[7]~0_combout\ & (\LessThan11~0_combout\ & !\LessThan11~1_combout\)) ) ) ) # ( !\pdir~q\ & ( Px(7) & ( (\Px[7]~0_combout\ & ((!\LessThan11~0_combout\) # (!\LessThan10~0_combout\))) ) ) ) # ( \pdir~q\ & ( 
-- !Px(7) & ( \Px[7]~0_combout\ ) ) ) # ( !\pdir~q\ & ( !Px(7) & ( (\Px[7]~0_combout\ & ((!\LessThan11~0_combout\) # (!\LessThan10~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010001010100010101010101010101010100010101000001000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Px[7]~0_combout\,
	datab => \ALT_INV_LessThan11~0_combout\,
	datac => \ALT_INV_LessThan10~0_combout\,
	datad => \ALT_INV_LessThan11~1_combout\,
	datae => \ALT_INV_pdir~q\,
	dataf => ALT_INV_Px(7),
	combout => \Px[7]~1_combout\);

-- Location: FF_X77_Y6_N43
\Px[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Px[0]~5_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Px(0));

-- Location: LABCELL_X73_Y6_N3
\Add6~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~25_sumout\ = SUM(( !Px(1) ) + ( !\pdir~q\ ) + ( \Add6~30\ ))
-- \Add6~26\ = CARRY(( !Px(1) ) + ( !\pdir~q\ ) + ( \Add6~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_pdir~q\,
	datab => ALT_INV_Px(1),
	cin => \Add6~30\,
	sumout => \Add6~25_sumout\,
	cout => \Add6~26\);

-- Location: LABCELL_X80_Y6_N9
\Px[1]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Px[1]~4_combout\ = ( !\Add6~25_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add6~25_sumout\,
	combout => \Px[1]~4_combout\);

-- Location: FF_X72_Y6_N8
\Px[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Px[1]~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Px(1));

-- Location: LABCELL_X73_Y6_N6
\Add6~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~21_sumout\ = SUM(( Px(2) ) + ( !\pdir~q\ ) + ( \Add6~26\ ))
-- \Add6~22\ = CARRY(( Px(2) ) + ( !\pdir~q\ ) + ( \Add6~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_pdir~q\,
	datad => ALT_INV_Px(2),
	cin => \Add6~26\,
	sumout => \Add6~21_sumout\,
	cout => \Add6~22\);

-- Location: FF_X73_Y6_N7
\Px[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~21_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Px(2));

-- Location: LABCELL_X73_Y6_N9
\Add6~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~17_sumout\ = SUM(( !\pdir~q\ ) + ( !Px(3) ) + ( \Add6~22\ ))
-- \Add6~18\ = CARRY(( !\pdir~q\ ) + ( !Px(3) ) + ( \Add6~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000001010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_pdir~q\,
	dataf => ALT_INV_Px(3),
	cin => \Add6~22\,
	sumout => \Add6~17_sumout\,
	cout => \Add6~18\);

-- Location: MLABCELL_X72_Y6_N3
\Px[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Px[3]~3_combout\ = !\Add6~17_sumout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_Add6~17_sumout\,
	combout => \Px[3]~3_combout\);

-- Location: FF_X72_Y6_N4
\Px[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Px[3]~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Px(3));

-- Location: LABCELL_X73_Y6_N12
\Add6~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~13_sumout\ = SUM(( Px(4) ) + ( !\pdir~q\ ) + ( \Add6~18\ ))
-- \Add6~14\ = CARRY(( Px(4) ) + ( !\pdir~q\ ) + ( \Add6~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_pdir~q\,
	datad => ALT_INV_Px(4),
	cin => \Add6~18\,
	sumout => \Add6~13_sumout\,
	cout => \Add6~14\);

-- Location: FF_X73_Y6_N13
\Px[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~13_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Px(4));

-- Location: LABCELL_X73_Y6_N15
\Add6~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add6~5_sumout\ = SUM(( Px(5) ) + ( !\pdir~q\ ) + ( \Add6~14\ ))
-- \Add6~6\ = CARRY(( Px(5) ) + ( !\pdir~q\ ) + ( \Add6~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_pdir~q\,
	datad => ALT_INV_Px(5),
	cin => \Add6~14\,
	sumout => \Add6~5_sumout\,
	cout => \Add6~6\);

-- Location: FF_X73_Y6_N17
\Px[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~5_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Px(5));

-- Location: LABCELL_X71_Y6_N57
\Px[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Px[6]~2_combout\ = ( !\Add6~1_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add6~1_sumout\,
	combout => \Px[6]~2_combout\);

-- Location: FF_X71_Y6_N58
\Px[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Px[6]~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Px(6));

-- Location: LABCELL_X73_Y6_N27
\LessThan11~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan11~0_combout\ = ( !Px(5) & ( Px(6) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_Px(6),
	dataf => ALT_INV_Px(5),
	combout => \LessThan11~0_combout\);

-- Location: LABCELL_X73_Y6_N57
\x[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \x[1]~1_combout\ = ( \go~q\ & ( \LessThan10~0_combout\ & ( (!\pdir~q\ & (\SV.perase1~DUPLICATE_q\ & ((!\LessThan11~0_combout\)))) # (\pdir~q\ & (((\SV.pdraw1~q\)))) ) ) ) # ( !\go~q\ & ( \LessThan10~0_combout\ & ( (\SV.pdraw1~q\ & \pdir~q\) ) ) ) # ( 
-- \go~q\ & ( !\LessThan10~0_combout\ & ( (!\pdir~q\ & (\SV.perase1~DUPLICATE_q\)) # (\pdir~q\ & ((\SV.pdraw1~q\))) ) ) ) # ( !\go~q\ & ( !\LessThan10~0_combout\ & ( (\SV.pdraw1~q\ & \pdir~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011010101010011001100000000001100110101000000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.perase1~DUPLICATE_q\,
	datab => \ALT_INV_SV.pdraw1~q\,
	datac => \ALT_INV_LessThan11~0_combout\,
	datad => \ALT_INV_pdir~q\,
	datae => \ALT_INV_go~q\,
	dataf => \ALT_INV_LessThan10~0_combout\,
	combout => \x[1]~1_combout\);

-- Location: MLABCELL_X72_Y6_N30
\Add4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~1_sumout\ = SUM(( !Px(0) ) + ( VCC ) + ( !VCC ))
-- \Add4~2\ = CARRY(( !Px(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_Px(0),
	cin => GND,
	sumout => \Add4~1_sumout\,
	cout => \Add4~2\);

-- Location: MLABCELL_X72_Y6_N33
\Add4~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~5_sumout\ = SUM(( !Px(1) ) + ( GND ) + ( \Add4~2\ ))
-- \Add4~6\ = CARRY(( !Px(1) ) + ( GND ) + ( \Add4~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_Px(1),
	cin => \Add4~2\,
	sumout => \Add4~5_sumout\,
	cout => \Add4~6\);

-- Location: LABCELL_X68_Y6_N30
\Add10~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add10~1_sumout\ = SUM(( x(1) ) + ( VCC ) + ( !VCC ))
-- \Add10~2\ = CARRY(( x(1) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_x(1),
	cin => GND,
	sumout => \Add10~1_sumout\,
	cout => \Add10~2\);

-- Location: LABCELL_X74_Y6_N30
\Selector60~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector60~1_combout\ = ( BALLx(1) & ( \Add10~1_sumout\ & ( (!\SV.update5~DUPLICATE_q\ & (\Selector63~0_combout\ & ((!\x[1]~1_combout\) # (!\Add4~5_sumout\)))) ) ) ) # ( !BALLx(1) & ( \Add10~1_sumout\ & ( (!\SV.update5~DUPLICATE_q\ & ((!\x[1]~1_combout\) 
-- # (!\Add4~5_sumout\))) ) ) ) # ( BALLx(1) & ( !\Add10~1_sumout\ & ( (\Selector63~0_combout\ & ((!\x[1]~1_combout\) # (!\Add4~5_sumout\))) ) ) ) # ( !BALLx(1) & ( !\Add10~1_sumout\ & ( (!\x[1]~1_combout\) # (!\Add4~5_sumout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111011101110000000001110111011100000111000000000000011100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_x[1]~1_combout\,
	datab => \ALT_INV_Add4~5_sumout\,
	datac => \ALT_INV_SV.update5~DUPLICATE_q\,
	datad => \ALT_INV_Selector63~0_combout\,
	datae => ALT_INV_BALLx(1),
	dataf => \ALT_INV_Add10~1_sumout\,
	combout => \Selector60~1_combout\);

-- Location: LABCELL_X73_Y6_N48
\x[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \x[1]~0_combout\ = ( \go~q\ & ( \LessThan10~0_combout\ & ( (!\pdir~q\ & (!\SV.pdraw1~q\ & ((!\LessThan11~0_combout\) # (!\SV.perase1~DUPLICATE_q\)))) # (\pdir~q\ & (((!\SV.perase1~DUPLICATE_q\)))) ) ) ) # ( !\go~q\ & ( \LessThan10~0_combout\ & ( 
-- (!\SV.perase1~DUPLICATE_q\ & ((!\SV.pdraw1~q\) # (\pdir~q\))) ) ) ) # ( \go~q\ & ( !\LessThan10~0_combout\ & ( (!\pdir~q\ & ((!\SV.pdraw1~q\))) # (\pdir~q\ & (!\SV.perase1~DUPLICATE_q\)) ) ) ) # ( !\go~q\ & ( !\LessThan10~0_combout\ & ( 
-- (!\SV.perase1~DUPLICATE_q\ & ((!\SV.pdraw1~q\) # (\pdir~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000001010000111110100101000011110000010100001111100001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_pdir~q\,
	datab => \ALT_INV_LessThan11~0_combout\,
	datac => \ALT_INV_SV.perase1~DUPLICATE_q\,
	datad => \ALT_INV_SV.pdraw1~q\,
	datae => \ALT_INV_go~q\,
	dataf => \ALT_INV_LessThan10~0_combout\,
	combout => \x[1]~0_combout\);

-- Location: LABCELL_X74_Y6_N27
\Selector60~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector60~0_combout\ = (!Px(1) & !\x[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_Px(1),
	datad => \ALT_INV_x[1]~0_combout\,
	combout => \Selector60~0_combout\);

-- Location: LABCELL_X75_Y6_N57
\Selector61~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector61~0_combout\ = ( \SV.update1~q\ & ( ((!\Selector63~0_combout\ & !BALLx(0))) # (\Add7~1_sumout\) ) ) # ( !\SV.update1~q\ & ( (!\Selector63~0_combout\ & !BALLx(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000011110011001100111111001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add7~1_sumout\,
	datac => \ALT_INV_Selector63~0_combout\,
	datad => ALT_INV_BALLx(0),
	dataf => \ALT_INV_SV.update1~q\,
	combout => \Selector61~0_combout\);

-- Location: LABCELL_X70_Y6_N0
\Add2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~1_sumout\ = SUM(( x(0) ) + ( VCC ) + ( !VCC ))
-- \Add2~2\ = CARRY(( x(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_x(0),
	cin => GND,
	sumout => \Add2~1_sumout\,
	cout => \Add2~2\);

-- Location: LABCELL_X77_Y6_N39
\Selector61~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector61~5_combout\ = ( \SV.clean1~q\ & ( \Add2~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add2~1_sumout\,
	dataf => \ALT_INV_SV.clean1~q\,
	combout => \Selector61~5_combout\);

-- Location: LABCELL_X73_Y6_N24
\main~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~1_combout\ = ( Px(7) & ( (\pdir~q\ & (!\LessThan11~1_combout\ & (\LessThan11~0_combout\ & \go~q\))) ) ) # ( !Px(7) & ( (\pdir~q\ & \go~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100000000000001000000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_pdir~q\,
	datab => \ALT_INV_LessThan11~1_combout\,
	datac => \ALT_INV_LessThan11~0_combout\,
	datad => \ALT_INV_go~q\,
	dataf => ALT_INV_Px(7),
	combout => \main~1_combout\);

-- Location: LABCELL_X73_Y6_N39
\main~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~0_combout\ = ( \LessThan10~0_combout\ & ( (\go~q\ & (!\LessThan11~0_combout\ & !\pdir~q\)) ) ) # ( !\LessThan10~0_combout\ & ( (\go~q\ & !\pdir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100000000010101010000000001010000000000000101000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_go~q\,
	datac => \ALT_INV_LessThan11~0_combout\,
	datad => \ALT_INV_pdir~q\,
	dataf => \ALT_INV_LessThan10~0_combout\,
	combout => \main~0_combout\);

-- Location: LABCELL_X77_Y6_N0
\Selector61~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector61~4_combout\ = ( \Add4~1_sumout\ & ( x(0) & ( (\SV.perase1~DUPLICATE_q\ & ((!\main~1_combout\) # ((!Px(0)) # (\main~0_combout\)))) ) ) ) # ( !\Add4~1_sumout\ & ( x(0) & ( (\SV.perase1~DUPLICATE_q\ & (!\main~0_combout\ & ((!\main~1_combout\) # 
-- (!Px(0))))) ) ) ) # ( \Add4~1_sumout\ & ( !x(0) & ( (\SV.perase1~DUPLICATE_q\ & (((\main~1_combout\ & !Px(0))) # (\main~0_combout\))) ) ) ) # ( !\Add4~1_sumout\ & ( !x(0) & ( (\SV.perase1~DUPLICATE_q\ & (\main~1_combout\ & (!\main~0_combout\ & !Px(0)))) ) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000000000000101010000010101010000010000000101010101000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.perase1~DUPLICATE_q\,
	datab => \ALT_INV_main~1_combout\,
	datac => \ALT_INV_main~0_combout\,
	datad => ALT_INV_Px(0),
	datae => \ALT_INV_Add4~1_sumout\,
	dataf => ALT_INV_x(0),
	combout => \Selector61~4_combout\);

-- Location: LABCELL_X71_Y6_N45
\Selector61~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector61~3_combout\ = ( \SV.clean1~q\ & ( !\y[1]~2_combout\ ) ) # ( !\SV.clean1~q\ & ( (!\y[1]~2_combout\ & !\WideOr32~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000101000001010000010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[1]~2_combout\,
	datac => \ALT_INV_WideOr32~0_combout\,
	dataf => \ALT_INV_SV.clean1~q\,
	combout => \Selector61~3_combout\);

-- Location: LABCELL_X80_Y6_N33
\Selector61~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector61~2_combout\ = ( \go~q\ & ( Px(0) & ( (\Add4~1_sumout\ & (\SV.pdraw1~q\ & \pdir~q\)) ) ) ) # ( \go~q\ & ( !Px(0) & ( (\SV.pdraw1~q\ & ((!\pdir~q\) # (\Add4~1_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100010011000100000000000000000000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add4~1_sumout\,
	datab => \ALT_INV_SV.pdraw1~q\,
	datac => \ALT_INV_pdir~q\,
	datae => \ALT_INV_go~q\,
	dataf => ALT_INV_Px(0),
	combout => \Selector61~2_combout\);

-- Location: LABCELL_X77_Y6_N6
\Selector61~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector61~1_combout\ = ( x(0) & ( \Selector61~2_combout\ ) ) # ( !x(0) & ( \Selector61~2_combout\ ) ) # ( x(0) & ( !\Selector61~2_combout\ & ( (((!\Selector61~3_combout\) # (\Selector61~4_combout\)) # (\Selector61~5_combout\)) # (\Selector61~0_combout\) 
-- ) ) ) # ( !x(0) & ( !\Selector61~2_combout\ & ( ((\Selector61~4_combout\) # (\Selector61~5_combout\)) # (\Selector61~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111111101111111111111110111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector61~0_combout\,
	datab => \ALT_INV_Selector61~5_combout\,
	datac => \ALT_INV_Selector61~4_combout\,
	datad => \ALT_INV_Selector61~3_combout\,
	datae => ALT_INV_x(0),
	dataf => \ALT_INV_Selector61~2_combout\,
	combout => \Selector61~1_combout\);

-- Location: FF_X77_Y6_N7
\x[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector61~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(0));

-- Location: LABCELL_X70_Y6_N3
\Add2~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~5_sumout\ = SUM(( x(1) ) + ( GND ) + ( \Add2~2\ ))
-- \Add2~6\ = CARRY(( x(1) ) + ( GND ) + ( \Add2~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(1),
	cin => \Add2~2\,
	sumout => \Add2~5_sumout\,
	cout => \Add2~6\);

-- Location: LABCELL_X74_Y6_N0
\Selector60~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector60~2_combout\ = ( \SV.clean1~q\ & ( \Add2~5_sumout\ ) ) # ( !\SV.clean1~q\ & ( \Add2~5_sumout\ & ( (!\Selector60~1_combout\) # (((\Add7~5_sumout\ & \SV.update1~q\)) # (\Selector60~0_combout\)) ) ) ) # ( \SV.clean1~q\ & ( !\Add2~5_sumout\ & ( 
-- (!\Selector60~1_combout\) # (((\Add7~5_sumout\ & \SV.update1~q\)) # (\Selector60~0_combout\)) ) ) ) # ( !\SV.clean1~q\ & ( !\Add2~5_sumout\ & ( (!\Selector60~1_combout\) # (((\Add7~5_sumout\ & \SV.update1~q\)) # (\Selector60~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111111011111110011111101111111001111110111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add7~5_sumout\,
	datab => \ALT_INV_Selector60~1_combout\,
	datac => \ALT_INV_Selector60~0_combout\,
	datad => \ALT_INV_SV.update1~q\,
	datae => \ALT_INV_SV.clean1~q\,
	dataf => \ALT_INV_Add2~5_sumout\,
	combout => \Selector60~2_combout\);

-- Location: FF_X71_Y6_N5
\SV.update5\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update4~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update5~q\);

-- Location: LABCELL_X71_Y6_N39
\WideOr30~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \WideOr30~0_combout\ = ( !\SV.clean1~q\ & ( (!\SV.update5~q\ & \WideOr32~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010100000101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.update5~q\,
	datac => \ALT_INV_WideOr32~0_combout\,
	dataf => \ALT_INV_SV.clean1~q\,
	combout => \WideOr30~0_combout\);

-- Location: LABCELL_X71_Y6_N42
\x[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \x[1]~2_combout\ = ( \main~1_combout\ & ( (!\y[1]~2_combout\ & !\WideOr30~0_combout\) ) ) # ( !\main~1_combout\ & ( (!\y[1]~2_combout\ & (!\WideOr30~0_combout\ & ((!\SV.perase1~DUPLICATE_q\) # (\main~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100000001000100010000000100010001000100010001000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[1]~2_combout\,
	datab => \ALT_INV_WideOr30~0_combout\,
	datac => \ALT_INV_main~0_combout\,
	datad => \ALT_INV_SV.perase1~DUPLICATE_q\,
	dataf => \ALT_INV_main~1_combout\,
	combout => \x[1]~2_combout\);

-- Location: FF_X74_Y6_N2
\x[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector60~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \x[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(1));

-- Location: LABCELL_X70_Y6_N6
\Add2~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~9_sumout\ = SUM(( x(2) ) + ( GND ) + ( \Add2~6\ ))
-- \Add2~10\ = CARRY(( x(2) ) + ( GND ) + ( \Add2~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_x(2),
	cin => \Add2~6\,
	sumout => \Add2~9_sumout\,
	cout => \Add2~10\);

-- Location: FF_X73_Y6_N8
\Px[2]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~21_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Px[2]~DUPLICATE_q\);

-- Location: MLABCELL_X72_Y6_N36
\Add4~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~9_sumout\ = SUM(( \Px[2]~DUPLICATE_q\ ) + ( GND ) + ( \Add4~6\ ))
-- \Add4~10\ = CARRY(( \Px[2]~DUPLICATE_q\ ) + ( GND ) + ( \Add4~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Px[2]~DUPLICATE_q\,
	cin => \Add4~6\,
	sumout => \Add4~9_sumout\,
	cout => \Add4~10\);

-- Location: MLABCELL_X72_Y6_N15
\Selector59~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector59~1_combout\ = ( \x[1]~1_combout\ & ( ((!\x[1]~0_combout\ & \Px[2]~DUPLICATE_q\)) # (\Add4~9_sumout\) ) ) # ( !\x[1]~1_combout\ & ( (!\x[1]~0_combout\ & \Px[2]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000001010101111101010101010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add4~9_sumout\,
	datac => \ALT_INV_x[1]~0_combout\,
	datad => \ALT_INV_Px[2]~DUPLICATE_q\,
	dataf => \ALT_INV_x[1]~1_combout\,
	combout => \Selector59~1_combout\);

-- Location: LABCELL_X68_Y6_N33
\Add10~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add10~5_sumout\ = SUM(( x(2) ) + ( GND ) + ( \Add10~2\ ))
-- \Add10~6\ = CARRY(( x(2) ) + ( GND ) + ( \Add10~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(2),
	cin => \Add10~2\,
	sumout => \Add10~5_sumout\,
	cout => \Add10~6\);

-- Location: LABCELL_X71_Y6_N36
\Selector59~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector59~0_combout\ = ( \Selector63~0_combout\ & ( (\SV.update5~q\ & \Add10~5_sumout\) ) ) # ( !\Selector63~0_combout\ & ( ((\SV.update5~q\ & \Add10~5_sumout\)) # (BALLx(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010111111111000001011111111100000101000001010000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.update5~q\,
	datac => \ALT_INV_Add10~5_sumout\,
	datad => ALT_INV_BALLx(2),
	dataf => \ALT_INV_Selector63~0_combout\,
	combout => \Selector59~0_combout\);

-- Location: LABCELL_X71_Y6_N30
\Selector59~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector59~2_combout\ = ( \Selector59~0_combout\ & ( \SV.clean1~q\ ) ) # ( !\Selector59~0_combout\ & ( \SV.clean1~q\ & ( (((\SV.update1~q\ & \Add7~9_sumout\)) # (\Selector59~1_combout\)) # (\Add2~9_sumout\) ) ) ) # ( \Selector59~0_combout\ & ( 
-- !\SV.clean1~q\ ) ) # ( !\Selector59~0_combout\ & ( !\SV.clean1~q\ & ( ((\SV.update1~q\ & \Add7~9_sumout\)) # (\Selector59~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100111111111111111111111101011111011111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add2~9_sumout\,
	datab => \ALT_INV_SV.update1~q\,
	datac => \ALT_INV_Selector59~1_combout\,
	datad => \ALT_INV_Add7~9_sumout\,
	datae => \ALT_INV_Selector59~0_combout\,
	dataf => \ALT_INV_SV.clean1~q\,
	combout => \Selector59~2_combout\);

-- Location: FF_X71_Y6_N31
\x[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector59~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \x[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(2));

-- Location: FF_X72_Y6_N5
\Px[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Px[3]~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Px[3]~DUPLICATE_q\);

-- Location: FF_X73_Y6_N16
\Px[5]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add6~5_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \Px[7]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Px[5]~DUPLICATE_q\);

-- Location: MLABCELL_X72_Y6_N39
\Add4~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~13_sumout\ = SUM(( !\Px[3]~DUPLICATE_q\ ) + ( VCC ) + ( \Add4~10\ ))
-- \Add4~14\ = CARRY(( !\Px[3]~DUPLICATE_q\ ) + ( VCC ) + ( \Add4~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Px[3]~DUPLICATE_q\,
	cin => \Add4~10\,
	sumout => \Add4~13_sumout\,
	cout => \Add4~14\);

-- Location: MLABCELL_X72_Y6_N42
\Add4~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~17_sumout\ = SUM(( Px(4) ) + ( GND ) + ( \Add4~14\ ))
-- \Add4~18\ = CARRY(( Px(4) ) + ( GND ) + ( \Add4~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_Px(4),
	cin => \Add4~14\,
	sumout => \Add4~17_sumout\,
	cout => \Add4~18\);

-- Location: MLABCELL_X72_Y6_N45
\Add4~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~21_sumout\ = SUM(( \Px[5]~DUPLICATE_q\ ) + ( GND ) + ( \Add4~18\ ))
-- \Add4~22\ = CARRY(( \Px[5]~DUPLICATE_q\ ) + ( GND ) + ( \Add4~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Px[5]~DUPLICATE_q\,
	cin => \Add4~18\,
	sumout => \Add4~21_sumout\,
	cout => \Add4~22\);

-- Location: MLABCELL_X72_Y6_N48
\Add4~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~25_sumout\ = SUM(( !Px(6) ) + ( GND ) + ( \Add4~22\ ))
-- \Add4~26\ = CARRY(( !Px(6) ) + ( GND ) + ( \Add4~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_Px(6),
	cin => \Add4~22\,
	sumout => \Add4~25_sumout\,
	cout => \Add4~26\);

-- Location: LABCELL_X70_Y6_N9
\Add2~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~13_sumout\ = SUM(( \x[3]~DUPLICATE_q\ ) + ( GND ) + ( \Add2~10\ ))
-- \Add2~14\ = CARRY(( \x[3]~DUPLICATE_q\ ) + ( GND ) + ( \Add2~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_x[3]~DUPLICATE_q\,
	cin => \Add2~10\,
	sumout => \Add2~13_sumout\,
	cout => \Add2~14\);

-- Location: LABCELL_X74_Y6_N36
\Selector58~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector58~1_combout\ = ( \Px[3]~DUPLICATE_q\ & ( (\x[1]~1_combout\ & \Add4~13_sumout\) ) ) # ( !\Px[3]~DUPLICATE_q\ & ( (!\x[1]~0_combout\) # ((\x[1]~1_combout\ & \Add4~13_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110111001101110011011100110100000101000001010000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_x[1]~1_combout\,
	datab => \ALT_INV_x[1]~0_combout\,
	datac => \ALT_INV_Add4~13_sumout\,
	dataf => \ALT_INV_Px[3]~DUPLICATE_q\,
	combout => \Selector58~1_combout\);

-- Location: LABCELL_X68_Y6_N36
\Add10~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add10~9_sumout\ = SUM(( \x[3]~DUPLICATE_q\ ) + ( GND ) + ( \Add10~6\ ))
-- \Add10~10\ = CARRY(( \x[3]~DUPLICATE_q\ ) + ( GND ) + ( \Add10~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_x[3]~DUPLICATE_q\,
	cin => \Add10~6\,
	sumout => \Add10~9_sumout\,
	cout => \Add10~10\);

-- Location: LABCELL_X74_Y6_N24
\Selector58~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector58~0_combout\ = ( \Add10~9_sumout\ & ( ((!\Selector63~0_combout\ & BALLx(3))) # (\SV.update5~DUPLICATE_q\) ) ) # ( !\Add10~9_sumout\ & ( (!\Selector63~0_combout\ & BALLx(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001100000000001100110000001111110011110000111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Selector63~0_combout\,
	datac => \ALT_INV_SV.update5~DUPLICATE_q\,
	datad => ALT_INV_BALLx(3),
	dataf => \ALT_INV_Add10~9_sumout\,
	combout => \Selector58~0_combout\);

-- Location: LABCELL_X74_Y6_N6
\Selector58~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector58~2_combout\ = ( \SV.clean1~q\ & ( \Selector58~0_combout\ ) ) # ( !\SV.clean1~q\ & ( \Selector58~0_combout\ ) ) # ( \SV.clean1~q\ & ( !\Selector58~0_combout\ & ( (((\Add7~13_sumout\ & \SV.update1~q\)) # (\Selector58~1_combout\)) # 
-- (\Add2~13_sumout\) ) ) ) # ( !\SV.clean1~q\ & ( !\Selector58~0_combout\ & ( ((\Add7~13_sumout\ & \SV.update1~q\)) # (\Selector58~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111101011111001111110111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add7~13_sumout\,
	datab => \ALT_INV_Add2~13_sumout\,
	datac => \ALT_INV_Selector58~1_combout\,
	datad => \ALT_INV_SV.update1~q\,
	datae => \ALT_INV_SV.clean1~q\,
	dataf => \ALT_INV_Selector58~0_combout\,
	combout => \Selector58~2_combout\);

-- Location: FF_X74_Y6_N7
\x[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector58~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \x[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \x[3]~DUPLICATE_q\);

-- Location: LABCELL_X68_Y6_N39
\Add10~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add10~13_sumout\ = SUM(( \x[4]~DUPLICATE_q\ ) + ( GND ) + ( \Add10~10\ ))
-- \Add10~14\ = CARRY(( \x[4]~DUPLICATE_q\ ) + ( GND ) + ( \Add10~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_x[4]~DUPLICATE_q\,
	cin => \Add10~10\,
	sumout => \Add10~13_sumout\,
	cout => \Add10~14\);

-- Location: LABCELL_X74_Y6_N15
\Selector57~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector57~0_combout\ = ( BALLx(4) & ( (!\Selector63~0_combout\) # ((\SV.update5~DUPLICATE_q\ & \Add10~13_sumout\)) ) ) # ( !BALLx(4) & ( (\SV.update5~DUPLICATE_q\ & \Add10~13_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010111001101110011011100110111001101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.update5~DUPLICATE_q\,
	datab => \ALT_INV_Selector63~0_combout\,
	datac => \ALT_INV_Add10~13_sumout\,
	dataf => ALT_INV_BALLx(4),
	combout => \Selector57~0_combout\);

-- Location: LABCELL_X74_Y6_N39
\Selector57~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector57~1_combout\ = (!\x[1]~1_combout\ & (!\x[1]~0_combout\ & ((Px(4))))) # (\x[1]~1_combout\ & (((!\x[1]~0_combout\ & Px(4))) # (\Add4~17_sumout\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010111001101000001011100110100000101110011010000010111001101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_x[1]~1_combout\,
	datab => \ALT_INV_x[1]~0_combout\,
	datac => \ALT_INV_Add4~17_sumout\,
	datad => ALT_INV_Px(4),
	combout => \Selector57~1_combout\);

-- Location: LABCELL_X70_Y6_N12
\Add2~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~17_sumout\ = SUM(( \x[4]~DUPLICATE_q\ ) + ( GND ) + ( \Add2~14\ ))
-- \Add2~18\ = CARRY(( \x[4]~DUPLICATE_q\ ) + ( GND ) + ( \Add2~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_x[4]~DUPLICATE_q\,
	cin => \Add2~14\,
	sumout => \Add2~17_sumout\,
	cout => \Add2~18\);

-- Location: LABCELL_X74_Y6_N42
\Selector57~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector57~2_combout\ = ( \Add7~17_sumout\ & ( \Add2~17_sumout\ & ( (((\Selector57~1_combout\) # (\SV.update1~q\)) # (\Selector57~0_combout\)) # (\SV.clean1~q\) ) ) ) # ( !\Add7~17_sumout\ & ( \Add2~17_sumout\ & ( ((\Selector57~1_combout\) # 
-- (\Selector57~0_combout\)) # (\SV.clean1~q\) ) ) ) # ( \Add7~17_sumout\ & ( !\Add2~17_sumout\ & ( ((\Selector57~1_combout\) # (\SV.update1~q\)) # (\Selector57~0_combout\) ) ) ) # ( !\Add7~17_sumout\ & ( !\Add2~17_sumout\ & ( (\Selector57~1_combout\) # 
-- (\Selector57~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001111111111001111111111111101110111111111110111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.clean1~q\,
	datab => \ALT_INV_Selector57~0_combout\,
	datac => \ALT_INV_SV.update1~q\,
	datad => \ALT_INV_Selector57~1_combout\,
	datae => \ALT_INV_Add7~17_sumout\,
	dataf => \ALT_INV_Add2~17_sumout\,
	combout => \Selector57~2_combout\);

-- Location: FF_X74_Y6_N43
\x[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector57~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \x[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \x[4]~DUPLICATE_q\);

-- Location: LABCELL_X68_Y6_N42
\Add10~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add10~17_sumout\ = SUM(( x(5) ) + ( GND ) + ( \Add10~14\ ))
-- \Add10~18\ = CARRY(( x(5) ) + ( GND ) + ( \Add10~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_x(5),
	cin => \Add10~14\,
	sumout => \Add10~17_sumout\,
	cout => \Add10~18\);

-- Location: LABCELL_X68_Y6_N45
\Add10~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add10~21_sumout\ = SUM(( x(6) ) + ( GND ) + ( \Add10~18\ ))
-- \Add10~22\ = CARRY(( x(6) ) + ( GND ) + ( \Add10~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(6),
	cin => \Add10~18\,
	sumout => \Add10~21_sumout\,
	cout => \Add10~22\);

-- Location: LABCELL_X71_Y6_N24
\Selector55~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector55~1_combout\ = ( BALLx(6) & ( \Add10~21_sumout\ & ( (\Selector63~0_combout\ & (!\SV.update5~q\ & ((!\Add4~25_sumout\) # (!\x[1]~1_combout\)))) ) ) ) # ( !BALLx(6) & ( \Add10~21_sumout\ & ( (!\SV.update5~q\ & ((!\Add4~25_sumout\) # 
-- (!\x[1]~1_combout\))) ) ) ) # ( BALLx(6) & ( !\Add10~21_sumout\ & ( (\Selector63~0_combout\ & ((!\Add4~25_sumout\) # (!\x[1]~1_combout\))) ) ) ) # ( !BALLx(6) & ( !\Add10~21_sumout\ & ( (!\Add4~25_sumout\) # (!\x[1]~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111001100010101010100010011110000110000000101000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector63~0_combout\,
	datab => \ALT_INV_Add4~25_sumout\,
	datac => \ALT_INV_SV.update5~q\,
	datad => \ALT_INV_x[1]~1_combout\,
	datae => ALT_INV_BALLx(6),
	dataf => \ALT_INV_Add10~21_sumout\,
	combout => \Selector55~1_combout\);

-- Location: LABCELL_X70_Y6_N15
\Add2~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~21_sumout\ = SUM(( x(5) ) + ( GND ) + ( \Add2~18\ ))
-- \Add2~22\ = CARRY(( x(5) ) + ( GND ) + ( \Add2~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(5),
	cin => \Add2~18\,
	sumout => \Add2~21_sumout\,
	cout => \Add2~22\);

-- Location: LABCELL_X70_Y6_N18
\Add2~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~25_sumout\ = SUM(( x(6) ) + ( GND ) + ( \Add2~22\ ))
-- \Add2~26\ = CARRY(( x(6) ) + ( GND ) + ( \Add2~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_x(6),
	cin => \Add2~22\,
	sumout => \Add2~25_sumout\,
	cout => \Add2~26\);

-- Location: LABCELL_X71_Y6_N48
\Selector55~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector55~0_combout\ = ( !Px(6) & ( !\x[1]~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_x[1]~0_combout\,
	dataf => ALT_INV_Px(6),
	combout => \Selector55~0_combout\);

-- Location: LABCELL_X71_Y6_N12
\Selector55~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector55~2_combout\ = ( \Add2~25_sumout\ & ( \Selector55~0_combout\ ) ) # ( !\Add2~25_sumout\ & ( \Selector55~0_combout\ ) ) # ( \Add2~25_sumout\ & ( !\Selector55~0_combout\ & ( (!\Selector55~1_combout\) # (((\SV.update1~q\ & \Add7~25_sumout\)) # 
-- (\SV.clean1~q\)) ) ) ) # ( !\Add2~25_sumout\ & ( !\Selector55~0_combout\ & ( (!\Selector55~1_combout\) # ((\SV.update1~q\ & \Add7~25_sumout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101110101011101010111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector55~1_combout\,
	datab => \ALT_INV_SV.update1~q\,
	datac => \ALT_INV_Add7~25_sumout\,
	datad => \ALT_INV_SV.clean1~q\,
	datae => \ALT_INV_Add2~25_sumout\,
	dataf => \ALT_INV_Selector55~0_combout\,
	combout => \Selector55~2_combout\);

-- Location: FF_X71_Y6_N13
\x[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector55~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \x[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(6));

-- Location: LABCELL_X70_Y7_N6
\LessThan2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~0_combout\ = ( x(7) & ( Px(7) & ( (!x(6) & (Px(6) & (!x(5) $ (\Px[5]~DUPLICATE_q\)))) # (x(6) & (!Px(6) & (!x(5) $ (\Px[5]~DUPLICATE_q\)))) ) ) ) # ( !x(7) & ( !Px(7) & ( (!x(6) & (Px(6) & (!x(5) $ (\Px[5]~DUPLICATE_q\)))) # (x(6) & (!Px(6) & 
-- (!x(5) $ (\Px[5]~DUPLICATE_q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100100000010010000000000000000000000000000000000100100000010010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(6),
	datab => ALT_INV_x(5),
	datac => ALT_INV_Px(6),
	datad => \ALT_INV_Px[5]~DUPLICATE_q\,
	datae => ALT_INV_x(7),
	dataf => ALT_INV_Px(7),
	combout => \LessThan2~0_combout\);

-- Location: FF_X74_Y6_N8
\x[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector58~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \x[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(3));

-- Location: FF_X74_Y6_N44
\x[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector57~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \x[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(4));

-- Location: LABCELL_X74_Y6_N18
\LessThan2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~1_combout\ = ( !Px(4) & ( x(4) ) ) # ( Px(4) & ( !x(4) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => ALT_INV_Px(4),
	dataf => ALT_INV_x(4),
	combout => \LessThan2~1_combout\);

-- Location: LABCELL_X74_Y6_N48
\main~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~2_combout\ = ( Px(2) & ( !\LessThan2~1_combout\ & ( (\LessThan2~0_combout\ & ((!x(2) & ((!\Px[3]~DUPLICATE_q\) # (!x(3)))) # (x(2) & (!\Px[3]~DUPLICATE_q\ & !x(3))))) ) ) ) # ( !Px(2) & ( !\LessThan2~1_combout\ & ( (!\Px[3]~DUPLICATE_q\ & 
-- (\LessThan2~0_combout\ & !x(3))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000000000000011100000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(2),
	datab => \ALT_INV_Px[3]~DUPLICATE_q\,
	datac => \ALT_INV_LessThan2~0_combout\,
	datad => ALT_INV_x(3),
	datae => ALT_INV_Px(2),
	dataf => \ALT_INV_LessThan2~1_combout\,
	combout => \main~2_combout\);

-- Location: LABCELL_X70_Y5_N0
\LessThan2~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~5_combout\ = ( !x(0) & ( !Px(0) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_Px(0),
	dataf => ALT_INV_x(0),
	combout => \LessThan2~5_combout\);

-- Location: LABCELL_X74_Y6_N54
\LessThan2~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~2_combout\ = ( Px(2) & ( !\LessThan2~1_combout\ & ( (x(2) & (\LessThan2~0_combout\ & (!\Px[3]~DUPLICATE_q\ $ (!x(3))))) ) ) ) # ( !Px(2) & ( !\LessThan2~1_combout\ & ( (!x(2) & (\LessThan2~0_combout\ & (!\Px[3]~DUPLICATE_q\ $ (!x(3))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000001000000000010000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(2),
	datab => \ALT_INV_Px[3]~DUPLICATE_q\,
	datac => \ALT_INV_LessThan2~0_combout\,
	datad => ALT_INV_x(3),
	datae => ALT_INV_Px(2),
	dataf => \ALT_INV_LessThan2~1_combout\,
	combout => \LessThan2~2_combout\);

-- Location: LABCELL_X74_Y6_N12
\LessThan2~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~4_combout\ = ( !x(4) & ( Px(4) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_Px(4),
	dataf => ALT_INV_x(4),
	combout => \LessThan2~4_combout\);

-- Location: LABCELL_X75_Y7_N0
\Add3~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~9_sumout\ = SUM(( y(0) ) + ( VCC ) + ( !VCC ))
-- \Add3~10\ = CARRY(( y(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_y(0),
	cin => GND,
	sumout => \Add3~9_sumout\,
	cout => \Add3~10\);

-- Location: LABCELL_X75_Y7_N51
\Selector68~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector68~0_combout\ = ( BALLy(0) & ( (\Selector30~0_combout\ & \Add3~9_sumout\) ) ) # ( !BALLy(0) & ( (!\Selector63~0_combout\) # ((\Selector30~0_combout\ & \Add3~9_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101111101010101010111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector63~0_combout\,
	datac => \ALT_INV_Selector30~0_combout\,
	datad => \ALT_INV_Add3~9_sumout\,
	dataf => ALT_INV_BALLy(0),
	combout => \Selector68~0_combout\);

-- Location: MLABCELL_X72_Y7_N0
\Selector68~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector68~1_combout\ = ( y(0) & ( \y[1]~2_combout\ ) ) # ( !y(0) & ( \y[1]~2_combout\ & ( ((\Add8~9_sumout\ & \SV.update1~q\)) # (\Selector68~0_combout\) ) ) ) # ( y(0) & ( !\y[1]~2_combout\ & ( (((\Add8~9_sumout\ & \SV.update1~q\)) # 
-- (\WideOr32~0_combout\)) # (\Selector68~0_combout\) ) ) ) # ( !y(0) & ( !\y[1]~2_combout\ & ( ((\Add8~9_sumout\ & \SV.update1~q\)) # (\Selector68~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101011111011101110111111101010101010111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector68~0_combout\,
	datab => \ALT_INV_WideOr32~0_combout\,
	datac => \ALT_INV_Add8~9_sumout\,
	datad => \ALT_INV_SV.update1~q\,
	datae => ALT_INV_y(0),
	dataf => \ALT_INV_y[1]~2_combout\,
	combout => \Selector68~1_combout\);

-- Location: FF_X72_Y7_N1
\y[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector68~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(0));

-- Location: LABCELL_X74_Y7_N48
\main~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~3_combout\ = ( !\y[1]~DUPLICATE_q\ & ( (\y[3]~DUPLICATE_q\ & (y(5) & (\y[4]~DUPLICATE_q\ & !y(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000000000000010000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[3]~DUPLICATE_q\,
	datab => ALT_INV_y(5),
	datac => \ALT_INV_y[4]~DUPLICATE_q\,
	datad => ALT_INV_y(0),
	dataf => \ALT_INV_y[1]~DUPLICATE_q\,
	combout => \main~3_combout\);

-- Location: FF_X74_Y7_N16
\y[2]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector66~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \y[2]~DUPLICATE_q\);

-- Location: LABCELL_X71_Y7_N24
\main~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~4_combout\ = ( Px(6) & ( \y[2]~DUPLICATE_q\ & ( (!\y[6]~DUPLICATE_q\ & ((!Px(7)) # (x(7)))) ) ) ) # ( !Px(6) & ( \y[2]~DUPLICATE_q\ & ( (!\y[6]~DUPLICATE_q\ & ((!Px(7) & ((x(6)) # (x(7)))) # (Px(7) & (x(7) & x(6))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000101011000000001011101100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_Px(7),
	datab => ALT_INV_x(7),
	datac => ALT_INV_x(6),
	datad => \ALT_INV_y[6]~DUPLICATE_q\,
	datae => ALT_INV_Px(6),
	dataf => \ALT_INV_y[2]~DUPLICATE_q\,
	combout => \main~4_combout\);

-- Location: MLABCELL_X72_Y6_N21
\LessThan2~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan2~3_combout\ = ( Px(7) & ( (x(7) & (!Px(6) $ (!x(6)))) ) ) # ( !Px(7) & ( (!x(7) & (!Px(6) $ (!x(6)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110011000000000011001100000000000011001100000000001100110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_x(7),
	datac => ALT_INV_Px(6),
	datad => ALT_INV_x(6),
	dataf => ALT_INV_Px(7),
	combout => \LessThan2~3_combout\);

-- Location: LABCELL_X71_Y7_N0
\main~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~5_combout\ = ( \LessThan2~3_combout\ & ( x(5) & ( (\main~3_combout\ & (\main~4_combout\ & ((!\LessThan2~4_combout\) # (!\Px[5]~DUPLICATE_q\)))) ) ) ) # ( !\LessThan2~3_combout\ & ( x(5) & ( (\main~3_combout\ & \main~4_combout\) ) ) ) # ( 
-- \LessThan2~3_combout\ & ( !x(5) & ( (!\LessThan2~4_combout\ & (\main~3_combout\ & (\main~4_combout\ & !\Px[5]~DUPLICATE_q\))) ) ) ) # ( !\LessThan2~3_combout\ & ( !x(5) & ( (\main~3_combout\ & \main~4_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000100000000000000011000000110000001100000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan2~4_combout\,
	datab => \ALT_INV_main~3_combout\,
	datac => \ALT_INV_main~4_combout\,
	datad => \ALT_INV_Px[5]~DUPLICATE_q\,
	datae => \ALT_INV_LessThan2~3_combout\,
	dataf => ALT_INV_x(5),
	combout => \main~5_combout\);

-- Location: MLABCELL_X72_Y6_N6
\main~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~6_combout\ = ( Px(1) & ( \main~5_combout\ & ( (!\main~2_combout\ & ((!\LessThan2~5_combout\) # ((!\LessThan2~2_combout\) # (x(1))))) ) ) ) # ( !Px(1) & ( \main~5_combout\ & ( (!\main~2_combout\ & ((!\LessThan2~2_combout\) # ((!\LessThan2~5_combout\ 
-- & x(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010101010000010001010101010001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_main~2_combout\,
	datab => \ALT_INV_LessThan2~5_combout\,
	datac => ALT_INV_x(1),
	datad => \ALT_INV_LessThan2~2_combout\,
	datae => ALT_INV_Px(1),
	dataf => \ALT_INV_main~5_combout\,
	combout => \main~6_combout\);

-- Location: MLABCELL_X72_Y6_N54
\LessThan3~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~5_combout\ = ( \Add4~9_sumout\ & ( x(2) & ( (!x(6) & (!\Add4~25_sumout\ & (!x(5) $ (\Add4~21_sumout\)))) # (x(6) & (\Add4~25_sumout\ & (!x(5) $ (\Add4~21_sumout\)))) ) ) ) # ( !\Add4~9_sumout\ & ( !x(2) & ( (!x(6) & (!\Add4~25_sumout\ & (!x(5) 
-- $ (\Add4~21_sumout\)))) # (x(6) & (\Add4~25_sumout\ & (!x(5) $ (\Add4~21_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001000000001001000000000000000000000000000000001001000000001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(6),
	datab => \ALT_INV_Add4~25_sumout\,
	datac => ALT_INV_x(5),
	datad => \ALT_INV_Add4~21_sumout\,
	datae => \ALT_INV_Add4~9_sumout\,
	dataf => ALT_INV_x(2),
	combout => \LessThan3~5_combout\);

-- Location: MLABCELL_X72_Y6_N0
\LessThan3~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~4_combout\ = ( \x[4]~DUPLICATE_q\ & ( (\Add4~17_sumout\ & (x(1) & (!\x[3]~DUPLICATE_q\ $ (\Add4~13_sumout\)))) ) ) # ( !\x[4]~DUPLICATE_q\ & ( (!\Add4~17_sumout\ & (x(1) & (!\x[3]~DUPLICATE_q\ $ (\Add4~13_sumout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000000100000010000000010000000010000000010000001000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_x[3]~DUPLICATE_q\,
	datab => \ALT_INV_Add4~17_sumout\,
	datac => ALT_INV_x(1),
	datad => \ALT_INV_Add4~13_sumout\,
	dataf => \ALT_INV_x[4]~DUPLICATE_q\,
	combout => \LessThan3~4_combout\);

-- Location: MLABCELL_X72_Y6_N51
\Add4~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add4~29_sumout\ = SUM(( Px(7) ) + ( GND ) + ( \Add4~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_Px(7),
	cin => \Add4~26\,
	sumout => \Add4~29_sumout\);

-- Location: MLABCELL_X72_Y6_N18
\LessThan3~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~2_combout\ = ( !\Add4~5_sumout\ & ( (\LessThan3~5_combout\ & (\LessThan3~4_combout\ & (!x(7) $ (\Add4~29_sumout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000001000001000000000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan3~5_combout\,
	datab => ALT_INV_x(7),
	datac => \ALT_INV_LessThan3~4_combout\,
	datad => \ALT_INV_Add4~29_sumout\,
	dataf => \ALT_INV_Add4~5_sumout\,
	combout => \LessThan3~2_combout\);

-- Location: MLABCELL_X72_Y6_N57
\main~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~11_combout\ = ( \x[3]~DUPLICATE_q\ & ( \Add4~13_sumout\ & ( (!x(6) & (!\Add4~25_sumout\ & (!\Add4~21_sumout\ $ (x(5))))) # (x(6) & (\Add4~25_sumout\ & (!\Add4~21_sumout\ $ (x(5))))) ) ) ) # ( !\x[3]~DUPLICATE_q\ & ( !\Add4~13_sumout\ & ( (!x(6) & 
-- (!\Add4~25_sumout\ & (!\Add4~21_sumout\ $ (x(5))))) # (x(6) & (\Add4~25_sumout\ & (!\Add4~21_sumout\ $ (x(5))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001000000001001000000000000000000000000000000001001000000001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(6),
	datab => \ALT_INV_Add4~25_sumout\,
	datac => \ALT_INV_Add4~21_sumout\,
	datad => ALT_INV_x(5),
	datae => \ALT_INV_x[3]~DUPLICATE_q\,
	dataf => \ALT_INV_Add4~13_sumout\,
	combout => \main~11_combout\);

-- Location: MLABCELL_X72_Y6_N27
\main~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~12_combout\ = ( \Add4~17_sumout\ & ( (\x[4]~DUPLICATE_q\ & (!\Add4~29_sumout\ $ (x(7)))) ) ) # ( !\Add4~17_sumout\ & ( (!\x[4]~DUPLICATE_q\ & (!\Add4~29_sumout\ $ (x(7)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010010100000000101001010000000000000000101001010000000010100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add4~29_sumout\,
	datac => ALT_INV_x(7),
	datad => \ALT_INV_x[4]~DUPLICATE_q\,
	dataf => \ALT_INV_Add4~17_sumout\,
	combout => \main~12_combout\);

-- Location: MLABCELL_X72_Y6_N24
\LessThan3~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~3_combout\ = ( x(0) & ( (!\Add4~1_sumout\ & (!\Add4~5_sumout\ $ (x(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011000000000011001100000000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add4~1_sumout\,
	datac => \ALT_INV_Add4~5_sumout\,
	datad => ALT_INV_x(1),
	dataf => ALT_INV_x(0),
	combout => \LessThan3~3_combout\);

-- Location: MLABCELL_X72_Y6_N12
\main~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~9_combout\ = ( x(2) & ( (\main~11_combout\ & (\main~12_combout\ & ((!\Add4~9_sumout\) # (\LessThan3~3_combout\)))) ) ) # ( !x(2) & ( (!\Add4~9_sumout\ & (\main~11_combout\ & (\main~12_combout\ & \LessThan3~3_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001000000010000000110000001000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add4~9_sumout\,
	datab => \ALT_INV_main~11_combout\,
	datac => \ALT_INV_main~12_combout\,
	datad => \ALT_INV_LessThan3~3_combout\,
	dataf => ALT_INV_x(2),
	combout => \main~9_combout\);

-- Location: LABCELL_X73_Y8_N48
\Selector25~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector25~0_combout\ = ( \SV.clean0~q\ & ( (!\SV.pdraw1~q\ & (((\SV.draw1~q\) # (\SV.erase1~q\)) # (\SV.perase1~DUPLICATE_q\))) ) ) # ( !\SV.clean0~q\ & ( !\SV.pdraw1~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101000101010101010100010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.pdraw1~q\,
	datab => \ALT_INV_SV.perase1~DUPLICATE_q\,
	datac => \ALT_INV_SV.erase1~q\,
	datad => \ALT_INV_SV.draw1~q\,
	dataf => \ALT_INV_SV.clean0~q\,
	combout => \Selector25~0_combout\);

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

-- Location: LABCELL_X73_Y8_N27
\Selector26~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector26~0_combout\ = ( \SW[7]~input_o\ & ( mem_in(0) & ( (!\SV.draw1~DUPLICATE_q\ & (\Selector25~0_combout\ & ((!\go~q\) # (!\SV.pdraw1~q\)))) ) ) ) # ( !\SW[7]~input_o\ & ( mem_in(0) & ( (\Selector25~0_combout\ & ((!\go~q\) # (!\SV.pdraw1~q\))) ) ) ) 
-- # ( \SW[7]~input_o\ & ( !mem_in(0) & ( (!\SV.draw1~DUPLICATE_q\ & ((!\go~q\) # (!\SV.pdraw1~q\))) ) ) ) # ( !\SW[7]~input_o\ & ( !mem_in(0) & ( (!\go~q\) # (!\SV.pdraw1~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111011101110111000001110000000000000111011100000000011100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_go~q\,
	datab => \ALT_INV_SV.pdraw1~q\,
	datac => \ALT_INV_SV.draw1~DUPLICATE_q\,
	datad => \ALT_INV_Selector25~0_combout\,
	datae => \ALT_INV_SW[7]~input_o\,
	dataf => ALT_INV_mem_in(0),
	combout => \Selector26~0_combout\);

-- Location: LABCELL_X70_Y6_N54
\LessThan3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~0_combout\ = ( \Add4~21_sumout\ & ( \Add4~29_sumout\ & ( (x(7) & (x(5) & (!\Add4~25_sumout\ $ (x(6))))) ) ) ) # ( !\Add4~21_sumout\ & ( \Add4~29_sumout\ & ( (x(7) & (!x(5) & (!\Add4~25_sumout\ $ (x(6))))) ) ) ) # ( \Add4~21_sumout\ & ( 
-- !\Add4~29_sumout\ & ( (!x(7) & (x(5) & (!\Add4~25_sumout\ $ (x(6))))) ) ) ) # ( !\Add4~21_sumout\ & ( !\Add4~29_sumout\ & ( (!x(7) & (!x(5) & (!\Add4~25_sumout\ $ (x(6))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001000000000000000000001001000000001001000000000000000000001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add4~25_sumout\,
	datab => ALT_INV_x(6),
	datac => ALT_INV_x(7),
	datad => ALT_INV_x(5),
	datae => \ALT_INV_Add4~21_sumout\,
	dataf => \ALT_INV_Add4~29_sumout\,
	combout => \LessThan3~0_combout\);

-- Location: LABCELL_X70_Y6_N33
\LessThan3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan3~1_combout\ = ( !\Add4~13_sumout\ & ( \x[3]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_x[3]~DUPLICATE_q\,
	dataf => \ALT_INV_Add4~13_sumout\,
	combout => \LessThan3~1_combout\);

-- Location: LABCELL_X70_Y6_N36
\main~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~7_combout\ = ( \Add4~21_sumout\ & ( \Add4~25_sumout\ & ( (x(7) & !\Add4~29_sumout\) ) ) ) # ( !\Add4~21_sumout\ & ( \Add4~25_sumout\ & ( (!x(7) & (x(6) & (!\Add4~29_sumout\ & x(5)))) # (x(7) & ((!\Add4~29_sumout\) # ((x(6) & x(5))))) ) ) ) # ( 
-- \Add4~21_sumout\ & ( !\Add4~25_sumout\ & ( (!x(7) & (x(6) & !\Add4~29_sumout\)) # (x(7) & ((!\Add4~29_sumout\) # (x(6)))) ) ) ) # ( !\Add4~21_sumout\ & ( !\Add4~25_sumout\ & ( (!x(7) & (!\Add4~29_sumout\ & ((x(5)) # (x(6))))) # (x(7) & 
-- (((!\Add4~29_sumout\) # (x(5))) # (x(6)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111000111110101011100010111000101010000011100010101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(7),
	datab => ALT_INV_x(6),
	datac => \ALT_INV_Add4~29_sumout\,
	datad => ALT_INV_x(5),
	datae => \ALT_INV_Add4~21_sumout\,
	dataf => \ALT_INV_Add4~25_sumout\,
	combout => \main~7_combout\);

-- Location: LABCELL_X70_Y6_N30
\main~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~10_combout\ = ( \x[4]~DUPLICATE_q\ & ( (!\main~7_combout\ & ((!\LessThan3~0_combout\) # ((\Add4~17_sumout\ & !\LessThan3~1_combout\)))) ) ) # ( !\x[4]~DUPLICATE_q\ & ( (!\main~7_combout\ & ((!\LessThan3~0_combout\) # ((!\LessThan3~1_combout\) # 
-- (\Add4~17_sumout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101100000000111110110000000010111010000000001011101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan3~0_combout\,
	datab => \ALT_INV_Add4~17_sumout\,
	datac => \ALT_INV_LessThan3~1_combout\,
	datad => \ALT_INV_main~7_combout\,
	dataf => \ALT_INV_x[4]~DUPLICATE_q\,
	combout => \main~10_combout\);

-- Location: LABCELL_X73_Y8_N12
\Selector26~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector26~1_combout\ = ( \Selector26~0_combout\ & ( \main~10_combout\ & ( (\main~6_combout\ & (!\LessThan3~2_combout\ & (!\main~9_combout\ & !\SV.clean0~q\))) ) ) ) # ( !\Selector26~0_combout\ & ( \main~10_combout\ ) ) # ( !\Selector26~0_combout\ & ( 
-- !\main~10_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111110100000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_main~6_combout\,
	datab => \ALT_INV_LessThan3~2_combout\,
	datac => \ALT_INV_main~9_combout\,
	datad => \ALT_INV_SV.clean0~q\,
	datae => \ALT_INV_Selector26~0_combout\,
	dataf => \ALT_INV_main~10_combout\,
	combout => \Selector26~1_combout\);

-- Location: FF_X73_Y8_N14
\mem_in[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector26~1_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mem_in(0));

-- Location: FF_X74_Y7_N19
\y[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector65~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(3));

-- Location: FF_X74_Y7_N22
\y[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector64~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(4));

-- Location: M10K_X76_Y8_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2),
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0_PORTBDATAOUT_bus\);

-- Location: LABCELL_X71_Y7_N51
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2) = ( \mem_wr~q\ & ( (y(5) & \y[6]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(5),
	datab => \ALT_INV_y[6]~DUPLICATE_q\,
	dataf => \ALT_INV_mem_wr~q\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2));

-- Location: LABCELL_X71_Y5_N48
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\ = ( \VGA_interface|paddr\(13) & ( \VGA_interface|paddr\(14) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011001100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \VGA_interface|ALT_INV_paddr\(14),
	datae => \VGA_interface|ALT_INV_paddr\(13),
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\);

-- Location: LABCELL_X71_Y7_N48
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\ = (y(5) & \y[6]~DUPLICATE_q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000100010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(5),
	datab => \ALT_INV_y[6]~DUPLICATE_q\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\);

-- Location: M10K_X76_Y4_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\,
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9_PORTBDATAOUT_bus\);

-- Location: FF_X71_Y7_N5
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \y[6]~DUPLICATE_q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1));

-- Location: M10K_X76_Y5_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\,
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6_PORTBDATAOUT_bus\);

-- Location: LABCELL_X71_Y5_N15
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\ = ( \VGA_interface|paddr\(13) & ( !\VGA_interface|paddr\(14) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_paddr\(14),
	datae => \VGA_interface|ALT_INV_paddr\(13),
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\);

-- Location: LABCELL_X71_Y7_N42
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\ = (y(5) & !\y[6]~DUPLICATE_q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001000100010001000100010001000100010001000100010001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(5),
	datab => \ALT_INV_y[6]~DUPLICATE_q\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\);

-- Location: M10K_X69_Y4_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\,
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3_PORTBDATAOUT_bus\);

-- Location: LABCELL_X70_Y5_N9
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\ = ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\ & ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1)) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\)))) ) ) ) # ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\ & ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\ & ((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1)) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\)))) ) ) ) # ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\ & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\ & 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))))) ) ) ) # ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~PORTBDATAOUT0\ & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~PORTBDATAOUT0\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~PORTBDATAOUT0\ & ((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~PORTBDATAOUT0\ & 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000000101001000101010111101110111000001010111011110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(0),
	datab => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~PORTBDATAOUT0\,
	datac => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~PORTBDATAOUT0\,
	datad => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(1),
	datae => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~PORTBDATAOUT0\,
	dataf => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~PORTBDATAOUT0\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\);

-- Location: FF_X70_Y5_N17
\dlv[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \dlv[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => dlv(0));

-- Location: FF_X70_Y5_N14
\dlv[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \dlv[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => dlv(1));

-- Location: LABCELL_X70_Y5_N12
\Equal7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal7~0_combout\ = ( !dlv(1) & ( (!dlv(2) & !dlv(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110000000000000000000000000011001100000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_dlv(2),
	datad => ALT_INV_dlv(0),
	datae => ALT_INV_dlv(1),
	combout => \Equal7~0_combout\);

-- Location: LABCELL_X70_Y5_N57
\ulv[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ulv[2]~0_combout\ = ( \SV.update3~q\ & ( \KEY[0]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	dataf => \ALT_INV_SV.update3~q\,
	combout => \ulv[2]~0_combout\);

-- Location: FF_X70_Y5_N8
\ulv[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \ulv[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => ulv(1));

-- Location: FF_X70_Y5_N32
\ulv[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \ulv[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => ulv(0));

-- Location: FF_X70_Y5_N35
\ulv[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \ulv[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => ulv(2));

-- Location: LABCELL_X70_Y5_N33
\Equal8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal8~0_combout\ = ( !ulv(2) & ( (!ulv(1) & !ulv(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000000000000000000011000000110000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_ulv(1),
	datac => ALT_INV_ulv(0),
	datae => ALT_INV_ulv(2),
	combout => \Equal8~0_combout\);

-- Location: FF_X72_Y7_N7
\dir.dl~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector7~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \SV.update10~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.dl~DUPLICATE_q\);

-- Location: MLABCELL_X72_Y7_N57
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = (\dir.dl~DUPLICATE_q\ & (!\Equal9~0_combout\ $ (\Equal8~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100100001001000010010000100100001001000010010000100100001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal9~0_combout\,
	datab => \ALT_INV_Equal8~0_combout\,
	datac => \ALT_INV_dir.dl~DUPLICATE_q\,
	combout => \Selector5~0_combout\);

-- Location: FF_X72_Y7_N10
\dir.ur~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector5~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \SV.update10~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.ur~DUPLICATE_q\);

-- Location: MLABCELL_X72_Y7_N15
\Selector6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector6~1_combout\ = ( \dir.dl~DUPLICATE_q\ & ( (!\Equal7~0_combout\) # ((!\Equal6~0_combout\ & \dir.ur~DUPLICATE_q\)) ) ) # ( !\dir.dl~DUPLICATE_q\ & ( (!\Equal6~0_combout\ & \dir.ur~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010000000001010101011110000111110101111000011111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal6~0_combout\,
	datac => \ALT_INV_Equal7~0_combout\,
	datad => \ALT_INV_dir.ur~DUPLICATE_q\,
	dataf => \ALT_INV_dir.dl~DUPLICATE_q\,
	combout => \Selector6~1_combout\);

-- Location: FF_X72_Y7_N31
\dir.dr\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector6~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \SV.update10~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.dr~q\);

-- Location: MLABCELL_X72_Y7_N21
\Selector6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector6~0_combout\ = ( \dir.ul~q\ & ( !\Equal6~0_combout\ $ (\Equal7~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010011001100110011001100110011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal6~0_combout\,
	datab => \ALT_INV_Equal7~0_combout\,
	dataf => \ALT_INV_dir.ul~q\,
	combout => \Selector6~0_combout\);

-- Location: MLABCELL_X72_Y7_N30
\Selector6~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector6~2_combout\ = ( \Selector6~0_combout\ & ( (\Equal8~0_combout\ & ((!\Equal9~0_combout\) # (\dir.dr~q\))) ) ) # ( !\Selector6~0_combout\ & ( (!\Equal9~0_combout\) # ((\dir.dr~q\ & ((!\Selector6~1_combout\) # (\Equal8~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101011101111101010101110111100001010000011110000101000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal9~0_combout\,
	datab => \ALT_INV_Selector6~1_combout\,
	datac => \ALT_INV_Equal8~0_combout\,
	datad => \ALT_INV_dir.dr~q\,
	dataf => \ALT_INV_Selector6~0_combout\,
	combout => \Selector6~2_combout\);

-- Location: FF_X72_Y7_N32
\dir.dr~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector6~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \SV.update10~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.dr~DUPLICATE_q\);

-- Location: MLABCELL_X72_Y7_N54
\Selector7~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector7~1_combout\ = ( \dir.dr~DUPLICATE_q\ & ( (!\Equal8~0_combout\ & \dir.ul~q\) ) ) # ( !\dir.dr~DUPLICATE_q\ & ( (!\Equal9~0_combout\) # ((!\Equal8~0_combout\ & \dir.ul~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111010101110101011101010111000001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal9~0_combout\,
	datab => \ALT_INV_Equal8~0_combout\,
	datac => \ALT_INV_dir.ul~q\,
	dataf => \ALT_INV_dir.dr~DUPLICATE_q\,
	combout => \Selector7~1_combout\);

-- Location: MLABCELL_X72_Y7_N9
\Selector5~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~1_combout\ = ( \Selector7~1_combout\ & ( (!\Equal6~0_combout\ & (!\Equal7~0_combout\ & (\Selector5~0_combout\))) # (\Equal6~0_combout\ & ((!\Equal7~0_combout\) # ((\dir.ur~q\)))) ) ) # ( !\Selector7~1_combout\ & ( (!\Equal6~0_combout\ & 
-- (!\Equal7~0_combout\ & (\Selector5~0_combout\))) # (\Equal6~0_combout\ & (((!\Equal7~0_combout\ & \Selector5~0_combout\)) # (\dir.ur~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110001011101000011000101110101001100010111010100110001011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal6~0_combout\,
	datab => \ALT_INV_Equal7~0_combout\,
	datac => \ALT_INV_Selector5~0_combout\,
	datad => \ALT_INV_dir.ur~q\,
	dataf => \ALT_INV_Selector7~1_combout\,
	combout => \Selector5~1_combout\);

-- Location: FF_X72_Y7_N11
\dir.ur\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector5~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \SV.update10~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.ur~q\);

-- Location: MLABCELL_X72_Y7_N45
\BALLx[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLx[3]~0_combout\ = ( \dir.dr~DUPLICATE_q\ & ( !\dir.ur~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_dir.ur~q\,
	dataf => \ALT_INV_dir.dr~DUPLICATE_q\,
	combout => \BALLx[3]~0_combout\);

-- Location: FF_X75_Y6_N14
\BALLx[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add12~17_sumout\,
	asdata => \Add7~17_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLx[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BALLx[4]~DUPLICATE_q\);

-- Location: LABCELL_X75_Y6_N45
\Add7~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~21_sumout\ = SUM(( BALLx(5) ) + ( VCC ) + ( \Add7~18\ ))
-- \Add7~22\ = CARRY(( BALLx(5) ) + ( VCC ) + ( \Add7~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_BALLx(5),
	cin => \Add7~18\,
	sumout => \Add7~21_sumout\,
	cout => \Add7~22\);

-- Location: LABCELL_X75_Y6_N48
\Add7~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~25_sumout\ = SUM(( BALLx(6) ) + ( VCC ) + ( \Add7~22\ ))
-- \Add7~26\ = CARRY(( BALLx(6) ) + ( VCC ) + ( \Add7~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_BALLx(6),
	cin => \Add7~22\,
	sumout => \Add7~25_sumout\,
	cout => \Add7~26\);

-- Location: FF_X75_Y6_N19
\BALLx[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add12~25_sumout\,
	asdata => \Add7~25_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLx[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(6));

-- Location: LABCELL_X75_Y6_N21
\Add12~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add12~29_sumout\ = SUM(( BALLx(7) ) + ( GND ) + ( \Add12~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLx(7),
	cin => \Add12~26\,
	sumout => \Add12~29_sumout\);

-- Location: FF_X75_Y6_N23
\BALLx[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add12~29_sumout\,
	asdata => \Add7~29_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLx[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(7));

-- Location: LABCELL_X75_Y6_N51
\Add7~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add7~29_sumout\ = SUM(( BALLx(7) ) + ( VCC ) + ( \Add7~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_BALLx(7),
	cin => \Add7~26\,
	sumout => \Add7~29_sumout\);

-- Location: LABCELL_X68_Y6_N48
\Add10~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add10~25_sumout\ = SUM(( x(7) ) + ( GND ) + ( \Add10~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_x(7),
	cin => \Add10~22\,
	sumout => \Add10~25_sumout\);

-- Location: LABCELL_X75_Y6_N27
\Selector54~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector54~0_combout\ = ( \SV.update5~DUPLICATE_q\ & ( ((BALLx(7) & !\Selector63~0_combout\)) # (\Add10~25_sumout\) ) ) # ( !\SV.update5~DUPLICATE_q\ & ( (BALLx(7) & !\Selector63~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001000100010011110100111101000100010001000100111101001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_BALLx(7),
	datab => \ALT_INV_Selector63~0_combout\,
	datac => \ALT_INV_Add10~25_sumout\,
	datae => \ALT_INV_SV.update5~DUPLICATE_q\,
	combout => \Selector54~0_combout\);

-- Location: LABCELL_X71_Y6_N54
\Selector54~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector54~1_combout\ = ( \Add4~29_sumout\ & ( ((Px(7) & !\x[1]~0_combout\)) # (\x[1]~1_combout\) ) ) # ( !\Add4~29_sumout\ & ( (Px(7) & !\x[1]~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000111111001100110011111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_x[1]~1_combout\,
	datac => ALT_INV_Px(7),
	datad => \ALT_INV_x[1]~0_combout\,
	dataf => \ALT_INV_Add4~29_sumout\,
	combout => \Selector54~1_combout\);

-- Location: LABCELL_X70_Y6_N21
\Add2~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add2~29_sumout\ = SUM(( x(7) ) + ( GND ) + ( \Add2~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(7),
	cin => \Add2~26\,
	sumout => \Add2~29_sumout\);

-- Location: LABCELL_X71_Y6_N18
\Selector54~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector54~2_combout\ = ( \Add2~29_sumout\ & ( \SV.clean1~q\ ) ) # ( !\Add2~29_sumout\ & ( \SV.clean1~q\ & ( (((\Add7~29_sumout\ & \SV.update1~q\)) # (\Selector54~1_combout\)) # (\Selector54~0_combout\) ) ) ) # ( \Add2~29_sumout\ & ( !\SV.clean1~q\ & ( 
-- (((\Add7~29_sumout\ & \SV.update1~q\)) # (\Selector54~1_combout\)) # (\Selector54~0_combout\) ) ) ) # ( !\Add2~29_sumout\ & ( !\SV.clean1~q\ & ( (((\Add7~29_sumout\ & \SV.update1~q\)) # (\Selector54~1_combout\)) # (\Selector54~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111101111111001111110111111100111111011111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add7~29_sumout\,
	datab => \ALT_INV_Selector54~0_combout\,
	datac => \ALT_INV_Selector54~1_combout\,
	datad => \ALT_INV_SV.update1~q\,
	datae => \ALT_INV_Add2~29_sumout\,
	dataf => \ALT_INV_SV.clean1~q\,
	combout => \Selector54~2_combout\);

-- Location: FF_X71_Y6_N19
\x[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector54~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \x[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(7));

-- Location: LABCELL_X75_Y7_N36
\y[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \y[1]~2_combout\ = ( x(6) & ( \SV.clean2~q\ & ( (!x(7)) # ((!\go~q\ & \SV.pdraw1~q\)) ) ) ) # ( !x(6) & ( \SV.clean2~q\ & ( (!x(5)) # ((!x(7)) # ((!\go~q\ & \SV.pdraw1~q\))) ) ) ) # ( x(6) & ( !\SV.clean2~q\ & ( (!\go~q\ & \SV.pdraw1~q\) ) ) ) # ( !x(6) & 
-- ( !\SV.clean2~q\ & ( (!\go~q\ & \SV.pdraw1~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010000000001010101011111100111111101111000011111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_go~q\,
	datab => ALT_INV_x(5),
	datac => ALT_INV_x(7),
	datad => \ALT_INV_SV.pdraw1~q\,
	datae => ALT_INV_x(6),
	dataf => \ALT_INV_SV.clean2~q\,
	combout => \y[1]~2_combout\);

-- Location: LABCELL_X71_Y7_N30
\y[1]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \y[1]~3_combout\ = (!\y[1]~2_combout\ & (((!\WideOr32~0_combout\) # (\SV.update7~q\)) # (\SV.update3~q\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101111100000000110111110000000011011111000000001101111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.update3~q\,
	datab => \ALT_INV_WideOr32~0_combout\,
	datac => \ALT_INV_SV.update7~q\,
	datad => \ALT_INV_y[1]~2_combout\,
	combout => \y[1]~3_combout\);

-- Location: FF_X74_Y7_N13
\y[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector67~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(1));

-- Location: LABCELL_X75_Y7_N3
\Add3~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~13_sumout\ = SUM(( y(1) ) + ( GND ) + ( \Add3~10\ ))
-- \Add3~14\ = CARRY(( y(1) ) + ( GND ) + ( \Add3~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(1),
	cin => \Add3~10\,
	sumout => \Add3~13_sumout\,
	cout => \Add3~14\);

-- Location: LABCELL_X74_Y7_N12
\Selector67~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector67~1_combout\ = ( BALLy(1) & ( (!\Selector63~0_combout\) # (((\y[1]~0_combout\ & \Add3~13_sumout\)) # (\Selector67~0_combout\)) ) ) # ( !BALLy(1) & ( (\Selector63~0_combout\ & (((\y[1]~0_combout\ & \Add3~13_sumout\)) # (\Selector67~0_combout\))) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100010011000000110001001111001111110111111100111111011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[1]~0_combout\,
	datab => \ALT_INV_Selector63~0_combout\,
	datac => \ALT_INV_Selector67~0_combout\,
	datad => \ALT_INV_Add3~13_sumout\,
	dataf => ALT_INV_BALLy(1),
	combout => \Selector67~1_combout\);

-- Location: FF_X74_Y7_N14
\y[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector67~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \y[1]~DUPLICATE_q\);

-- Location: LABCELL_X74_Y7_N33
\Add9~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add9~13_sumout\ = SUM(( !\SV.update3~q\ ) + ( y(2) ) + ( \Add9~10\ ))
-- \Add9~14\ = CARRY(( !\SV.update3~q\ ) + ( y(2) ) + ( \Add9~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000001010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.update3~q\,
	datac => ALT_INV_y(2),
	cin => \Add9~10\,
	sumout => \Add9~13_sumout\,
	cout => \Add9~14\);

-- Location: LABCELL_X73_Y7_N57
\Selector66~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector66~0_combout\ = ( \Add9~13_sumout\ & ( (!\y[1]~1_combout\ & (\Selector62~0_combout\ & !\Add8~17_sumout\)) ) ) # ( !\Add9~13_sumout\ & ( (\Selector62~0_combout\ & ((!\Add8~17_sumout\) # (\y[1]~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100010001001100110001000100100010000000000010001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[1]~1_combout\,
	datab => \ALT_INV_Selector62~0_combout\,
	datad => \ALT_INV_Add8~17_sumout\,
	dataf => \ALT_INV_Add9~13_sumout\,
	combout => \Selector66~0_combout\);

-- Location: LABCELL_X75_Y7_N6
\Add3~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~17_sumout\ = SUM(( \y[2]~DUPLICATE_q\ ) + ( GND ) + ( \Add3~14\ ))
-- \Add3~18\ = CARRY(( \y[2]~DUPLICATE_q\ ) + ( GND ) + ( \Add3~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_y[2]~DUPLICATE_q\,
	cin => \Add3~14\,
	sumout => \Add3~17_sumout\,
	cout => \Add3~18\);

-- Location: LABCELL_X74_Y7_N15
\Selector66~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector66~1_combout\ = ( BALLy(2) & ( (!\Selector63~0_combout\) # ((!\y[1]~0_combout\ & (!\Selector66~0_combout\)) # (\y[1]~0_combout\ & ((\Add3~17_sumout\)))) ) ) # ( !BALLy(2) & ( (\Selector63~0_combout\ & ((!\y[1]~0_combout\ & 
-- (!\Selector66~0_combout\)) # (\y[1]~0_combout\ & ((\Add3~17_sumout\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000110001001000000011000111101100111111011110110011111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[1]~0_combout\,
	datab => \ALT_INV_Selector63~0_combout\,
	datac => \ALT_INV_Selector66~0_combout\,
	datad => \ALT_INV_Add3~17_sumout\,
	dataf => ALT_INV_BALLy(2),
	combout => \Selector66~1_combout\);

-- Location: FF_X74_Y7_N17
\y[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector66~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(2));

-- Location: LABCELL_X74_Y7_N36
\Add9~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add9~17_sumout\ = SUM(( !\SV.update3~q\ ) + ( \y[3]~DUPLICATE_q\ ) + ( \Add9~14\ ))
-- \Add9~18\ = CARRY(( !\SV.update3~q\ ) + ( \y[3]~DUPLICATE_q\ ) + ( \Add9~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000001010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.update3~q\,
	datac => \ALT_INV_y[3]~DUPLICATE_q\,
	cin => \Add9~14\,
	sumout => \Add9~17_sumout\,
	cout => \Add9~18\);

-- Location: LABCELL_X73_Y7_N24
\Selector65~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector65~0_combout\ = ( \Add8~21_sumout\ & ( (\y[1]~1_combout\ & (\Selector62~0_combout\ & !\Add9~17_sumout\)) ) ) # ( !\Add8~21_sumout\ & ( (\Selector62~0_combout\ & ((!\y[1]~1_combout\) # (!\Add9~17_sumout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100100010001100110010001000010001000000000001000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[1]~1_combout\,
	datab => \ALT_INV_Selector62~0_combout\,
	datad => \ALT_INV_Add9~17_sumout\,
	dataf => \ALT_INV_Add8~21_sumout\,
	combout => \Selector65~0_combout\);

-- Location: LABCELL_X75_Y7_N9
\Add3~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~21_sumout\ = SUM(( y(3) ) + ( GND ) + ( \Add3~18\ ))
-- \Add3~22\ = CARRY(( y(3) ) + ( GND ) + ( \Add3~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_y(3),
	cin => \Add3~18\,
	sumout => \Add3~21_sumout\,
	cout => \Add3~22\);

-- Location: LABCELL_X74_Y7_N18
\Selector65~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector65~1_combout\ = ( BALLy(3) & ( (!\Selector63~0_combout\) # ((!\y[1]~0_combout\ & (!\Selector65~0_combout\)) # (\y[1]~0_combout\ & ((\Add3~21_sumout\)))) ) ) # ( !BALLy(3) & ( (\Selector63~0_combout\ & ((!\y[1]~0_combout\ & 
-- (!\Selector65~0_combout\)) # (\y[1]~0_combout\ & ((\Add3~21_sumout\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000001000101010000000100010111101010111011111110101011101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector63~0_combout\,
	datab => \ALT_INV_Selector65~0_combout\,
	datac => \ALT_INV_y[1]~0_combout\,
	datad => \ALT_INV_Add3~21_sumout\,
	dataf => ALT_INV_BALLy(3),
	combout => \Selector65~1_combout\);

-- Location: FF_X74_Y7_N20
\y[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector65~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \y[3]~DUPLICATE_q\);

-- Location: LABCELL_X74_Y7_N39
\Add9~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add9~21_sumout\ = SUM(( \y[4]~DUPLICATE_q\ ) + ( !\SV.update3~q\ ) + ( \Add9~18\ ))
-- \Add9~22\ = CARRY(( \y[4]~DUPLICATE_q\ ) + ( !\SV.update3~q\ ) + ( \Add9~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.update3~q\,
	datad => \ALT_INV_y[4]~DUPLICATE_q\,
	cin => \Add9~18\,
	sumout => \Add9~21_sumout\,
	cout => \Add9~22\);

-- Location: MLABCELL_X72_Y7_N48
\Selector64~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector64~0_combout\ = ( \SV.update1~q\ & ( (!\SV.clean2~q\ & \Add8~25_sumout\) ) ) # ( !\SV.update1~q\ & ( (!\SV.clean2~q\ & \Add9~21_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001100000000001100110000001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SV.clean2~q\,
	datac => \ALT_INV_Add8~25_sumout\,
	datad => \ALT_INV_Add9~21_sumout\,
	dataf => \ALT_INV_SV.update1~q\,
	combout => \Selector64~0_combout\);

-- Location: FF_X75_Y7_N26
\SV.perase1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector33~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.perase1~q\);

-- Location: LABCELL_X75_Y7_N12
\Add3~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~25_sumout\ = SUM(( y(4) ) + ( GND ) + ( \Add3~22\ ))
-- \Add3~26\ = CARRY(( y(4) ) + ( GND ) + ( \Add3~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_y(4),
	cin => \Add3~22\,
	sumout => \Add3~25_sumout\,
	cout => \Add3~26\);

-- Location: LABCELL_X75_Y7_N45
\Selector64~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector64~1_combout\ = ( !\SV.pdraw1~q\ & ( (!\SV.perase1~q\ & ((!\Add3~25_sumout\) # (!\SV.clean2~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010100000101010101010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.perase1~q\,
	datac => \ALT_INV_Add3~25_sumout\,
	datad => \ALT_INV_SV.clean2~q\,
	dataf => \ALT_INV_SV.pdraw1~q\,
	combout => \Selector64~1_combout\);

-- Location: LABCELL_X74_Y7_N21
\Selector64~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector64~2_combout\ = ( \Selector64~1_combout\ & ( (!\Selector63~0_combout\ & ((BALLy(4)))) # (\Selector63~0_combout\ & (\Selector64~0_combout\)) ) ) # ( !\Selector64~1_combout\ & ( (BALLy(4)) # (\Selector63~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111111111010101011111111100000101101011110000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector63~0_combout\,
	datac => \ALT_INV_Selector64~0_combout\,
	datad => ALT_INV_BALLy(4),
	dataf => \ALT_INV_Selector64~1_combout\,
	combout => \Selector64~2_combout\);

-- Location: FF_X74_Y7_N23
\y[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector64~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \y[4]~DUPLICATE_q\);

-- Location: LABCELL_X74_Y7_N57
\Selector31~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector31~0_combout\ = ( \y[3]~DUPLICATE_q\ & ( (\y[4]~DUPLICATE_q\ & (y(5) & y(6))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[4]~DUPLICATE_q\,
	datac => ALT_INV_y(5),
	datad => ALT_INV_y(6),
	dataf => \ALT_INV_y[3]~DUPLICATE_q\,
	combout => \Selector31~0_combout\);

-- Location: LABCELL_X70_Y6_N51
\LessThan4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~0_combout\ = ( !x(6) & ( !x(5) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_x(5),
	dataf => ALT_INV_x(6),
	combout => \LessThan4~0_combout\);

-- Location: LABCELL_X75_Y7_N30
\Selector27~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector27~0_combout\ = ( \SV.clean2~q\ & ( (!\LessThan4~0_combout\ & (x(7) & ((!\SV.clean3~q\) # (\Selector31~0_combout\)))) ) ) # ( !\SV.clean2~q\ & ( (!\SV.clean3~q\) # (\Selector31~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011101110111011101110111011101100000000101100000000000010110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.clean3~q\,
	datab => \ALT_INV_Selector31~0_combout\,
	datac => \ALT_INV_LessThan4~0_combout\,
	datad => ALT_INV_x(7),
	dataf => \ALT_INV_SV.clean2~q\,
	combout => \Selector27~0_combout\);

-- Location: FF_X75_Y7_N32
\SV.clean0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector27~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.clean0~q\);

-- Location: LABCELL_X77_Y6_N48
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

-- Location: FF_X77_Y6_N50
\SV.clean1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \SV.clean1~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.clean1~q\);

-- Location: FF_X73_Y8_N8
\SV.clean2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.clean1~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.clean2~q\);

-- Location: LABCELL_X73_Y8_N42
\Selector23~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector23~0_combout\ = ( !\SV.bupdate~q\ & ( \mem_wr~q\ & ( (!\SV.update1~q\ & (!\SV.clean2~q\ & (!\SV.sync1~q\ & !\SV.perase1~DUPLICATE_q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.update1~q\,
	datab => \ALT_INV_SV.clean2~q\,
	datac => \ALT_INV_SV.sync1~q\,
	datad => \ALT_INV_SV.perase1~DUPLICATE_q\,
	datae => \ALT_INV_SV.bupdate~q\,
	dataf => \ALT_INV_mem_wr~q\,
	combout => \Selector23~0_combout\);

-- Location: LABCELL_X73_Y8_N54
\Selector23~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector23~1_combout\ = ( \go~q\ & ( \mem_wr~q\ & ( (!\SV.pdraw1~q\ & (!\Selector23~0_combout\ & (\Selector63~0_combout\ & \SV.clean0~q\))) ) ) ) # ( !\go~q\ & ( \mem_wr~q\ & ( (!\SV.pdraw1~q\ & (!\Selector23~0_combout\ & (\Selector63~0_combout\ & 
-- \SV.clean0~q\))) ) ) ) # ( \go~q\ & ( !\mem_wr~q\ & ( (!\SV.pdraw1~q\ & (!\Selector23~0_combout\ & (\Selector63~0_combout\ & \SV.clean0~q\))) ) ) ) # ( !\go~q\ & ( !\mem_wr~q\ & ( (!\Selector23~0_combout\ & (\Selector63~0_combout\ & \SV.clean0~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001100000000000000100000000000000010000000000000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.pdraw1~q\,
	datab => \ALT_INV_Selector23~0_combout\,
	datac => \ALT_INV_Selector63~0_combout\,
	datad => \ALT_INV_SV.clean0~q\,
	datae => \ALT_INV_go~q\,
	dataf => \ALT_INV_mem_wr~q\,
	combout => \Selector23~1_combout\);

-- Location: LABCELL_X77_Y6_N30
\Selector23~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector23~2_combout\ = ( \SV.perase1~DUPLICATE_q\ & ( (!\Selector23~1_combout\) # ((\main~0_combout\) # (\main~1_combout\)) ) ) # ( !\SV.perase1~DUPLICATE_q\ & ( !\Selector23~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101111111011111110101010101010101011111110111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector23~1_combout\,
	datab => \ALT_INV_main~1_combout\,
	datac => \ALT_INV_main~0_combout\,
	datae => \ALT_INV_SV.perase1~DUPLICATE_q\,
	combout => \Selector23~2_combout\);

-- Location: FF_X77_Y6_N31
mem_wr : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector23~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \mem_wr~q\);

-- Location: LABCELL_X71_Y7_N9
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2) = ( \mem_wr~q\ & ( (y(5) & !\y[6]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000100010001000100010001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(5),
	datab => \ALT_INV_y[6]~DUPLICATE_q\,
	dataf => \ALT_INV_mem_wr~q\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2));

-- Location: LABCELL_X73_Y8_N0
\Selector24~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector24~0_combout\ = ( !\SV.pdraw1~q\ & ( ((mem_in(2) & (\SV.clean0~q\ & (!\SV.perase1~DUPLICATE_q\ & !\SV.erase1~q\)))) # (\SV.draw1~q\) ) ) # ( \SV.pdraw1~q\ & ( (((mem_in(2) & (!\go~q\))) # (\SV.draw1~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0001000011111111010100001111111100000000111111110101000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_mem_in(2),
	datab => \ALT_INV_SV.clean0~q\,
	datac => \ALT_INV_go~q\,
	datad => \ALT_INV_SV.draw1~q\,
	datae => \ALT_INV_SV.pdraw1~q\,
	dataf => \ALT_INV_SV.erase1~q\,
	datag => \ALT_INV_SV.perase1~DUPLICATE_q\,
	combout => \Selector24~0_combout\);

-- Location: FF_X73_Y8_N2
\mem_in[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector24~0_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mem_in(2));

-- Location: M10K_X69_Y7_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\,
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5_PORTBDATAOUT_bus\);

-- Location: M10K_X69_Y6_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\,
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8_PORTBDATAOUT_bus\);

-- Location: M10K_X76_Y6_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\,
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11_PORTBDATAOUT_bus\);

-- Location: M10K_X76_Y7_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2),
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2_PORTBDATAOUT_bus\);

-- Location: LABCELL_X70_Y5_N51
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\ = ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\)) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- ((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\))) ) ) ) # ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0)) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\) ) ) ) # ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~PORTBDATAOUT0\)) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- ((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~PORTBDATAOUT0\))) ) ) ) # ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~PORTBDATAOUT0\ & ( (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~PORTBDATAOUT0\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000010100101111110111011101110110000101001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(0),
	datab => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~PORTBDATAOUT0\,
	datac => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~PORTBDATAOUT0\,
	datad => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~PORTBDATAOUT0\,
	datae => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(1),
	dataf => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~PORTBDATAOUT0\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\);

-- Location: LABCELL_X70_Y5_N45
\drv[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \drv[2]~0_combout\ = (\KEY[0]~input_o\ & \SV.update7~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100000000010101010000000001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datad => \ALT_INV_SV.update7~q\,
	combout => \drv[2]~0_combout\);

-- Location: FF_X71_Y5_N53
\drv[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \drv[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => drv(2));

-- Location: FF_X71_Y5_N38
\drv[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \drv[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => drv(1));

-- Location: FF_X71_Y5_N14
\drv[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \drv[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => drv(0));

-- Location: LABCELL_X71_Y5_N36
\Equal9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal9~0_combout\ = ( !drv(0) & ( (!drv(2) & !drv(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_drv(2),
	datad => ALT_INV_drv(1),
	dataf => ALT_INV_drv(0),
	combout => \Equal9~0_combout\);

-- Location: MLABCELL_X72_Y7_N18
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = ( !\dir.dr~DUPLICATE_q\ & ( !\Equal6~0_combout\ $ (\Equal7~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001100110011001100110011001100100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal6~0_combout\,
	datab => \ALT_INV_Equal7~0_combout\,
	dataf => \ALT_INV_dir.dr~DUPLICATE_q\,
	combout => \Selector4~0_combout\);

-- Location: MLABCELL_X72_Y7_N33
\Selector4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~1_combout\ = ( \Selector4~0_combout\ & ( (!\Equal9~0_combout\) # ((\Equal8~0_combout\ & \dir.ul~q\)) ) ) # ( !\Selector4~0_combout\ & ( (\Equal8~0_combout\ & (((!\Equal9~0_combout\ & \Selector6~1_combout\)) # (\dir.ul~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000001111000000100000111110101010101011111010101010101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal9~0_combout\,
	datab => \ALT_INV_Selector6~1_combout\,
	datac => \ALT_INV_Equal8~0_combout\,
	datad => \ALT_INV_dir.ul~q\,
	dataf => \ALT_INV_Selector4~0_combout\,
	combout => \Selector4~1_combout\);

-- Location: FF_X72_Y7_N34
\dir.ul\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector4~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \SV.update10~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.ul~q\);

-- Location: LABCELL_X75_Y6_N0
\Add12~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add12~1_sumout\ = SUM(( !BALLx(0) ) + ( VCC ) + ( !VCC ))
-- \Add12~2\ = CARRY(( !BALLx(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_BALLx(0),
	cin => GND,
	sumout => \Add12~1_sumout\,
	cout => \Add12~2\);

-- Location: LABCELL_X75_Y6_N54
\Selector15~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector15~0_combout\ = ( \dir.dl~DUPLICATE_q\ & ( (!\Add7~1_sumout\ & ((!\Add12~1_sumout\) # (\BALLx[3]~0_combout\))) ) ) # ( !\dir.dl~DUPLICATE_q\ & ( (!\dir.ul~q\ & (((!\Add12~1_sumout\) # (\BALLx[3]~0_combout\)))) # (\dir.ul~q\ & (!\Add7~1_sumout\ & 
-- ((!\Add12~1_sumout\) # (\BALLx[3]~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110000011101110111000001110111011000000110011001100000011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ul~q\,
	datab => \ALT_INV_Add7~1_sumout\,
	datac => \ALT_INV_Add12~1_sumout\,
	datad => \ALT_INV_BALLx[3]~0_combout\,
	dataf => \ALT_INV_dir.dl~DUPLICATE_q\,
	combout => \Selector15~0_combout\);

-- Location: FF_X75_Y6_N56
\BALLx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector15~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(0));

-- Location: LABCELL_X75_Y6_N3
\Add12~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add12~5_sumout\ = SUM(( BALLx(1) ) + ( GND ) + ( \Add12~2\ ))
-- \Add12~6\ = CARRY(( BALLx(1) ) + ( GND ) + ( \Add12~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLx(1),
	cin => \Add12~2\,
	sumout => \Add12~5_sumout\,
	cout => \Add12~6\);

-- Location: FF_X75_Y6_N5
\BALLx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add12~5_sumout\,
	asdata => \Add7~5_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLx[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(1));

-- Location: LABCELL_X75_Y6_N6
\Add12~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add12~9_sumout\ = SUM(( BALLx(2) ) + ( GND ) + ( \Add12~6\ ))
-- \Add12~10\ = CARRY(( BALLx(2) ) + ( GND ) + ( \Add12~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLx(2),
	cin => \Add12~6\,
	sumout => \Add12~9_sumout\,
	cout => \Add12~10\);

-- Location: FF_X75_Y6_N8
\BALLx[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add12~9_sumout\,
	asdata => \Add7~9_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLx[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(2));

-- Location: LABCELL_X75_Y6_N9
\Add12~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add12~13_sumout\ = SUM(( BALLx(3) ) + ( GND ) + ( \Add12~10\ ))
-- \Add12~14\ = CARRY(( BALLx(3) ) + ( GND ) + ( \Add12~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLx(3),
	cin => \Add12~10\,
	sumout => \Add12~13_sumout\,
	cout => \Add12~14\);

-- Location: FF_X75_Y6_N11
\BALLx[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add12~13_sumout\,
	asdata => \Add7~13_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLx[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(3));

-- Location: LABCELL_X75_Y6_N12
\Add12~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add12~17_sumout\ = SUM(( BALLx(4) ) + ( GND ) + ( \Add12~14\ ))
-- \Add12~18\ = CARRY(( BALLx(4) ) + ( GND ) + ( \Add12~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLx(4),
	cin => \Add12~14\,
	sumout => \Add12~17_sumout\,
	cout => \Add12~18\);

-- Location: FF_X75_Y6_N13
\BALLx[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add12~17_sumout\,
	asdata => \Add7~17_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLx[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(4));

-- Location: FF_X75_Y6_N16
\BALLx[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add12~21_sumout\,
	asdata => \Add7~21_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLx[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLx(5));

-- Location: LABCELL_X71_Y6_N51
\Selector56~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector56~0_combout\ = (\Add4~21_sumout\ & \x[1]~1_combout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010100000101000001010000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add4~21_sumout\,
	datac => \ALT_INV_x[1]~1_combout\,
	combout => \Selector56~0_combout\);

-- Location: LABCELL_X71_Y6_N0
\Selector56~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector56~1_combout\ = ( \SV.update5~q\ & ( \Px[5]~DUPLICATE_q\ & ( (\x[1]~0_combout\ & (!\Add10~17_sumout\ & ((!BALLx(5)) # (\Selector63~0_combout\)))) ) ) ) # ( !\SV.update5~q\ & ( \Px[5]~DUPLICATE_q\ & ( (\x[1]~0_combout\ & ((!BALLx(5)) # 
-- (\Selector63~0_combout\))) ) ) ) # ( \SV.update5~q\ & ( !\Px[5]~DUPLICATE_q\ & ( (!\Add10~17_sumout\ & ((!BALLx(5)) # (\Selector63~0_combout\))) ) ) ) # ( !\SV.update5~q\ & ( !\Px[5]~DUPLICATE_q\ & ( (!BALLx(5)) # (\Selector63~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111101010101111100000101000000110011000100010011000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector63~0_combout\,
	datab => \ALT_INV_x[1]~0_combout\,
	datac => \ALT_INV_Add10~17_sumout\,
	datad => ALT_INV_BALLx(5),
	datae => \ALT_INV_SV.update5~q\,
	dataf => \ALT_INV_Px[5]~DUPLICATE_q\,
	combout => \Selector56~1_combout\);

-- Location: LABCELL_X71_Y6_N6
\Selector56~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector56~2_combout\ = ( \Selector56~1_combout\ & ( \SV.clean1~q\ & ( (((\Add7~21_sumout\ & \SV.update1~q\)) # (\Selector56~0_combout\)) # (\Add2~21_sumout\) ) ) ) # ( !\Selector56~1_combout\ & ( \SV.clean1~q\ ) ) # ( \Selector56~1_combout\ & ( 
-- !\SV.clean1~q\ & ( ((\Add7~21_sumout\ & \SV.update1~q\)) # (\Selector56~0_combout\) ) ) ) # ( !\Selector56~1_combout\ & ( !\SV.clean1~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000011110101111111111111111111110011111101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add7~21_sumout\,
	datab => \ALT_INV_Add2~21_sumout\,
	datac => \ALT_INV_Selector56~0_combout\,
	datad => \ALT_INV_SV.update1~q\,
	datae => \ALT_INV_Selector56~1_combout\,
	dataf => \ALT_INV_SV.clean1~q\,
	combout => \Selector56~2_combout\);

-- Location: FF_X71_Y6_N7
\x[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector56~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \x[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => x(5));

-- Location: LABCELL_X75_Y7_N48
\Selector30~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector30~0_combout\ = ( \SV.clean2~q\ & ( (x(7) & ((x(6)) # (x(5)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000011000011110000001100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_x(5),
	datac => ALT_INV_x(7),
	datad => ALT_INV_x(6),
	dataf => \ALT_INV_SV.clean2~q\,
	combout => \Selector30~0_combout\);

-- Location: FF_X75_Y7_N50
\SV.clean3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector30~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.clean3~q\);

-- Location: MLABCELL_X84_Y21_N0
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( \display_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add1~26\ = CARRY(( \display_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[0]~q\,
	cin => GND,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: FF_X84_Y21_N2
\display_clock:loopcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~25_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[0]~q\);

-- Location: MLABCELL_X84_Y21_N3
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( \display_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~30\ = CARRY(( \display_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[1]~q\,
	cin => \Add1~26\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: FF_X84_Y21_N5
\display_clock:loopcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~29_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[1]~q\);

-- Location: MLABCELL_X84_Y21_N6
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( \display_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~10\ = CARRY(( \display_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[2]~q\,
	cin => \Add1~30\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: FF_X84_Y21_N8
\display_clock:loopcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~9_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[2]~q\);

-- Location: MLABCELL_X84_Y21_N9
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( \display_clock:loopcount[3]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~22\ = CARRY(( \display_clock:loopcount[3]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[3]~DUPLICATE_q\,
	cin => \Add1~10\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: FF_X84_Y21_N11
\display_clock:loopcount[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~21_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[3]~DUPLICATE_q\);

-- Location: MLABCELL_X84_Y21_N12
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( \display_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~18\ = CARRY(( \display_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[4]~q\,
	cin => \Add1~22\,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: FF_X84_Y21_N14
\display_clock:loopcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~17_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[4]~q\);

-- Location: MLABCELL_X84_Y21_N15
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( \display_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~14\ = CARRY(( \display_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[5]~q\,
	cin => \Add1~18\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\);

-- Location: FF_X84_Y21_N17
\display_clock:loopcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~13_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[5]~q\);

-- Location: MLABCELL_X84_Y21_N18
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( \display_clock:loopcount[6]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~14\ ))
-- \Add1~34\ = CARRY(( \display_clock:loopcount[6]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[6]~DUPLICATE_q\,
	cin => \Add1~14\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: FF_X84_Y21_N20
\display_clock:loopcount[6]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[6]~DUPLICATE_q\);

-- Location: MLABCELL_X84_Y21_N21
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( \display_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~38\ = CARRY(( \display_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[7]~q\,
	cin => \Add1~34\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: FF_X84_Y21_N22
\display_clock:loopcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~37_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[7]~q\);

-- Location: FF_X84_Y21_N19
\display_clock:loopcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[6]~q\);

-- Location: LABCELL_X85_Y21_N3
\LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = ( !\display_clock:loopcount[6]~q\ & ( !\display_clock:loopcount[7]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[7]~q\,
	dataf => \ALT_INV_display_clock:loopcount[6]~q\,
	combout => \LessThan0~1_combout\);

-- Location: FF_X84_Y21_N26
\display_clock:loopcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[8]~q\);

-- Location: MLABCELL_X84_Y21_N24
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( \display_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~6\ = CARRY(( \display_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[8]~q\,
	cin => \Add1~38\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: FF_X84_Y21_N25
\display_clock:loopcount[8]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[8]~DUPLICATE_q\);

-- Location: MLABCELL_X84_Y21_N27
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( \display_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add1~6\ ))
-- \Add1~2\ = CARRY(( \display_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[9]~q\,
	cin => \Add1~6\,
	sumout => \Add1~1_sumout\,
	cout => \Add1~2\);

-- Location: FF_X84_Y21_N28
\display_clock:loopcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~1_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[9]~q\);

-- Location: MLABCELL_X84_Y21_N30
\Add1~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~45_sumout\ = SUM(( \display_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add1~2\ ))
-- \Add1~46\ = CARRY(( \display_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[10]~q\,
	cin => \Add1~2\,
	sumout => \Add1~45_sumout\,
	cout => \Add1~46\);

-- Location: FF_X84_Y21_N31
\display_clock:loopcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~45_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[10]~q\);

-- Location: MLABCELL_X84_Y21_N33
\Add1~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~41_sumout\ = SUM(( \display_clock:loopcount[11]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~46\ ))
-- \Add1~42\ = CARRY(( \display_clock:loopcount[11]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\,
	cin => \Add1~46\,
	sumout => \Add1~41_sumout\,
	cout => \Add1~42\);

-- Location: FF_X84_Y21_N35
\display_clock:loopcount[11]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~41_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[11]~DUPLICATE_q\);

-- Location: MLABCELL_X84_Y21_N36
\Add1~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~61_sumout\ = SUM(( \display_clock:loopcount[12]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~42\ ))
-- \Add1~62\ = CARRY(( \display_clock:loopcount[12]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[12]~DUPLICATE_q\,
	cin => \Add1~42\,
	sumout => \Add1~61_sumout\,
	cout => \Add1~62\);

-- Location: FF_X84_Y21_N38
\display_clock:loopcount[12]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~61_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[12]~DUPLICATE_q\);

-- Location: MLABCELL_X84_Y21_N39
\Add1~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~57_sumout\ = SUM(( \display_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add1~62\ ))
-- \Add1~58\ = CARRY(( \display_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add1~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[13]~q\,
	cin => \Add1~62\,
	sumout => \Add1~57_sumout\,
	cout => \Add1~58\);

-- Location: FF_X84_Y21_N40
\display_clock:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~57_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[13]~q\);

-- Location: MLABCELL_X84_Y21_N42
\Add1~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~53_sumout\ = SUM(( \display_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add1~58\ ))
-- \Add1~54\ = CARRY(( \display_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add1~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[14]~q\,
	cin => \Add1~58\,
	sumout => \Add1~53_sumout\,
	cout => \Add1~54\);

-- Location: FF_X84_Y21_N43
\display_clock:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~53_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[14]~q\);

-- Location: FF_X84_Y21_N47
\display_clock:loopcount[15]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~49_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[15]~DUPLICATE_q\);

-- Location: MLABCELL_X84_Y21_N45
\Add1~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~49_sumout\ = SUM(( \display_clock:loopcount[15]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~54\ ))
-- \Add1~50\ = CARRY(( \display_clock:loopcount[15]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[15]~DUPLICATE_q\,
	cin => \Add1~54\,
	sumout => \Add1~49_sumout\,
	cout => \Add1~50\);

-- Location: FF_X84_Y21_N46
\display_clock:loopcount[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~49_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[15]~q\);

-- Location: FF_X84_Y21_N37
\display_clock:loopcount[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~61_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[12]~q\);

-- Location: LABCELL_X85_Y21_N39
\LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = ( !\display_clock:loopcount[12]~q\ & ( (!\display_clock:loopcount[13]~q\ & (!\display_clock:loopcount[14]~q\ & !\display_clock:loopcount[15]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[13]~q\,
	datac => \ALT_INV_display_clock:loopcount[14]~q\,
	datad => \ALT_INV_display_clock:loopcount[15]~q\,
	dataf => \ALT_INV_display_clock:loopcount[12]~q\,
	combout => \LessThan0~3_combout\);

-- Location: FF_X84_Y21_N34
\display_clock:loopcount[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~41_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[11]~q\);

-- Location: LABCELL_X85_Y21_N0
\LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = ( \display_clock:loopcount[10]~q\ & ( \display_clock:loopcount[11]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[11]~q\,
	dataf => \ALT_INV_display_clock:loopcount[10]~q\,
	combout => \LessThan0~2_combout\);

-- Location: FF_X84_Y21_N10
\display_clock:loopcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~21_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[3]~q\);

-- Location: MLABCELL_X84_Y21_N54
\LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ( \display_clock:loopcount[0]~q\ & ( \display_clock:loopcount[2]~q\ & ( (\display_clock:loopcount[3]~q\ & (\display_clock:loopcount[5]~q\ & (\display_clock:loopcount[1]~q\ & \display_clock:loopcount[4]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[3]~q\,
	datab => \ALT_INV_display_clock:loopcount[5]~q\,
	datac => \ALT_INV_display_clock:loopcount[1]~q\,
	datad => \ALT_INV_display_clock:loopcount[4]~q\,
	datae => \ALT_INV_display_clock:loopcount[0]~q\,
	dataf => \ALT_INV_display_clock:loopcount[2]~q\,
	combout => \LessThan0~0_combout\);

-- Location: LABCELL_X85_Y21_N12
\LessThan0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~4_combout\ = ( \LessThan0~2_combout\ & ( \LessThan0~0_combout\ & ( (!\display_clock:loopcount[8]~DUPLICATE_q\ & (!\display_clock:loopcount[9]~q\ & \LessThan0~3_combout\)) ) ) ) # ( !\LessThan0~2_combout\ & ( \LessThan0~0_combout\ & ( 
-- \LessThan0~3_combout\ ) ) ) # ( \LessThan0~2_combout\ & ( !\LessThan0~0_combout\ & ( (!\display_clock:loopcount[9]~q\ & (\LessThan0~3_combout\ & ((!\display_clock:loopcount[8]~DUPLICATE_q\) # (\LessThan0~1_combout\)))) ) ) ) # ( !\LessThan0~2_combout\ & ( 
-- !\LessThan0~0_combout\ & ( \LessThan0~3_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001101000000000000111111110000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~1_combout\,
	datab => \ALT_INV_display_clock:loopcount[8]~DUPLICATE_q\,
	datac => \ALT_INV_display_clock:loopcount[9]~q\,
	datad => \ALT_INV_LessThan0~3_combout\,
	datae => \ALT_INV_LessThan0~2_combout\,
	dataf => \ALT_INV_LessThan0~0_combout\,
	combout => \LessThan0~4_combout\);

-- Location: LABCELL_X85_Y21_N24
\LessThan0~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~6_combout\ = ( \LessThan0~5_combout\ & ( !\LessThan0~4_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_LessThan0~5_combout\,
	dataf => \ALT_INV_LessThan0~4_combout\,
	combout => \LessThan0~6_combout\);

-- Location: FF_X84_Y21_N50
\display_clock:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~69_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[16]~q\);

-- Location: MLABCELL_X84_Y21_N48
\Add1~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~69_sumout\ = SUM(( \display_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add1~50\ ))
-- \Add1~70\ = CARRY(( \display_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add1~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[16]~q\,
	cin => \Add1~50\,
	sumout => \Add1~69_sumout\,
	cout => \Add1~70\);

-- Location: FF_X84_Y21_N49
\display_clock:loopcount[16]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~69_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[16]~DUPLICATE_q\);

-- Location: MLABCELL_X84_Y21_N51
\Add1~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~65_sumout\ = SUM(( \display_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add1~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[17]~q\,
	cin => \Add1~70\,
	sumout => \Add1~65_sumout\);

-- Location: FF_X84_Y21_N52
\display_clock:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~65_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[17]~q\);

-- Location: LABCELL_X85_Y21_N36
\LessThan0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~5_combout\ = (\display_clock:loopcount[16]~DUPLICATE_q\ & \display_clock:loopcount[17]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001100000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[16]~DUPLICATE_q\,
	datac => \ALT_INV_display_clock:loopcount[17]~q\,
	combout => \LessThan0~5_combout\);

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

-- Location: LABCELL_X85_Y21_N45
\switchcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~2_combout\ = ( \display_clock:switchcount[1]~q\ & ( \display_clock:switchcount[3]~q\ & ( (\LessThan1~0_combout\ & (\SW[3]~input_o\ & !\display_clock:switchcount[0]~q\)) ) ) ) # ( !\display_clock:switchcount[1]~q\ & ( 
-- \display_clock:switchcount[3]~q\ & ( (\LessThan1~0_combout\ & (\SW[3]~input_o\ & \display_clock:switchcount[0]~q\)) ) ) ) # ( \display_clock:switchcount[1]~q\ & ( !\display_clock:switchcount[3]~q\ & ( (!\display_clock:switchcount[0]~q\ & 
-- ((\SW[3]~input_o\) # (\LessThan1~0_combout\))) ) ) ) # ( !\display_clock:switchcount[1]~q\ & ( !\display_clock:switchcount[3]~q\ & ( (\display_clock:switchcount[0]~q\ & ((\SW[3]~input_o\) # (\LessThan1~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001011111010111110000000000000000000001010000010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~0_combout\,
	datac => \ALT_INV_SW[3]~input_o\,
	datad => \ALT_INV_display_clock:switchcount[0]~q\,
	datae => \ALT_INV_display_clock:switchcount[1]~q\,
	dataf => \ALT_INV_display_clock:switchcount[3]~q\,
	combout => \switchcount~2_combout\);

-- Location: FF_X85_Y21_N47
\display_clock:switchcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[1]~q\);

-- Location: LABCELL_X85_Y21_N51
\Add0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = ( \display_clock:switchcount[1]~q\ & ( \display_clock:switchcount[0]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:switchcount[0]~q\,
	datae => \ALT_INV_display_clock:switchcount[1]~q\,
	combout => \Add0~0_combout\);

-- Location: LABCELL_X85_Y21_N6
\switchcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~1_combout\ = ( \display_clock:switchcount[3]~q\ & ( (\LessThan1~0_combout\ & (\SW[3]~input_o\ & (!\Add0~0_combout\ $ (!\display_clock:switchcount[2]~q\)))) ) ) # ( !\display_clock:switchcount[3]~q\ & ( (!\LessThan1~0_combout\ & 
-- (\SW[3]~input_o\ & (!\Add0~0_combout\ $ (!\display_clock:switchcount[2]~q\)))) # (\LessThan1~0_combout\ & ((!\Add0~0_combout\ $ (!\display_clock:switchcount[2]~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000011101110000000001110111000000000001000100000000000100010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~0_combout\,
	datab => \ALT_INV_SW[3]~input_o\,
	datac => \ALT_INV_Add0~0_combout\,
	datad => \ALT_INV_display_clock:switchcount[2]~q\,
	dataf => \ALT_INV_display_clock:switchcount[3]~q\,
	combout => \switchcount~1_combout\);

-- Location: FF_X85_Y21_N8
\display_clock:switchcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[2]~q\);

-- Location: LABCELL_X85_Y21_N9
\switchcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~0_combout\ = ( \Add0~0_combout\ & ( (!\display_clock:switchcount[2]~q\ & (\LessThan1~0_combout\ & (\SW[3]~input_o\ & \display_clock:switchcount[3]~q\))) # (\display_clock:switchcount[2]~q\ & (!\display_clock:switchcount[3]~q\ & 
-- ((\SW[3]~input_o\) # (\LessThan1~0_combout\)))) ) ) # ( !\Add0~0_combout\ & ( (\LessThan1~0_combout\ & (\SW[3]~input_o\ & \display_clock:switchcount[3]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010001000000000001000100000111000100000000011100010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~0_combout\,
	datab => \ALT_INV_SW[3]~input_o\,
	datac => \ALT_INV_display_clock:switchcount[2]~q\,
	datad => \ALT_INV_display_clock:switchcount[3]~q\,
	dataf => \ALT_INV_Add0~0_combout\,
	combout => \switchcount~0_combout\);

-- Location: FF_X85_Y21_N11
\display_clock:switchcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[3]~q\);

-- Location: LABCELL_X85_Y21_N18
\switchcount~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~3_combout\ = ( !\display_clock:switchcount[0]~q\ & ( \display_clock:switchcount[3]~q\ & ( (\SW[3]~input_o\ & \LessThan1~0_combout\) ) ) ) # ( !\display_clock:switchcount[0]~q\ & ( !\display_clock:switchcount[3]~q\ & ( (\LessThan1~0_combout\) 
-- # (\SW[3]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111100111111000000000000000000000011000000110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW[3]~input_o\,
	datac => \ALT_INV_LessThan1~0_combout\,
	datae => \ALT_INV_display_clock:switchcount[0]~q\,
	dataf => \ALT_INV_display_clock:switchcount[3]~q\,
	combout => \switchcount~3_combout\);

-- Location: FF_X85_Y21_N20
\display_clock:switchcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[0]~q\);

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

-- Location: LABCELL_X85_Y21_N54
\LessThan1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = ( \display_clock:switchcount[1]~q\ & ( \display_clock:switchcount[2]~q\ & ( (\SW[2]~input_o\ & (!\display_clock:switchcount[0]~q\ & (\SW[0]~input_o\ & \SW[1]~input_o\))) ) ) ) # ( !\display_clock:switchcount[1]~q\ & ( 
-- \display_clock:switchcount[2]~q\ & ( (\SW[2]~input_o\ & (((!\display_clock:switchcount[0]~q\ & \SW[0]~input_o\)) # (\SW[1]~input_o\))) ) ) ) # ( \display_clock:switchcount[1]~q\ & ( !\display_clock:switchcount[2]~q\ & ( ((!\display_clock:switchcount[0]~q\ 
-- & (\SW[0]~input_o\ & \SW[1]~input_o\))) # (\SW[2]~input_o\) ) ) ) # ( !\display_clock:switchcount[1]~q\ & ( !\display_clock:switchcount[2]~q\ & ( (((!\display_clock:switchcount[0]~q\ & \SW[0]~input_o\)) # (\SW[1]~input_o\)) # (\SW[2]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101110111111111010101010101110100000100010101010000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[2]~input_o\,
	datab => \ALT_INV_display_clock:switchcount[0]~q\,
	datac => \ALT_INV_SW[0]~input_o\,
	datad => \ALT_INV_SW[1]~input_o\,
	datae => \ALT_INV_display_clock:switchcount[1]~q\,
	dataf => \ALT_INV_display_clock:switchcount[2]~q\,
	combout => \LessThan1~0_combout\);

-- Location: LABCELL_X85_Y21_N30
\slow_clock~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \slow_clock~0_combout\ = ( \slow_clock~q\ & ( \display_clock:switchcount[3]~q\ & ( (!\LessThan0~5_combout\) # (((\SW[3]~input_o\ & \LessThan1~0_combout\)) # (\LessThan0~4_combout\)) ) ) ) # ( !\slow_clock~q\ & ( \display_clock:switchcount[3]~q\ & ( 
-- (\LessThan0~5_combout\ & (!\LessThan0~4_combout\ & ((!\SW[3]~input_o\) # (!\LessThan1~0_combout\)))) ) ) ) # ( \slow_clock~q\ & ( !\display_clock:switchcount[3]~q\ & ( (!\LessThan0~5_combout\) # (((\LessThan0~4_combout\) # (\LessThan1~0_combout\)) # 
-- (\SW[3]~input_o\)) ) ) ) # ( !\slow_clock~q\ & ( !\display_clock:switchcount[3]~q\ & ( (\LessThan0~5_combout\ & (!\SW[3]~input_o\ & (!\LessThan1~0_combout\ & !\LessThan0~4_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000000000000101111111111111101010100000000001010101111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~5_combout\,
	datab => \ALT_INV_SW[3]~input_o\,
	datac => \ALT_INV_LessThan1~0_combout\,
	datad => \ALT_INV_LessThan0~4_combout\,
	datae => \ALT_INV_slow_clock~q\,
	dataf => \ALT_INV_display_clock:switchcount[3]~q\,
	combout => \slow_clock~0_combout\);

-- Location: FF_X85_Y21_N32
slow_clock : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \slow_clock~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \slow_clock~q\);

-- Location: FF_X75_Y7_N22
\SV.draw2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.draw1~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.draw2~q\);

-- Location: LABCELL_X75_Y7_N33
\Selector31~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector31~1_combout\ = ( \SV.draw2~q\ ) # ( !\SV.draw2~q\ & ( (!\SV.clean3~q\ & (((\slow_clock~q\ & \SV.sync1~q\)))) # (\SV.clean3~q\ & (((\slow_clock~q\ & \SV.sync1~q\)) # (\Selector31~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100011111000100010001111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.clean3~q\,
	datab => \ALT_INV_Selector31~0_combout\,
	datac => \ALT_INV_slow_clock~q\,
	datad => \ALT_INV_SV.sync1~q\,
	dataf => \ALT_INV_SV.draw2~q\,
	combout => \Selector31~1_combout\);

-- Location: FF_X75_Y7_N34
\SV.sync1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector31~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.sync1~q\);

-- Location: LABCELL_X77_Y7_N3
\Selector32~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector32~0_combout\ = ( \SV.sync2~q\ & ( !\slow_clock~q\ ) ) # ( !\SV.sync2~q\ & ( !\slow_clock~q\ & ( \SV.sync1~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.sync1~q\,
	datae => \ALT_INV_SV.sync2~q\,
	dataf => \ALT_INV_slow_clock~q\,
	combout => \Selector32~0_combout\);

-- Location: FF_X77_Y7_N4
\SV.sync2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector32~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.sync2~q\);

-- Location: LABCELL_X75_Y7_N24
\Selector33~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector33~0_combout\ = ( \slow_clock~q\ & ( \SV.sync2~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011001100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SV.sync2~q\,
	datae => \ALT_INV_slow_clock~q\,
	combout => \Selector33~0_combout\);

-- Location: FF_X75_Y7_N25
\SV.perase1~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector33~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.perase1~DUPLICATE_q\);

-- Location: FF_X77_Y6_N25
\SV.perase2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.perase1~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.perase2~q\);

-- Location: FF_X73_Y6_N37
\SV.pupdate\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.perase2~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.pupdate~q\);

-- Location: FF_X73_Y6_N46
\SV.pdraw1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.pupdate~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.pdraw1~q\);

-- Location: LABCELL_X75_Y8_N30
\SV.pdraw2~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \SV.pdraw2~feeder_combout\ = ( \SV.pdraw1~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_SV.pdraw1~q\,
	combout => \SV.pdraw2~feeder_combout\);

-- Location: FF_X75_Y8_N32
\SV.pdraw2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \SV.pdraw2~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.pdraw2~q\);

-- Location: LABCELL_X75_Y8_N33
\SV.update1~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \SV.update1~feeder_combout\ = \SV.pdraw2~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SV.pdraw2~q\,
	combout => \SV.update1~feeder_combout\);

-- Location: FF_X75_Y8_N34
\SV.update1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \SV.update1~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update1~q\);

-- Location: FF_X70_Y6_N41
\SV.update2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update1~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update2~q\);

-- Location: FF_X74_Y7_N29
\SV.update3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update2~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update3~q\);

-- Location: FF_X71_Y6_N29
\SV.update4\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update3~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update4~q\);

-- Location: FF_X71_Y6_N4
\SV.update5~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update4~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update5~DUPLICATE_q\);

-- Location: FF_X74_Y6_N59
\SV.update6\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update5~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update6~q\);

-- Location: FF_X74_Y6_N52
\SV.update7\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update6~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update7~q\);

-- Location: FF_X70_Y7_N46
\SV.update8\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update7~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update8~q\);

-- Location: FF_X72_Y7_N14
\SV.update9\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update8~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update9~q\);

-- Location: FF_X72_Y7_N56
\SV.update10\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update9~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.update10~q\);

-- Location: FF_X73_Y8_N22
\SV.erase1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.update10~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.erase1~q\);

-- Location: LABCELL_X73_Y8_N30
\Selector63~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector63~0_combout\ = ( !\SV.draw1~DUPLICATE_q\ & ( !\SV.erase1~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SV.erase1~q\,
	dataf => \ALT_INV_SV.draw1~DUPLICATE_q\,
	combout => \Selector63~0_combout\);

-- Location: LABCELL_X73_Y8_N33
\y[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \y[1]~0_combout\ = ( \SV.pdraw1~q\ & ( (!\Selector63~0_combout\ & \SV.clean2~q\) ) ) # ( !\SV.pdraw1~q\ & ( (\SV.clean2~q\ & ((!\Selector63~0_combout\) # (!\SV.perase1~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111000001110000011100000111000001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector63~0_combout\,
	datab => \ALT_INV_SV.perase1~DUPLICATE_q\,
	datac => \ALT_INV_SV.clean2~q\,
	dataf => \ALT_INV_SV.pdraw1~q\,
	combout => \y[1]~0_combout\);

-- Location: LABCELL_X74_Y7_N42
\Add9~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add9~5_sumout\ = SUM(( !\SV.update3~q\ ) + ( y(5) ) + ( \Add9~22\ ))
-- \Add9~6\ = CARRY(( !\SV.update3~q\ ) + ( y(5) ) + ( \Add9~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110011001100110000000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_y(5),
	datac => \ALT_INV_SV.update3~q\,
	cin => \Add9~22\,
	sumout => \Add9~5_sumout\,
	cout => \Add9~6\);

-- Location: LABCELL_X74_Y7_N45
\Add9~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add9~1_sumout\ = SUM(( y(6) ) + ( !\SV.update3~q\ ) + ( \Add9~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.update3~q\,
	datad => ALT_INV_y(6),
	cin => \Add9~6\,
	sumout => \Add9~1_sumout\);

-- Location: LABCELL_X73_Y7_N15
\Add13~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add13~5_sumout\ = SUM(( BALLy(5) ) + ( GND ) + ( \Add13~26\ ))
-- \Add13~6\ = CARRY(( BALLy(5) ) + ( GND ) + ( \Add13~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLy(5),
	cin => \Add13~26\,
	sumout => \Add13~5_sumout\,
	cout => \Add13~6\);

-- Location: LABCELL_X73_Y7_N18
\Add13~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add13~1_sumout\ = SUM(( BALLy(6) ) + ( GND ) + ( \Add13~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLy(6),
	cin => \Add13~6\,
	sumout => \Add13~1_sumout\);

-- Location: FF_X73_Y7_N20
\BALLy[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add13~1_sumout\,
	asdata => \Add8~1_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLy[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(6));

-- Location: LABCELL_X73_Y7_N45
\Add8~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add8~5_sumout\ = SUM(( BALLy(5) ) + ( VCC ) + ( \Add8~26\ ))
-- \Add8~6\ = CARRY(( BALLy(5) ) + ( VCC ) + ( \Add8~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_BALLy(5),
	cin => \Add8~26\,
	sumout => \Add8~5_sumout\,
	cout => \Add8~6\);

-- Location: LABCELL_X73_Y7_N48
\Add8~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add8~1_sumout\ = SUM(( BALLy(6) ) + ( VCC ) + ( \Add8~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_BALLy(6),
	cin => \Add8~6\,
	sumout => \Add8~1_sumout\);

-- Location: LABCELL_X73_Y7_N54
\Selector62~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector62~2_combout\ = ( BALLy(6) & ( (!\Selector63~0_combout\) # ((\Selector62~0_combout\ & ((\Add8~1_sumout\) # (\y[1]~1_combout\)))) ) ) # ( !BALLy(6) & ( (\Selector62~0_combout\ & (\Selector63~0_combout\ & ((\Add8~1_sumout\) # (\y[1]~1_combout\)))) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010011000000000001001111111111000100111111111100010011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[1]~1_combout\,
	datab => \ALT_INV_Selector62~0_combout\,
	datac => \ALT_INV_Add8~1_sumout\,
	datad => \ALT_INV_Selector63~0_combout\,
	dataf => ALT_INV_BALLy(6),
	combout => \Selector62~2_combout\);

-- Location: LABCELL_X75_Y7_N15
\Add3~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~5_sumout\ = SUM(( y(5) ) + ( GND ) + ( \Add3~26\ ))
-- \Add3~6\ = CARRY(( y(5) ) + ( GND ) + ( \Add3~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_y(5),
	cin => \Add3~26\,
	sumout => \Add3~5_sumout\,
	cout => \Add3~6\);

-- Location: LABCELL_X75_Y7_N18
\Add3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add3~1_sumout\ = SUM(( \y[6]~DUPLICATE_q\ ) + ( GND ) + ( \Add3~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_y[6]~DUPLICATE_q\,
	cin => \Add3~6\,
	sumout => \Add3~1_sumout\);

-- Location: LABCELL_X74_Y7_N0
\Selector62~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector62~1_combout\ = ( \y[1]~1_combout\ & ( \Selector63~0_combout\ & ( (!\y[1]~0_combout\ & (\Add9~1_sumout\ & (\Selector62~2_combout\))) # (\y[1]~0_combout\ & (((\Add9~1_sumout\ & \Selector62~2_combout\)) # (\Add3~1_sumout\))) ) ) ) # ( 
-- !\y[1]~1_combout\ & ( \Selector63~0_combout\ & ( ((\y[1]~0_combout\ & \Add3~1_sumout\)) # (\Selector62~2_combout\) ) ) ) # ( \y[1]~1_combout\ & ( !\Selector63~0_combout\ & ( \Selector62~2_combout\ ) ) ) # ( !\y[1]~1_combout\ & ( !\Selector63~0_combout\ & 
-- ( \Selector62~2_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111010111110000001101010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[1]~0_combout\,
	datab => \ALT_INV_Add9~1_sumout\,
	datac => \ALT_INV_Selector62~2_combout\,
	datad => \ALT_INV_Add3~1_sumout\,
	datae => \ALT_INV_y[1]~1_combout\,
	dataf => \ALT_INV_Selector63~0_combout\,
	combout => \Selector62~1_combout\);

-- Location: FF_X74_Y7_N1
\y[6]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector62~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \y[6]~DUPLICATE_q\);

-- Location: LABCELL_X71_Y7_N45
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\ = (!y(5) & \y[6]~DUPLICATE_q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000100010001000100010001000100010001000100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(5),
	datab => \ALT_INV_y[6]~DUPLICATE_q\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\);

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

-- Location: LABCELL_X73_Y8_N24
\Selector25~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector25~1_combout\ = ( \SW[8]~input_o\ & ( mem_in(1) & ( (\Selector25~0_combout\ & (!\SV.draw1~DUPLICATE_q\ & ((!\go~q\) # (!\SV.pdraw1~q\)))) ) ) ) # ( !\SW[8]~input_o\ & ( mem_in(1) & ( (\Selector25~0_combout\ & ((!\go~q\) # (!\SV.pdraw1~q\))) ) ) ) 
-- # ( \SW[8]~input_o\ & ( !mem_in(1) & ( (!\SV.draw1~DUPLICATE_q\ & ((!\go~q\) # (!\SV.pdraw1~q\))) ) ) ) # ( !\SW[8]~input_o\ & ( !mem_in(1) & ( (!\go~q\) # (!\SV.pdraw1~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111011101110111011100000000000001110000011100000111000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_go~q\,
	datab => \ALT_INV_SV.pdraw1~q\,
	datac => \ALT_INV_Selector25~0_combout\,
	datad => \ALT_INV_SV.draw1~DUPLICATE_q\,
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => ALT_INV_mem_in(1),
	combout => \Selector25~1_combout\);

-- Location: LABCELL_X74_Y7_N51
\mem_in~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \mem_in~0_combout\ = ( y(2) & ( (!\y[3]~DUPLICATE_q\ & ((!\y[1]~DUPLICATE_q\) # (!y(0)))) ) ) # ( !y(2) & ( !\y[3]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101000001010101010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[3]~DUPLICATE_q\,
	datac => \ALT_INV_y[1]~DUPLICATE_q\,
	datad => ALT_INV_y(0),
	dataf => ALT_INV_y(2),
	combout => \mem_in~0_combout\);

-- Location: LABCELL_X70_Y6_N27
\mem_in~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \mem_in~1_combout\ = ( \x[4]~DUPLICATE_q\ & ( (x(2) & (\x[3]~DUPLICATE_q\ & x(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000100010000000000010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(2),
	datab => \ALT_INV_x[3]~DUPLICATE_q\,
	datad => ALT_INV_x(1),
	dataf => \ALT_INV_x[4]~DUPLICATE_q\,
	combout => \mem_in~1_combout\);

-- Location: LABCELL_X70_Y6_N24
\LessThan4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan4~1_combout\ = ( !\x[4]~DUPLICATE_q\ & ( (!x(2) & (!\x[3]~DUPLICATE_q\ & (!x(7) & !x(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_x(2),
	datab => \ALT_INV_x[3]~DUPLICATE_q\,
	datac => ALT_INV_x(7),
	datad => ALT_INV_x(1),
	dataf => \ALT_INV_x[4]~DUPLICATE_q\,
	combout => \LessThan4~1_combout\);

-- Location: LABCELL_X70_Y6_N48
\mem_in~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \mem_in~2_combout\ = ( x(7) & ( (!\LessThan4~0_combout\) # ((!x(0) & ((\LessThan4~1_combout\))) # (x(0) & (\mem_in~1_combout\))) ) ) # ( !x(7) & ( (\LessThan4~1_combout\ & (\LessThan4~0_combout\ & !x(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000000000000110000000011110011111101011111001111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_mem_in~1_combout\,
	datab => \ALT_INV_LessThan4~1_combout\,
	datac => \ALT_INV_LessThan4~0_combout\,
	datad => ALT_INV_x(0),
	dataf => ALT_INV_x(7),
	combout => \mem_in~2_combout\);

-- Location: LABCELL_X74_Y7_N24
\LessThan6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan6~0_combout\ = ( !y(0) & ( !y(2) & ( (!\y[3]~DUPLICATE_q\ & (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\ & (!\y[4]~DUPLICATE_q\ & !\y[1]~DUPLICATE_q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[3]~DUPLICATE_q\,
	datab => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|ALT_INV_w_anode195w[2]~0_combout\,
	datac => \ALT_INV_y[4]~DUPLICATE_q\,
	datad => \ALT_INV_y[1]~DUPLICATE_q\,
	datae => ALT_INV_y(0),
	dataf => ALT_INV_y(2),
	combout => \LessThan6~0_combout\);

-- Location: LABCELL_X74_Y7_N54
\mem_in~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \mem_in~3_combout\ = ( !\LessThan6~0_combout\ & ( (!\mem_in~2_combout\ & ((!\y[4]~DUPLICATE_q\) # ((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\) # (\mem_in~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101100000000111110110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_y[4]~DUPLICATE_q\,
	datab => \ALT_INV_mem_in~0_combout\,
	datac => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|ALT_INV_w_anode224w[2]~0_combout\,
	datad => \ALT_INV_mem_in~2_combout\,
	dataf => \ALT_INV_LessThan6~0_combout\,
	combout => \mem_in~3_combout\);

-- Location: LABCELL_X70_Y6_N42
\main~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \main~8_combout\ = ( \LessThan3~0_combout\ & ( \x[4]~DUPLICATE_q\ & ( (!\main~7_combout\ & (\main~6_combout\ & (!\LessThan3~1_combout\ & \Add4~17_sumout\))) ) ) ) # ( !\LessThan3~0_combout\ & ( \x[4]~DUPLICATE_q\ & ( (!\main~7_combout\ & \main~6_combout\) 
-- ) ) ) # ( \LessThan3~0_combout\ & ( !\x[4]~DUPLICATE_q\ & ( (!\main~7_combout\ & (\main~6_combout\ & ((!\LessThan3~1_combout\) # (\Add4~17_sumout\)))) ) ) ) # ( !\LessThan3~0_combout\ & ( !\x[4]~DUPLICATE_q\ & ( (!\main~7_combout\ & \main~6_combout\) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000100010001000000010001000100010001000100000000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_main~7_combout\,
	datab => \ALT_INV_main~6_combout\,
	datac => \ALT_INV_LessThan3~1_combout\,
	datad => \ALT_INV_Add4~17_sumout\,
	datae => \ALT_INV_LessThan3~0_combout\,
	dataf => \ALT_INV_x[4]~DUPLICATE_q\,
	combout => \main~8_combout\);

-- Location: LABCELL_X73_Y8_N36
\Selector25~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector25~2_combout\ = ( \main~8_combout\ & ( \SV.clean0~q\ & ( !\Selector25~1_combout\ ) ) ) # ( !\main~8_combout\ & ( \SV.clean0~q\ & ( !\Selector25~1_combout\ ) ) ) # ( \main~8_combout\ & ( !\SV.clean0~q\ & ( (!\Selector25~1_combout\) # 
-- ((!\mem_in~3_combout\) # ((!\LessThan3~2_combout\ & !\main~9_combout\))) ) ) ) # ( !\main~8_combout\ & ( !\SV.clean0~q\ & ( (!\Selector25~1_combout\) # (!\mem_in~3_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111110101010111111111110101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector25~1_combout\,
	datab => \ALT_INV_LessThan3~2_combout\,
	datac => \ALT_INV_main~9_combout\,
	datad => \ALT_INV_mem_in~3_combout\,
	datae => \ALT_INV_main~8_combout\,
	dataf => \ALT_INV_SV.clean0~q\,
	combout => \Selector25~2_combout\);

-- Location: FF_X73_Y8_N38
\mem_in[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector25~2_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => mem_in(1));

-- Location: M10K_X69_Y5_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~1_combout\,
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7_PORTBDATAOUT_bus\);

-- Location: M10K_X69_Y3_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~0_combout\,
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode208w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4_PORTBDATAOUT_bus\);

-- Location: M10K_X69_Y8_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode233w\(2),
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode195w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1_PORTBDATAOUT_bus\);

-- Location: M10K_X76_Y3_N0
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10\ : cyclonev_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk1_core_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "vga_mem:VGA_interface|vram:Video_RAM|altsyncram:altsyncram_component|altsyncram_ts14:auto_generated|ALTSYNCRAM",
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
	portbwe => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w\(2),
	portbre => VCC,
	clk0 => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	clk1 => \CLOCK_50M~inputCLKENA0_outclk\,
	ena0 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|rden_decode_a|w_anode247w[2]~2_combout\,
	ena1 => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode224w[2]~0_combout\,
	portadatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAIN_bus\,
	portbdatain => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAIN_bus\,
	portaaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTAADDR_bus\,
	portbaddr => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portadataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTADATAOUT_bus\,
	portbdataout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10_PORTBDATAOUT_bus\);

-- Location: LABCELL_X70_Y5_N18
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\ = ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ & ( (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0)) ) ) ) # ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- ((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\)) ) ) ) # ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~PORTBDATAOUT0\) ) ) ) # ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(1) & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~PORTBDATAOUT0\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- ((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~PORTBDATAOUT0\))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_b\(0) & 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~PORTBDATAOUT0\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010110101111001000100010001000000101101011110111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(0),
	datab => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~PORTBDATAOUT0\,
	datac => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~PORTBDATAOUT0\,
	datad => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~PORTBDATAOUT0\,
	datae => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_b\(1),
	dataf => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~PORTBDATAOUT0\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\);

-- Location: MLABCELL_X72_Y7_N12
\urv[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \urv[0]~0_combout\ = ( \KEY[0]~input_o\ & ( \SV.update9~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_SV.update9~q\,
	dataf => \ALT_INV_KEY[0]~input_o\,
	combout => \urv[0]~0_combout\);

-- Location: FF_X70_Y5_N28
\urv[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w1_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \urv[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => urv(1));

-- Location: FF_X70_Y5_N50
\urv[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w0_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \urv[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => urv(0));

-- Location: FF_X70_Y5_N26
\urv[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux5|l2_w2_n0_mux_dataout~0_combout\,
	sload => VCC,
	ena => \urv[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => urv(2));

-- Location: LABCELL_X70_Y5_N24
\Equal6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~0_combout\ = ( !urv(2) & ( (!urv(1) & !urv(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000000000000000000011000000110000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_urv(1),
	datac => ALT_INV_urv(0),
	datae => ALT_INV_urv(2),
	combout => \Equal6~0_combout\);

-- Location: MLABCELL_X72_Y7_N24
\Selector7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector7~0_combout\ = ( \Equal8~0_combout\ & ( (\dir.ur~DUPLICATE_q\ & \Equal9~0_combout\) ) ) # ( !\Equal8~0_combout\ & ( (\dir.ur~DUPLICATE_q\ & !\Equal9~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000000001010000010101010000010100000000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dir.ur~DUPLICATE_q\,
	datac => \ALT_INV_Equal9~0_combout\,
	datae => \ALT_INV_Equal8~0_combout\,
	combout => \Selector7~0_combout\);

-- Location: MLABCELL_X72_Y7_N6
\Selector7~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector7~2_combout\ = ( \Selector7~0_combout\ & ( (!\Equal6~0_combout\) # ((\Equal7~0_combout\ & \dir.dl~q\)) ) ) # ( !\Selector7~0_combout\ & ( (\Equal7~0_combout\ & (((!\Equal6~0_combout\ & \Selector7~1_combout\)) # (\dir.dl~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000110011000000100011001110101010101110111010101010111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal6~0_combout\,
	datab => \ALT_INV_Equal7~0_combout\,
	datac => \ALT_INV_Selector7~1_combout\,
	datad => \ALT_INV_dir.dl~q\,
	dataf => \ALT_INV_Selector7~0_combout\,
	combout => \Selector7~2_combout\);

-- Location: FF_X72_Y7_N8
\dir.dl\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector7~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \SV.update10~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dir.dl~q\);

-- Location: MLABCELL_X72_Y7_N51
\BALLy[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \BALLy[3]~0_combout\ = ( \dir.dr~q\ & ( !\dir.dl~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_dir.dl~q\,
	dataf => \ALT_INV_dir.dr~q\,
	combout => \BALLy[3]~0_combout\);

-- Location: LABCELL_X73_Y7_N0
\Add13~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add13~9_sumout\ = SUM(( !BALLy(0) ) + ( VCC ) + ( !VCC ))
-- \Add13~10\ = CARRY(( !BALLy(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_BALLy(0),
	cin => GND,
	sumout => \Add13~9_sumout\,
	cout => \Add13~10\);

-- Location: MLABCELL_X72_Y7_N42
\Selector22~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector22~0_combout\ = ( \dir.ul~q\ & ( (!\Add8~9_sumout\ & ((!\Add13~9_sumout\) # (\BALLy[3]~0_combout\))) ) ) # ( !\dir.ul~q\ & ( (!\BALLy[3]~0_combout\ & (!\Add13~9_sumout\ & ((!\dir.ur~q\) # (!\Add8~9_sumout\)))) # (\BALLy[3]~0_combout\ & 
-- ((!\dir.ur~q\) # ((!\Add8~9_sumout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111010111000100111101011100010011110101000000001111010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_BALLy[3]~0_combout\,
	datab => \ALT_INV_dir.ur~q\,
	datac => \ALT_INV_Add13~9_sumout\,
	datad => \ALT_INV_Add8~9_sumout\,
	dataf => \ALT_INV_dir.ul~q\,
	combout => \Selector22~0_combout\);

-- Location: FF_X72_Y7_N43
\BALLy[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector22~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(0));

-- Location: LABCELL_X73_Y7_N3
\Add13~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add13~13_sumout\ = SUM(( BALLy(1) ) + ( GND ) + ( \Add13~10\ ))
-- \Add13~14\ = CARRY(( BALLy(1) ) + ( GND ) + ( \Add13~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLy(1),
	cin => \Add13~10\,
	sumout => \Add13~13_sumout\,
	cout => \Add13~14\);

-- Location: FF_X73_Y7_N4
\BALLy[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add13~13_sumout\,
	asdata => \Add8~13_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLy[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(1));

-- Location: LABCELL_X73_Y7_N6
\Add13~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add13~17_sumout\ = SUM(( BALLy(2) ) + ( GND ) + ( \Add13~14\ ))
-- \Add13~18\ = CARRY(( BALLy(2) ) + ( GND ) + ( \Add13~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLy(2),
	cin => \Add13~14\,
	sumout => \Add13~17_sumout\,
	cout => \Add13~18\);

-- Location: FF_X73_Y7_N8
\BALLy[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add13~17_sumout\,
	asdata => \Add8~17_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLy[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(2));

-- Location: LABCELL_X73_Y7_N9
\Add13~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add13~21_sumout\ = SUM(( BALLy(3) ) + ( GND ) + ( \Add13~18\ ))
-- \Add13~22\ = CARRY(( BALLy(3) ) + ( GND ) + ( \Add13~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLy(3),
	cin => \Add13~18\,
	sumout => \Add13~21_sumout\,
	cout => \Add13~22\);

-- Location: FF_X73_Y7_N10
\BALLy[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add13~21_sumout\,
	asdata => \Add8~21_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLy[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(3));

-- Location: LABCELL_X73_Y7_N12
\Add13~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add13~25_sumout\ = SUM(( BALLy(4) ) + ( GND ) + ( \Add13~22\ ))
-- \Add13~26\ = CARRY(( BALLy(4) ) + ( GND ) + ( \Add13~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_BALLy(4),
	cin => \Add13~22\,
	sumout => \Add13~25_sumout\,
	cout => \Add13~26\);

-- Location: FF_X73_Y7_N13
\BALLy[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add13~25_sumout\,
	asdata => \Add8~25_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLy[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(4));

-- Location: FF_X73_Y7_N16
\BALLy[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add13~5_sumout\,
	asdata => \Add8~5_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \BALLy[3]~0_combout\,
	ena => \SV.bupdate~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => BALLy(5));

-- Location: MLABCELL_X72_Y7_N39
\Selector63~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector63~1_combout\ = ( \Add9~5_sumout\ & ( \SV.update1~q\ & ( (\Add8~5_sumout\ & !\SV.clean2~q\) ) ) ) # ( !\Add9~5_sumout\ & ( \SV.update1~q\ & ( (\Add8~5_sumout\ & !\SV.clean2~q\) ) ) ) # ( \Add9~5_sumout\ & ( !\SV.update1~q\ & ( !\SV.clean2~q\ ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000001010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add8~5_sumout\,
	datac => \ALT_INV_SV.clean2~q\,
	datae => \ALT_INV_Add9~5_sumout\,
	dataf => \ALT_INV_SV.update1~q\,
	combout => \Selector63~1_combout\);

-- Location: LABCELL_X75_Y7_N42
\Selector63~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector63~2_combout\ = ( \Add3~5_sumout\ & ( (!\SV.perase1~q\ & (!\SV.pdraw1~q\ & !\SV.clean2~q\)) ) ) # ( !\Add3~5_sumout\ & ( (!\SV.perase1~q\ & !\SV.pdraw1~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010001000100010001000100010000000100000001000000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.perase1~q\,
	datab => \ALT_INV_SV.pdraw1~q\,
	datac => \ALT_INV_SV.clean2~q\,
	dataf => \ALT_INV_Add3~5_sumout\,
	combout => \Selector63~2_combout\);

-- Location: LABCELL_X74_Y7_N9
\Selector63~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector63~3_combout\ = ( \Selector63~0_combout\ & ( (!\Selector63~2_combout\) # (\Selector63~1_combout\) ) ) # ( !\Selector63~0_combout\ & ( BALLy(5) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Selector63~1_combout\,
	datac => ALT_INV_BALLy(5),
	datad => \ALT_INV_Selector63~2_combout\,
	dataf => \ALT_INV_Selector63~0_combout\,
	combout => \Selector63~3_combout\);

-- Location: FF_X74_Y7_N10
\y[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector63~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => y(5));

-- Location: LABCELL_X71_Y7_N6
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2) = ( \mem_wr~q\ & ( (!y(5) & \y[6]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000100010001000100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_y(5),
	datab => \ALT_INV_y[6]~DUPLICATE_q\,
	dataf => \ALT_INV_mem_wr~q\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|decode3|w_anode216w\(2));

-- Location: FF_X71_Y5_N8
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|paddr\(14),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1));

-- Location: FF_X71_Y5_N2
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|paddr\(13),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0));

-- Location: LABCELL_X71_Y5_N45
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\ = ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\ & ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0)) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\)))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\))) ) ) ) # ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\ & ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0)) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\)))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\ & 
-- ((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))))) ) ) ) # ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\ & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ & \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\))) ) ) ) # ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a11~portadataout\ & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a2~portadataout\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a5~portadataout\ & \VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a8~portadataout\ & 
-- ((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100001100000100010011111111011101000011001101110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a8~portadataout\,
	datab => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(1),
	datac => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a5~portadataout\,
	datad => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0),
	datae => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a11~portadataout\,
	dataf => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a2~portadataout\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w2_n0_mux_dataout~0_combout\);

-- Location: LABCELL_X71_Y5_N21
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\ = ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ & ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ & ( ((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- ((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0)) ) ) ) # ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ & ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ & ( 
-- (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0)) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\)))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\ & ((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))))) ) ) ) # ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ & ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ & ( 
-- (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\ & 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\))) ) ) ) # ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a10~portadataout\ & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a4~portadataout\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- ((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a1~portadataout\))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a7~portadataout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001110100000000000111010011001100011101110011000001110111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a7~portadataout\,
	datab => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(1),
	datac => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a1~portadataout\,
	datad => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0),
	datae => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a10~portadataout\,
	dataf => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a4~portadataout\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w1_n0_mux_dataout~0_combout\);

-- Location: LABCELL_X71_Y5_N57
\VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\ = ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( 
-- \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ & ( ((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- ((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1)) ) ) ) # ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ & ( 
-- (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\)) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1)))) # (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\))) ) ) ) # ( \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & 
-- (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & ((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\)))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\)) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1)))) ) ) ) # ( !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a9~portadataout\ & ( 
-- !\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a6~portadataout\ & ( (!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(1) & 
-- ((!\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & ((\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a0~portadataout\))) # 
-- (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|address_reg_a\(0) & (\VGA_interface|Video_RAM|altsyncram_component|auto_generated|ram_block1a3~portadataout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010010001100000101011001110100100110101011100011011110111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(0),
	datab => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_address_reg_a\(1),
	datac => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a3~portadataout\,
	datad => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a0~portadataout\,
	datae => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a9~portadataout\,
	dataf => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|ALT_INV_ram_block1a6~portadataout\,
	combout => \VGA_interface|Video_RAM|altsyncram_component|auto_generated|mux4|l2_w0_n0_mux_dataout~0_combout\);

-- Location: FF_X65_Y4_N49
\VGA_interface|b1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|Timing_Circuit~0_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|b1~q\);

-- Location: FF_X65_Y4_N34
\VGA_interface|BLANK\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|b1~q\,
	sload => VCC,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|BLANK~q\);

-- Location: MLABCELL_X65_Y4_N42
\VGA_interface|Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Equal2~0_combout\ = ( !\VGA_interface|Add1~33_sumout\ & ( !\VGA_interface|Add1~13_sumout\ & ( (!\VGA_interface|Add1~17_sumout\ & (\VGA_interface|Add1~21_sumout\ & (!\VGA_interface|Add1~37_sumout\ & \VGA_interface|Add1~9_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Add1~17_sumout\,
	datab => \VGA_interface|ALT_INV_Add1~21_sumout\,
	datac => \VGA_interface|ALT_INV_Add1~37_sumout\,
	datad => \VGA_interface|ALT_INV_Add1~9_sumout\,
	datae => \VGA_interface|ALT_INV_Add1~33_sumout\,
	dataf => \VGA_interface|ALT_INV_Add1~13_sumout\,
	combout => \VGA_interface|Equal2~0_combout\);

-- Location: MLABCELL_X65_Y4_N30
\VGA_interface|hs1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|hs1~0_combout\ = ( \VGA_interface|hs1~q\ & ( \VGA_interface|Add1~29_sumout\ ) ) # ( !\VGA_interface|hs1~q\ & ( \VGA_interface|Add1~29_sumout\ & ( (\VGA_interface|hcount~0_combout\ & (\VGA_interface|Equal2~0_combout\ & 
-- (!\VGA_interface|hcount~1_combout\ & \VGA_interface|hcount~2_combout\))) ) ) ) # ( \VGA_interface|hs1~q\ & ( !\VGA_interface|Add1~29_sumout\ & ( (!\VGA_interface|hcount~0_combout\) # ((!\VGA_interface|Equal2~0_combout\) # 
-- ((\VGA_interface|hcount~2_combout\) # (\VGA_interface|hcount~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111011111111111100000000000100001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_hcount~0_combout\,
	datab => \VGA_interface|ALT_INV_Equal2~0_combout\,
	datac => \VGA_interface|ALT_INV_hcount~1_combout\,
	datad => \VGA_interface|ALT_INV_hcount~2_combout\,
	datae => \VGA_interface|ALT_INV_hs1~q\,
	dataf => \VGA_interface|ALT_INV_Add1~29_sumout\,
	combout => \VGA_interface|hs1~0_combout\);

-- Location: FF_X65_Y4_N31
\VGA_interface|hs1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|hs1~0_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|hs1~q\);

-- Location: LABCELL_X60_Y4_N42
\VGA_interface|hs2~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|hs2~feeder_combout\ = ( \VGA_interface|hs1~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \VGA_interface|ALT_INV_hs1~q\,
	combout => \VGA_interface|hs2~feeder_combout\);

-- Location: FF_X60_Y4_N44
\VGA_interface|hs2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|hs2~feeder_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|hs2~q\);

-- Location: LABCELL_X60_Y4_N0
\VGA_interface|VGA_HS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|VGA_HS~0_combout\ = ( !\VGA_interface|hs2~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \VGA_interface|ALT_INV_hs2~q\,
	combout => \VGA_interface|VGA_HS~0_combout\);

-- Location: FF_X60_Y4_N2
\VGA_interface|VGA_HS\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|VGA_HS~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|VGA_HS~q\);

-- Location: LABCELL_X66_Y4_N36
\VGA_interface|Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Equal0~2_combout\ = ( \VGA_interface|Equal0~1_combout\ & ( \VGA_interface|Equal0~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_Equal0~0_combout\,
	dataf => \VGA_interface|ALT_INV_Equal0~1_combout\,
	combout => \VGA_interface|Equal0~2_combout\);

-- Location: LABCELL_X67_Y4_N42
\VGA_interface|vcount~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vcount~11_combout\ = ( \VGA_interface|vcount~2_combout\ & ( \VGA_interface|vcount~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \VGA_interface|ALT_INV_vcount~1_combout\,
	datae => \VGA_interface|ALT_INV_vcount~2_combout\,
	combout => \VGA_interface|vcount~11_combout\);

-- Location: LABCELL_X66_Y4_N42
\VGA_interface|Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Equal4~0_combout\ = ( \VGA_interface|Add0~5_sumout\ & ( \VGA_interface|Timing_Circuit:vcount[9]~DUPLICATE_q\ & ( (\VGA_interface|Add0~1_sumout\ & (\VGA_interface|Equal0~2_combout\ & \VGA_interface|vcount~11_combout\)) ) ) ) # ( 
-- !\VGA_interface|Add0~5_sumout\ & ( \VGA_interface|Timing_Circuit:vcount[9]~DUPLICATE_q\ & ( (\VGA_interface|Add0~1_sumout\ & \VGA_interface|Equal0~2_combout\) ) ) ) # ( \VGA_interface|Add0~5_sumout\ & ( 
-- !\VGA_interface|Timing_Circuit:vcount[9]~DUPLICATE_q\ & ( (!\VGA_interface|Equal0~2_combout\ & (((\VGA_interface|Timing_Circuit:vcount[8]~q\)))) # (\VGA_interface|Equal0~2_combout\ & (\VGA_interface|Add0~1_sumout\ & ((\VGA_interface|vcount~11_combout\)))) 
-- ) ) ) # ( !\VGA_interface|Add0~5_sumout\ & ( !\VGA_interface|Timing_Circuit:vcount[9]~DUPLICATE_q\ & ( (!\VGA_interface|Equal0~2_combout\ & ((\VGA_interface|Timing_Circuit:vcount[8]~q\))) # (\VGA_interface|Equal0~2_combout\ & 
-- (\VGA_interface|Add0~1_sumout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011010100110101001100000011010100000101000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Add0~1_sumout\,
	datab => \VGA_interface|ALT_INV_Timing_Circuit:vcount[8]~q\,
	datac => \VGA_interface|ALT_INV_Equal0~2_combout\,
	datad => \VGA_interface|ALT_INV_vcount~11_combout\,
	datae => \VGA_interface|ALT_INV_Add0~5_sumout\,
	dataf => \VGA_interface|ALT_INV_Timing_Circuit:vcount[9]~DUPLICATE_q\,
	combout => \VGA_interface|Equal4~0_combout\);

-- Location: LABCELL_X66_Y4_N48
\VGA_interface|Equal4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Equal4~2_combout\ = ( \VGA_interface|vcount~8_combout\ & ( \VGA_interface|Timing_Circuit:vcount[6]~q\ & ( (!\VGA_interface|Equal0~2_combout\ & (((\VGA_interface|Timing_Circuit:vcount[7]~q\)))) # (\VGA_interface|Equal0~2_combout\ & 
-- (\VGA_interface|Add0~13_sumout\ & (\VGA_interface|Add0~9_sumout\))) ) ) ) # ( \VGA_interface|vcount~8_combout\ & ( !\VGA_interface|Timing_Circuit:vcount[6]~q\ & ( (\VGA_interface|Equal0~2_combout\ & (\VGA_interface|Add0~13_sumout\ & 
-- \VGA_interface|Add0~9_sumout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000010000000100000000000000000000000110101011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Equal0~2_combout\,
	datab => \VGA_interface|ALT_INV_Add0~13_sumout\,
	datac => \VGA_interface|ALT_INV_Add0~9_sumout\,
	datad => \VGA_interface|ALT_INV_Timing_Circuit:vcount[7]~q\,
	datae => \VGA_interface|ALT_INV_vcount~8_combout\,
	dataf => \VGA_interface|ALT_INV_Timing_Circuit:vcount[6]~q\,
	combout => \VGA_interface|Equal4~2_combout\);

-- Location: LABCELL_X66_Y4_N57
\VGA_interface|Equal4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|Equal4~1_combout\ = ( !\VGA_interface|Equal0~2_combout\ & ( \VGA_interface|Add0~29_sumout\ & ( (\VGA_interface|Timing_Circuit:vcount[5]~q\ & (!\VGA_interface|vcount~12_combout\ & !\VGA_interface|Timing_Circuit:vcount[4]~DUPLICATE_q\)) ) ) ) 
-- # ( \VGA_interface|Equal0~2_combout\ & ( !\VGA_interface|Add0~29_sumout\ & ( (!\VGA_interface|vcount~12_combout\ & \VGA_interface|Add0~17_sumout\) ) ) ) # ( !\VGA_interface|Equal0~2_combout\ & ( !\VGA_interface|Add0~29_sumout\ & ( 
-- (\VGA_interface|Timing_Circuit:vcount[5]~q\ & (!\VGA_interface|vcount~12_combout\ & !\VGA_interface|Timing_Circuit:vcount[4]~DUPLICATE_q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000001000000000000001100110001000000010000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_Timing_Circuit:vcount[5]~q\,
	datab => \VGA_interface|ALT_INV_vcount~12_combout\,
	datac => \VGA_interface|ALT_INV_Timing_Circuit:vcount[4]~DUPLICATE_q\,
	datad => \VGA_interface|ALT_INV_Add0~17_sumout\,
	datae => \VGA_interface|ALT_INV_Equal0~2_combout\,
	dataf => \VGA_interface|ALT_INV_Add0~29_sumout\,
	combout => \VGA_interface|Equal4~1_combout\);

-- Location: LABCELL_X66_Y4_N24
\VGA_interface|vs1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|vs1~0_combout\ = ( \VGA_interface|vs1~q\ & ( \VGA_interface|vcount~10_combout\ & ( ((!\VGA_interface|Equal4~0_combout\) # ((!\VGA_interface|Equal4~2_combout\) # (!\VGA_interface|Equal4~1_combout\))) # (\VGA_interface|vcount~7_combout\) ) ) 
-- ) # ( \VGA_interface|vs1~q\ & ( !\VGA_interface|vcount~10_combout\ ) ) # ( !\VGA_interface|vs1~q\ & ( !\VGA_interface|vcount~10_combout\ & ( (\VGA_interface|vcount~7_combout\ & (\VGA_interface|Equal4~0_combout\ & (\VGA_interface|Equal4~2_combout\ & 
-- \VGA_interface|Equal4~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001111111111111111100000000000000001111111111111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \VGA_interface|ALT_INV_vcount~7_combout\,
	datab => \VGA_interface|ALT_INV_Equal4~0_combout\,
	datac => \VGA_interface|ALT_INV_Equal4~2_combout\,
	datad => \VGA_interface|ALT_INV_Equal4~1_combout\,
	datae => \VGA_interface|ALT_INV_vs1~q\,
	dataf => \VGA_interface|ALT_INV_vcount~10_combout\,
	combout => \VGA_interface|vs1~0_combout\);

-- Location: FF_X66_Y4_N25
\VGA_interface|vs1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|vs1~0_combout\,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|vs1~q\);

-- Location: FF_X66_Y4_N29
\VGA_interface|vs2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	asdata => \VGA_interface|vs1~q\,
	sload => VCC,
	ena => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|vs2~q\);

-- Location: LABCELL_X60_Y4_N9
\VGA_interface|VGA_VS~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \VGA_interface|VGA_VS~0_combout\ = ( !\VGA_interface|vs2~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \VGA_interface|ALT_INV_vs2~q\,
	combout => \VGA_interface|VGA_VS~0_combout\);

-- Location: FF_X60_Y4_N10
\VGA_interface|VGA_VS\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \VGA_interface|VGA_PLL|vgapll_inst|altera_pll_i|outclk_wire[0]~CLKENA0_outclk\,
	d => \VGA_interface|VGA_VS~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \VGA_interface|VGA_VS~q\);

-- Location: LABCELL_X73_Y4_N36
\OP_num~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \OP_num~2_combout\ = ( \pdir~q\ & ( ((!\Equal3~2_combout\ & !\Equal2~0_combout\)) # (\Equal1~1_combout\) ) ) # ( !\pdir~q\ & ( (!\Equal3~2_combout\ & (!\Equal1~1_combout\ & !\Equal2~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000010101111000011111010111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal3~2_combout\,
	datac => \ALT_INV_Equal1~1_combout\,
	datad => \ALT_INV_Equal2~0_combout\,
	dataf => \ALT_INV_pdir~q\,
	combout => \OP_num~2_combout\);

-- Location: LABCELL_X73_Y4_N39
\OP_num[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \OP_num[0]~1_combout\ = ( \KSV.chk2~q\ & ( (!\Equal0~1_combout\ & (((\pdir~0_combout\) # (\Equal4~0_combout\)) # (\Equal3~2_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001110000111100000111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal3~2_combout\,
	datab => \ALT_INV_Equal4~0_combout\,
	datac => \ALT_INV_Equal0~1_combout\,
	datad => \ALT_INV_pdir~0_combout\,
	dataf => \ALT_INV_KSV.chk2~q\,
	combout => \OP_num[0]~1_combout\);

-- Location: FF_X73_Y4_N38
\OP_num[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \OP_num~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \OP_num[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => OP_num(1));

-- Location: LABCELL_X73_Y4_N0
\OP_num~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \OP_num~0_combout\ = ( \Equal1~0_combout\ & ( \pdir~q\ & ( (\Equal3~1_combout\ & (\Equal3~0_combout\ & ((!\Equal0~0_combout\) # (!\ps2keyboard_interface|scan_code\(0))))) ) ) ) # ( !\Equal1~0_combout\ & ( \pdir~q\ & ( (\Equal3~1_combout\ & 
-- \Equal3~0_combout\) ) ) ) # ( \Equal1~0_combout\ & ( !\pdir~q\ & ( (!\Equal0~0_combout\ & (\Equal3~1_combout\ & (\Equal3~0_combout\))) # (\Equal0~0_combout\ & (((\Equal3~1_combout\ & \Equal3~0_combout\)) # (\ps2keyboard_interface|scan_code\(0)))) ) ) ) # 
-- ( !\Equal1~0_combout\ & ( !\pdir~q\ & ( (\Equal3~1_combout\ & \Equal3~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110101011100000011000000110000001100000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datab => \ALT_INV_Equal3~1_combout\,
	datac => \ALT_INV_Equal3~0_combout\,
	datad => \ps2keyboard_interface|ALT_INV_scan_code\(0),
	datae => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_pdir~q\,
	combout => \OP_num~0_combout\);

-- Location: FF_X73_Y4_N1
\OP_num[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \OP_num~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \OP_num[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => OP_num(0));

-- Location: LABCELL_X68_Y4_N30
\dsp0|Equal13~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \dsp0|Equal13~0_combout\ = ( OP_num(0) ) # ( !OP_num(0) & ( OP_num(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_OP_num(1),
	dataf => ALT_INV_OP_num(0),
	combout => \dsp0|Equal13~0_combout\);

-- Location: LABCELL_X68_Y4_N9
\dsp0|Equal7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \dsp0|Equal7~0_combout\ = ( !OP_num(0) & ( OP_num(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_OP_num(1),
	dataf => ALT_INV_OP_num(0),
	combout => \dsp0|Equal7~0_combout\);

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


