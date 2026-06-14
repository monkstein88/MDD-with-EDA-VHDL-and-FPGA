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

-- DATE "06/29/2022 20:47:35"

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

ENTITY 	ex16 IS
    PORT (
	CLOCK_50M : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	LEDR : OUT std_logic_vector(9 DOWNTO 0);
	HEX0 : OUT std_logic_vector(6 DOWNTO 0);
	HEX1 : OUT std_logic_vector(6 DOWNTO 0);
	HEX2 : OUT std_logic_vector(6 DOWNTO 0);
	HEX3 : OUT std_logic_vector(6 DOWNTO 0)
	);
END ex16;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[0]	=>  Location: PIN_AA24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[1]	=>  Location: PIN_AB23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[2]	=>  Location: PIN_AC23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[3]	=>  Location: PIN_AD24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[4]	=>  Location: PIN_AG25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[5]	=>  Location: PIN_AF25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[6]	=>  Location: PIN_AE24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[7]	=>  Location: PIN_AF24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[8]	=>  Location: PIN_AB22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[9]	=>  Location: PIN_AC22,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF ex16 IS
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
SIGNAL ww_LEDR : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \CLOCK_50M~inputCLKENA0_outclk\ : std_logic;
SIGNAL \Add0~69_sumout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \Add0~26\ : std_logic;
SIGNAL \Add0~45_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[7]~q\ : std_logic;
SIGNAL \Add0~46\ : std_logic;
SIGNAL \Add0~49_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[8]~q\ : std_logic;
SIGNAL \Add0~50\ : std_logic;
SIGNAL \Add0~1_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[9]~q\ : std_logic;
SIGNAL \Add0~2\ : std_logic;
SIGNAL \Add0~57_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[10]~q\ : std_logic;
SIGNAL \Add0~58\ : std_logic;
SIGNAL \Add0~61_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[11]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~62\ : std_logic;
SIGNAL \Add0~65_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[12]~q\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[11]~q\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[14]~q\ : std_logic;
SIGNAL \Add0~66\ : std_logic;
SIGNAL \Add0~13_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[13]~q\ : std_logic;
SIGNAL \Add0~14\ : std_logic;
SIGNAL \Add0~33_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[14]~DUPLICATE_q\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~34\ : std_logic;
SIGNAL \Add0~37_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[15]~q\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[16]~q\ : std_logic;
SIGNAL \Add0~38\ : std_logic;
SIGNAL \Add0~41_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[16]~DUPLICATE_q\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\ : std_logic;
SIGNAL \Equal0~3_combout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[0]~q\ : std_logic;
SIGNAL \Add0~70\ : std_logic;
SIGNAL \Add0~5_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[1]~q\ : std_logic;
SIGNAL \Add0~6\ : std_logic;
SIGNAL \Add0~9_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[2]~q\ : std_logic;
SIGNAL \Add0~10\ : std_logic;
SIGNAL \Add0~53_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[3]~q\ : std_logic;
SIGNAL \Add0~54\ : std_logic;
SIGNAL \Add0~17_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[4]~q\ : std_logic;
SIGNAL \Add0~18\ : std_logic;
SIGNAL \Add0~21_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[5]~q\ : std_logic;
SIGNAL \Add0~22\ : std_logic;
SIGNAL \Add0~25_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[6]~q\ : std_logic;
SIGNAL \Add0~42\ : std_logic;
SIGNAL \Add0~29_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[17]~q\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \clk_100~0_combout\ : std_logic;
SIGNAL \clk_100~q\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \FSM.wait1~q\ : std_logic;
SIGNAL \n0_disp~7_combout\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \FSM.wait2~q\ : std_logic;
SIGNAL \Selector6~0_combout\ : std_logic;
SIGNAL \FSM.act1~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \FSM.wait3~q\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \FSM.act2~q\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \FSM.wait4~q\ : std_logic;
SIGNAL \n0_save[3]~1_combout\ : std_logic;
SIGNAL \FSM.act3~q\ : std_logic;
SIGNAL \Selector7~0_combout\ : std_logic;
SIGNAL \brst~q\ : std_logic;
SIGNAL \LEDR[0]~reg0_q\ : std_logic;
SIGNAL \Selector8~0_combout\ : std_logic;
SIGNAL \bgo~q\ : std_logic;
SIGNAL \n2_curr[0]~2_combout\ : std_logic;
SIGNAL \n2_curr[0]~DUPLICATE_q\ : std_logic;
SIGNAL \n2_curr[2]~0_combout\ : std_logic;
SIGNAL \n2_curr[2]~1_combout\ : std_logic;
SIGNAL \Equal3~1_combout\ : std_logic;
SIGNAL \n2_curr[3]~5_combout\ : std_logic;
SIGNAL \n2_curr[1]~3_combout\ : std_logic;
SIGNAL \n2_curr[1]~4_combout\ : std_logic;
SIGNAL \Equal3~0_combout\ : std_logic;
SIGNAL \n0_curr[0]~1_combout\ : std_logic;
SIGNAL \n0_curr[1]~2_combout\ : std_logic;
SIGNAL \n0_curr[2]~3_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \n0_curr[3]~0_combout\ : std_logic;
SIGNAL \n0_curr[2]~DUPLICATE_q\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \n3_curr[3]~0_combout\ : std_logic;
SIGNAL \n3_curr[0]~3_combout\ : std_logic;
SIGNAL \n3_curr[1]~2_combout\ : std_logic;
SIGNAL \n3_curr[2]~1_combout\ : std_logic;
SIGNAL \Running_Counter~2_combout\ : std_logic;
SIGNAL \n3_curr[3]~4_combout\ : std_logic;
SIGNAL \Running_Counter~0_combout\ : std_logic;
SIGNAL \Running_Counter~1_combout\ : std_logic;
SIGNAL \n1_curr[0]~DUPLICATE_q\ : std_logic;
SIGNAL \n1_curr[0]~1_combout\ : std_logic;
SIGNAL \n1_curr[1]~2_combout\ : std_logic;
SIGNAL \n1_curr[1]~DUPLICATE_q\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \n1_curr[3]~0_combout\ : std_logic;
SIGNAL \Equal2~2_combout\ : std_logic;
SIGNAL \n1_curr[2]~3_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \LEDR[0]~0_combout\ : std_logic;
SIGNAL \LEDR[0]~reg0DUPLICATE_q\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \n0_save[3]~2_combout\ : std_logic;
SIGNAL \n0_save[3]~0_combout\ : std_logic;
SIGNAL \n0_disp[3]~3_combout\ : std_logic;
SIGNAL \n0_disp[2]~6_combout\ : std_logic;
SIGNAL \n0_disp[0]~4_combout\ : std_logic;
SIGNAL \n0_disp[1]~5_combout\ : std_logic;
SIGNAL \display0|aout[0]~0_combout\ : std_logic;
SIGNAL \display0|aout[1]~1_combout\ : std_logic;
SIGNAL \display0|aout[2]~2_combout\ : std_logic;
SIGNAL \display0|aout[3]~3_combout\ : std_logic;
SIGNAL \display0|aout[4]~4_combout\ : std_logic;
SIGNAL \display0|aout[5]~5_combout\ : std_logic;
SIGNAL \display0|aout[6]~6_combout\ : std_logic;
SIGNAL \n1_disp[1]~2_combout\ : std_logic;
SIGNAL \n1_save[3]~0_combout\ : std_logic;
SIGNAL \n1_disp[3]~0_combout\ : std_logic;
SIGNAL \n1_disp[0]~1_combout\ : std_logic;
SIGNAL \n1_disp[2]~3_combout\ : std_logic;
SIGNAL \display1|aout[0]~0_combout\ : std_logic;
SIGNAL \display1|aout[1]~1_combout\ : std_logic;
SIGNAL \display1|aout[2]~2_combout\ : std_logic;
SIGNAL \display1|aout[3]~3_combout\ : std_logic;
SIGNAL \display1|aout[4]~4_combout\ : std_logic;
SIGNAL \display1|aout[5]~5_combout\ : std_logic;
SIGNAL \display1|aout[6]~6_combout\ : std_logic;
SIGNAL \n2_disp[0]~1_combout\ : std_logic;
SIGNAL \n2_disp[1]~2_combout\ : std_logic;
SIGNAL \n2_disp[3]~3_combout\ : std_logic;
SIGNAL \n2_save[2]~0_combout\ : std_logic;
SIGNAL \n2_disp[2]~0_combout\ : std_logic;
SIGNAL \display2|aout[0]~0_combout\ : std_logic;
SIGNAL \display2|aout[1]~1_combout\ : std_logic;
SIGNAL \display2|aout[2]~2_combout\ : std_logic;
SIGNAL \display2|aout[3]~3_combout\ : std_logic;
SIGNAL \display2|aout[4]~4_combout\ : std_logic;
SIGNAL \display2|aout[5]~5_combout\ : std_logic;
SIGNAL \display2|aout[6]~6_combout\ : std_logic;
SIGNAL \n3_disp[3]~3_combout\ : std_logic;
SIGNAL \n3_disp[2]~0_combout\ : std_logic;
SIGNAL \n3_disp[1]~1_combout\ : std_logic;
SIGNAL \n3_save[0]~0_combout\ : std_logic;
SIGNAL \n3_disp[0]~2_combout\ : std_logic;
SIGNAL \display3|aout[0]~0_combout\ : std_logic;
SIGNAL \display3|aout[1]~1_combout\ : std_logic;
SIGNAL \display3|aout[2]~2_combout\ : std_logic;
SIGNAL \display3|aout[3]~3_combout\ : std_logic;
SIGNAL \display3|aout[4]~4_combout\ : std_logic;
SIGNAL \display3|aout[5]~5_combout\ : std_logic;
SIGNAL \display3|aout[6]~6_combout\ : std_logic;
SIGNAL n0_save : std_logic_vector(3 DOWNTO 0);
SIGNAL n2_save : std_logic_vector(3 DOWNTO 0);
SIGNAL n0_curr : std_logic_vector(3 DOWNTO 0);
SIGNAL n1_save : std_logic_vector(3 DOWNTO 0);
SIGNAL n3_save : std_logic_vector(3 DOWNTO 0);
SIGNAL n1_curr : std_logic_vector(3 DOWNTO 0);
SIGNAL n2_curr : std_logic_vector(3 DOWNTO 0);
SIGNAL n3_curr : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_n2_curr[0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_n1_curr[1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_n1_curr[0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_n0_curr[2]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[11]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[16]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[14]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_KEY[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_Equal0~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_Running_Counter~2_combout\ : std_logic;
SIGNAL \ALT_INV_n3_curr[3]~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~1_combout\ : std_logic;
SIGNAL \ALT_INV_n2_curr[1]~3_combout\ : std_logic;
SIGNAL \ALT_INV_n2_curr[2]~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~1_combout\ : std_logic;
SIGNAL \ALT_INV_Running_Counter~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ALT_INV_FSM.act2~q\ : std_logic;
SIGNAL \ALT_INV_FSM.wait3~q\ : std_logic;
SIGNAL \ALT_INV_FSM.act1~q\ : std_logic;
SIGNAL \ALT_INV_n0_disp~7_combout\ : std_logic;
SIGNAL \ALT_INV_FSM.wait4~q\ : std_logic;
SIGNAL \ALT_INV_brst~q\ : std_logic;
SIGNAL \ALT_INV_clk_100~q\ : std_logic;
SIGNAL \ALT_INV_Running_Counter~0_combout\ : std_logic;
SIGNAL \ALT_INV_bgo~q\ : std_logic;
SIGNAL \ALT_INV_Equal3~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_n3_disp[3]~3_combout\ : std_logic;
SIGNAL ALT_INV_n3_curr : std_logic_vector(3 DOWNTO 0);
SIGNAL ALT_INV_n3_save : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_n3_disp[0]~2_combout\ : std_logic;
SIGNAL \ALT_INV_n3_disp[1]~1_combout\ : std_logic;
SIGNAL \ALT_INV_n3_disp[2]~0_combout\ : std_logic;
SIGNAL \ALT_INV_n2_disp[3]~3_combout\ : std_logic;
SIGNAL ALT_INV_n2_curr : std_logic_vector(3 DOWNTO 1);
SIGNAL ALT_INV_n2_save : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_n2_disp[1]~2_combout\ : std_logic;
SIGNAL \ALT_INV_n2_disp[0]~1_combout\ : std_logic;
SIGNAL \ALT_INV_n2_disp[2]~0_combout\ : std_logic;
SIGNAL \ALT_INV_n1_disp[2]~3_combout\ : std_logic;
SIGNAL ALT_INV_n1_curr : std_logic_vector(3 DOWNTO 0);
SIGNAL ALT_INV_n1_save : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_n1_disp[1]~2_combout\ : std_logic;
SIGNAL \ALT_INV_n1_disp[0]~1_combout\ : std_logic;
SIGNAL \ALT_INV_n1_disp[3]~0_combout\ : std_logic;
SIGNAL \ALT_INV_n0_disp[2]~6_combout\ : std_logic;
SIGNAL ALT_INV_n0_curr : std_logic_vector(3 DOWNTO 0);
SIGNAL ALT_INV_n0_save : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_n0_disp[1]~5_combout\ : std_logic;
SIGNAL \ALT_INV_n0_disp[0]~4_combout\ : std_logic;
SIGNAL \ALT_INV_n0_disp[3]~3_combout\ : std_logic;
SIGNAL \ALT_INV_FSM.wait2~q\ : std_logic;
SIGNAL \ALT_INV_FSM.wait1~q\ : std_logic;
SIGNAL \ALT_INV_FSM.act3~q\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~reg0_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[12]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[15]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_KEY <= KEY;
LEDR <= ww_LEDR;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_n2_curr[0]~DUPLICATE_q\ <= NOT \n2_curr[0]~DUPLICATE_q\;
\ALT_INV_n1_curr[1]~DUPLICATE_q\ <= NOT \n1_curr[1]~DUPLICATE_q\;
\ALT_INV_n1_curr[0]~DUPLICATE_q\ <= NOT \n1_curr[0]~DUPLICATE_q\;
\ALT_INV_n0_curr[2]~DUPLICATE_q\ <= NOT \n0_curr[2]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[11]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[11]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[16]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[16]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[14]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[14]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\;
\ALT_INV_KEY[3]~input_o\ <= NOT \KEY[3]~input_o\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_KEY[2]~input_o\ <= NOT \KEY[2]~input_o\;
\ALT_INV_Equal0~2_combout\ <= NOT \Equal0~2_combout\;
\ALT_INV_Equal0~1_combout\ <= NOT \Equal0~1_combout\;
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ALT_INV_Running_Counter~2_combout\ <= NOT \Running_Counter~2_combout\;
\ALT_INV_n3_curr[3]~0_combout\ <= NOT \n3_curr[3]~0_combout\;
\ALT_INV_Equal3~1_combout\ <= NOT \Equal3~1_combout\;
\ALT_INV_n2_curr[1]~3_combout\ <= NOT \n2_curr[1]~3_combout\;
\ALT_INV_n2_curr[2]~0_combout\ <= NOT \n2_curr[2]~0_combout\;
\ALT_INV_Equal2~2_combout\ <= NOT \Equal2~2_combout\;
\ALT_INV_Equal2~1_combout\ <= NOT \Equal2~1_combout\;
\ALT_INV_Running_Counter~1_combout\ <= NOT \Running_Counter~1_combout\;
\ALT_INV_Equal1~1_combout\ <= NOT \Equal1~1_combout\;
\ALT_INV_FSM.act2~q\ <= NOT \FSM.act2~q\;
\ALT_INV_FSM.wait3~q\ <= NOT \FSM.wait3~q\;
\ALT_INV_FSM.act1~q\ <= NOT \FSM.act1~q\;
\ALT_INV_n0_disp~7_combout\ <= NOT \n0_disp~7_combout\;
\ALT_INV_FSM.wait4~q\ <= NOT \FSM.wait4~q\;
\ALT_INV_brst~q\ <= NOT \brst~q\;
\ALT_INV_clk_100~q\ <= NOT \clk_100~q\;
\ALT_INV_Running_Counter~0_combout\ <= NOT \Running_Counter~0_combout\;
\ALT_INV_bgo~q\ <= NOT \bgo~q\;
\ALT_INV_Equal3~0_combout\ <= NOT \Equal3~0_combout\;
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ALT_INV_n3_disp[3]~3_combout\ <= NOT \n3_disp[3]~3_combout\;
ALT_INV_n3_curr(3) <= NOT n3_curr(3);
ALT_INV_n3_save(3) <= NOT n3_save(3);
\ALT_INV_n3_disp[0]~2_combout\ <= NOT \n3_disp[0]~2_combout\;
ALT_INV_n3_curr(0) <= NOT n3_curr(0);
ALT_INV_n3_save(0) <= NOT n3_save(0);
\ALT_INV_n3_disp[1]~1_combout\ <= NOT \n3_disp[1]~1_combout\;
ALT_INV_n3_curr(1) <= NOT n3_curr(1);
ALT_INV_n3_save(1) <= NOT n3_save(1);
\ALT_INV_n3_disp[2]~0_combout\ <= NOT \n3_disp[2]~0_combout\;
ALT_INV_n3_curr(2) <= NOT n3_curr(2);
ALT_INV_n3_save(2) <= NOT n3_save(2);
\ALT_INV_n2_disp[3]~3_combout\ <= NOT \n2_disp[3]~3_combout\;
ALT_INV_n2_curr(3) <= NOT n2_curr(3);
ALT_INV_n2_save(3) <= NOT n2_save(3);
\ALT_INV_n2_disp[1]~2_combout\ <= NOT \n2_disp[1]~2_combout\;
ALT_INV_n2_curr(1) <= NOT n2_curr(1);
ALT_INV_n2_save(1) <= NOT n2_save(1);
\ALT_INV_n2_disp[0]~1_combout\ <= NOT \n2_disp[0]~1_combout\;
ALT_INV_n2_save(0) <= NOT n2_save(0);
\ALT_INV_n2_disp[2]~0_combout\ <= NOT \n2_disp[2]~0_combout\;
ALT_INV_n2_curr(2) <= NOT n2_curr(2);
ALT_INV_n2_save(2) <= NOT n2_save(2);
\ALT_INV_n1_disp[2]~3_combout\ <= NOT \n1_disp[2]~3_combout\;
ALT_INV_n1_curr(2) <= NOT n1_curr(2);
ALT_INV_n1_save(2) <= NOT n1_save(2);
\ALT_INV_n1_disp[1]~2_combout\ <= NOT \n1_disp[1]~2_combout\;
ALT_INV_n1_curr(1) <= NOT n1_curr(1);
ALT_INV_n1_save(1) <= NOT n1_save(1);
\ALT_INV_n1_disp[0]~1_combout\ <= NOT \n1_disp[0]~1_combout\;
ALT_INV_n1_curr(0) <= NOT n1_curr(0);
ALT_INV_n1_save(0) <= NOT n1_save(0);
\ALT_INV_n1_disp[3]~0_combout\ <= NOT \n1_disp[3]~0_combout\;
ALT_INV_n1_curr(3) <= NOT n1_curr(3);
ALT_INV_n1_save(3) <= NOT n1_save(3);
\ALT_INV_n0_disp[2]~6_combout\ <= NOT \n0_disp[2]~6_combout\;
ALT_INV_n0_curr(2) <= NOT n0_curr(2);
ALT_INV_n0_save(2) <= NOT n0_save(2);
\ALT_INV_n0_disp[1]~5_combout\ <= NOT \n0_disp[1]~5_combout\;
ALT_INV_n0_curr(1) <= NOT n0_curr(1);
ALT_INV_n0_save(1) <= NOT n0_save(1);
\ALT_INV_n0_disp[0]~4_combout\ <= NOT \n0_disp[0]~4_combout\;
ALT_INV_n0_curr(0) <= NOT n0_curr(0);
ALT_INV_n0_save(0) <= NOT n0_save(0);
\ALT_INV_n0_disp[3]~3_combout\ <= NOT \n0_disp[3]~3_combout\;
ALT_INV_n0_curr(3) <= NOT n0_curr(3);
\ALT_INV_FSM.wait2~q\ <= NOT \FSM.wait2~q\;
\ALT_INV_FSM.wait1~q\ <= NOT \FSM.wait1~q\;
\ALT_INV_FSM.act3~q\ <= NOT \FSM.act3~q\;
ALT_INV_n0_save(3) <= NOT n0_save(3);
\ALT_INV_LEDR[0]~reg0_q\ <= NOT \LEDR[0]~reg0_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\ <= NOT \Clock_Gen_100Hz:loopcount[0]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[12]~q\ <= NOT \Clock_Gen_100Hz:loopcount[12]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\ <= NOT \Clock_Gen_100Hz:loopcount[11]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\ <= NOT \Clock_Gen_100Hz:loopcount[10]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\ <= NOT \Clock_Gen_100Hz:loopcount[3]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\ <= NOT \Clock_Gen_100Hz:loopcount[8]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\ <= NOT \Clock_Gen_100Hz:loopcount[7]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\ <= NOT \Clock_Gen_100Hz:loopcount[16]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[15]~q\ <= NOT \Clock_Gen_100Hz:loopcount[15]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\ <= NOT \Clock_Gen_100Hz:loopcount[14]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\ <= NOT \Clock_Gen_100Hz:loopcount[17]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\ <= NOT \Clock_Gen_100Hz:loopcount[6]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\ <= NOT \Clock_Gen_100Hz:loopcount[5]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[4]~q\ <= NOT \Clock_Gen_100Hz:loopcount[4]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\ <= NOT \Clock_Gen_100Hz:loopcount[13]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\ <= NOT \Clock_Gen_100Hz:loopcount[2]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[1]~q\ <= NOT \Clock_Gen_100Hz:loopcount[1]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\ <= NOT \Clock_Gen_100Hz:loopcount[9]~q\;

-- Location: IOOBUF_X89_Y11_N45
\LEDR[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \LEDR[0]~reg0DUPLICATE_q\,
	devoe => ww_devoe,
	o => ww_LEDR(0));

-- Location: IOOBUF_X89_Y9_N22
\LEDR[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(1));

-- Location: IOOBUF_X86_Y0_N19
\LEDR[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(2));

-- Location: IOOBUF_X88_Y0_N37
\LEDR[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(3));

-- Location: IOOBUF_X78_Y0_N36
\LEDR[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(4));

-- Location: IOOBUF_X86_Y0_N36
\LEDR[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(5));

-- Location: IOOBUF_X88_Y0_N54
\LEDR[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(6));

-- Location: IOOBUF_X74_Y0_N59
\LEDR[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(7));

-- Location: IOOBUF_X89_Y9_N5
\LEDR[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(8));

-- Location: IOOBUF_X86_Y0_N2
\LEDR[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(9));

-- Location: IOOBUF_X60_Y0_N19
\HEX0[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display0|aout[0]~0_combout\,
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
	i => \display0|aout[1]~1_combout\,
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
	i => \display0|aout[2]~2_combout\,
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
	i => \display0|aout[3]~3_combout\,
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
	i => \display0|aout[4]~4_combout\,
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
	i => \display0|aout[5]~5_combout\,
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
	i => \display0|aout[6]~6_combout\,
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
	i => \display1|aout[0]~0_combout\,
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
	i => \display1|aout[1]~1_combout\,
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
	i => \display1|aout[2]~2_combout\,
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
	i => \display1|aout[3]~3_combout\,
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
	i => \display1|aout[4]~4_combout\,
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
	i => \display1|aout[5]~5_combout\,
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
	i => \display1|aout[6]~6_combout\,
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
	i => \display2|aout[0]~0_combout\,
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
	i => \display2|aout[1]~1_combout\,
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
	i => \display2|aout[2]~2_combout\,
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
	i => \display2|aout[3]~3_combout\,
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
	i => \display2|aout[4]~4_combout\,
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
	i => \display2|aout[5]~5_combout\,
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
	i => \display2|aout[6]~6_combout\,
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
	i => \display3|aout[0]~0_combout\,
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
	i => \display3|aout[1]~1_combout\,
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
	i => \display3|aout[2]~2_combout\,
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
	i => \display3|aout[3]~3_combout\,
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
	i => \display3|aout[4]~4_combout\,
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
	i => \display3|aout[5]~5_combout\,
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
	i => \display3|aout[6]~6_combout\,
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

-- Location: LABCELL_X45_Y1_N0
\Add0~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~69_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add0~70\ = CARRY(( \Clock_Gen_100Hz:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\,
	cin => GND,
	sumout => \Add0~69_sumout\,
	cout => \Add0~70\);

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

-- Location: LABCELL_X45_Y1_N18
\Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~25_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[6]~q\ ) + ( GND ) + ( \Add0~22\ ))
-- \Add0~26\ = CARRY(( \Clock_Gen_100Hz:loopcount[6]~q\ ) + ( GND ) + ( \Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\,
	cin => \Add0~22\,
	sumout => \Add0~25_sumout\,
	cout => \Add0~26\);

-- Location: LABCELL_X45_Y1_N21
\Add0~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~45_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[7]~q\ ) + ( GND ) + ( \Add0~26\ ))
-- \Add0~46\ = CARRY(( \Clock_Gen_100Hz:loopcount[7]~q\ ) + ( GND ) + ( \Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\,
	cin => \Add0~26\,
	sumout => \Add0~45_sumout\,
	cout => \Add0~46\);

-- Location: FF_X45_Y1_N22
\Clock_Gen_100Hz:loopcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~45_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[7]~q\);

-- Location: LABCELL_X45_Y1_N24
\Add0~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~49_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[8]~q\ ) + ( GND ) + ( \Add0~46\ ))
-- \Add0~50\ = CARRY(( \Clock_Gen_100Hz:loopcount[8]~q\ ) + ( GND ) + ( \Add0~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\,
	cin => \Add0~46\,
	sumout => \Add0~49_sumout\,
	cout => \Add0~50\);

-- Location: FF_X45_Y1_N25
\Clock_Gen_100Hz:loopcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~49_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[8]~q\);

-- Location: LABCELL_X45_Y1_N27
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[9]~q\ ) + ( GND ) + ( \Add0~50\ ))
-- \Add0~2\ = CARRY(( \Clock_Gen_100Hz:loopcount[9]~q\ ) + ( GND ) + ( \Add0~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\,
	cin => \Add0~50\,
	sumout => \Add0~1_sumout\,
	cout => \Add0~2\);

-- Location: FF_X45_Y1_N28
\Clock_Gen_100Hz:loopcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[9]~q\);

