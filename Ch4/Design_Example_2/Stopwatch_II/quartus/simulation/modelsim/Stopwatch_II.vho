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

-- DATE "06/25/2022 16:43:38"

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

ENTITY 	Stopwatch_II IS
    PORT (
	CLOCK_50 : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	HEX0 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX1 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX2 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX3 : BUFFER std_logic_vector(6 DOWNTO 0)
	);
END Stopwatch_II;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- CLOCK_50	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF Stopwatch_II IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLOCK_50 : std_logic;
SIGNAL ww_KEY : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLOCK_50~input_o\ : std_logic;
SIGNAL \CLOCK_50~inputCLKENA0_outclk\ : std_logic;
SIGNAL \Add0~33_sumout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[13]~DUPLICATE_q\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[1]~q\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[3]~DUPLICATE_q\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal0~3_combout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[0]~q\ : std_logic;
SIGNAL \Add0~34\ : std_logic;
SIGNAL \Add0~37_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~38\ : std_logic;
SIGNAL \Add0~45_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[2]~q\ : std_logic;
SIGNAL \Add0~46\ : std_logic;
SIGNAL \Add0~49_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[3]~q\ : std_logic;
SIGNAL \Add0~50\ : std_logic;
SIGNAL \Add0~1_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[4]~q\ : std_logic;
SIGNAL \Add0~2\ : std_logic;
SIGNAL \Add0~53_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[5]~q\ : std_logic;
SIGNAL \Add0~54\ : std_logic;
SIGNAL \Add0~57_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[6]~q\ : std_logic;
SIGNAL \Add0~58\ : std_logic;
SIGNAL \Add0~25_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[7]~q\ : std_logic;
SIGNAL \Add0~26\ : std_logic;
SIGNAL \Add0~21_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~22\ : std_logic;
SIGNAL \Add0~17_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[9]~q\ : std_logic;
SIGNAL \Add0~18\ : std_logic;
SIGNAL \Add0~29_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[10]~q\ : std_logic;
SIGNAL \Add0~30\ : std_logic;
SIGNAL \Add0~13_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[11]~q\ : std_logic;
SIGNAL \Add0~14\ : std_logic;
SIGNAL \Add0~61_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[12]~q\ : std_logic;
SIGNAL \Add0~62\ : std_logic;
SIGNAL \Add0~65_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[13]~q\ : std_logic;
SIGNAL \Add0~66\ : std_logic;
SIGNAL \Add0~69_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[14]~q\ : std_logic;
SIGNAL \Add0~70\ : std_logic;
SIGNAL \Add0~5_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[15]~q\ : std_logic;
SIGNAL \Add0~6\ : std_logic;
SIGNAL \Add0~41_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[16]~q\ : std_logic;
SIGNAL \Add0~42\ : std_logic;
SIGNAL \Add0~9_sumout\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[17]~q\ : std_logic;
SIGNAL \Clock_Gen_100Hz:loopcount[8]~q\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \clk_100~0_combout\ : std_logic;
SIGNAL \clk_100~q\ : std_logic;
SIGNAL \n0[0]~3_combout\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \FSM.wait4~q\ : std_logic;
SIGNAL \Selector6~0_combout\ : std_logic;
SIGNAL \FSM.act3~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \FSM.wait1~q\ : std_logic;
SIGNAL \Selector8~1_combout\ : std_logic;
SIGNAL \Selector1~1_combout\ : std_logic;
SIGNAL \FSM.wait2~q\ : std_logic;
SIGNAL \Selector6~1_combout\ : std_logic;
SIGNAL \FSM.act1~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \FSM.wait3~q\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \FSM.act2~q\ : std_logic;
SIGNAL \Selector7~0_combout\ : std_logic;
SIGNAL \brst~q\ : std_logic;
SIGNAL \Selector8~0_combout\ : std_logic;
SIGNAL \bgo~q\ : std_logic;
SIGNAL \n0~2_combout\ : std_logic;
SIGNAL \n0[2]~1_combout\ : std_logic;
SIGNAL \n0~0_combout\ : std_logic;
SIGNAL \display0|aout[0]~6_combout\ : std_logic;
SIGNAL \display0|aout[1]~5_combout\ : std_logic;
SIGNAL \display0|aout[2]~0_combout\ : std_logic;
SIGNAL \display0|aout[3]~4_combout\ : std_logic;
SIGNAL \display0|aout[4]~3_combout\ : std_logic;
SIGNAL \display0|aout[5]~1_combout\ : std_logic;
SIGNAL \display0|aout[6]~2_combout\ : std_logic;
SIGNAL \n1[0]~4_combout\ : std_logic;
SIGNAL \n1[0]~1_combout\ : std_logic;
SIGNAL \display0|Equal9~0_combout\ : std_logic;
SIGNAL \n1~3_combout\ : std_logic;
SIGNAL \n1[2]~2_combout\ : std_logic;
SIGNAL \n1~0_combout\ : std_logic;
SIGNAL \display1|aout[0]~6_combout\ : std_logic;
SIGNAL \display1|aout[1]~5_combout\ : std_logic;
SIGNAL \display1|aout[2]~0_combout\ : std_logic;
SIGNAL \display1|aout[3]~4_combout\ : std_logic;
SIGNAL \display1|aout[4]~3_combout\ : std_logic;
SIGNAL \display1|aout[5]~1_combout\ : std_logic;
SIGNAL \display1|aout[6]~2_combout\ : std_logic;
SIGNAL \n2[0]~4_combout\ : std_logic;
SIGNAL \display1|Equal9~0_combout\ : std_logic;
SIGNAL \n2[0]~1_combout\ : std_logic;
SIGNAL \n2~3_combout\ : std_logic;
SIGNAL \n2[2]~2_combout\ : std_logic;
SIGNAL \n2~0_combout\ : std_logic;
SIGNAL \display2|aout[0]~6_combout\ : std_logic;
SIGNAL \display2|aout[1]~5_combout\ : std_logic;
SIGNAL \display2|aout[2]~0_combout\ : std_logic;
SIGNAL \display2|aout[3]~4_combout\ : std_logic;
SIGNAL \display2|aout[4]~3_combout\ : std_logic;
SIGNAL \display2|aout[5]~1_combout\ : std_logic;
SIGNAL \display2|aout[6]~2_combout\ : std_logic;
SIGNAL \n3[0]~4_combout\ : std_logic;
SIGNAL \display2|Equal9~0_combout\ : std_logic;
SIGNAL \n3[0]~1_combout\ : std_logic;
SIGNAL \n3~0_combout\ : std_logic;
SIGNAL \n3~3_combout\ : std_logic;
SIGNAL \Add1~0_combout\ : std_logic;
SIGNAL \n3[2]~2_combout\ : std_logic;
SIGNAL \display3|aout[0]~6_combout\ : std_logic;
SIGNAL \display3|aout[1]~5_combout\ : std_logic;
SIGNAL \display3|aout[2]~0_combout\ : std_logic;
SIGNAL \display3|aout[3]~4_combout\ : std_logic;
SIGNAL \display3|aout[4]~3_combout\ : std_logic;
SIGNAL \display3|aout[5]~1_combout\ : std_logic;
SIGNAL \display3|aout[6]~2_combout\ : std_logic;
SIGNAL n0 : std_logic_vector(3 DOWNTO 0);
SIGNAL n1 : std_logic_vector(3 DOWNTO 0);
SIGNAL n2 : std_logic_vector(3 DOWNTO 0);
SIGNAL n3 : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[13]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_KEY[3]~input_o\ : std_logic;
SIGNAL \display0|ALT_INV_aout[3]~4_combout\ : std_logic;
SIGNAL \display1|ALT_INV_aout[3]~4_combout\ : std_logic;
SIGNAL \display2|ALT_INV_aout[3]~4_combout\ : std_logic;
SIGNAL \display3|ALT_INV_aout[3]~4_combout\ : std_logic;
SIGNAL \ALT_INV_FSM.wait1~q\ : std_logic;
SIGNAL \ALT_INV_Selector8~1_combout\ : std_logic;
SIGNAL \ALT_INV_FSM.wait3~q\ : std_logic;
SIGNAL \ALT_INV_FSM.wait2~q\ : std_logic;
SIGNAL \ALT_INV_FSM.wait4~q\ : std_logic;
SIGNAL \ALT_INV_FSM.act2~q\ : std_logic;
SIGNAL \ALT_INV_FSM.act1~q\ : std_logic;
SIGNAL \ALT_INV_FSM.act3~q\ : std_logic;
SIGNAL \ALT_INV_Equal0~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_Add1~0_combout\ : std_logic;
SIGNAL \display2|ALT_INV_Equal9~0_combout\ : std_logic;
SIGNAL \display1|ALT_INV_Equal9~0_combout\ : std_logic;
SIGNAL \display0|ALT_INV_Equal9~0_combout\ : std_logic;
SIGNAL \ALT_INV_bgo~q\ : std_logic;
SIGNAL \ALT_INV_brst~q\ : std_logic;
SIGNAL \ALT_INV_clk_100~q\ : std_logic;
SIGNAL ALT_INV_n3 : std_logic_vector(3 DOWNTO 0);
SIGNAL ALT_INV_n2 : std_logic_vector(3 DOWNTO 0);
SIGNAL ALT_INV_n1 : std_logic_vector(3 DOWNTO 0);
SIGNAL ALT_INV_n0 : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[12]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[15]~q\ : std_logic;
SIGNAL \ALT_INV_Clock_Gen_100Hz:loopcount[4]~q\ : std_logic;