-- Location: LABCELL_X45_Y1_N30
\Add0~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~57_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[10]~q\ ) + ( GND ) + ( \Add0~2\ ))
-- \Add0~58\ = CARRY(( \Clock_Gen_100Hz:loopcount[10]~q\ ) + ( GND ) + ( \Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\,
	cin => \Add0~2\,
	sumout => \Add0~57_sumout\,
	cout => \Add0~58\);

-- Location: FF_X45_Y1_N31
\Clock_Gen_100Hz:loopcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~57_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[10]~q\);

-- Location: LABCELL_X45_Y1_N33
\Add0~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~61_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[11]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~58\ ))
-- \Add0~62\ = CARRY(( \Clock_Gen_100Hz:loopcount[11]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[11]~DUPLICATE_q\,
	cin => \Add0~58\,
	sumout => \Add0~61_sumout\,
	cout => \Add0~62\);

-- Location: FF_X45_Y1_N35
\Clock_Gen_100Hz:loopcount[11]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~61_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[11]~DUPLICATE_q\);

-- Location: LABCELL_X45_Y1_N36
\Add0~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~65_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[12]~q\ ) + ( GND ) + ( \Add0~62\ ))
-- \Add0~66\ = CARRY(( \Clock_Gen_100Hz:loopcount[12]~q\ ) + ( GND ) + ( \Add0~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[12]~q\,
	cin => \Add0~62\,
	sumout => \Add0~65_sumout\,
	cout => \Add0~66\);

-- Location: FF_X45_Y1_N37
\Clock_Gen_100Hz:loopcount[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~65_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[12]~q\);

-- Location: FF_X45_Y1_N34
\Clock_Gen_100Hz:loopcount[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~61_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[11]~q\);

-- Location: LABCELL_X46_Y1_N30
\Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = ( !\Clock_Gen_100Hz:loopcount[11]~q\ & ( \Clock_Gen_100Hz:loopcount[3]~q\ & ( (!\Clock_Gen_100Hz:loopcount[10]~q\ & (\Clock_Gen_100Hz:loopcount[0]~q\ & \Clock_Gen_100Hz:loopcount[12]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000010000000100000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\,
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\,
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[12]~q\,
	datae => \ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\,
	dataf => \ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\,
	combout => \Equal0~2_combout\);

-- Location: FF_X45_Y1_N44
\Clock_Gen_100Hz:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[14]~q\);

-- Location: LABCELL_X45_Y1_N39
\Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~13_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[13]~q\ ) + ( GND ) + ( \Add0~66\ ))
-- \Add0~14\ = CARRY(( \Clock_Gen_100Hz:loopcount[13]~q\ ) + ( GND ) + ( \Add0~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\,
	cin => \Add0~66\,
	sumout => \Add0~13_sumout\,
	cout => \Add0~14\);

-- Location: FF_X45_Y1_N41
\Clock_Gen_100Hz:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[13]~q\);

-- Location: LABCELL_X45_Y1_N42
\Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~33_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[14]~q\ ) + ( GND ) + ( \Add0~14\ ))
-- \Add0~34\ = CARRY(( \Clock_Gen_100Hz:loopcount[14]~q\ ) + ( GND ) + ( \Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\,
	cin => \Add0~14\,
	sumout => \Add0~33_sumout\,
	cout => \Add0~34\);

-- Location: FF_X45_Y1_N43
\Clock_Gen_100Hz:loopcount[14]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[14]~DUPLICATE_q\);