BEGIN

ww_CLOCK_50 <= CLOCK_50;
ww_KEY <= KEY;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_Clock_Gen_100Hz:loopcount[13]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[13]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[3]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[3]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[8]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[8]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\ <= NOT \Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\;
\ALT_INV_KEY[3]~input_o\ <= NOT \KEY[3]~input_o\;
\display0|ALT_INV_aout[3]~4_combout\ <= NOT \display0|aout[3]~4_combout\;
\display1|ALT_INV_aout[3]~4_combout\ <= NOT \display1|aout[3]~4_combout\;
\display2|ALT_INV_aout[3]~4_combout\ <= NOT \display2|aout[3]~4_combout\;
\display3|ALT_INV_aout[3]~4_combout\ <= NOT \display3|aout[3]~4_combout\;
\ALT_INV_FSM.wait1~q\ <= NOT \FSM.wait1~q\;
\ALT_INV_Selector8~1_combout\ <= NOT \Selector8~1_combout\;
\ALT_INV_FSM.wait3~q\ <= NOT \FSM.wait3~q\;
\ALT_INV_FSM.wait2~q\ <= NOT \FSM.wait2~q\;
\ALT_INV_FSM.wait4~q\ <= NOT \FSM.wait4~q\;
\ALT_INV_FSM.act2~q\ <= NOT \FSM.act2~q\;
\ALT_INV_FSM.act1~q\ <= NOT \FSM.act1~q\;
\ALT_INV_FSM.act3~q\ <= NOT \FSM.act3~q\;
\ALT_INV_Equal0~2_combout\ <= NOT \Equal0~2_combout\;
\ALT_INV_Equal0~1_combout\ <= NOT \Equal0~1_combout\;
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ALT_INV_Add1~0_combout\ <= NOT \Add1~0_combout\;
\display2|ALT_INV_Equal9~0_combout\ <= NOT \display2|Equal9~0_combout\;
\display1|ALT_INV_Equal9~0_combout\ <= NOT \display1|Equal9~0_combout\;
\display0|ALT_INV_Equal9~0_combout\ <= NOT \display0|Equal9~0_combout\;
\ALT_INV_bgo~q\ <= NOT \bgo~q\;
\ALT_INV_brst~q\ <= NOT \brst~q\;
\ALT_INV_clk_100~q\ <= NOT \clk_100~q\;
ALT_INV_n3(0) <= NOT n3(0);
ALT_INV_n3(1) <= NOT n3(1);
ALT_INV_n3(2) <= NOT n3(2);
ALT_INV_n3(3) <= NOT n3(3);
ALT_INV_n2(0) <= NOT n2(0);
ALT_INV_n2(1) <= NOT n2(1);
ALT_INV_n2(2) <= NOT n2(2);
ALT_INV_n2(3) <= NOT n2(3);
ALT_INV_n1(0) <= NOT n1(0);
ALT_INV_n1(1) <= NOT n1(1);
ALT_INV_n1(2) <= NOT n1(2);
ALT_INV_n1(3) <= NOT n1(3);
ALT_INV_n0(0) <= NOT n0(0);
ALT_INV_n0(1) <= NOT n0(1);
ALT_INV_n0(2) <= NOT n0(2);
ALT_INV_n0(3) <= NOT n0(3);
\ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\ <= NOT \Clock_Gen_100Hz:loopcount[14]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\ <= NOT \Clock_Gen_100Hz:loopcount[13]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[12]~q\ <= NOT \Clock_Gen_100Hz:loopcount[12]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\ <= NOT \Clock_Gen_100Hz:loopcount[6]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\ <= NOT \Clock_Gen_100Hz:loopcount[5]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\ <= NOT \Clock_Gen_100Hz:loopcount[3]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\ <= NOT \Clock_Gen_100Hz:loopcount[2]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\ <= NOT \Clock_Gen_100Hz:loopcount[16]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[1]~q\ <= NOT \Clock_Gen_100Hz:loopcount[1]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\ <= NOT \Clock_Gen_100Hz:loopcount[0]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\ <= NOT \Clock_Gen_100Hz:loopcount[10]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\ <= NOT \Clock_Gen_100Hz:loopcount[7]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\ <= NOT \Clock_Gen_100Hz:loopcount[8]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\ <= NOT \Clock_Gen_100Hz:loopcount[9]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\ <= NOT \Clock_Gen_100Hz:loopcount[11]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\ <= NOT \Clock_Gen_100Hz:loopcount[17]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[15]~q\ <= NOT \Clock_Gen_100Hz:loopcount[15]~q\;
\ALT_INV_Clock_Gen_100Hz:loopcount[4]~q\ <= NOT \Clock_Gen_100Hz:loopcount[4]~q\;

-- Location: IOOBUF_X60_Y0_N19
\HEX0[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display0|aout[0]~6_combout\,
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
	i => \display0|aout[1]~5_combout\,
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
	i => \display0|aout[2]~0_combout\,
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
	i => \display0|ALT_INV_aout[3]~4_combout\,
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
	i => \display0|aout[4]~3_combout\,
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
	i => \display0|aout[5]~1_combout\,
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
	i => \display0|aout[6]~2_combout\,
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
	i => \display1|aout[0]~6_combout\,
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
	i => \display1|aout[1]~5_combout\,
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
	i => \display1|aout[2]~0_combout\,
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
	i => \display1|ALT_INV_aout[3]~4_combout\,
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
	i => \display1|aout[4]~3_combout\,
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
	i => \display1|aout[5]~1_combout\,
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
	i => \display1|aout[6]~2_combout\,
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
	i => \display2|aout[0]~6_combout\,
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
	i => \display2|aout[1]~5_combout\,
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
	i => \display2|aout[2]~0_combout\,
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
	i => \display2|ALT_INV_aout[3]~4_combout\,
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
	i => \display2|aout[4]~3_combout\,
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
	i => \display2|aout[5]~1_combout\,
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
	i => \display2|aout[6]~2_combout\,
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
	i => \display3|aout[0]~6_combout\,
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
	i => \display3|aout[1]~5_combout\,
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
	i => \display3|aout[2]~0_combout\,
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
	i => \display3|ALT_INV_aout[3]~4_combout\,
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
	i => \display3|aout[4]~3_combout\,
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
	i => \display3|aout[5]~1_combout\,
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
	i => \display3|aout[6]~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(6));

-- Location: IOIBUF_X32_Y0_N1
\CLOCK_50~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLOCK_50,
	o => \CLOCK_50~input_o\);

-- Location: CLKCTRL_G6
\CLOCK_50~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \CLOCK_50~input_o\,
	outclk => \CLOCK_50~inputCLKENA0_outclk\);

-- Location: MLABCELL_X52_Y1_N0
\Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~33_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add0~34\ = CARRY(( \Clock_Gen_100Hz:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\,
	cin => GND,
	sumout => \Add0~33_sumout\,
	cout => \Add0~34\);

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

-- Location: FF_X52_Y1_N37
\Clock_Gen_100Hz:loopcount[12]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~61_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\);

-- Location: FF_X52_Y1_N40
\Clock_Gen_100Hz:loopcount[13]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~65_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[13]~DUPLICATE_q\);

-- Location: LABCELL_X53_Y1_N18
\Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = ( !\Clock_Gen_100Hz:loopcount[5]~q\ & ( (\Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\ & (!\Clock_Gen_100Hz:loopcount[6]~q\ & (!\Clock_Gen_100Hz:loopcount[13]~DUPLICATE_q\ & \Clock_Gen_100Hz:loopcount[14]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000000000000000100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\,
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\,
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[13]~DUPLICATE_q\,
	datad => \ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\,
	dataf => \ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\,
	combout => \Equal0~2_combout\);

-- Location: FF_X52_Y1_N46
\Clock_Gen_100Hz:loopcount[15]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\);

-- Location: FF_X52_Y1_N13
\Clock_Gen_100Hz:loopcount[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\);

-- Location: FF_X52_Y1_N4
\Clock_Gen_100Hz:loopcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[1]~q\);

-- Location: FF_X52_Y1_N10
\Clock_Gen_100Hz:loopcount[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~49_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[3]~DUPLICATE_q\);

-- Location: LABCELL_X53_Y1_N30
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( \Clock_Gen_100Hz:loopcount[16]~q\ & ( \Clock_Gen_100Hz:loopcount[0]~q\ & ( (\Clock_Gen_100Hz:loopcount[1]~q\ & (\Clock_Gen_100Hz:loopcount[2]~q\ & \Clock_Gen_100Hz:loopcount[3]~DUPLICATE_q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[1]~q\,
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\,
	datad => \ALT_INV_Clock_Gen_100Hz:loopcount[3]~DUPLICATE_q\,
	datae => \ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\,
	dataf => \ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\,
	combout => \Equal0~1_combout\);

-- Location: LABCELL_X53_Y1_N36
\Equal0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~3_combout\ = ( \Equal0~1_combout\ & ( (\Equal0~2_combout\ & (\Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ & (\Equal0~0_combout\ & !\Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000001000000000000000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~2_combout\,
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\,
	datac => \ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\,
	dataf => \ALT_INV_Equal0~1_combout\,
	combout => \Equal0~3_combout\);

-- Location: FF_X52_Y1_N1
\Clock_Gen_100Hz:loopcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[0]~q\);

-- Location: MLABCELL_X52_Y1_N3
\Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~37_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~34\ ))
-- \Add0~38\ = CARRY(( \Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\,
	cin => \Add0~34\,
	sumout => \Add0~37_sumout\,
	cout => \Add0~38\);

-- Location: FF_X52_Y1_N5
\Clock_Gen_100Hz:loopcount[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[1]~DUPLICATE_q\);

-- Location: MLABCELL_X52_Y1_N6
\Add0~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~45_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[2]~q\ ) + ( GND ) + ( \Add0~38\ ))
-- \Add0~46\ = CARRY(( \Clock_Gen_100Hz:loopcount[2]~q\ ) + ( GND ) + ( \Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\,
	cin => \Add0~38\,
	sumout => \Add0~45_sumout\,
	cout => \Add0~46\);

-- Location: FF_X52_Y1_N7
\Clock_Gen_100Hz:loopcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~45_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[2]~q\);

-- Location: MLABCELL_X52_Y1_N9
\Add0~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~49_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[3]~q\ ) + ( GND ) + ( \Add0~46\ ))
-- \Add0~50\ = CARRY(( \Clock_Gen_100Hz:loopcount[3]~q\ ) + ( GND ) + ( \Add0~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\,
	cin => \Add0~46\,
	sumout => \Add0~49_sumout\,
	cout => \Add0~50\);

-- Location: FF_X52_Y1_N11
\Clock_Gen_100Hz:loopcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~49_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[3]~q\);

-- Location: MLABCELL_X52_Y1_N12
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[4]~q\ ) + ( GND ) + ( \Add0~50\ ))
-- \Add0~2\ = CARRY(( \Clock_Gen_100Hz:loopcount[4]~q\ ) + ( GND ) + ( \Add0~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[4]~q\,
	cin => \Add0~50\,
	sumout => \Add0~1_sumout\,
	cout => \Add0~2\);

-- Location: FF_X52_Y1_N14
\Clock_Gen_100Hz:loopcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[4]~q\);

-- Location: MLABCELL_X52_Y1_N15
\Add0~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~53_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[5]~q\ ) + ( GND ) + ( \Add0~2\ ))
-- \Add0~54\ = CARRY(( \Clock_Gen_100Hz:loopcount[5]~q\ ) + ( GND ) + ( \Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\,
	cin => \Add0~2\,
	sumout => \Add0~53_sumout\,
	cout => \Add0~54\);

-- Location: FF_X52_Y1_N16
\Clock_Gen_100Hz:loopcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~53_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[5]~q\);

-- Location: MLABCELL_X52_Y1_N18
\Add0~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~57_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[6]~q\ ) + ( GND ) + ( \Add0~54\ ))
-- \Add0~58\ = CARRY(( \Clock_Gen_100Hz:loopcount[6]~q\ ) + ( GND ) + ( \Add0~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\,
	cin => \Add0~54\,
	sumout => \Add0~57_sumout\,
	cout => \Add0~58\);

-- Location: FF_X52_Y1_N19
\Clock_Gen_100Hz:loopcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~57_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[6]~q\);

-- Location: MLABCELL_X52_Y1_N21
\Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~25_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[7]~q\ ) + ( GND ) + ( \Add0~58\ ))
-- \Add0~26\ = CARRY(( \Clock_Gen_100Hz:loopcount[7]~q\ ) + ( GND ) + ( \Add0~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\,
	cin => \Add0~58\,
	sumout => \Add0~25_sumout\,
	cout => \Add0~26\);

-- Location: FF_X52_Y1_N23
\Clock_Gen_100Hz:loopcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[7]~q\);

-- Location: MLABCELL_X52_Y1_N24
\Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~21_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[8]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~26\ ))
-- \Add0~22\ = CARRY(( \Clock_Gen_100Hz:loopcount[8]~DUPLICATE_q\ ) + ( GND ) + ( \Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[8]~DUPLICATE_q\,
	cin => \Add0~26\,
	sumout => \Add0~21_sumout\,
	cout => \Add0~22\);

-- Location: FF_X52_Y1_N26
\Clock_Gen_100Hz:loopcount[8]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[8]~DUPLICATE_q\);