-- Location: FF_X45_Y1_N47
\Clock_Gen_100Hz:loopcount[15]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\);

-- Location: LABCELL_X45_Y1_N45
\Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~37_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~34\ ))
-- \Add0~38\ = CARRY(( \Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\,
	cin => \Add0~34\,
	sumout => \Add0~37_sumout\,
	cout => \Add0~38\);

-- Location: FF_X45_Y1_N46
\Clock_Gen_100Hz:loopcount[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[15]~q\);

-- Location: FF_X45_Y1_N50
\Clock_Gen_100Hz:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~41_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[16]~q\);

-- Location: LABCELL_X45_Y1_N48
\Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~41_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[16]~q\ ) + ( GND ) + ( \Add0~38\ ))
-- \Add0~42\ = CARRY(( \Clock_Gen_100Hz:loopcount[16]~q\ ) + ( GND ) + ( \Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\,
	cin => \Add0~38\,
	sumout => \Add0~41_sumout\,
	cout => \Add0~42\);

-- Location: FF_X45_Y1_N49
\Clock_Gen_100Hz:loopcount[16]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~41_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[16]~DUPLICATE_q\);

-- Location: LABCELL_X46_Y1_N24
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( \Clock_Gen_100Hz:loopcount[7]~q\ & ( (!\Clock_Gen_100Hz:loopcount[8]~q\ & (\Clock_Gen_100Hz:loopcount[14]~DUPLICATE_q\ & (\Clock_Gen_100Hz:loopcount[15]~q\ & \Clock_Gen_100Hz:loopcount[16]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001000000000000000000000000000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\,
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[14]~DUPLICATE_q\,
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[15]~q\,
	datad => \ALT_INV_Clock_Gen_100Hz:loopcount[16]~DUPLICATE_q\,
	datae => \ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\,
	combout => \Equal0~1_combout\);

-- Location: FF_X45_Y1_N4
\Clock_Gen_100Hz:loopcount[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\);

-- Location: LABCELL_X46_Y1_N48
\Equal0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~3_combout\ = ( \Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\ & ( (\Equal0~0_combout\ & (\Equal0~2_combout\ & (\Equal0~1_combout\ & !\Clock_Gen_100Hz:loopcount[9]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000001000000000000000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datab => \ALT_INV_Equal0~2_combout\,
	datac => \ALT_INV_Equal0~1_combout\,
	datad => \ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\,
	dataf => \ALT_INV_Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\,
	combout => \Equal0~3_combout\);

-- Location: FF_X45_Y1_N1
\Clock_Gen_100Hz:loopcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~69_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[0]~q\);

-- Location: LABCELL_X45_Y1_N3
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[1]~q\ ) + ( GND ) + ( \Add0~70\ ))
-- \Add0~6\ = CARRY(( \Clock_Gen_100Hz:loopcount[1]~q\ ) + ( GND ) + ( \Add0~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[1]~q\,
	cin => \Add0~70\,
	sumout => \Add0~5_sumout\,
	cout => \Add0~6\);

-- Location: FF_X45_Y1_N5
\Clock_Gen_100Hz:loopcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[1]~q\);

-- Location: LABCELL_X45_Y1_N6
\Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~9_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[2]~q\ ) + ( GND ) + ( \Add0~6\ ))
-- \Add0~10\ = CARRY(( \Clock_Gen_100Hz:loopcount[2]~q\ ) + ( GND ) + ( \Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\,
	cin => \Add0~6\,
	sumout => \Add0~9_sumout\,
	cout => \Add0~10\);

-- Location: FF_X45_Y1_N8
\Clock_Gen_100Hz:loopcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[2]~q\);

-- Location: LABCELL_X45_Y1_N9
\Add0~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~53_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[3]~q\ ) + ( GND ) + ( \Add0~10\ ))
-- \Add0~54\ = CARRY(( \Clock_Gen_100Hz:loopcount[3]~q\ ) + ( GND ) + ( \Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\,
	cin => \Add0~10\,
	sumout => \Add0~53_sumout\,
	cout => \Add0~54\);

-- Location: FF_X45_Y1_N10
\Clock_Gen_100Hz:loopcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~53_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[3]~q\);

-- Location: LABCELL_X45_Y1_N12
\Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~17_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[4]~q\ ) + ( GND ) + ( \Add0~54\ ))
-- \Add0~18\ = CARRY(( \Clock_Gen_100Hz:loopcount[4]~q\ ) + ( GND ) + ( \Add0~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[4]~q\,
	cin => \Add0~54\,
	sumout => \Add0~17_sumout\,
	cout => \Add0~18\);

-- Location: FF_X45_Y1_N14
\Clock_Gen_100Hz:loopcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[4]~q\);

-- Location: LABCELL_X45_Y1_N15
\Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~21_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[5]~q\ ) + ( GND ) + ( \Add0~18\ ))
-- \Add0~22\ = CARRY(( \Clock_Gen_100Hz:loopcount[5]~q\ ) + ( GND ) + ( \Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\,
	cin => \Add0~18\,
	sumout => \Add0~21_sumout\,
	cout => \Add0~22\);

-- Location: FF_X45_Y1_N17
\Clock_Gen_100Hz:loopcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[5]~q\);

-- Location: FF_X45_Y1_N20
\Clock_Gen_100Hz:loopcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[6]~q\);

-- Location: LABCELL_X45_Y1_N51
\Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~29_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[17]~q\ ) + ( GND ) + ( \Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\,
	cin => \Add0~42\,
	sumout => \Add0~29_sumout\);

-- Location: FF_X45_Y1_N53
\Clock_Gen_100Hz:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add0~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[17]~q\);

-- Location: LABCELL_X45_Y1_N54
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( \Clock_Gen_100Hz:loopcount[2]~q\ & ( !\Clock_Gen_100Hz:loopcount[5]~q\ & ( (!\Clock_Gen_100Hz:loopcount[6]~q\ & (!\Clock_Gen_100Hz:loopcount[13]~q\ & (\Clock_Gen_100Hz:loopcount[17]~q\ & !\Clock_Gen_100Hz:loopcount[4]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000010000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\,
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\,
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\,
	datad => \ALT_INV_Clock_Gen_100Hz:loopcount[4]~q\,
	datae => \ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\,
	dataf => \ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\,
	combout => \Equal0~0_combout\);

-- Location: LABCELL_X46_Y1_N42
\clk_100~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_100~0_combout\ = ( \Clock_Gen_100Hz:loopcount[9]~q\ & ( \clk_100~q\ ) ) # ( !\Clock_Gen_100Hz:loopcount[9]~q\ & ( \clk_100~q\ & ( (!\Equal0~0_combout\) # ((!\Equal0~2_combout\) # ((!\Equal0~1_combout\) # 
-- (!\Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\))) ) ) ) # ( !\Clock_Gen_100Hz:loopcount[9]~q\ & ( !\clk_100~q\ & ( (\Equal0~0_combout\ & (\Equal0~2_combout\ & (\Equal0~1_combout\ & \Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000011111111111111101111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datab => \ALT_INV_Equal0~2_combout\,
	datac => \ALT_INV_Equal0~1_combout\,
	datad => \ALT_INV_Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\,
	datae => \ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\,
	dataf => \ALT_INV_clk_100~q\,
	combout => \clk_100~0_combout\);

-- Location: FF_X46_Y1_N17
clk_100 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~input_o\,
	asdata => \clk_100~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clk_100~q\);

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

-- Location: LABCELL_X50_Y1_N6
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = ( \FSM.wait1~q\ & ( !\FSM.act3~q\ ) ) # ( !\FSM.wait1~q\ & ( !\FSM.act3~q\ & ( \KEY[3]~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_KEY[3]~input_o\,
	datae => \ALT_INV_FSM.wait1~q\,
	dataf => \ALT_INV_FSM.act3~q\,
	combout => \Selector0~0_combout\);

-- Location: FF_X50_Y1_N8
\FSM.wait1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector0~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.wait1~q\);

-- Location: LABCELL_X50_Y1_N0
\n0_disp~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_disp~7_combout\ = ( \FSM.wait1~q\ & ( !\FSM.wait2~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_FSM.wait2~q\,
	dataf => \ALT_INV_FSM.wait1~q\,
	combout => \n0_disp~7_combout\);

-- Location: LABCELL_X50_Y1_N42
\Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = ( !\n0_disp~7_combout\ & ( !\FSM.act3~q\ & ( (!\FSM.act2~q\ & (!\FSM.act1~q\ & (\KEY[3]~input_o\ & !\FSM.wait3~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.act2~q\,
	datab => \ALT_INV_FSM.act1~q\,
	datac => \ALT_INV_KEY[3]~input_o\,
	datad => \ALT_INV_FSM.wait3~q\,
	datae => \ALT_INV_n0_disp~7_combout\,
	dataf => \ALT_INV_FSM.act3~q\,
	combout => \Selector1~0_combout\);

-- Location: FF_X50_Y1_N44
\FSM.wait2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector1~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.wait2~q\);

-- Location: LABCELL_X50_Y1_N57
\Selector6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector6~0_combout\ = ( \FSM.wait2~q\ & ( !\KEY[3]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[3]~input_o\,
	dataf => \ALT_INV_FSM.wait2~q\,
	combout => \Selector6~0_combout\);

-- Location: FF_X50_Y1_N59
\FSM.act1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector6~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.act1~q\);

-- Location: LABCELL_X50_Y1_N15
\Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = ((!\KEY[3]~input_o\ & \FSM.wait3~q\)) # (\FSM.act1~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111110101111000011111010111100001111101011110000111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[3]~input_o\,
	datac => \ALT_INV_FSM.act1~q\,
	datad => \ALT_INV_FSM.wait3~q\,
	combout => \Selector3~0_combout\);

-- Location: FF_X50_Y1_N17
\FSM.wait3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector3~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.wait3~q\);

-- Location: LABCELL_X50_Y1_N54
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = (\KEY[3]~input_o\ & \FSM.wait3~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000100010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[3]~input_o\,
	datab => \ALT_INV_FSM.wait3~q\,
	combout => \Selector4~0_combout\);

-- Location: FF_X50_Y1_N56
\FSM.act2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector4~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.act2~q\);

-- Location: LABCELL_X50_Y1_N12
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = ( \FSM.act2~q\ ) # ( !\FSM.act2~q\ & ( (\KEY[3]~input_o\ & \FSM.wait4~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[3]~input_o\,
	datad => \ALT_INV_FSM.wait4~q\,
	dataf => \ALT_INV_FSM.act2~q\,
	combout => \Selector5~0_combout\);

-- Location: FF_X50_Y1_N14
\FSM.wait4\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector5~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.wait4~q\);

-- Location: LABCELL_X50_Y1_N33
\n0_save[3]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_save[3]~1_combout\ = ( !\KEY[3]~input_o\ & ( \FSM.wait4~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_KEY[3]~input_o\,
	dataf => \ALT_INV_FSM.wait4~q\,
	combout => \n0_save[3]~1_combout\);

-- Location: FF_X50_Y1_N35
\FSM.act3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \n0_save[3]~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.act3~q\);

-- Location: LABCELL_X50_Y1_N36
\Selector7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector7~0_combout\ = ( \brst~q\ & ( !\FSM.act3~q\ ) ) # ( !\brst~q\ & ( (!\FSM.act3~q\ & ((\FSM.act2~q\) # (\FSM.act1~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010101000101010001010100010101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.act3~q\,
	datab => \ALT_INV_FSM.act1~q\,
	datac => \ALT_INV_FSM.act2~q\,
	dataf => \ALT_INV_brst~q\,
	combout => \Selector7~0_combout\);