-- Location: MLABCELL_X52_Y1_N27
\Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~17_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[9]~q\ ) + ( GND ) + ( \Add0~22\ ))
-- \Add0~18\ = CARRY(( \Clock_Gen_100Hz:loopcount[9]~q\ ) + ( GND ) + ( \Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\,
	cin => \Add0~22\,
	sumout => \Add0~17_sumout\,
	cout => \Add0~18\);

-- Location: FF_X52_Y1_N29
\Clock_Gen_100Hz:loopcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[9]~q\);

-- Location: MLABCELL_X52_Y1_N30
\Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~29_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[10]~q\ ) + ( GND ) + ( \Add0~18\ ))
-- \Add0~30\ = CARRY(( \Clock_Gen_100Hz:loopcount[10]~q\ ) + ( GND ) + ( \Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\,
	cin => \Add0~18\,
	sumout => \Add0~29_sumout\,
	cout => \Add0~30\);

-- Location: FF_X52_Y1_N32
\Clock_Gen_100Hz:loopcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[10]~q\);

-- Location: MLABCELL_X52_Y1_N33
\Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~13_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[11]~q\ ) + ( GND ) + ( \Add0~30\ ))
-- \Add0~14\ = CARRY(( \Clock_Gen_100Hz:loopcount[11]~q\ ) + ( GND ) + ( \Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\,
	cin => \Add0~30\,
	sumout => \Add0~13_sumout\,
	cout => \Add0~14\);

-- Location: FF_X52_Y1_N35
\Clock_Gen_100Hz:loopcount[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[11]~q\);

-- Location: MLABCELL_X52_Y1_N36
\Add0~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~61_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[12]~q\ ) + ( GND ) + ( \Add0~14\ ))
-- \Add0~62\ = CARRY(( \Clock_Gen_100Hz:loopcount[12]~q\ ) + ( GND ) + ( \Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[12]~q\,
	cin => \Add0~14\,
	sumout => \Add0~61_sumout\,
	cout => \Add0~62\);

-- Location: FF_X52_Y1_N38
\Clock_Gen_100Hz:loopcount[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~61_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[12]~q\);

-- Location: MLABCELL_X52_Y1_N39
\Add0~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~65_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[13]~q\ ) + ( GND ) + ( \Add0~62\ ))
-- \Add0~66\ = CARRY(( \Clock_Gen_100Hz:loopcount[13]~q\ ) + ( GND ) + ( \Add0~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\,
	cin => \Add0~62\,
	sumout => \Add0~65_sumout\,
	cout => \Add0~66\);

-- Location: FF_X52_Y1_N41
\Clock_Gen_100Hz:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~65_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[13]~q\);

-- Location: MLABCELL_X52_Y1_N42
\Add0~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~69_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[14]~q\ ) + ( GND ) + ( \Add0~66\ ))
-- \Add0~70\ = CARRY(( \Clock_Gen_100Hz:loopcount[14]~q\ ) + ( GND ) + ( \Add0~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\,
	cin => \Add0~66\,
	sumout => \Add0~69_sumout\,
	cout => \Add0~70\);

-- Location: FF_X52_Y1_N43
\Clock_Gen_100Hz:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~69_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[14]~q\);

-- Location: MLABCELL_X52_Y1_N45
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[15]~q\ ) + ( GND ) + ( \Add0~70\ ))
-- \Add0~6\ = CARRY(( \Clock_Gen_100Hz:loopcount[15]~q\ ) + ( GND ) + ( \Add0~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[15]~q\,
	cin => \Add0~70\,
	sumout => \Add0~5_sumout\,
	cout => \Add0~6\);

-- Location: FF_X52_Y1_N47
\Clock_Gen_100Hz:loopcount[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[15]~q\);

-- Location: MLABCELL_X52_Y1_N48
\Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~41_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[16]~q\ ) + ( GND ) + ( \Add0~6\ ))
-- \Add0~42\ = CARRY(( \Clock_Gen_100Hz:loopcount[16]~q\ ) + ( GND ) + ( \Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\,
	cin => \Add0~6\,
	sumout => \Add0~41_sumout\,
	cout => \Add0~42\);

-- Location: FF_X52_Y1_N49
\Clock_Gen_100Hz:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~41_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[16]~q\);

-- Location: MLABCELL_X52_Y1_N51
\Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~9_sumout\ = SUM(( \Clock_Gen_100Hz:loopcount[17]~q\ ) + ( GND ) + ( \Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\,
	cin => \Add0~42\,
	sumout => \Add0~9_sumout\);

-- Location: FF_X52_Y1_N53
\Clock_Gen_100Hz:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[17]~q\);

-- Location: FF_X52_Y1_N25
\Clock_Gen_100Hz:loopcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Add0~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Clock_Gen_100Hz:loopcount[8]~q\);

-- Location: MLABCELL_X52_Y1_N54
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( !\Clock_Gen_100Hz:loopcount[9]~q\ & ( !\Clock_Gen_100Hz:loopcount[11]~q\ & ( (\Clock_Gen_100Hz:loopcount[17]~q\ & (!\Clock_Gen_100Hz:loopcount[10]~q\ & (\Clock_Gen_100Hz:loopcount[7]~q\ & !\Clock_Gen_100Hz:loopcount[8]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\,
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\,
	datac => \ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\,
	datad => \ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\,
	datae => \ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\,
	dataf => \ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\,
	combout => \Equal0~0_combout\);

-- Location: LABCELL_X53_Y1_N24
\clk_100~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_100~0_combout\ = ( \Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\ & ( \Equal0~2_combout\ & ( \clk_100~q\ ) ) ) # ( !\Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\ & ( \Equal0~2_combout\ & ( !\clk_100~q\ $ (((!\Equal0~0_combout\) # 
-- ((!\Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\) # (!\Equal0~1_combout\)))) ) ) ) # ( \Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\ & ( !\Equal0~2_combout\ & ( \clk_100~q\ ) ) ) # ( !\Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\ & ( !\Equal0~2_combout\ & ( 
-- \clk_100~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000111100000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datab => \ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\,
	datac => \ALT_INV_clk_100~q\,
	datad => \ALT_INV_Equal0~1_combout\,
	datae => \ALT_INV_Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\,
	dataf => \ALT_INV_Equal0~2_combout\,
	combout => \clk_100~0_combout\);

-- Location: FF_X52_Y1_N59
clk_100 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~input_o\,
	asdata => \clk_100~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clk_100~q\);

-- Location: LABCELL_X53_Y1_N39
\n0[0]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0[0]~3_combout\ = !n0(0)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_n0(0),
	combout => \n0[0]~3_combout\);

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

-- Location: LABCELL_X50_Y1_N36
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = ( \FSM.act2~q\ ) # ( !\FSM.act2~q\ & ( (\KEY[3]~input_o\ & \FSM.wait4~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_KEY[3]~input_o\,
	datad => \ALT_INV_FSM.wait4~q\,
	dataf => \ALT_INV_FSM.act2~q\,
	combout => \Selector5~0_combout\);

-- Location: FF_X50_Y1_N37
\FSM.wait4\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Selector5~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.wait4~q\);

-- Location: LABCELL_X50_Y1_N57
\Selector6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector6~0_combout\ = ( \FSM.wait4~q\ & ( !\KEY[3]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[3]~input_o\,
	dataf => \ALT_INV_FSM.wait4~q\,
	combout => \Selector6~0_combout\);

-- Location: FF_X50_Y1_N59
\FSM.act3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Selector6~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.act3~q\);

-- Location: LABCELL_X50_Y1_N30
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = (!\FSM.act3~q\ & ((\FSM.wait1~q\) # (\KEY[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010011001100010001001100110001000100110011000100010011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[3]~input_o\,
	datab => \ALT_INV_FSM.act3~q\,
	datad => \ALT_INV_FSM.wait1~q\,
	combout => \Selector0~0_combout\);

-- Location: FF_X50_Y1_N32
\FSM.wait1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Selector0~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.wait1~q\);

-- Location: LABCELL_X50_Y1_N51
\Selector8~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector8~1_combout\ = ( !\FSM.act2~q\ & ( !\FSM.act3~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_FSM.act3~q\,
	dataf => \ALT_INV_FSM.act2~q\,
	combout => \Selector8~1_combout\);

-- Location: LABCELL_X50_Y1_N42
\Selector1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector1~1_combout\ = ( \FSM.wait2~q\ & ( !\FSM.act1~q\ & ( (!\FSM.wait3~q\ & (\Selector8~1_combout\ & \KEY[3]~input_o\)) ) ) ) # ( !\FSM.wait2~q\ & ( !\FSM.act1~q\ & ( (!\FSM.wait3~q\ & (!\FSM.wait1~q\ & (\Selector8~1_combout\ & \KEY[3]~input_o\))) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000000000000000101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.wait3~q\,
	datab => \ALT_INV_FSM.wait1~q\,
	datac => \ALT_INV_Selector8~1_combout\,
	datad => \ALT_INV_KEY[3]~input_o\,
	datae => \ALT_INV_FSM.wait2~q\,
	dataf => \ALT_INV_FSM.act1~q\,
	combout => \Selector1~1_combout\);

-- Location: FF_X50_Y1_N43
\FSM.wait2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Selector1~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.wait2~q\);

-- Location: LABCELL_X50_Y1_N54
\Selector6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector6~1_combout\ = ( \FSM.wait2~q\ & ( !\KEY[3]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[3]~input_o\,
	dataf => \ALT_INV_FSM.wait2~q\,
	combout => \Selector6~1_combout\);

-- Location: FF_X50_Y1_N56
\FSM.act1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Selector6~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.act1~q\);

-- Location: LABCELL_X50_Y1_N48
\Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = ( \FSM.act1~q\ ) # ( !\FSM.act1~q\ & ( (!\KEY[3]~input_o\ & \FSM.wait3~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_KEY[3]~input_o\,
	datad => \ALT_INV_FSM.wait3~q\,
	dataf => \ALT_INV_FSM.act1~q\,
	combout => \Selector3~0_combout\);

-- Location: FF_X50_Y1_N50
\FSM.wait3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Selector3~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.wait3~q\);

-- Location: LABCELL_X50_Y1_N33
\Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = ( \FSM.wait3~q\ & ( \KEY[3]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[3]~input_o\,
	dataf => \ALT_INV_FSM.wait3~q\,
	combout => \Selector1~0_combout\);

-- Location: FF_X50_Y1_N35
\FSM.act2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Selector1~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM.act2~q\);

-- Location: LABCELL_X50_Y1_N12
\Selector7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector7~0_combout\ = (!\FSM.act3~q\ & (((\FSM.act1~q\) # (\brst~q\)) # (\FSM.act2~q\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100110011001100010011001100110001001100110011000100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.act2~q\,
	datab => \ALT_INV_FSM.act3~q\,
	datac => \ALT_INV_brst~q\,
	datad => \ALT_INV_FSM.act1~q\,
	combout => \Selector7~0_combout\);

-- Location: FF_X50_Y1_N17
brst : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	asdata => \Selector7~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \brst~q\);

-- Location: LABCELL_X50_Y1_N15
\Selector8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector8~0_combout\ = ((!\FSM.act2~q\ & (!\FSM.act3~q\ & \bgo~q\))) # (\FSM.act1~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100011111111000010001111111100001000111111110000100011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_FSM.act2~q\,
	datab => \ALT_INV_FSM.act3~q\,
	datac => \ALT_INV_bgo~q\,
	datad => \ALT_INV_FSM.act1~q\,
	combout => \Selector8~0_combout\);

-- Location: FF_X50_Y1_N14
bgo : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	asdata => \Selector8~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bgo~q\);

-- Location: FF_X53_Y1_N17
\n0[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n0[0]~3_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \bgo~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0(0));