-- Location: FF_X50_Y1_N32
brst : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Selector7~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \brst~q\);

-- Location: FF_X47_Y1_N35
\LEDR[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \LEDR[0]~0_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \LEDR[0]~reg0_q\);

-- Location: LABCELL_X50_Y1_N39
\Selector8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector8~0_combout\ = ( \FSM.act3~q\ & ( \FSM.act1~q\ ) ) # ( !\FSM.act3~q\ & ( ((!\FSM.act2~q\ & \bgo~q\)) # (\FSM.act1~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001111110011001100111111001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_FSM.act1~q\,
	datac => \ALT_INV_FSM.act2~q\,
	datad => \ALT_INV_bgo~q\,
	dataf => \ALT_INV_FSM.act3~q\,
	combout => \Selector8~0_combout\);

-- Location: FF_X50_Y1_N40
bgo : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector8~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bgo~q\);

-- Location: MLABCELL_X47_Y1_N54
\n2_curr[0]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_curr[0]~2_combout\ = ( \Equal1~0_combout\ & ( \bgo~q\ & ( !\n2_curr[0]~DUPLICATE_q\ $ (((!\Equal2~0_combout\) # ((\Running_Counter~0_combout\ & \Equal3~0_combout\)))) ) ) ) # ( !\Equal1~0_combout\ & ( \bgo~q\ & ( \n2_curr[0]~DUPLICATE_q\ ) ) ) # ( 
-- \Equal1~0_combout\ & ( !\bgo~q\ & ( \n2_curr[0]~DUPLICATE_q\ ) ) ) # ( !\Equal1~0_combout\ & ( !\bgo~q\ & ( \n2_curr[0]~DUPLICATE_q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111111100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Running_Counter~0_combout\,
	datab => \ALT_INV_Equal3~0_combout\,
	datac => \ALT_INV_n2_curr[0]~DUPLICATE_q\,
	datad => \ALT_INV_Equal2~0_combout\,
	datae => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n2_curr[0]~2_combout\);

-- Location: FF_X46_Y1_N40
\n2_curr[0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n2_curr[0]~2_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \n2_curr[0]~DUPLICATE_q\);

-- Location: MLABCELL_X47_Y1_N51
\n2_curr[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_curr[2]~0_combout\ = ( \n2_curr[0]~DUPLICATE_q\ & ( !n2_curr(2) ) ) # ( !\n2_curr[0]~DUPLICATE_q\ & ( (!n2_curr(2) & (n2_curr(1))) # (n2_curr(2) & (!n2_curr(1) & n2_curr(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010011000100110001001100010011010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2_curr(2),
	datab => ALT_INV_n2_curr(1),
	datac => ALT_INV_n2_curr(3),
	dataf => \ALT_INV_n2_curr[0]~DUPLICATE_q\,
	combout => \n2_curr[2]~0_combout\);

-- Location: LABCELL_X46_Y1_N21
\n2_curr[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_curr[2]~1_combout\ = ( \Equal1~0_combout\ & ( \bgo~q\ & ( (!\Equal2~0_combout\ & (n2_curr(2))) # (\Equal2~0_combout\ & ((!\Running_Counter~1_combout\ & ((!\n2_curr[2]~0_combout\))) # (\Running_Counter~1_combout\ & (n2_curr(2))))) ) ) ) # ( 
-- !\Equal1~0_combout\ & ( \bgo~q\ & ( n2_curr(2) ) ) ) # ( \Equal1~0_combout\ & ( !\bgo~q\ & ( n2_curr(2) ) ) ) # ( !\Equal1~0_combout\ & ( !\bgo~q\ & ( n2_curr(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010111010101000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2_curr(2),
	datab => \ALT_INV_Equal2~0_combout\,
	datac => \ALT_INV_Running_Counter~1_combout\,
	datad => \ALT_INV_n2_curr[2]~0_combout\,
	datae => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n2_curr[2]~1_combout\);

-- Location: FF_X46_Y1_N26
\n2_curr[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n2_curr[2]~1_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2_curr(2));

-- Location: MLABCELL_X47_Y1_N48
\Equal3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~1_combout\ = ( !\n2_curr[0]~DUPLICATE_q\ & ( (n2_curr(2) & !n2_curr(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001000100010001000100010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2_curr(2),
	datab => ALT_INV_n2_curr(1),
	dataf => \ALT_INV_n2_curr[0]~DUPLICATE_q\,
	combout => \Equal3~1_combout\);

-- Location: MLABCELL_X47_Y1_N0
\n2_curr[3]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_curr[3]~5_combout\ = ( \Equal1~0_combout\ & ( \bgo~q\ & ( (!\Equal3~1_combout\ & (((n2_curr(3))))) # (\Equal3~1_combout\ & ((!\Equal2~0_combout\ & ((n2_curr(3)))) # (\Equal2~0_combout\ & (!\Running_Counter~0_combout\ & !n2_curr(3))))) ) ) ) # ( 
-- !\Equal1~0_combout\ & ( \bgo~q\ & ( n2_curr(3) ) ) ) # ( \Equal1~0_combout\ & ( !\bgo~q\ & ( n2_curr(3) ) ) ) # ( !\Equal1~0_combout\ & ( !\bgo~q\ & ( n2_curr(3) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111111110001000011101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal3~1_combout\,
	datab => \ALT_INV_Equal2~0_combout\,
	datac => \ALT_INV_Running_Counter~0_combout\,
	datad => ALT_INV_n2_curr(3),
	datae => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n2_curr[3]~5_combout\);

-- Location: FF_X46_Y1_N38
\n2_curr[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n2_curr[3]~5_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2_curr(3));

-- Location: MLABCELL_X47_Y1_N27
\n2_curr[1]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_curr[1]~3_combout\ = ( \n2_curr[0]~DUPLICATE_q\ & ( n2_curr(1) ) ) # ( !\n2_curr[0]~DUPLICATE_q\ & ( (!n2_curr(1) & ((!n2_curr(2)) # (n2_curr(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000001010000111100000101000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2_curr(3),
	datac => ALT_INV_n2_curr(1),
	datad => ALT_INV_n2_curr(2),
	dataf => \ALT_INV_n2_curr[0]~DUPLICATE_q\,
	combout => \n2_curr[1]~3_combout\);

-- Location: MLABCELL_X47_Y1_N30
\n2_curr[1]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_curr[1]~4_combout\ = ( \Equal1~0_combout\ & ( \bgo~q\ & ( (!\Running_Counter~1_combout\ & ((!\Equal2~0_combout\ & (n2_curr(1))) # (\Equal2~0_combout\ & ((\n2_curr[1]~3_combout\))))) # (\Running_Counter~1_combout\ & (n2_curr(1))) ) ) ) # ( 
-- !\Equal1~0_combout\ & ( \bgo~q\ & ( n2_curr(1) ) ) ) # ( \Equal1~0_combout\ & ( !\bgo~q\ & ( n2_curr(1) ) ) ) # ( !\Equal1~0_combout\ & ( !\bgo~q\ & ( n2_curr(1) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100011011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Running_Counter~1_combout\,
	datab => ALT_INV_n2_curr(1),
	datac => \ALT_INV_n2_curr[1]~3_combout\,
	datad => \ALT_INV_Equal2~0_combout\,
	datae => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n2_curr[1]~4_combout\);

-- Location: FF_X46_Y1_N19
\n2_curr[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n2_curr[1]~4_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2_curr(1));

-- Location: MLABCELL_X47_Y1_N6
\Equal3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~0_combout\ = ( n2_curr(2) & ( !\n2_curr[0]~DUPLICATE_q\ & ( (!n2_curr(1) & !n2_curr(3)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110000001100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_n2_curr(1),
	datac => ALT_INV_n2_curr(3),
	datae => ALT_INV_n2_curr(2),
	dataf => \ALT_INV_n2_curr[0]~DUPLICATE_q\,
	combout => \Equal3~0_combout\);

-- Location: LABCELL_X46_Y1_N6
\n0_curr[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_curr[0]~1_combout\ = ( \Equal1~0_combout\ & ( \Equal3~0_combout\ & ( !n0_curr(0) $ (((!\bgo~q\) # ((\Running_Counter~0_combout\ & \Equal2~0_combout\)))) ) ) ) # ( !\Equal1~0_combout\ & ( \Equal3~0_combout\ & ( !n0_curr(0) $ (!\bgo~q\) ) ) ) # ( 
-- \Equal1~0_combout\ & ( !\Equal3~0_combout\ & ( !n0_curr(0) $ (!\bgo~q\) ) ) ) # ( !\Equal1~0_combout\ & ( !\Equal3~0_combout\ & ( !n0_curr(0) $ (!\bgo~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110000111100001111000011110000111100001111000011110000111001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Running_Counter~0_combout\,
	datab => ALT_INV_n0_curr(0),
	datac => \ALT_INV_bgo~q\,
	datad => \ALT_INV_Equal2~0_combout\,
	datae => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_Equal3~0_combout\,
	combout => \n0_curr[0]~1_combout\);

-- Location: FF_X46_Y1_N28
\n0_curr[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n0_curr[0]~1_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0_curr(0));

-- Location: LABCELL_X46_Y1_N57
\n0_curr[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_curr[1]~2_combout\ = ( \bgo~q\ & ( (!\Running_Counter~1_combout\ & (!\Equal1~0_combout\ & (!n0_curr(1) $ (n0_curr(0))))) ) ) # ( !\bgo~q\ & ( n0_curr(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010110010000000000001001000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0_curr(1),
	datab => ALT_INV_n0_curr(0),
	datac => \ALT_INV_Running_Counter~1_combout\,
	datad => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n0_curr[1]~2_combout\);

-- Location: FF_X46_Y1_N58
\n0_curr[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	d => \n0_curr[1]~2_combout\,
	clrn => \brst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0_curr(1));

-- Location: LABCELL_X46_Y1_N0
\n0_curr[2]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_curr[2]~3_combout\ = ( !\Running_Counter~1_combout\ & ( \bgo~q\ & ( (!n0_curr(1) & ((!n0_curr(0) & (!n0_curr(3) & !n0_curr(2))) # (n0_curr(0) & ((n0_curr(2)))))) # (n0_curr(1) & (((n0_curr(2))))) ) ) ) # ( \Running_Counter~1_combout\ & ( !\bgo~q\ & ( 
-- n0_curr(2) ) ) ) # ( !\Running_Counter~1_combout\ & ( !\bgo~q\ & ( n0_curr(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111110000000011101110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0_curr(1),
	datab => ALT_INV_n0_curr(0),
	datac => ALT_INV_n0_curr(3),
	datad => ALT_INV_n0_curr(2),
	datae => \ALT_INV_Running_Counter~1_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n0_curr[2]~3_combout\);

-- Location: FF_X46_Y1_N47
\n0_curr[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n0_curr[2]~3_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0_curr(2));

-- Location: LABCELL_X46_Y1_N51
\Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = ( !n0_curr(1) & ( (!n0_curr(0) & !n0_curr(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_n0_curr(0),
	datad => ALT_INV_n0_curr(2),
	dataf => ALT_INV_n0_curr(1),
	combout => \Equal1~1_combout\);

-- Location: LABCELL_X46_Y1_N12
\n0_curr[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_curr[3]~0_combout\ = ( n0_curr(3) & ( \Equal1~1_combout\ & ( (!\bgo~q\) # ((\Equal3~0_combout\ & (\Running_Counter~0_combout\ & \Equal2~0_combout\))) ) ) ) # ( !n0_curr(3) & ( \Equal1~1_combout\ & ( \bgo~q\ ) ) ) # ( n0_curr(3) & ( !\Equal1~1_combout\ 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111101010101010101011010101010101011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_bgo~q\,
	datab => \ALT_INV_Equal3~0_combout\,
	datac => \ALT_INV_Running_Counter~0_combout\,
	datad => \ALT_INV_Equal2~0_combout\,
	datae => ALT_INV_n0_curr(3),
	dataf => \ALT_INV_Equal1~1_combout\,
	combout => \n0_curr[3]~0_combout\);

-- Location: FF_X46_Y1_N23
\n0_curr[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n0_curr[3]~0_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0_curr(3));

-- Location: FF_X46_Y1_N46
\n0_curr[2]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n0_curr[2]~3_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \n0_curr[2]~DUPLICATE_q\);

-- Location: LABCELL_X46_Y1_N54
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( !\n0_curr[2]~DUPLICATE_q\ & ( (!n0_curr(1) & (!n0_curr(0) & n0_curr(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000000010000000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0_curr(1),
	datab => ALT_INV_n0_curr(0),
	datac => ALT_INV_n0_curr(3),
	dataf => \ALT_INV_n0_curr[2]~DUPLICATE_q\,
	combout => \Equal1~0_combout\);

-- Location: LABCELL_X48_Y1_N24
\n3_curr[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3_curr[3]~0_combout\ = ( \Equal2~0_combout\ & ( (\Equal1~0_combout\ & (!\Running_Counter~0_combout\ & (\bgo~q\ & \Equal3~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001000000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal1~0_combout\,
	datab => \ALT_INV_Running_Counter~0_combout\,
	datac => \ALT_INV_bgo~q\,
	datad => \ALT_INV_Equal3~0_combout\,
	dataf => \ALT_INV_Equal2~0_combout\,
	combout => \n3_curr[3]~0_combout\);

-- Location: LABCELL_X48_Y1_N42
\n3_curr[0]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3_curr[0]~3_combout\ = ( \Equal1~0_combout\ & ( \bgo~q\ & ( !n3_curr(0) $ (((!\Equal2~0_combout\) # ((!\Equal3~0_combout\) # (\Running_Counter~0_combout\)))) ) ) ) # ( !\Equal1~0_combout\ & ( \bgo~q\ & ( n3_curr(0) ) ) ) # ( \Equal1~0_combout\ & ( 
-- !\bgo~q\ & ( n3_curr(0) ) ) ) # ( !\Equal1~0_combout\ & ( !\bgo~q\ & ( n3_curr(0) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011011000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~0_combout\,
	datab => ALT_INV_n3_curr(0),
	datac => \ALT_INV_Equal3~0_combout\,
	datad => \ALT_INV_Running_Counter~0_combout\,
	datae => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n3_curr[0]~3_combout\);

-- Location: FF_X47_Y1_N4
\n3_curr[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n3_curr[0]~3_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3_curr(0));

-- Location: LABCELL_X48_Y1_N9
\n3_curr[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3_curr[1]~2_combout\ = ( n3_curr(0) & ( !\n3_curr[3]~0_combout\ $ (!n3_curr(1)) ) ) # ( !n3_curr(0) & ( n3_curr(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111101011010010110100101101001011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n3_curr[3]~0_combout\,
	datac => ALT_INV_n3_curr(1),
	dataf => ALT_INV_n3_curr(0),
	combout => \n3_curr[1]~2_combout\);

-- Location: FF_X47_Y1_N58
\n3_curr[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n3_curr[1]~2_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3_curr(1));

-- Location: LABCELL_X48_Y1_N6
\n3_curr[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3_curr[2]~1_combout\ = ( n3_curr(2) & ( (!\n3_curr[3]~0_combout\) # ((!n3_curr(0)) # (n3_curr(1))) ) ) # ( !n3_curr(2) & ( (\n3_curr[3]~0_combout\ & (n3_curr(0) & !n3_curr(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100000000000100010000000011101110111111111110111011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n3_curr[3]~0_combout\,
	datab => ALT_INV_n3_curr(0),
	datad => ALT_INV_n3_curr(1),
	dataf => ALT_INV_n3_curr(2),
	combout => \n3_curr[2]~1_combout\);

-- Location: FF_X46_Y1_N2
\n3_curr[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n3_curr[2]~1_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3_curr(2));

-- Location: LABCELL_X48_Y1_N51
\Running_Counter~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Running_Counter~2_combout\ = ( !n3_curr(1) & ( n3_curr(0) & ( !n3_curr(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_n3_curr(2),
	datae => ALT_INV_n3_curr(1),
	dataf => ALT_INV_n3_curr(0),
	combout => \Running_Counter~2_combout\);

-- Location: MLABCELL_X47_Y1_N36
\n3_curr[3]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3_curr[3]~4_combout\ = ( \Equal2~0_combout\ & ( \bgo~q\ & ( (n3_curr(3) & ((!\Equal1~0_combout\) # ((!\Running_Counter~2_combout\) # (!\Equal3~0_combout\)))) ) ) ) # ( !\Equal2~0_combout\ & ( \bgo~q\ & ( n3_curr(3) ) ) ) # ( \Equal2~0_combout\ & ( 
-- !\bgo~q\ & ( n3_curr(3) ) ) ) # ( !\Equal2~0_combout\ & ( !\bgo~q\ & ( n3_curr(3) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal1~0_combout\,
	datab => ALT_INV_n3_curr(3),
	datac => \ALT_INV_Running_Counter~2_combout\,
	datad => \ALT_INV_Equal3~0_combout\,
	datae => \ALT_INV_Equal2~0_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n3_curr[3]~4_combout\);

-- Location: FF_X46_Y1_N56
\n3_curr[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n3_curr[3]~4_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3_curr(3));

-- Location: LABCELL_X48_Y1_N39
\Running_Counter~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Running_Counter~0_combout\ = ( n3_curr(0) & ( (!n3_curr(2) & (!n3_curr(1) & !n3_curr(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010100000000000001010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n3_curr(2),
	datac => ALT_INV_n3_curr(1),
	datad => ALT_INV_n3_curr(3),
	dataf => ALT_INV_n3_curr(0),
	combout => \Running_Counter~0_combout\);

-- Location: LABCELL_X48_Y1_N36
\Running_Counter~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Running_Counter~1_combout\ = ( \Equal1~0_combout\ & ( (\Running_Counter~0_combout\ & (\Equal2~0_combout\ & \Equal3~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Running_Counter~0_combout\,
	datac => \ALT_INV_Equal2~0_combout\,
	datad => \ALT_INV_Equal3~0_combout\,
	dataf => \ALT_INV_Equal1~0_combout\,
	combout => \Running_Counter~1_combout\);

-- Location: FF_X46_Y1_N35
\n1_curr[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n1_curr[1]~2_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1_curr(1));

-- Location: FF_X46_Y1_N10
\n1_curr[0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n1_curr[0]~1_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \n1_curr[0]~DUPLICATE_q\);

-- Location: LABCELL_X48_Y1_N21
\n1_curr[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1_curr[0]~1_combout\ = ( \n1_curr[0]~DUPLICATE_q\ & ( \bgo~q\ & ( (!\Equal1~0_combout\) # ((\Equal3~0_combout\ & (\Running_Counter~0_combout\ & \Equal2~0_combout\))) ) ) ) # ( !\n1_curr[0]~DUPLICATE_q\ & ( \bgo~q\ & ( (\Equal1~0_combout\ & 
-- ((!\Equal3~0_combout\) # ((!\Running_Counter~0_combout\) # (!\Equal2~0_combout\)))) ) ) ) # ( \n1_curr[0]~DUPLICATE_q\ & ( !\bgo~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100110011001100101100110011001101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal3~0_combout\,
	datab => \ALT_INV_Equal1~0_combout\,
	datac => \ALT_INV_Running_Counter~0_combout\,
	datad => \ALT_INV_Equal2~0_combout\,
	datae => \ALT_INV_n1_curr[0]~DUPLICATE_q\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n1_curr[0]~1_combout\);

-- Location: FF_X46_Y1_N11
\n1_curr[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n1_curr[0]~1_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1_curr(0));

-- Location: LABCELL_X46_Y1_N36
\n1_curr[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1_curr[1]~2_combout\ = ( \Running_Counter~1_combout\ & ( \bgo~q\ & ( n1_curr(1) ) ) ) # ( !\Running_Counter~1_combout\ & ( \bgo~q\ & ( (!\Equal1~0_combout\ & (((n1_curr(1))))) # (\Equal1~0_combout\ & (!\Equal2~0_combout\ & (!n1_curr(1) $ (n1_curr(0))))) 
-- ) ) ) # ( \Running_Counter~1_combout\ & ( !\bgo~q\ & ( n1_curr(1) ) ) ) # ( !\Running_Counter~1_combout\ & ( !\bgo~q\ & ( n1_curr(1) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111101001010000011100000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal1~0_combout\,
	datab => \ALT_INV_Equal2~0_combout\,
	datac => ALT_INV_n1_curr(1),
	datad => ALT_INV_n1_curr(0),
	datae => \ALT_INV_Running_Counter~1_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n1_curr[1]~2_combout\);

-- Location: FF_X46_Y1_N34
\n1_curr[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n1_curr[1]~2_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \n1_curr[1]~DUPLICATE_q\);

-- Location: LABCELL_X48_Y1_N30
\Equal2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = ( !\n1_curr[0]~DUPLICATE_q\ & ( (!n1_curr(2) & !\n1_curr[1]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010001000100010001000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1_curr(2),
	datab => \ALT_INV_n1_curr[1]~DUPLICATE_q\,
	dataf => \ALT_INV_n1_curr[0]~DUPLICATE_q\,
	combout => \Equal2~1_combout\);

-- Location: LABCELL_X48_Y1_N12
\n1_curr[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1_curr[3]~0_combout\ = ( \Equal1~0_combout\ & ( \bgo~q\ & ( (!\Equal2~1_combout\ & (((n1_curr(3))))) # (\Equal2~1_combout\ & ((!n1_curr(3)) # ((\Equal3~0_combout\ & \Running_Counter~0_combout\)))) ) ) ) # ( !\Equal1~0_combout\ & ( \bgo~q\ & ( n1_curr(3) 
-- ) ) ) # ( \Equal1~0_combout\ & ( !\bgo~q\ & ( n1_curr(3) ) ) ) # ( !\Equal1~0_combout\ & ( !\bgo~q\ & ( n1_curr(3) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110011110000111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal3~0_combout\,
	datab => \ALT_INV_Equal2~1_combout\,
	datac => ALT_INV_n1_curr(3),
	datad => \ALT_INV_Running_Counter~0_combout\,
	datae => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \n1_curr[3]~0_combout\);

-- Location: FF_X47_Y1_N40
\n1_curr[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n1_curr[3]~0_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1_curr(3));

-- Location: LABCELL_X48_Y1_N27
\Equal2~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~2_combout\ = ( !\n1_curr[0]~DUPLICATE_q\ & ( !\n1_curr[1]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_n1_curr[1]~DUPLICATE_q\,
	dataf => \ALT_INV_n1_curr[0]~DUPLICATE_q\,
	combout => \Equal2~2_combout\);

-- Location: LABCELL_X48_Y1_N0
\n1_curr[2]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1_curr[2]~3_combout\ = ( \Equal2~2_combout\ & ( \Equal1~0_combout\ & ( (!n1_curr(2) & (!\Running_Counter~1_combout\ & (\bgo~q\ & !n1_curr(3)))) # (n1_curr(2) & (((!\bgo~q\)) # (\Running_Counter~1_combout\))) ) ) ) # ( !\Equal2~2_combout\ & ( 
-- \Equal1~0_combout\ & ( n1_curr(2) ) ) ) # ( \Equal2~2_combout\ & ( !\Equal1~0_combout\ & ( n1_curr(2) ) ) ) # ( !\Equal2~2_combout\ & ( !\Equal1~0_combout\ & ( n1_curr(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101100101010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1_curr(2),
	datab => \ALT_INV_Running_Counter~1_combout\,
	datac => \ALT_INV_bgo~q\,
	datad => ALT_INV_n1_curr(3),
	datae => \ALT_INV_Equal2~2_combout\,
	dataf => \ALT_INV_Equal1~0_combout\,
	combout => \n1_curr[2]~3_combout\);

-- Location: FF_X46_Y1_N44
\n1_curr[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n1_curr[2]~3_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1_curr(2));

-- Location: LABCELL_X48_Y1_N33
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = ( !\n1_curr[0]~DUPLICATE_q\ & ( (!n1_curr(2) & (!\n1_curr[1]~DUPLICATE_q\ & n1_curr(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000000010000000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1_curr(2),
	datab => \ALT_INV_n1_curr[1]~DUPLICATE_q\,
	datac => ALT_INV_n1_curr(3),
	dataf => \ALT_INV_n1_curr[0]~DUPLICATE_q\,
	combout => \Equal2~0_combout\);

-- Location: MLABCELL_X47_Y1_N45
\LEDR[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~0_combout\ = ( \Equal1~0_combout\ & ( \bgo~q\ & ( (\Equal2~0_combout\ & (\Equal3~0_combout\ & \Running_Counter~0_combout\)) ) ) ) # ( \Equal1~0_combout\ & ( !\bgo~q\ & ( \LEDR[0]~reg0_q\ ) ) ) # ( !\Equal1~0_combout\ & ( !\bgo~q\ & ( 
-- \LEDR[0]~reg0_q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LEDR[0]~reg0_q\,
	datab => \ALT_INV_Equal2~0_combout\,
	datac => \ALT_INV_Equal3~0_combout\,
	datad => \ALT_INV_Running_Counter~0_combout\,
	datae => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_bgo~q\,
	combout => \LEDR[0]~0_combout\);

-- Location: FF_X47_Y1_N34
\LEDR[0]~reg0DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \LEDR[0]~0_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \LEDR[0]~reg0DUPLICATE_q\);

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

-- Location: LABCELL_X51_Y1_N3
\n0_save[3]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_save[3]~2_combout\ = ( !n0_curr(3) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_n0_curr(3),
	combout => \n0_save[3]~2_combout\);

-- Location: LABCELL_X50_Y1_N48
\n0_save[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_save[3]~0_combout\ = ( !\KEY[3]~input_o\ & ( \FSM.wait4~q\ & ( \KEY[0]~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_KEY[3]~input_o\,
	dataf => \ALT_INV_FSM.wait4~q\,
	combout => \n0_save[3]~0_combout\);

-- Location: FF_X51_Y1_N5
\n0_save[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \n0_save[3]~2_combout\,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0_save(3));

-- Location: LABCELL_X51_Y1_N6
\n0_disp[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_disp[3]~3_combout\ = ( n0_save(3) & ( n0_curr(3) & ( (!\KEY[2]~input_o\ & (((!\FSM.wait1~q\) # (\FSM.act3~q\)) # (\FSM.wait2~q\))) ) ) ) # ( n0_save(3) & ( !n0_curr(3) ) ) # ( !n0_save(3) & ( !n0_curr(3) & ( ((!\FSM.wait2~q\ & (\FSM.wait1~q\ & 
-- !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101110101010101111111111111111100000000000000001010001010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[2]~input_o\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_FSM.wait1~q\,
	datad => \ALT_INV_FSM.act3~q\,
	datae => ALT_INV_n0_save(3),
	dataf => ALT_INV_n0_curr(3),
	combout => \n0_disp[3]~3_combout\);

-- Location: FF_X51_Y1_N20
\n0_save[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \n0_curr[2]~DUPLICATE_q\,
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0_save(2));

-- Location: LABCELL_X51_Y1_N18
\n0_disp[2]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_disp[2]~6_combout\ = ( n0_save(2) & ( \n0_curr[2]~DUPLICATE_q\ ) ) # ( !n0_save(2) & ( \n0_curr[2]~DUPLICATE_q\ & ( ((\FSM.wait1~q\ & (!\FSM.wait2~q\ & !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n0_save(2) & ( !\n0_curr[2]~DUPLICATE_q\ & ( 
-- (!\KEY[2]~input_o\ & ((!\FSM.wait1~q\) # ((\FSM.act3~q\) # (\FSM.wait2~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101100001111000001001111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait1~q\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_KEY[2]~input_o\,
	datad => \ALT_INV_FSM.act3~q\,
	datae => ALT_INV_n0_save(2),
	dataf => \ALT_INV_n0_curr[2]~DUPLICATE_q\,
	combout => \n0_disp[2]~6_combout\);

-- Location: FF_X51_Y1_N44
\n0_save[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => n0_curr(0),
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0_save(0));

-- Location: LABCELL_X51_Y1_N42
\n0_disp[0]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_disp[0]~4_combout\ = ( n0_save(0) & ( n0_curr(0) ) ) # ( !n0_save(0) & ( n0_curr(0) & ( ((\FSM.wait1~q\ & (!\FSM.wait2~q\ & !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n0_save(0) & ( !n0_curr(0) & ( (!\KEY[2]~input_o\ & ((!\FSM.wait1~q\) # 
-- ((\FSM.act3~q\) # (\FSM.wait2~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101100001111000001001111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait1~q\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_KEY[2]~input_o\,
	datad => \ALT_INV_FSM.act3~q\,
	datae => ALT_INV_n0_save(0),
	dataf => ALT_INV_n0_curr(0),
	combout => \n0_disp[0]~4_combout\);

-- Location: FF_X51_Y1_N47
\n0_save[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => n0_curr(1),
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0_save(1));

-- Location: LABCELL_X51_Y1_N45
\n0_disp[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0_disp[1]~5_combout\ = ( n0_save(1) & ( n0_curr(1) ) ) # ( !n0_save(1) & ( n0_curr(1) & ( ((\FSM.wait1~q\ & (!\FSM.wait2~q\ & !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n0_save(1) & ( !n0_curr(1) & ( (!\KEY[2]~input_o\ & ((!\FSM.wait1~q\) # 
-- ((\FSM.act3~q\) # (\FSM.wait2~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101111110000000001000000111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait1~q\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_FSM.act3~q\,
	datad => \ALT_INV_KEY[2]~input_o\,
	datae => ALT_INV_n0_save(1),
	dataf => ALT_INV_n0_curr(1),
	combout => \n0_disp[1]~5_combout\);

-- Location: MLABCELL_X52_Y1_N30
\display0|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~0_combout\ = ( \n0_disp[0]~4_combout\ & ( \n0_disp[1]~5_combout\ & ( \n0_disp[3]~3_combout\ ) ) ) # ( !\n0_disp[0]~4_combout\ & ( \n0_disp[1]~5_combout\ & ( \n0_disp[3]~3_combout\ ) ) ) # ( \n0_disp[0]~4_combout\ & ( 
-- !\n0_disp[1]~5_combout\ & ( !\n0_disp[3]~3_combout\ $ (\n0_disp[2]~6_combout\) ) ) ) # ( !\n0_disp[0]~4_combout\ & ( !\n0_disp[1]~5_combout\ & ( \n0_disp[2]~6_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011100110011001100101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n0_disp[3]~3_combout\,
	datab => \ALT_INV_n0_disp[2]~6_combout\,
	datae => \ALT_INV_n0_disp[0]~4_combout\,
	dataf => \ALT_INV_n0_disp[1]~5_combout\,
	combout => \display0|aout[0]~0_combout\);

-- Location: MLABCELL_X52_Y1_N39
\display0|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[1]~1_combout\ = ( \n0_disp[0]~4_combout\ & ( \n0_disp[1]~5_combout\ & ( \n0_disp[3]~3_combout\ ) ) ) # ( !\n0_disp[0]~4_combout\ & ( \n0_disp[1]~5_combout\ & ( (\n0_disp[3]~3_combout\) # (\n0_disp[2]~6_combout\) ) ) ) # ( 
-- \n0_disp[0]~4_combout\ & ( !\n0_disp[1]~5_combout\ & ( \n0_disp[2]~6_combout\ ) ) ) # ( !\n0_disp[0]~4_combout\ & ( !\n0_disp[1]~5_combout\ & ( (\n0_disp[2]~6_combout\ & \n0_disp[3]~3_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000011110000111100001111111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_n0_disp[2]~6_combout\,
	datad => \ALT_INV_n0_disp[3]~3_combout\,
	datae => \ALT_INV_n0_disp[0]~4_combout\,
	dataf => \ALT_INV_n0_disp[1]~5_combout\,
	combout => \display0|aout[1]~1_combout\);

-- Location: MLABCELL_X52_Y1_N12
\display0|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~2_combout\ = ( \n0_disp[0]~4_combout\ & ( \n0_disp[1]~5_combout\ & ( \n0_disp[3]~3_combout\ ) ) ) # ( !\n0_disp[0]~4_combout\ & ( \n0_disp[1]~5_combout\ & ( (!\n0_disp[2]~6_combout\) # (\n0_disp[3]~3_combout\) ) ) ) # ( 
-- \n0_disp[0]~4_combout\ & ( !\n0_disp[1]~5_combout\ & ( (\n0_disp[3]~3_combout\ & \n0_disp[2]~6_combout\) ) ) ) # ( !\n0_disp[0]~4_combout\ & ( !\n0_disp[1]~5_combout\ & ( (\n0_disp[3]~3_combout\ & \n0_disp[2]~6_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000111011101110111010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n0_disp[3]~3_combout\,
	datab => \ALT_INV_n0_disp[2]~6_combout\,
	datae => \ALT_INV_n0_disp[0]~4_combout\,
	dataf => \ALT_INV_n0_disp[1]~5_combout\,
	combout => \display0|aout[2]~2_combout\);

-- Location: LABCELL_X51_Y1_N54
\display0|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~3_combout\ = ( \n0_disp[3]~3_combout\ & ( ((\n0_disp[1]~5_combout\) # (\n0_disp[2]~6_combout\)) # (\n0_disp[0]~4_combout\) ) ) # ( !\n0_disp[3]~3_combout\ & ( (!\n0_disp[0]~4_combout\ & (\n0_disp[2]~6_combout\ & !\n0_disp[1]~5_combout\)) 
-- # (\n0_disp[0]~4_combout\ & (!\n0_disp[2]~6_combout\ $ (\n0_disp[1]~5_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110000000011001111000000001100111111111111110011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_n0_disp[0]~4_combout\,
	datac => \ALT_INV_n0_disp[2]~6_combout\,
	datad => \ALT_INV_n0_disp[1]~5_combout\,
	dataf => \ALT_INV_n0_disp[3]~3_combout\,
	combout => \display0|aout[3]~3_combout\);

-- Location: MLABCELL_X52_Y1_N48
\display0|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~4_combout\ = ( \n0_disp[0]~4_combout\ & ( \n0_disp[1]~5_combout\ ) ) # ( !\n0_disp[0]~4_combout\ & ( \n0_disp[1]~5_combout\ & ( \n0_disp[3]~3_combout\ ) ) ) # ( \n0_disp[0]~4_combout\ & ( !\n0_disp[1]~5_combout\ ) ) # ( 
-- !\n0_disp[0]~4_combout\ & ( !\n0_disp[1]~5_combout\ & ( \n0_disp[2]~6_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011111111111111111101010101010101011111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n0_disp[3]~3_combout\,
	datab => \ALT_INV_n0_disp[2]~6_combout\,
	datae => \ALT_INV_n0_disp[0]~4_combout\,
	dataf => \ALT_INV_n0_disp[1]~5_combout\,
	combout => \display0|aout[4]~4_combout\);

-- Location: MLABCELL_X52_Y1_N27
\display0|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~5_combout\ = ( \n0_disp[0]~4_combout\ & ( \n0_disp[1]~5_combout\ ) ) # ( !\n0_disp[0]~4_combout\ & ( \n0_disp[1]~5_combout\ & ( (!\n0_disp[2]~6_combout\) # (\n0_disp[3]~3_combout\) ) ) ) # ( \n0_disp[0]~4_combout\ & ( 
-- !\n0_disp[1]~5_combout\ & ( !\n0_disp[2]~6_combout\ $ (\n0_disp[3]~3_combout\) ) ) ) # ( !\n0_disp[0]~4_combout\ & ( !\n0_disp[1]~5_combout\ & ( (\n0_disp[2]~6_combout\ & \n0_disp[3]~3_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111111100000000111111110000111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_n0_disp[2]~6_combout\,
	datad => \ALT_INV_n0_disp[3]~3_combout\,
	datae => \ALT_INV_n0_disp[0]~4_combout\,
	dataf => \ALT_INV_n0_disp[1]~5_combout\,
	combout => \display0|aout[5]~5_combout\);

-- Location: MLABCELL_X52_Y1_N0
\display0|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~6_combout\ = ( \n0_disp[1]~5_combout\ & ( ((\n0_disp[2]~6_combout\ & \n0_disp[0]~4_combout\)) # (\n0_disp[3]~3_combout\) ) ) # ( !\n0_disp[1]~5_combout\ & ( !\n0_disp[2]~6_combout\ $ (\n0_disp[3]~3_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001111000011110000111100001100001111001111110000111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_n0_disp[2]~6_combout\,
	datac => \ALT_INV_n0_disp[3]~3_combout\,
	datad => \ALT_INV_n0_disp[0]~4_combout\,
	dataf => \ALT_INV_n0_disp[1]~5_combout\,
	combout => \display0|aout[6]~6_combout\);

-- Location: FF_X51_Y1_N38
\n1_save[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \n1_curr[1]~DUPLICATE_q\,
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1_save(1));

-- Location: LABCELL_X51_Y1_N36
\n1_disp[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1_disp[1]~2_combout\ = ( n1_save(1) & ( \n1_curr[1]~DUPLICATE_q\ ) ) # ( !n1_save(1) & ( \n1_curr[1]~DUPLICATE_q\ & ( ((\FSM.wait1~q\ & (!\FSM.wait2~q\ & !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n1_save(1) & ( !\n1_curr[1]~DUPLICATE_q\ & ( 
-- (!\KEY[2]~input_o\ & ((!\FSM.wait1~q\) # ((\FSM.act3~q\) # (\FSM.wait2~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101100001111000001001111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait1~q\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_KEY[2]~input_o\,
	datad => \ALT_INV_FSM.act3~q\,
	datae => ALT_INV_n1_save(1),
	dataf => \ALT_INV_n1_curr[1]~DUPLICATE_q\,
	combout => \n1_disp[1]~2_combout\);

-- Location: LABCELL_X51_Y1_N30
\n1_save[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1_save[3]~0_combout\ = ( !n1_curr(3) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_n1_curr(3),
	combout => \n1_save[3]~0_combout\);

-- Location: FF_X51_Y1_N31
\n1_save[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \n1_save[3]~0_combout\,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1_save(3));

-- Location: LABCELL_X51_Y1_N9
\n1_disp[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1_disp[3]~0_combout\ = ( n1_save(3) & ( n1_curr(3) & ( (!\KEY[2]~input_o\ & (((!\FSM.wait1~q\) # (\FSM.act3~q\)) # (\FSM.wait2~q\))) ) ) ) # ( n1_save(3) & ( !n1_curr(3) ) ) # ( !n1_save(3) & ( !n1_curr(3) & ( ((!\FSM.wait2~q\ & (!\FSM.act3~q\ & 
-- \FSM.wait1~q\))) # (\KEY[2]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111010101111111111111111100000000000000001010101000101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[2]~input_o\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_FSM.act3~q\,
	datad => \ALT_INV_FSM.wait1~q\,
	datae => ALT_INV_n1_save(3),
	dataf => ALT_INV_n1_curr(3),
	combout => \n1_disp[3]~0_combout\);

-- Location: FF_X51_Y1_N23
\n1_save[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \n1_curr[0]~DUPLICATE_q\,
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1_save(0));

-- Location: LABCELL_X51_Y1_N21
\n1_disp[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1_disp[0]~1_combout\ = ( n1_save(0) & ( \n1_curr[0]~DUPLICATE_q\ ) ) # ( !n1_save(0) & ( \n1_curr[0]~DUPLICATE_q\ & ( ((\FSM.wait1~q\ & (!\FSM.wait2~q\ & !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n1_save(0) & ( !\n1_curr[0]~DUPLICATE_q\ & ( 
-- (!\KEY[2]~input_o\ & ((!\FSM.wait1~q\) # ((\FSM.act3~q\) # (\FSM.wait2~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101111110000000001000000111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait1~q\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_FSM.act3~q\,
	datad => \ALT_INV_KEY[2]~input_o\,
	datae => ALT_INV_n1_save(0),
	dataf => \ALT_INV_n1_curr[0]~DUPLICATE_q\,
	combout => \n1_disp[0]~1_combout\);

-- Location: FF_X51_Y1_N41
\n1_save[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => n1_curr(2),
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1_save(2));

-- Location: LABCELL_X51_Y1_N39
\n1_disp[2]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1_disp[2]~3_combout\ = ( n1_save(2) & ( n1_curr(2) ) ) # ( !n1_save(2) & ( n1_curr(2) & ( ((\FSM.wait1~q\ & (!\FSM.wait2~q\ & !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n1_save(2) & ( !n1_curr(2) & ( (!\KEY[2]~input_o\ & ((!\FSM.wait1~q\) # 
-- ((\FSM.act3~q\) # (\FSM.wait2~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101111110000000001000000111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait1~q\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_FSM.act3~q\,
	datad => \ALT_INV_KEY[2]~input_o\,
	datae => ALT_INV_n1_save(2),
	dataf => ALT_INV_n1_curr(2),
	combout => \n1_disp[2]~3_combout\);

-- Location: LABCELL_X50_Y1_N18
\display1|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~0_combout\ = ( \n1_disp[0]~1_combout\ & ( \n1_disp[2]~3_combout\ & ( \n1_disp[3]~0_combout\ ) ) ) # ( !\n1_disp[0]~1_combout\ & ( \n1_disp[2]~3_combout\ & ( (!\n1_disp[1]~2_combout\) # (\n1_disp[3]~0_combout\) ) ) ) # ( 
-- \n1_disp[0]~1_combout\ & ( !\n1_disp[2]~3_combout\ & ( !\n1_disp[1]~2_combout\ $ (\n1_disp[3]~0_combout\) ) ) ) # ( !\n1_disp[0]~1_combout\ & ( !\n1_disp[2]~3_combout\ & ( (\n1_disp[1]~2_combout\ & \n1_disp[3]~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011110000111100001111001111110011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_n1_disp[1]~2_combout\,
	datac => \ALT_INV_n1_disp[3]~0_combout\,
	datae => \ALT_INV_n1_disp[0]~1_combout\,
	dataf => \ALT_INV_n1_disp[2]~3_combout\,
	combout => \display1|aout[0]~0_combout\);

-- Location: LABCELL_X50_Y1_N27
\display1|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~1_combout\ = ( \n1_disp[2]~3_combout\ & ( (!\n1_disp[1]~2_combout\ $ (!\n1_disp[0]~1_combout\)) # (\n1_disp[3]~0_combout\) ) ) # ( !\n1_disp[2]~3_combout\ & ( (\n1_disp[3]~0_combout\ & \n1_disp[1]~2_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000101110111110111010111011111011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n1_disp[3]~0_combout\,
	datab => \ALT_INV_n1_disp[1]~2_combout\,
	datad => \ALT_INV_n1_disp[0]~1_combout\,
	dataf => \ALT_INV_n1_disp[2]~3_combout\,
	combout => \display1|aout[1]~1_combout\);

-- Location: LABCELL_X50_Y1_N3
\display1|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~2_combout\ = ( \n1_disp[2]~3_combout\ & ( \n1_disp[3]~0_combout\ ) ) # ( !\n1_disp[2]~3_combout\ & ( (\n1_disp[1]~2_combout\ & ((!\n1_disp[0]~1_combout\) # (\n1_disp[3]~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001111000010100000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n1_disp[0]~1_combout\,
	datac => \ALT_INV_n1_disp[1]~2_combout\,
	datad => \ALT_INV_n1_disp[3]~0_combout\,
	dataf => \ALT_INV_n1_disp[2]~3_combout\,
	combout => \display1|aout[2]~2_combout\);

-- Location: LABCELL_X51_Y1_N15
\display1|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[3]~3_combout\ = ( \n1_disp[2]~3_combout\ & ( (!\n1_disp[0]~1_combout\ $ (\n1_disp[1]~2_combout\)) # (\n1_disp[3]~0_combout\) ) ) # ( !\n1_disp[2]~3_combout\ & ( (!\n1_disp[1]~2_combout\ & (\n1_disp[0]~1_combout\)) # (\n1_disp[1]~2_combout\ 
-- & ((\n1_disp[3]~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100001111010101010000111110101111010111111010111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n1_disp[0]~1_combout\,
	datac => \ALT_INV_n1_disp[3]~0_combout\,
	datad => \ALT_INV_n1_disp[1]~2_combout\,
	dataf => \ALT_INV_n1_disp[2]~3_combout\,
	combout => \display1|aout[3]~3_combout\);

-- Location: LABCELL_X51_Y1_N33
\display1|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~4_combout\ = ( \n1_disp[2]~3_combout\ & ( ((!\n1_disp[1]~2_combout\) # (\n1_disp[3]~0_combout\)) # (\n1_disp[0]~1_combout\) ) ) # ( !\n1_disp[2]~3_combout\ & ( ((\n1_disp[3]~0_combout\ & \n1_disp[1]~2_combout\)) # 
-- (\n1_disp[0]~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101011111010101010101111111111111010111111111111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n1_disp[0]~1_combout\,
	datac => \ALT_INV_n1_disp[3]~0_combout\,
	datad => \ALT_INV_n1_disp[1]~2_combout\,
	dataf => \ALT_INV_n1_disp[2]~3_combout\,
	combout => \display1|aout[4]~4_combout\);

-- Location: LABCELL_X50_Y1_N24
\display1|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~5_combout\ = ( \n1_disp[2]~3_combout\ & ( ((\n1_disp[1]~2_combout\ & \n1_disp[0]~1_combout\)) # (\n1_disp[3]~0_combout\) ) ) # ( !\n1_disp[2]~3_combout\ & ( ((!\n1_disp[3]~0_combout\ & \n1_disp[0]~1_combout\)) # (\n1_disp[1]~2_combout\) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011101100111011001110110011101101010111010101110101011101010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n1_disp[3]~0_combout\,
	datab => \ALT_INV_n1_disp[1]~2_combout\,
	datac => \ALT_INV_n1_disp[0]~1_combout\,
	dataf => \ALT_INV_n1_disp[2]~3_combout\,
	combout => \display1|aout[5]~5_combout\);

-- Location: LABCELL_X51_Y1_N57
\display1|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~6_combout\ = ( \n1_disp[2]~3_combout\ & ( ((\n1_disp[0]~1_combout\ & \n1_disp[1]~2_combout\)) # (\n1_disp[3]~0_combout\) ) ) # ( !\n1_disp[2]~3_combout\ & ( !\n1_disp[3]~0_combout\ $ (\n1_disp[1]~2_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000001111111100000000111100001111010111110000111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n1_disp[0]~1_combout\,
	datac => \ALT_INV_n1_disp[3]~0_combout\,
	datad => \ALT_INV_n1_disp[1]~2_combout\,
	dataf => \ALT_INV_n1_disp[2]~3_combout\,
	combout => \display1|aout[6]~6_combout\);

-- Location: FF_X46_Y1_N41
\n2_curr[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n2_curr[0]~2_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2_curr(0));

-- Location: FF_X47_Y1_N14
\n2_save[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => n2_curr(0),
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2_save(0));

-- Location: MLABCELL_X47_Y1_N12
\n2_disp[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_disp[0]~1_combout\ = ( n2_save(0) & ( \n2_curr[0]~DUPLICATE_q\ ) ) # ( !n2_save(0) & ( \n2_curr[0]~DUPLICATE_q\ & ( ((!\FSM.wait2~q\ & (\FSM.wait1~q\ & !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n2_save(0) & ( !\n2_curr[0]~DUPLICATE_q\ & ( 
-- (!\KEY[2]~input_o\ & (((!\FSM.wait1~q\) # (\FSM.act3~q\)) # (\FSM.wait2~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110100001111000000101111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait2~q\,
	datab => \ALT_INV_FSM.wait1~q\,
	datac => \ALT_INV_KEY[2]~input_o\,
	datad => \ALT_INV_FSM.act3~q\,
	datae => ALT_INV_n2_save(0),
	dataf => \ALT_INV_n2_curr[0]~DUPLICATE_q\,
	combout => \n2_disp[0]~1_combout\);

-- Location: FF_X47_Y1_N17
\n2_save[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => n2_curr(1),
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2_save(1));

-- Location: MLABCELL_X47_Y1_N15
\n2_disp[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_disp[1]~2_combout\ = ( n2_save(1) & ( n2_curr(1) ) ) # ( !n2_save(1) & ( n2_curr(1) & ( ((!\FSM.wait2~q\ & (\FSM.wait1~q\ & !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n2_save(1) & ( !n2_curr(1) & ( (!\KEY[2]~input_o\ & (((!\FSM.wait1~q\) # 
-- (\FSM.act3~q\)) # (\FSM.wait2~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110111110000000000100000111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait2~q\,
	datab => \ALT_INV_FSM.wait1~q\,
	datac => \ALT_INV_FSM.act3~q\,
	datad => \ALT_INV_KEY[2]~input_o\,
	datae => ALT_INV_n2_save(1),
	dataf => ALT_INV_n2_curr(1),
	combout => \n2_disp[1]~2_combout\);

-- Location: FF_X47_Y1_N20
\n2_save[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => n2_curr(3),
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2_save(3));

-- Location: MLABCELL_X47_Y1_N18
\n2_disp[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_disp[3]~3_combout\ = ( n2_save(3) & ( n2_curr(3) ) ) # ( !n2_save(3) & ( n2_curr(3) & ( ((!\FSM.wait2~q\ & (!\FSM.act3~q\ & \FSM.wait1~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n2_save(3) & ( !n2_curr(3) & ( (!\KEY[2]~input_o\ & (((!\FSM.wait1~q\) # 
-- (\FSM.act3~q\)) # (\FSM.wait2~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100000111000000001111100011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait2~q\,
	datab => \ALT_INV_FSM.act3~q\,
	datac => \ALT_INV_KEY[2]~input_o\,
	datad => \ALT_INV_FSM.wait1~q\,
	datae => ALT_INV_n2_save(3),
	dataf => ALT_INV_n2_curr(3),
	combout => \n2_disp[3]~3_combout\);

-- Location: LABCELL_X51_Y1_N0
\n2_save[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_save[2]~0_combout\ = !n2_curr(2)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_n2_curr(2),
	combout => \n2_save[2]~0_combout\);

-- Location: FF_X51_Y1_N1
\n2_save[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \n2_save[2]~0_combout\,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2_save(2));

-- Location: LABCELL_X51_Y1_N51
\n2_disp[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2_disp[2]~0_combout\ = ( n2_save(2) & ( n2_curr(2) & ( (!\KEY[2]~input_o\ & (((!\FSM.wait1~q\) # (\FSM.act3~q\)) # (\FSM.wait2~q\))) ) ) ) # ( n2_save(2) & ( !n2_curr(2) ) ) # ( !n2_save(2) & ( !n2_curr(2) & ( ((!\FSM.wait2~q\ & (!\FSM.act3~q\ & 
-- \FSM.wait1~q\))) # (\KEY[2]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111010101111111111111111100000000000000001010101000101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[2]~input_o\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_FSM.act3~q\,
	datad => \ALT_INV_FSM.wait1~q\,
	datae => ALT_INV_n2_save(2),
	dataf => ALT_INV_n2_curr(2),
	combout => \n2_disp[2]~0_combout\);

-- Location: MLABCELL_X52_Y1_N3
\display2|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~0_combout\ = ( \n2_disp[2]~0_combout\ & ( ((!\n2_disp[0]~1_combout\ & !\n2_disp[1]~2_combout\)) # (\n2_disp[3]~3_combout\) ) ) # ( !\n2_disp[2]~0_combout\ & ( (!\n2_disp[1]~2_combout\ & (\n2_disp[0]~1_combout\ & !\n2_disp[3]~3_combout\)) 
-- # (\n2_disp[1]~2_combout\ & ((\n2_disp[3]~3_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000000001111010100000000111110100000111111111010000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n2_disp[0]~1_combout\,
	datac => \ALT_INV_n2_disp[1]~2_combout\,
	datad => \ALT_INV_n2_disp[3]~3_combout\,
	dataf => \ALT_INV_n2_disp[2]~0_combout\,
	combout => \display2|aout[0]~0_combout\);

-- Location: MLABCELL_X52_Y1_N6
\display2|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~1_combout\ = ( \n2_disp[2]~0_combout\ & ( (!\n2_disp[0]~1_combout\ $ (!\n2_disp[1]~2_combout\)) # (\n2_disp[3]~3_combout\) ) ) # ( !\n2_disp[2]~0_combout\ & ( (\n2_disp[1]~2_combout\ & \n2_disp[3]~3_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001101101111011011110110111101101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n2_disp[0]~1_combout\,
	datab => \ALT_INV_n2_disp[1]~2_combout\,
	datac => \ALT_INV_n2_disp[3]~3_combout\,
	dataf => \ALT_INV_n2_disp[2]~0_combout\,
	combout => \display2|aout[1]~1_combout\);

-- Location: MLABCELL_X52_Y1_N9
\display2|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~2_combout\ = ( \n2_disp[2]~0_combout\ & ( \n2_disp[3]~3_combout\ ) ) # ( !\n2_disp[2]~0_combout\ & ( (\n2_disp[1]~2_combout\ & ((!\n2_disp[0]~1_combout\) # (\n2_disp[3]~3_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001111000010100000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n2_disp[0]~1_combout\,
	datac => \ALT_INV_n2_disp[1]~2_combout\,
	datad => \ALT_INV_n2_disp[3]~3_combout\,
	dataf => \ALT_INV_n2_disp[2]~0_combout\,
	combout => \display2|aout[2]~2_combout\);

-- Location: MLABCELL_X52_Y1_N42
\display2|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~3_combout\ = ( \n2_disp[2]~0_combout\ & ( (!\n2_disp[0]~1_combout\ $ (\n2_disp[1]~2_combout\)) # (\n2_disp[3]~3_combout\) ) ) # ( !\n2_disp[2]~0_combout\ & ( (!\n2_disp[1]~2_combout\ & (\n2_disp[0]~1_combout\)) # (\n2_disp[1]~2_combout\ 
-- & ((\n2_disp[3]~3_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100011101000111010001110100011110011111100111111001111110011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n2_disp[0]~1_combout\,
	datab => \ALT_INV_n2_disp[1]~2_combout\,
	datac => \ALT_INV_n2_disp[3]~3_combout\,
	dataf => \ALT_INV_n2_disp[2]~0_combout\,
	combout => \display2|aout[3]~3_combout\);

-- Location: MLABCELL_X52_Y1_N45
\display2|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~4_combout\ = ( \n2_disp[2]~0_combout\ & ( ((!\n2_disp[1]~2_combout\) # (\n2_disp[3]~3_combout\)) # (\n2_disp[0]~1_combout\) ) ) # ( !\n2_disp[2]~0_combout\ & ( ((\n2_disp[1]~2_combout\ & \n2_disp[3]~3_combout\)) # 
-- (\n2_disp[0]~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101011111010101010101111111110101111111111111010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n2_disp[0]~1_combout\,
	datac => \ALT_INV_n2_disp[1]~2_combout\,
	datad => \ALT_INV_n2_disp[3]~3_combout\,
	dataf => \ALT_INV_n2_disp[2]~0_combout\,
	combout => \display2|aout[4]~4_combout\);

-- Location: MLABCELL_X52_Y1_N18
\display2|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~5_combout\ = ( \n2_disp[2]~0_combout\ & ( ((\n2_disp[0]~1_combout\ & \n2_disp[1]~2_combout\)) # (\n2_disp[3]~3_combout\) ) ) # ( !\n2_disp[2]~0_combout\ & ( ((\n2_disp[0]~1_combout\ & !\n2_disp[3]~3_combout\)) # (\n2_disp[1]~2_combout\) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111001101110011011100110111001100011111000111110001111100011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n2_disp[0]~1_combout\,
	datab => \ALT_INV_n2_disp[1]~2_combout\,
	datac => \ALT_INV_n2_disp[3]~3_combout\,
	dataf => \ALT_INV_n2_disp[2]~0_combout\,
	combout => \display2|aout[5]~5_combout\);

-- Location: MLABCELL_X52_Y1_N21
\display2|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~6_combout\ = ( \n2_disp[2]~0_combout\ & ( ((\n2_disp[0]~1_combout\ & \n2_disp[1]~2_combout\)) # (\n2_disp[3]~3_combout\) ) ) # ( !\n2_disp[2]~0_combout\ & ( !\n2_disp[1]~2_combout\ $ (\n2_disp[3]~3_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001111000011110000111100001100011111000111110001111100011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n2_disp[0]~1_combout\,
	datab => \ALT_INV_n2_disp[1]~2_combout\,
	datac => \ALT_INV_n2_disp[3]~3_combout\,
	dataf => \ALT_INV_n2_disp[2]~0_combout\,
	combout => \display2|aout[6]~6_combout\);

-- Location: FF_X47_Y1_N23
\n3_save[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => n3_curr(3),
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3_save(3));

-- Location: MLABCELL_X47_Y1_N21
\n3_disp[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3_disp[3]~3_combout\ = ( n3_save(3) & ( n3_curr(3) ) ) # ( !n3_save(3) & ( n3_curr(3) & ( ((!\FSM.wait2~q\ & (!\FSM.act3~q\ & \FSM.wait1~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n3_save(3) & ( !n3_curr(3) & ( (!\KEY[2]~input_o\ & (((!\FSM.wait1~q\) # 
-- (\FSM.act3~q\)) # (\FSM.wait2~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111101110000000000001000111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait2~q\,
	datab => \ALT_INV_FSM.act3~q\,
	datac => \ALT_INV_FSM.wait1~q\,
	datad => \ALT_INV_KEY[2]~input_o\,
	datae => ALT_INV_n3_save(3),
	dataf => ALT_INV_n3_curr(3),
	combout => \n3_disp[3]~3_combout\);

-- Location: FF_X51_Y1_N26
\n3_save[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => n3_curr(2),
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3_save(2));

-- Location: LABCELL_X51_Y1_N24
\n3_disp[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3_disp[2]~0_combout\ = ( n3_save(2) & ( n3_curr(2) ) ) # ( !n3_save(2) & ( n3_curr(2) & ( ((!\FSM.wait2~q\ & (\FSM.wait1~q\ & !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n3_save(2) & ( !n3_curr(2) & ( (!\KEY[2]~input_o\ & (((!\FSM.wait1~q\) # 
-- (\FSM.act3~q\)) # (\FSM.wait2~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101000101010101001011101010101011111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[2]~input_o\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_FSM.wait1~q\,
	datad => \ALT_INV_FSM.act3~q\,
	datae => ALT_INV_n3_save(2),
	dataf => ALT_INV_n3_curr(2),
	combout => \n3_disp[2]~0_combout\);

-- Location: FF_X51_Y1_N29
\n3_save[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => n3_curr(1),
	sload => VCC,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3_save(1));

-- Location: LABCELL_X51_Y1_N27
\n3_disp[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3_disp[1]~1_combout\ = ( n3_save(1) & ( n3_curr(1) ) ) # ( !n3_save(1) & ( n3_curr(1) & ( ((!\FSM.wait2~q\ & (!\FSM.act3~q\ & \FSM.wait1~q\))) # (\KEY[2]~input_o\) ) ) ) # ( n3_save(1) & ( !n3_curr(1) & ( (!\KEY[2]~input_o\ & (((!\FSM.wait1~q\) # 
-- (\FSM.act3~q\)) # (\FSM.wait2~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100010101001010101110101011111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[2]~input_o\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_FSM.act3~q\,
	datad => \ALT_INV_FSM.wait1~q\,
	datae => ALT_INV_n3_save(1),
	dataf => ALT_INV_n3_curr(1),
	combout => \n3_disp[1]~1_combout\);

-- Location: LABCELL_X51_Y1_N12
\n3_save[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3_save[0]~0_combout\ = !n3_curr(0)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_n3_curr(0),
	combout => \n3_save[0]~0_combout\);

-- Location: FF_X51_Y1_N14
\n3_save[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \n3_save[0]~0_combout\,
	ena => \n0_save[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3_save(0));

-- Location: LABCELL_X51_Y1_N48
\n3_disp[0]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3_disp[0]~2_combout\ = ( n3_save(0) & ( n3_curr(0) & ( (!\KEY[2]~input_o\ & (((!\FSM.wait1~q\) # (\FSM.act3~q\)) # (\FSM.wait2~q\))) ) ) ) # ( n3_save(0) & ( !n3_curr(0) ) ) # ( !n3_save(0) & ( !n3_curr(0) & ( ((!\FSM.wait2~q\ & (\FSM.wait1~q\ & 
-- !\FSM.act3~q\))) # (\KEY[2]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101110101010101111111111111111100000000000000001010001010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[2]~input_o\,
	datab => \ALT_INV_FSM.wait2~q\,
	datac => \ALT_INV_FSM.wait1~q\,
	datad => \ALT_INV_FSM.act3~q\,
	datae => ALT_INV_n3_save(0),
	dataf => ALT_INV_n3_curr(0),
	combout => \n3_disp[0]~2_combout\);

-- Location: LABCELL_X73_Y1_N30
\display3|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~0_combout\ = ( \n3_disp[1]~1_combout\ & ( \n3_disp[0]~2_combout\ & ( \n3_disp[3]~3_combout\ ) ) ) # ( !\n3_disp[1]~1_combout\ & ( \n3_disp[0]~2_combout\ & ( !\n3_disp[3]~3_combout\ $ (\n3_disp[2]~0_combout\) ) ) ) # ( 
-- \n3_disp[1]~1_combout\ & ( !\n3_disp[0]~2_combout\ & ( \n3_disp[3]~3_combout\ ) ) ) # ( !\n3_disp[1]~1_combout\ & ( !\n3_disp[0]~2_combout\ & ( \n3_disp[2]~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111001100110011001111001100001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_n3_disp[3]~3_combout\,
	datad => \ALT_INV_n3_disp[2]~0_combout\,
	datae => \ALT_INV_n3_disp[1]~1_combout\,
	dataf => \ALT_INV_n3_disp[0]~2_combout\,
	combout => \display3|aout[0]~0_combout\);

-- Location: LABCELL_X73_Y1_N36
\display3|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~1_combout\ = ( \n3_disp[1]~1_combout\ & ( \n3_disp[0]~2_combout\ & ( \n3_disp[3]~3_combout\ ) ) ) # ( !\n3_disp[1]~1_combout\ & ( \n3_disp[0]~2_combout\ & ( \n3_disp[2]~0_combout\ ) ) ) # ( \n3_disp[1]~1_combout\ & ( 
-- !\n3_disp[0]~2_combout\ & ( (\n3_disp[2]~0_combout\) # (\n3_disp[3]~3_combout\) ) ) ) # ( !\n3_disp[1]~1_combout\ & ( !\n3_disp[0]~2_combout\ & ( (\n3_disp[3]~3_combout\ & \n3_disp[2]~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011001100111111111100000000111111110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_n3_disp[3]~3_combout\,
	datad => \ALT_INV_n3_disp[2]~0_combout\,
	datae => \ALT_INV_n3_disp[1]~1_combout\,
	dataf => \ALT_INV_n3_disp[0]~2_combout\,
	combout => \display3|aout[1]~1_combout\);

-- Location: LABCELL_X73_Y1_N15
\display3|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~2_combout\ = ( \n3_disp[1]~1_combout\ & ( \n3_disp[0]~2_combout\ & ( \n3_disp[3]~3_combout\ ) ) ) # ( !\n3_disp[1]~1_combout\ & ( \n3_disp[0]~2_combout\ & ( (\n3_disp[2]~0_combout\ & \n3_disp[3]~3_combout\) ) ) ) # ( 
-- \n3_disp[1]~1_combout\ & ( !\n3_disp[0]~2_combout\ & ( (!\n3_disp[2]~0_combout\) # (\n3_disp[3]~3_combout\) ) ) ) # ( !\n3_disp[1]~1_combout\ & ( !\n3_disp[0]~2_combout\ & ( (\n3_disp[2]~0_combout\ & \n3_disp[3]~3_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011110011111100111100000011000000110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_n3_disp[2]~0_combout\,
	datac => \ALT_INV_n3_disp[3]~3_combout\,
	datae => \ALT_INV_n3_disp[1]~1_combout\,
	dataf => \ALT_INV_n3_disp[0]~2_combout\,
	combout => \display3|aout[2]~2_combout\);

-- Location: LABCELL_X73_Y1_N48
\display3|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~3_combout\ = ( \n3_disp[0]~2_combout\ & ( (!\n3_disp[1]~1_combout\ $ (\n3_disp[2]~0_combout\)) # (\n3_disp[3]~3_combout\) ) ) # ( !\n3_disp[0]~2_combout\ & ( (!\n3_disp[1]~1_combout\ & (\n3_disp[2]~0_combout\)) # (\n3_disp[1]~1_combout\ 
-- & ((\n3_disp[3]~3_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010011100100111001001110010011110011111100111111001111110011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n3_disp[1]~1_combout\,
	datab => \ALT_INV_n3_disp[2]~0_combout\,
	datac => \ALT_INV_n3_disp[3]~3_combout\,
	dataf => \ALT_INV_n3_disp[0]~2_combout\,
	combout => \display3|aout[3]~3_combout\);

-- Location: LABCELL_X73_Y1_N57
\display3|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~4_combout\ = ( \n3_disp[1]~1_combout\ & ( \n3_disp[0]~2_combout\ ) ) # ( !\n3_disp[1]~1_combout\ & ( \n3_disp[0]~2_combout\ ) ) # ( \n3_disp[1]~1_combout\ & ( !\n3_disp[0]~2_combout\ & ( \n3_disp[3]~3_combout\ ) ) ) # ( 
-- !\n3_disp[1]~1_combout\ & ( !\n3_disp[0]~2_combout\ & ( \n3_disp[2]~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011000011110000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_n3_disp[2]~0_combout\,
	datac => \ALT_INV_n3_disp[3]~3_combout\,
	datae => \ALT_INV_n3_disp[1]~1_combout\,
	dataf => \ALT_INV_n3_disp[0]~2_combout\,
	combout => \display3|aout[4]~4_combout\);

-- Location: LABCELL_X71_Y1_N3
\display3|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~5_combout\ = ( \n3_disp[0]~2_combout\ & ( (!\n3_disp[3]~3_combout\ $ (\n3_disp[2]~0_combout\)) # (\n3_disp[1]~1_combout\) ) ) # ( !\n3_disp[0]~2_combout\ & ( (!\n3_disp[2]~0_combout\ & ((\n3_disp[1]~1_combout\))) # 
-- (\n3_disp[2]~0_combout\ & (\n3_disp[3]~3_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111101010101000011110101010110101111010111111010111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n3_disp[3]~3_combout\,
	datac => \ALT_INV_n3_disp[1]~1_combout\,
	datad => \ALT_INV_n3_disp[2]~0_combout\,
	dataf => \ALT_INV_n3_disp[0]~2_combout\,
	combout => \display3|aout[5]~5_combout\);

-- Location: LABCELL_X73_Y1_N51
\display3|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~6_combout\ = ( \n3_disp[0]~2_combout\ & ( (!\n3_disp[1]~1_combout\ & (!\n3_disp[2]~0_combout\ $ (\n3_disp[3]~3_combout\))) # (\n3_disp[1]~1_combout\ & ((\n3_disp[3]~3_combout\) # (\n3_disp[2]~0_combout\))) ) ) # ( !\n3_disp[0]~2_combout\ 
-- & ( !\n3_disp[3]~3_combout\ $ (((\n3_disp[2]~0_combout\) # (\n3_disp[1]~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000001011111101000000101111110100101010111111010010101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_n3_disp[1]~1_combout\,
	datac => \ALT_INV_n3_disp[2]~0_combout\,
	datad => \ALT_INV_n3_disp[3]~3_combout\,
	dataf => \ALT_INV_n3_disp[0]~2_combout\,
	combout => \display3|aout[6]~6_combout\);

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

-- Location: MLABCELL_X34_Y61_N0
\~QUARTUS_CREATED_GND~I\ : cyclonev_lcell_comb
-- Equation(s):

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
;
END structure;