-- Location: LABCELL_X53_Y1_N45
\n0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0~2_combout\ = ( n0(0) & ( (!n0(1) & ((!n0(3)) # (n0(2)))) ) ) # ( !n0(0) & ( n0(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111110110000101100001011000010110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0(3),
	datab => ALT_INV_n0(2),
	datac => ALT_INV_n0(1),
	dataf => ALT_INV_n0(0),
	combout => \n0~2_combout\);

-- Location: FF_X53_Y1_N14
\n0[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n0~2_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \bgo~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0(1));

-- Location: LABCELL_X53_Y1_N9
\n0[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0[2]~1_combout\ = ( n0(0) & ( !n0(2) $ (((!n0(1)) # (!\bgo~q\))) ) ) # ( !n0(0) & ( n0(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111001111000000111100111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_n0(1),
	datac => ALT_INV_n0(2),
	datad => \ALT_INV_bgo~q\,
	dataf => ALT_INV_n0(0),
	combout => \n0[2]~1_combout\);

-- Location: FF_X53_Y1_N8
\n0[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n0[2]~1_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0(2));

-- Location: LABCELL_X53_Y1_N3
\n0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n0~0_combout\ = ( n0(0) & ( (!n0(2) & (n0(1) & n0(3))) # (n0(2) & (!n0(1) $ (!n0(3)))) ) ) # ( !n0(0) & ( n0(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000011001111000000001100111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_n0(2),
	datac => ALT_INV_n0(1),
	datad => ALT_INV_n0(3),
	dataf => ALT_INV_n0(0),
	combout => \n0~0_combout\);

-- Location: FF_X53_Y1_N2
\n0[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n0~0_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \bgo~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n0(3));

-- Location: LABCELL_X53_Y1_N15
\display0|aout[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~6_combout\ = ( n0(1) & ( n0(3) ) ) # ( !n0(1) & ( !n0(2) $ (((!n0(0)) # (n0(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001110011001001100111001100101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0(3),
	datab => ALT_INV_n0(2),
	datad => ALT_INV_n0(0),
	dataf => ALT_INV_n0(1),
	combout => \display0|aout[0]~6_combout\);

-- Location: LABCELL_X53_Y1_N12
\display0|aout[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[1]~5_combout\ = ( n0(0) & ( (!n0(1) & ((n0(2)))) # (n0(1) & (n0(3))) ) ) # ( !n0(0) & ( (!n0(3) & (n0(2) & n0(1))) # (n0(3) & ((n0(1)) # (n0(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000101110111000100010111011100110011010101010011001101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0(3),
	datab => ALT_INV_n0(2),
	datad => ALT_INV_n0(1),
	dataf => ALT_INV_n0(0),
	combout => \display0|aout[1]~5_combout\);

-- Location: LABCELL_X53_Y1_N48
\display0|aout[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~0_combout\ = ( n0(0) & ( (n0(3) & ((n0(1)) # (n0(2)))) ) ) # ( !n0(0) & ( (!n0(2) & ((n0(1)))) # (n0(2) & (n0(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001110100011101000111010001110100010101000101010001010100010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0(3),
	datab => ALT_INV_n0(2),
	datac => ALT_INV_n0(1),
	dataf => ALT_INV_n0(0),
	combout => \display0|aout[2]~0_combout\);

-- Location: LABCELL_X53_Y1_N6
\display0|aout[3]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~4_combout\ = ( n0(0) & ( (!n0(3) & (!n0(1) $ (!n0(2)))) ) ) # ( !n0(0) & ( (!n0(1) & ((!n0(2)))) # (n0(1) & (!n0(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110000110000111111000011000000110000110000000011000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_n0(1),
	datac => ALT_INV_n0(3),
	datad => ALT_INV_n0(2),
	dataf => ALT_INV_n0(0),
	combout => \display0|aout[3]~4_combout\);

-- Location: LABCELL_X53_Y1_N0
\display0|aout[4]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~3_combout\ = ( n0(0) ) # ( !n0(0) & ( (!n0(1) & (n0(2))) # (n0(1) & ((n0(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001001110111001000100111011111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0(1),
	datab => ALT_INV_n0(2),
	datad => ALT_INV_n0(3),
	dataf => ALT_INV_n0(0),
	combout => \display0|aout[4]~3_combout\);

-- Location: LABCELL_X53_Y1_N51
\display0|aout[5]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~1_combout\ = ( n0(0) & ( (!n0(3) $ (n0(2))) # (n0(1)) ) ) # ( !n0(0) & ( (!n0(2) & ((n0(1)))) # (n0(2) & (n0(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001110100011101000111010001110110011111100111111001111110011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0(3),
	datab => ALT_INV_n0(2),
	datac => ALT_INV_n0(1),
	dataf => ALT_INV_n0(0),
	combout => \display0|aout[5]~1_combout\);

-- Location: LABCELL_X53_Y1_N54
\display0|aout[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~2_combout\ = ( n0(0) & ( (!n0(3) & (!n0(2) $ (n0(1)))) # (n0(3) & ((n0(1)) # (n0(2)))) ) ) # ( !n0(0) & ( !n0(3) $ (((n0(1)) # (n0(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001010110010101100101011001010110010111100101111001011110010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0(3),
	datab => ALT_INV_n0(2),
	datac => ALT_INV_n0(1),
	dataf => ALT_INV_n0(0),
	combout => \display0|aout[6]~2_combout\);

-- Location: LABCELL_X51_Y1_N27
\n1[0]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1[0]~4_combout\ = !n1(0)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_n1(0),
	combout => \n1[0]~4_combout\);

-- Location: LABCELL_X53_Y1_N42
\n1[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1[0]~1_combout\ = ( n0(0) & ( (n0(3) & (!n0(2) & (\bgo~q\ & !n0(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000000000000010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0(3),
	datab => ALT_INV_n0(2),
	datac => \ALT_INV_bgo~q\,
	datad => ALT_INV_n0(1),
	dataf => ALT_INV_n0(0),
	combout => \n1[0]~1_combout\);

-- Location: FF_X51_Y1_N47
\n1[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n1[0]~4_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \n1[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1(0));

-- Location: LABCELL_X53_Y1_N57
\display0|Equal9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|Equal9~0_combout\ = ( n0(0) & ( (n0(3) & (!n0(2) & !n0(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000000010000000100000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n0(3),
	datab => ALT_INV_n0(2),
	datac => ALT_INV_n0(1),
	dataf => ALT_INV_n0(0),
	combout => \display0|Equal9~0_combout\);

-- Location: LABCELL_X51_Y1_N36
\n1~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1~3_combout\ = (!n1(1) & (n1(0) & ((!n1(3)) # (n1(2))))) # (n1(1) & (((!n1(0)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011100000111100001110000011110000111000001111000011100000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(3),
	datab => ALT_INV_n1(1),
	datac => ALT_INV_n1(0),
	datad => ALT_INV_n1(2),
	combout => \n1~3_combout\);

-- Location: FF_X51_Y1_N44
\n1[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n1~3_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \n1[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1(1));

-- Location: LABCELL_X51_Y1_N24
\n1[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1[2]~2_combout\ = ( n1(1) & ( !n1(2) $ (((!n1(0)) # ((!\display0|Equal9~0_combout\) # (!\bgo~q\)))) ) ) # ( !n1(1) & ( n1(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101100101010101010110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(2),
	datab => ALT_INV_n1(0),
	datac => \display0|ALT_INV_Equal9~0_combout\,
	datad => \ALT_INV_bgo~q\,
	dataf => ALT_INV_n1(1),
	combout => \n1[2]~2_combout\);

-- Location: FF_X51_Y1_N41
\n1[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n1[2]~2_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1(2));

-- Location: LABCELL_X51_Y1_N21
\n1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n1~0_combout\ = ( n1(1) & ( !n1(3) $ (((!n1(0)) # (!n1(2)))) ) ) # ( !n1(1) & ( (n1(3) & ((!n1(0)) # (n1(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010101000101010001010100010101010110010101100101011001010110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(3),
	datab => ALT_INV_n1(0),
	datac => ALT_INV_n1(2),
	dataf => ALT_INV_n1(1),
	combout => \n1~0_combout\);

-- Location: FF_X51_Y1_N5
\n1[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n1~0_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \n1[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n1(3));

-- Location: LABCELL_X51_Y1_N45
\display1|aout[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~6_combout\ = ( n1(1) & ( n1(3) ) ) # ( !n1(1) & ( !n1(2) $ (((!n1(0)) # (n1(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001110011001001100111001100101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(3),
	datab => ALT_INV_n1(2),
	datad => ALT_INV_n1(0),
	dataf => ALT_INV_n1(1),
	combout => \display1|aout[0]~6_combout\);

-- Location: LABCELL_X51_Y1_N42
\display1|aout[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~5_combout\ = ( n1(0) & ( (!n1(1) & ((n1(2)))) # (n1(1) & (n1(3))) ) ) # ( !n1(0) & ( (!n1(3) & (n1(2) & n1(1))) # (n1(3) & ((n1(1)) # (n1(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000101110111000100010111011100110011010101010011001101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(3),
	datab => ALT_INV_n1(2),
	datad => ALT_INV_n1(1),
	dataf => ALT_INV_n1(0),
	combout => \display1|aout[1]~5_combout\);

-- Location: LABCELL_X51_Y1_N48
\display1|aout[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~0_combout\ = ( n1(1) & ( ((!n1(0) & !n1(2))) # (n1(3)) ) ) # ( !n1(1) & ( (n1(3) & n1(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010111011101010101011101110101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(3),
	datab => ALT_INV_n1(0),
	datad => ALT_INV_n1(2),
	dataf => ALT_INV_n1(1),
	combout => \display1|aout[2]~0_combout\);

-- Location: LABCELL_X51_Y1_N39
\display1|aout[3]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[3]~4_combout\ = ( n1(0) & ( (!n1(3) & (!n1(1) $ (!n1(2)))) ) ) # ( !n1(0) & ( (!n1(1) & ((!n1(2)))) # (n1(1) & (!n1(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111000100010111011100010001000100010100010000010001010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(3),
	datab => ALT_INV_n1(1),
	datad => ALT_INV_n1(2),
	dataf => ALT_INV_n1(0),
	combout => \display1|aout[3]~4_combout\);

-- Location: LABCELL_X51_Y1_N18
\display1|aout[4]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~3_combout\ = ( n1(1) & ( (n1(0)) # (n1(3)) ) ) # ( !n1(1) & ( (n1(2)) # (n1(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001111111111001100111111111101110111011101110111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(3),
	datab => ALT_INV_n1(0),
	datad => ALT_INV_n1(2),
	dataf => ALT_INV_n1(1),
	combout => \display1|aout[4]~3_combout\);

-- Location: LABCELL_X51_Y1_N51
\display1|aout[5]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~1_combout\ = ( n1(1) & ( ((!n1(2)) # (n1(0))) # (n1(3)) ) ) # ( !n1(1) & ( (!n1(3) & (n1(0) & !n1(2))) # (n1(3) & ((n1(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010010100100101001001010010010111110111111101111111011111110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(3),
	datab => ALT_INV_n1(0),
	datac => ALT_INV_n1(2),
	dataf => ALT_INV_n1(1),
	combout => \display1|aout[5]~1_combout\);

-- Location: LABCELL_X51_Y1_N54
\display1|aout[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~2_combout\ = ( n1(1) & ( ((n1(0) & n1(2))) # (n1(3)) ) ) # ( !n1(1) & ( !n1(3) $ (n1(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101001010101101010100101010101010101011101110101010101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(3),
	datab => ALT_INV_n1(0),
	datad => ALT_INV_n1(2),
	dataf => ALT_INV_n1(1),
	combout => \display1|aout[6]~2_combout\);

-- Location: LABCELL_X51_Y1_N30
\n2[0]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2[0]~4_combout\ = !n2(0)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_n2(0),
	combout => \n2[0]~4_combout\);

-- Location: LABCELL_X51_Y1_N57
\display1|Equal9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|Equal9~0_combout\ = ( !n1(1) & ( (n1(3) & (n1(0) & !n1(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000010000000100000001000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n1(3),
	datab => ALT_INV_n1(0),
	datac => ALT_INV_n1(2),
	dataf => ALT_INV_n1(1),
	combout => \display1|Equal9~0_combout\);

-- Location: LABCELL_X55_Y1_N45
\n2[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2[0]~1_combout\ = (\bgo~q\ & (\display1|Equal9~0_combout\ & \display0|Equal9~0_combout\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101000000000000010100000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_bgo~q\,
	datac => \display1|ALT_INV_Equal9~0_combout\,
	datad => \display0|ALT_INV_Equal9~0_combout\,
	combout => \n2[0]~1_combout\);

-- Location: FF_X51_Y1_N14
\n2[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n2[0]~4_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \n2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2(0));

-- Location: LABCELL_X51_Y1_N9
\n2~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2~3_combout\ = ( n2(1) & ( !n2(0) ) ) # ( !n2(1) & ( (n2(0) & ((!n2(3)) # (n2(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001100100011001000110010001111001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2(3),
	datab => ALT_INV_n2(0),
	datac => ALT_INV_n2(2),
	dataf => ALT_INV_n2(1),
	combout => \n2~3_combout\);

-- Location: FF_X51_Y1_N32
\n2[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n2~3_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \n2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2(1));

-- Location: LABCELL_X51_Y1_N0
\n2[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2[2]~2_combout\ = ( \display1|Equal9~0_combout\ & ( n2(1) & ( !n2(2) $ (((!\bgo~q\) # ((!\display0|Equal9~0_combout\) # (!n2(0))))) ) ) ) # ( !\display1|Equal9~0_combout\ & ( n2(1) & ( n2(2) ) ) ) # ( \display1|Equal9~0_combout\ & ( !n2(1) & ( n2(2) ) ) 
-- ) # ( !\display1|Equal9~0_combout\ & ( !n2(1) & ( n2(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_bgo~q\,
	datab => ALT_INV_n2(2),
	datac => \display0|ALT_INV_Equal9~0_combout\,
	datad => ALT_INV_n2(0),
	datae => \display1|ALT_INV_Equal9~0_combout\,
	dataf => ALT_INV_n2(1),
	combout => \n2[2]~2_combout\);

-- Location: FF_X51_Y1_N8
\n2[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n2[2]~2_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2(2));

-- Location: LABCELL_X51_Y1_N15
\n2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n2~0_combout\ = ( n2(1) & ( !n2(3) $ (((!n2(2)) # (!n2(0)))) ) ) # ( !n2(1) & ( (n2(3) & ((!n2(0)) # (n2(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000101010001010100010101000101010110010101100101011001010110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2(3),
	datab => ALT_INV_n2(2),
	datac => ALT_INV_n2(0),
	dataf => ALT_INV_n2(1),
	combout => \n2~0_combout\);

-- Location: FF_X51_Y1_N35
\n2[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n2~0_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \n2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n2(3));

-- Location: LABCELL_X50_Y1_N27
\display2|aout[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~6_combout\ = ( n2(2) & ( n2(1) & ( n2(3) ) ) ) # ( !n2(2) & ( n2(1) & ( n2(3) ) ) ) # ( n2(2) & ( !n2(1) & ( (!n2(0)) # (n2(3)) ) ) ) # ( !n2(2) & ( !n2(1) & ( (!n2(3) & n2(0)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010111101011111010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2(3),
	datac => ALT_INV_n2(0),
	datae => ALT_INV_n2(2),
	dataf => ALT_INV_n2(1),
	combout => \display2|aout[0]~6_combout\);

-- Location: LABCELL_X50_Y1_N39
\display2|aout[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~5_combout\ = ( n2(1) & ( ((!n2(0) & n2(2))) # (n2(3)) ) ) # ( !n2(1) & ( (n2(2) & ((n2(0)) # (n2(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001011111000000000101111101010101111101010101010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2(3),
	datac => ALT_INV_n2(0),
	datad => ALT_INV_n2(2),
	dataf => ALT_INV_n2(1),
	combout => \display2|aout[1]~5_combout\);

-- Location: LABCELL_X51_Y1_N12
\display2|aout[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~0_combout\ = ( n2(1) & ( ((!n2(2) & !n2(0))) # (n2(3)) ) ) # ( !n2(1) & ( (n2(3) & n2(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000111011101010101011101110101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2(3),
	datab => ALT_INV_n2(2),
	datad => ALT_INV_n2(0),
	dataf => ALT_INV_n2(1),
	combout => \display2|aout[2]~0_combout\);

-- Location: LABCELL_X51_Y1_N6
\display2|aout[3]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~4_combout\ = ( n2(1) & ( (!n2(3) & ((!n2(0)) # (!n2(2)))) ) ) # ( !n2(1) & ( (!n2(0) & ((!n2(2)))) # (n2(0) & (!n2(3) & n2(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110000100010110011000010001010101010100010001010101010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2(3),
	datab => ALT_INV_n2(0),
	datad => ALT_INV_n2(2),
	dataf => ALT_INV_n2(1),
	combout => \display2|aout[3]~4_combout\);

-- Location: LABCELL_X51_Y1_N33
\display2|aout[4]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~3_combout\ = ( n2(1) & ( (n2(3)) # (n2(0)) ) ) # ( !n2(1) & ( (n2(2)) # (n2(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111100111111001111110011111100110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_n2(0),
	datac => ALT_INV_n2(2),
	datad => ALT_INV_n2(3),
	dataf => ALT_INV_n2(1),
	combout => \display2|aout[4]~3_combout\);

-- Location: LABCELL_X50_Y1_N0
\display2|aout[5]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~1_combout\ = ( n2(2) & ( n2(1) & ( (n2(3)) # (n2(0)) ) ) ) # ( !n2(2) & ( n2(1) ) ) # ( n2(2) & ( !n2(1) & ( n2(3) ) ) ) # ( !n2(2) & ( !n2(1) & ( (n2(0) & !n2(3)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000000011110000111111111111111111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_n2(0),
	datac => ALT_INV_n2(3),
	datae => ALT_INV_n2(2),
	dataf => ALT_INV_n2(1),
	combout => \display2|aout[5]~1_combout\);

-- Location: LABCELL_X50_Y1_N9
\display2|aout[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~2_combout\ = ( n2(2) & ( n2(1) & ( (n2(0)) # (n2(3)) ) ) ) # ( !n2(2) & ( n2(1) & ( n2(3) ) ) ) # ( n2(2) & ( !n2(1) & ( n2(3) ) ) ) # ( !n2(2) & ( !n2(1) & ( !n2(3) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010010101010101010101010101010101010101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n2(3),
	datac => ALT_INV_n2(0),
	datae => ALT_INV_n2(2),
	dataf => ALT_INV_n2(1),
	combout => \display2|aout[6]~2_combout\);

-- Location: LABCELL_X53_Y1_N21
\n3[0]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3[0]~4_combout\ = ( !n3(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_n3(0),
	combout => \n3[0]~4_combout\);

-- Location: LABCELL_X50_Y1_N18
\display2|Equal9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|Equal9~0_combout\ = ( !n2(2) & ( !n2(1) & ( (n2(0) & n2(3)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_n2(0),
	datac => ALT_INV_n2(3),
	datae => ALT_INV_n2(2),
	dataf => ALT_INV_n2(1),
	combout => \display2|Equal9~0_combout\);

-- Location: LABCELL_X55_Y1_N42
\n3[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3[0]~1_combout\ = ( \display2|Equal9~0_combout\ & ( (\bgo~q\ & (\display1|Equal9~0_combout\ & \display0|Equal9~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000100010000000000010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_bgo~q\,
	datab => \display1|ALT_INV_Equal9~0_combout\,
	datad => \display0|ALT_INV_Equal9~0_combout\,
	dataf => \display2|ALT_INV_Equal9~0_combout\,
	combout => \n3[0]~1_combout\);

-- Location: FF_X53_Y1_N53
\n3[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n3[0]~4_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \n3[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3(0));

-- Location: LABCELL_X55_Y1_N51
\n3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3~0_combout\ = ( n3(1) & ( !n3(3) $ (((!n3(2)) # (!n3(0)))) ) ) # ( !n3(1) & ( (n3(3) & ((!n3(0)) # (n3(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000100110001001100010011000100110110001101100011011000110110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n3(2),
	datab => ALT_INV_n3(3),
	datac => ALT_INV_n3(0),
	dataf => ALT_INV_n3(1),
	combout => \n3~0_combout\);

-- Location: FF_X53_Y1_N56
\n3[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n3~0_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \n3[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3(3));

-- Location: LABCELL_X55_Y1_N0
\n3~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3~3_combout\ = ( n3(1) & ( !n3(0) ) ) # ( !n3(1) & ( (n3(0) & ((!n3(3)) # (n3(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011011101000000001101110111111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n3(2),
	datab => ALT_INV_n3(3),
	datad => ALT_INV_n3(0),
	dataf => ALT_INV_n3(1),
	combout => \n3~3_combout\);

-- Location: FF_X53_Y1_N38
\n3[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n3~3_combout\,
	clrn => \brst~q\,
	sload => VCC,
	ena => \n3[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3(1));

-- Location: LABCELL_X55_Y1_N27
\Add1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~0_combout\ = (n3(1) & n3(0))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000100010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n3(1),
	datab => ALT_INV_n3(0),
	combout => \Add1~0_combout\);

-- Location: LABCELL_X55_Y1_N30
\n3[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \n3[2]~2_combout\ = ( \display0|Equal9~0_combout\ & ( n3(2) & ( (!\Add1~0_combout\) # ((!\display2|Equal9~0_combout\) # ((!\bgo~q\) # (!\display1|Equal9~0_combout\))) ) ) ) # ( !\display0|Equal9~0_combout\ & ( n3(2) ) ) # ( \display0|Equal9~0_combout\ & ( 
-- !n3(2) & ( (\Add1~0_combout\ & (\display2|Equal9~0_combout\ & (\bgo~q\ & \display1|Equal9~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000111111111111111111111111111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add1~0_combout\,
	datab => \display2|ALT_INV_Equal9~0_combout\,
	datac => \ALT_INV_bgo~q\,
	datad => \display1|ALT_INV_Equal9~0_combout\,
	datae => \display0|ALT_INV_Equal9~0_combout\,
	dataf => ALT_INV_n3(2),
	combout => \n3[2]~2_combout\);

-- Location: FF_X53_Y1_N34
\n3[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_100~q\,
	asdata => \n3[2]~2_combout\,
	clrn => \brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => n3(2));

-- Location: LABCELL_X55_Y1_N9
\display3|aout[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~6_combout\ = ( n3(1) & ( n3(3) ) ) # ( !n3(1) & ( !n3(2) $ (((!n3(0)) # (n3(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101100101011001010110010101100100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n3(2),
	datab => ALT_INV_n3(3),
	datac => ALT_INV_n3(0),
	dataf => ALT_INV_n3(1),
	combout => \display3|aout[0]~6_combout\);

-- Location: LABCELL_X55_Y1_N24
\display3|aout[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~5_combout\ = ( n3(3) & ( (n3(2)) # (n3(1)) ) ) # ( !n3(3) & ( (n3(2) & (!n3(1) $ (!n3(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000011000000110000001100000011001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n3(1),
	datab => ALT_INV_n3(0),
	datac => ALT_INV_n3(2),
	dataf => ALT_INV_n3(3),
	combout => \display3|aout[1]~5_combout\);

-- Location: LABCELL_X55_Y1_N3
\display3|aout[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~0_combout\ = ( n3(1) & ( ((!n3(2) & !n3(0))) # (n3(3)) ) ) # ( !n3(1) & ( (n3(2) & n3(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010110101111000011111010111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n3(2),
	datac => ALT_INV_n3(3),
	datad => ALT_INV_n3(0),
	dataf => ALT_INV_n3(1),
	combout => \display3|aout[2]~0_combout\);

-- Location: LABCELL_X55_Y1_N48
\display3|aout[3]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~4_combout\ = ( n3(1) & ( (!n3(3) & ((!n3(2)) # (!n3(0)))) ) ) # ( !n3(1) & ( (!n3(2) & ((!n3(0)))) # (n3(2) & (!n3(3) & n3(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101001000100101010100100010011001100100010001100110010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n3(2),
	datab => ALT_INV_n3(3),
	datad => ALT_INV_n3(0),
	dataf => ALT_INV_n3(1),
	combout => \display3|aout[3]~4_combout\);

-- Location: LABCELL_X55_Y1_N6
\display3|aout[4]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~3_combout\ = ( n3(1) & ( (n3(0)) # (n3(3)) ) ) # ( !n3(1) & ( (n3(0)) # (n3(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111100110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_n3(3),
	datac => ALT_INV_n3(2),
	datad => ALT_INV_n3(0),
	dataf => ALT_INV_n3(1),
	combout => \display3|aout[4]~3_combout\);

-- Location: LABCELL_X55_Y1_N36
\display3|aout[5]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~1_combout\ = ( n3(1) & ( (!n3(2)) # ((n3(0)) # (n3(3))) ) ) # ( !n3(1) & ( (!n3(2) & (!n3(3) & n3(0))) # (n3(2) & (n3(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000110011001000100011001100110111011111111111011101111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n3(2),
	datab => ALT_INV_n3(3),
	datad => ALT_INV_n3(0),
	dataf => ALT_INV_n3(1),
	combout => \display3|aout[5]~1_combout\);

-- Location: LABCELL_X55_Y1_N39
\display3|aout[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~2_combout\ = ( n3(1) & ( ((n3(2) & n3(0))) # (n3(3)) ) ) # ( !n3(1) & ( !n3(2) $ (n3(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001100110011001100110011001100100110111001101110011011100110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_n3(2),
	datab => ALT_INV_n3(3),
	datac => ALT_INV_n3(0),
	dataf => ALT_INV_n3(1),
	combout => \display3|aout[6]~2_combout\);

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

-- Location: LABCELL_X31_Y60_N0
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


