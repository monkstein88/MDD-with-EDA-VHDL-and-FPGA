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

-- DATE "06/25/2022 13:24:40"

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

ENTITY 	Stopwatch IS
    PORT (
	CLOCK_50 : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	HEX0 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX1 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX2 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX3 : BUFFER std_logic_vector(6 DOWNTO 0)
	);
END Stopwatch;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: Default
-- HEX0[0]	=>  Location: PIN_W17,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX0[1]	=>  Location: PIN_V18,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX0[2]	=>  Location: PIN_AG17,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX0[3]	=>  Location: PIN_AG16,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX0[4]	=>  Location: PIN_AH17,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX0[5]	=>  Location: PIN_AG18,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX0[6]	=>  Location: PIN_AH18,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX1[0]	=>  Location: PIN_AF16,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX1[1]	=>  Location: PIN_V16,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX1[2]	=>  Location: PIN_AE16,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX1[3]	=>  Location: PIN_AD17,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX1[4]	=>  Location: PIN_AE18,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX1[5]	=>  Location: PIN_AE17,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX1[6]	=>  Location: PIN_V17,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX2[0]	=>  Location: PIN_AA21,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX2[1]	=>  Location: PIN_AB17,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX2[2]	=>  Location: PIN_AA18,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX2[3]	=>  Location: PIN_Y17,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX2[4]	=>  Location: PIN_Y18,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX2[5]	=>  Location: PIN_AF18,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX2[6]	=>  Location: PIN_W16,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX3[0]	=>  Location: PIN_Y19,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX3[1]	=>  Location: PIN_W19,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX3[2]	=>  Location: PIN_AD19,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX3[3]	=>  Location: PIN_AA20,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX3[4]	=>  Location: PIN_AC20,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX3[5]	=>  Location: PIN_AA19,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- HEX3[6]	=>  Location: PIN_AD20,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: 2mA
-- CLOCK_50	=>  Location: PIN_AF14,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 3.3-V LVCMOS,	 Current Strength: Default


ARCHITECTURE structure OF Stopwatch IS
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
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \CLK_100_generator|Add0~33_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[0]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~34\ : std_logic;
SIGNAL \CLK_100_generator|Add0~37_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[1]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~38\ : std_logic;
SIGNAL \CLK_100_generator|Add0~45_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[2]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~46\ : std_logic;
SIGNAL \CLK_100_generator|Add0~49_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[3]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~50\ : std_logic;
SIGNAL \CLK_100_generator|Add0~2\ : std_logic;
SIGNAL \CLK_100_generator|Add0~53_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[5]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~54\ : std_logic;
SIGNAL \CLK_100_generator|Add0~57_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[6]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~58\ : std_logic;
SIGNAL \CLK_100_generator|Add0~25_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[7]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~26\ : std_logic;
SIGNAL \CLK_100_generator|Add0~21_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[8]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~22\ : std_logic;
SIGNAL \CLK_100_generator|Add0~17_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[9]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~18\ : std_logic;
SIGNAL \CLK_100_generator|Add0~29_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[10]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~30\ : std_logic;
SIGNAL \CLK_100_generator|Add0~13_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[11]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~14\ : std_logic;
SIGNAL \CLK_100_generator|Add0~61_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[12]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~62\ : std_logic;
SIGNAL \CLK_100_generator|Add0~65_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[13]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~66\ : std_logic;
SIGNAL \CLK_100_generator|Add0~69_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[14]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~70\ : std_logic;
SIGNAL \CLK_100_generator|Add0~5_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~6\ : std_logic;
SIGNAL \CLK_100_generator|Add0~41_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[16]~q\ : std_logic;
SIGNAL \CLK_100_generator|Equal0~1_combout\ : std_logic;
SIGNAL \CLK_100_generator|Add0~42\ : std_logic;
SIGNAL \CLK_100_generator|Add0~9_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[17]~q\ : std_logic;
SIGNAL \CLK_100_generator|Equal0~0_combout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\ : std_logic;
SIGNAL \CLK_100_generator|Equal0~2_combout\ : std_logic;
SIGNAL \CLK_100_generator|Equal0~3_combout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~q\ : std_logic;
SIGNAL \CLK_100_generator|Add0~1_sumout\ : std_logic;
SIGNAL \CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\ : std_logic;
SIGNAL \CLK_100_generator|CLK_100~0_combout\ : std_logic;
SIGNAL \CLK_100_generator|CLK_100~feeder_combout\ : std_logic;
SIGNAL \CLK_100_generator|CLK_100~q\ : std_logic;
SIGNAL \BCD_counter_module|n0[0]~3_combout\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \Controller_module|Selector3~0_combout\ : std_logic;
SIGNAL \Controller_module|FSM.wait3~q\ : std_logic;
SIGNAL \Controller_module|Selector1~0_combout\ : std_logic;
SIGNAL \Controller_module|FSM.act2~q\ : std_logic;
SIGNAL \Controller_module|Selector5~0_combout\ : std_logic;
SIGNAL \Controller_module|FSM.wait4~q\ : std_logic;
SIGNAL \Controller_module|Selector6~0_combout\ : std_logic;
SIGNAL \Controller_module|FSM.act3~q\ : std_logic;
SIGNAL \Controller_module|Selector0~0_combout\ : std_logic;
SIGNAL \Controller_module|FSM.wait1~q\ : std_logic;
SIGNAL \Controller_module|Selector8~1_combout\ : std_logic;
SIGNAL \Controller_module|Selector1~1_combout\ : std_logic;
SIGNAL \Controller_module|FSM.wait2~q\ : std_logic;
SIGNAL \Controller_module|Selector6~1_combout\ : std_logic;
SIGNAL \Controller_module|FSM.act1~q\ : std_logic;
SIGNAL \Controller_module|Selector7~0_combout\ : std_logic;
SIGNAL \Controller_module|brst~q\ : std_logic;
SIGNAL \Controller_module|Selector8~0_combout\ : std_logic;
SIGNAL \Controller_module|bgo~q\ : std_logic;
SIGNAL \BCD_counter_module|n0~0_combout\ : std_logic;
SIGNAL \BCD_counter_module|n0~2_combout\ : std_logic;
SIGNAL \BCD_counter_module|n0[2]~1_combout\ : std_logic;
SIGNAL \display0|aout[0]~6_combout\ : std_logic;
SIGNAL \display0|aout[1]~5_combout\ : std_logic;
SIGNAL \display0|aout[2]~0_combout\ : std_logic;
SIGNAL \display0|aout[3]~4_combout\ : std_logic;
SIGNAL \display0|aout[4]~3_combout\ : std_logic;
SIGNAL \display0|aout[5]~1_combout\ : std_logic;
SIGNAL \display0|aout[6]~2_combout\ : std_logic;
SIGNAL \BCD_counter_module|n1[0]~4_combout\ : std_logic;
SIGNAL \BCD_counter_module|n1[0]~1_combout\ : std_logic;
SIGNAL \BCD_counter_module|n1~0_combout\ : std_logic;
SIGNAL \BCD_counter_module|n1~3_combout\ : std_logic;
SIGNAL \display0|Equal9~0_combout\ : std_logic;
SIGNAL \BCD_counter_module|n1[2]~2_combout\ : std_logic;
SIGNAL \display1|aout[0]~6_combout\ : std_logic;
SIGNAL \display1|aout[1]~5_combout\ : std_logic;
SIGNAL \display1|aout[2]~0_combout\ : std_logic;
SIGNAL \display1|aout[3]~4_combout\ : std_logic;
SIGNAL \display1|aout[4]~3_combout\ : std_logic;
SIGNAL \display1|aout[5]~1_combout\ : std_logic;
SIGNAL \display1|aout[6]~2_combout\ : std_logic;
SIGNAL \display1|Equal9~0_combout\ : std_logic;
SIGNAL \BCD_counter_module|n2[0]~4_combout\ : std_logic;
SIGNAL \BCD_counter_module|n2[0]~1_combout\ : std_logic;
SIGNAL \BCD_counter_module|n2[1]~DUPLICATE_q\ : std_logic;
SIGNAL \BCD_counter_module|n2[2]~2_combout\ : std_logic;
SIGNAL \BCD_counter_module|n2~3_combout\ : std_logic;
SIGNAL \BCD_counter_module|n2[1]~feeder_combout\ : std_logic;
SIGNAL \BCD_counter_module|n2~0_combout\ : std_logic;
SIGNAL \BCD_counter_module|n2[3]~feeder_combout\ : std_logic;
SIGNAL \display2|aout[0]~6_combout\ : std_logic;
SIGNAL \display2|aout[1]~5_combout\ : std_logic;
SIGNAL \display2|aout[2]~0_combout\ : std_logic;
SIGNAL \display2|aout[3]~4_combout\ : std_logic;
SIGNAL \display2|aout[4]~3_combout\ : std_logic;
SIGNAL \display2|aout[5]~1_combout\ : std_logic;
SIGNAL \display2|aout[6]~2_combout\ : std_logic;
SIGNAL \BCD_counter_module|n3[0]~4_combout\ : std_logic;
SIGNAL \display2|Equal9~0_combout\ : std_logic;
SIGNAL \BCD_counter_module|n3[0]~1_combout\ : std_logic;
SIGNAL \BCD_counter_module|Add0~0_combout\ : std_logic;
SIGNAL \BCD_counter_module|n3[2]~2_combout\ : std_logic;
SIGNAL \BCD_counter_module|n3[2]~feeder_combout\ : std_logic;
SIGNAL \BCD_counter_module|n3~3_combout\ : std_logic;
SIGNAL \BCD_counter_module|n3~0_combout\ : std_logic;
SIGNAL \display3|aout[0]~6_combout\ : std_logic;
SIGNAL \display3|aout[1]~5_combout\ : std_logic;
SIGNAL \display3|aout[2]~0_combout\ : std_logic;
SIGNAL \display3|aout[3]~4_combout\ : std_logic;
SIGNAL \display3|aout[4]~3_combout\ : std_logic;
SIGNAL \display3|aout[5]~1_combout\ : std_logic;
SIGNAL \display3|aout[6]~2_combout\ : std_logic;
SIGNAL \BCD_counter_module|n0\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \BCD_counter_module|n1\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \BCD_counter_module|n2\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \BCD_counter_module|n3\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \display1|ALT_INV_aout[3]~4_combout\ : std_logic;
SIGNAL \display2|ALT_INV_aout[3]~4_combout\ : std_logic;
SIGNAL \display3|ALT_INV_aout[3]~4_combout\ : std_logic;
SIGNAL \Controller_module|ALT_INV_FSM.wait1~q\ : std_logic;
SIGNAL \Controller_module|ALT_INV_Selector8~1_combout\ : std_logic;
SIGNAL \Controller_module|ALT_INV_FSM.wait3~q\ : std_logic;
SIGNAL \Controller_module|ALT_INV_FSM.wait2~q\ : std_logic;
SIGNAL \Controller_module|ALT_INV_FSM.wait4~q\ : std_logic;
SIGNAL \Controller_module|ALT_INV_FSM.act2~q\ : std_logic;
SIGNAL \Controller_module|ALT_INV_FSM.act1~q\ : std_logic;
SIGNAL \Controller_module|ALT_INV_FSM.act3~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_CLK_100~0_combout\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Equal0~2_combout\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \BCD_counter_module|ALT_INV_n3[2]~2_combout\ : std_logic;
SIGNAL \BCD_counter_module|ALT_INV_Add0~0_combout\ : std_logic;
SIGNAL \display2|ALT_INV_Equal9~0_combout\ : std_logic;
SIGNAL \BCD_counter_module|ALT_INV_n2~3_combout\ : std_logic;
SIGNAL \display1|ALT_INV_Equal9~0_combout\ : std_logic;
SIGNAL \BCD_counter_module|ALT_INV_n2~0_combout\ : std_logic;
SIGNAL \display0|ALT_INV_Equal9~0_combout\ : std_logic;
SIGNAL \Controller_module|ALT_INV_bgo~q\ : std_logic;
SIGNAL \Controller_module|ALT_INV_brst~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_CLK_100~q\ : std_logic;
SIGNAL \BCD_counter_module|ALT_INV_n3\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \BCD_counter_module|ALT_INV_n2\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \BCD_counter_module|ALT_INV_n1\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \BCD_counter_module|ALT_INV_n0\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[12]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[1]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[15]~q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[4]~q\ : std_logic;
SIGNAL \BCD_counter_module|ALT_INV_n2[1]~DUPLICATE_q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ : std_logic;
SIGNAL \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_KEY[3]~input_o\ : std_logic;
SIGNAL \display0|ALT_INV_aout[3]~4_combout\ : std_logic;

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
\display1|ALT_INV_aout[3]~4_combout\ <= NOT \display1|aout[3]~4_combout\;
\display2|ALT_INV_aout[3]~4_combout\ <= NOT \display2|aout[3]~4_combout\;
\display3|ALT_INV_aout[3]~4_combout\ <= NOT \display3|aout[3]~4_combout\;
\Controller_module|ALT_INV_FSM.wait1~q\ <= NOT \Controller_module|FSM.wait1~q\;
\Controller_module|ALT_INV_Selector8~1_combout\ <= NOT \Controller_module|Selector8~1_combout\;
\Controller_module|ALT_INV_FSM.wait3~q\ <= NOT \Controller_module|FSM.wait3~q\;
\Controller_module|ALT_INV_FSM.wait2~q\ <= NOT \Controller_module|FSM.wait2~q\;
\Controller_module|ALT_INV_FSM.wait4~q\ <= NOT \Controller_module|FSM.wait4~q\;
\Controller_module|ALT_INV_FSM.act2~q\ <= NOT \Controller_module|FSM.act2~q\;
\Controller_module|ALT_INV_FSM.act1~q\ <= NOT \Controller_module|FSM.act1~q\;
\Controller_module|ALT_INV_FSM.act3~q\ <= NOT \Controller_module|FSM.act3~q\;
\CLK_100_generator|ALT_INV_CLK_100~0_combout\ <= NOT \CLK_100_generator|CLK_100~0_combout\;
\CLK_100_generator|ALT_INV_Equal0~2_combout\ <= NOT \CLK_100_generator|Equal0~2_combout\;
\CLK_100_generator|ALT_INV_Equal0~1_combout\ <= NOT \CLK_100_generator|Equal0~1_combout\;
\CLK_100_generator|ALT_INV_Equal0~0_combout\ <= NOT \CLK_100_generator|Equal0~0_combout\;
\BCD_counter_module|ALT_INV_n3[2]~2_combout\ <= NOT \BCD_counter_module|n3[2]~2_combout\;
\BCD_counter_module|ALT_INV_Add0~0_combout\ <= NOT \BCD_counter_module|Add0~0_combout\;
\display2|ALT_INV_Equal9~0_combout\ <= NOT \display2|Equal9~0_combout\;
\BCD_counter_module|ALT_INV_n2~3_combout\ <= NOT \BCD_counter_module|n2~3_combout\;
\display1|ALT_INV_Equal9~0_combout\ <= NOT \display1|Equal9~0_combout\;
\BCD_counter_module|ALT_INV_n2~0_combout\ <= NOT \BCD_counter_module|n2~0_combout\;
\display0|ALT_INV_Equal9~0_combout\ <= NOT \display0|Equal9~0_combout\;
\Controller_module|ALT_INV_bgo~q\ <= NOT \Controller_module|bgo~q\;
\Controller_module|ALT_INV_brst~q\ <= NOT \Controller_module|brst~q\;
\CLK_100_generator|ALT_INV_CLK_100~q\ <= NOT \CLK_100_generator|CLK_100~q\;
\BCD_counter_module|ALT_INV_n3\(0) <= NOT \BCD_counter_module|n3\(0);
\BCD_counter_module|ALT_INV_n3\(1) <= NOT \BCD_counter_module|n3\(1);
\BCD_counter_module|ALT_INV_n3\(2) <= NOT \BCD_counter_module|n3\(2);
\BCD_counter_module|ALT_INV_n3\(3) <= NOT \BCD_counter_module|n3\(3);
\BCD_counter_module|ALT_INV_n2\(0) <= NOT \BCD_counter_module|n2\(0);
\BCD_counter_module|ALT_INV_n2\(1) <= NOT \BCD_counter_module|n2\(1);
\BCD_counter_module|ALT_INV_n2\(2) <= NOT \BCD_counter_module|n2\(2);
\BCD_counter_module|ALT_INV_n2\(3) <= NOT \BCD_counter_module|n2\(3);
\BCD_counter_module|ALT_INV_n1\(0) <= NOT \BCD_counter_module|n1\(0);
\BCD_counter_module|ALT_INV_n1\(1) <= NOT \BCD_counter_module|n1\(1);
\BCD_counter_module|ALT_INV_n1\(2) <= NOT \BCD_counter_module|n1\(2);
\BCD_counter_module|ALT_INV_n1\(3) <= NOT \BCD_counter_module|n1\(3);
\BCD_counter_module|ALT_INV_n0\(0) <= NOT \BCD_counter_module|n0\(0);
\BCD_counter_module|ALT_INV_n0\(1) <= NOT \BCD_counter_module|n0\(1);
\BCD_counter_module|ALT_INV_n0\(2) <= NOT \BCD_counter_module|n0\(2);
\BCD_counter_module|ALT_INV_n0\(3) <= NOT \BCD_counter_module|n0\(3);
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[14]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[13]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[12]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[12]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[6]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[5]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[3]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[2]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[16]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[1]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[1]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[0]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[10]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[7]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[8]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[9]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[11]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[17]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[15]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[4]~q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~q\;
\BCD_counter_module|ALT_INV_n2[1]~DUPLICATE_q\ <= NOT \BCD_counter_module|n2[1]~DUPLICATE_q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\;
\CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\ <= NOT \CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\;
\ALT_INV_KEY[3]~input_o\ <= NOT \KEY[3]~input_o\;
\display0|ALT_INV_aout[3]~4_combout\ <= NOT \display0|aout[3]~4_combout\;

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

-- Location: LABCELL_X43_Y2_N0
\CLK_100_generator|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~33_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \CLK_100_generator|Add0~34\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\,
	cin => GND,
	sumout => \CLK_100_generator|Add0~33_sumout\,
	cout => \CLK_100_generator|Add0~34\);

-- Location: FF_X43_Y2_N1
\CLK_100_generator|Clock_Gen_100Hz:loopcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~33_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[0]~q\);

-- Location: LABCELL_X43_Y2_N3
\CLK_100_generator|Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~37_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[1]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~34\ ))
-- \CLK_100_generator|Add0~38\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[1]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[1]~q\,
	cin => \CLK_100_generator|Add0~34\,
	sumout => \CLK_100_generator|Add0~37_sumout\,
	cout => \CLK_100_generator|Add0~38\);

-- Location: FF_X43_Y2_N5
\CLK_100_generator|Clock_Gen_100Hz:loopcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~37_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[1]~q\);

-- Location: LABCELL_X43_Y2_N6
\CLK_100_generator|Add0~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~45_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[2]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~38\ ))
-- \CLK_100_generator|Add0~46\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[2]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\,
	cin => \CLK_100_generator|Add0~38\,
	sumout => \CLK_100_generator|Add0~45_sumout\,
	cout => \CLK_100_generator|Add0~46\);

-- Location: FF_X43_Y2_N8
\CLK_100_generator|Clock_Gen_100Hz:loopcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~45_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[2]~q\);

-- Location: LABCELL_X43_Y2_N9
\CLK_100_generator|Add0~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~49_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[3]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~46\ ))
-- \CLK_100_generator|Add0~50\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[3]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\,
	cin => \CLK_100_generator|Add0~46\,
	sumout => \CLK_100_generator|Add0~49_sumout\,
	cout => \CLK_100_generator|Add0~50\);

-- Location: FF_X43_Y2_N10
\CLK_100_generator|Clock_Gen_100Hz:loopcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~49_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[3]~q\);

-- Location: LABCELL_X43_Y2_N12
\CLK_100_generator|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~1_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~50\ ))
-- \CLK_100_generator|Add0~2\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[4]~q\,
	cin => \CLK_100_generator|Add0~50\,
	sumout => \CLK_100_generator|Add0~1_sumout\,
	cout => \CLK_100_generator|Add0~2\);

-- Location: LABCELL_X43_Y2_N15
\CLK_100_generator|Add0~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~53_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[5]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~2\ ))
-- \CLK_100_generator|Add0~54\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[5]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\,
	cin => \CLK_100_generator|Add0~2\,
	sumout => \CLK_100_generator|Add0~53_sumout\,
	cout => \CLK_100_generator|Add0~54\);

-- Location: FF_X43_Y2_N16
\CLK_100_generator|Clock_Gen_100Hz:loopcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~53_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[5]~q\);

-- Location: LABCELL_X43_Y2_N18
\CLK_100_generator|Add0~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~57_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[6]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~54\ ))
-- \CLK_100_generator|Add0~58\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[6]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\,
	cin => \CLK_100_generator|Add0~54\,
	sumout => \CLK_100_generator|Add0~57_sumout\,
	cout => \CLK_100_generator|Add0~58\);

-- Location: FF_X43_Y2_N19
\CLK_100_generator|Clock_Gen_100Hz:loopcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~57_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[6]~q\);

-- Location: LABCELL_X43_Y2_N21
\CLK_100_generator|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~25_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[7]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~58\ ))
-- \CLK_100_generator|Add0~26\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[7]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\,
	cin => \CLK_100_generator|Add0~58\,
	sumout => \CLK_100_generator|Add0~25_sumout\,
	cout => \CLK_100_generator|Add0~26\);

-- Location: FF_X43_Y2_N23
\CLK_100_generator|Clock_Gen_100Hz:loopcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~25_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[7]~q\);

-- Location: LABCELL_X43_Y2_N24
\CLK_100_generator|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~21_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[8]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~26\ ))
-- \CLK_100_generator|Add0~22\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[8]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\,
	cin => \CLK_100_generator|Add0~26\,
	sumout => \CLK_100_generator|Add0~21_sumout\,
	cout => \CLK_100_generator|Add0~22\);

-- Location: FF_X43_Y2_N25
\CLK_100_generator|Clock_Gen_100Hz:loopcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~21_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[8]~q\);

-- Location: LABCELL_X43_Y2_N27
\CLK_100_generator|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~17_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[9]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~22\ ))
-- \CLK_100_generator|Add0~18\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[9]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\,
	cin => \CLK_100_generator|Add0~22\,
	sumout => \CLK_100_generator|Add0~17_sumout\,
	cout => \CLK_100_generator|Add0~18\);

-- Location: FF_X43_Y2_N29
\CLK_100_generator|Clock_Gen_100Hz:loopcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~17_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[9]~q\);

-- Location: LABCELL_X43_Y2_N30
\CLK_100_generator|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~29_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[10]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~18\ ))
-- \CLK_100_generator|Add0~30\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[10]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\,
	cin => \CLK_100_generator|Add0~18\,
	sumout => \CLK_100_generator|Add0~29_sumout\,
	cout => \CLK_100_generator|Add0~30\);

-- Location: FF_X43_Y2_N32
\CLK_100_generator|Clock_Gen_100Hz:loopcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~29_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[10]~q\);

-- Location: LABCELL_X43_Y2_N33
\CLK_100_generator|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~13_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[11]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~30\ ))
-- \CLK_100_generator|Add0~14\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[11]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\,
	cin => \CLK_100_generator|Add0~30\,
	sumout => \CLK_100_generator|Add0~13_sumout\,
	cout => \CLK_100_generator|Add0~14\);

-- Location: FF_X43_Y2_N35
\CLK_100_generator|Clock_Gen_100Hz:loopcount[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~13_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[11]~q\);

-- Location: LABCELL_X43_Y2_N36
\CLK_100_generator|Add0~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~61_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[12]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~14\ ))
-- \CLK_100_generator|Add0~62\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[12]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[12]~q\,
	cin => \CLK_100_generator|Add0~14\,
	sumout => \CLK_100_generator|Add0~61_sumout\,
	cout => \CLK_100_generator|Add0~62\);

-- Location: FF_X43_Y2_N38
\CLK_100_generator|Clock_Gen_100Hz:loopcount[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~61_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[12]~q\);

-- Location: LABCELL_X43_Y2_N39
\CLK_100_generator|Add0~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~65_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[13]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~62\ ))
-- \CLK_100_generator|Add0~66\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[13]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\,
	cin => \CLK_100_generator|Add0~62\,
	sumout => \CLK_100_generator|Add0~65_sumout\,
	cout => \CLK_100_generator|Add0~66\);

-- Location: FF_X43_Y2_N40
\CLK_100_generator|Clock_Gen_100Hz:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~65_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[13]~q\);

-- Location: LABCELL_X43_Y2_N42
\CLK_100_generator|Add0~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~69_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[14]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~66\ ))
-- \CLK_100_generator|Add0~70\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[14]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\,
	cin => \CLK_100_generator|Add0~66\,
	sumout => \CLK_100_generator|Add0~69_sumout\,
	cout => \CLK_100_generator|Add0~70\);

-- Location: FF_X43_Y2_N43
\CLK_100_generator|Clock_Gen_100Hz:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~69_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[14]~q\);

-- Location: LABCELL_X43_Y2_N45
\CLK_100_generator|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~5_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~70\ ))
-- \CLK_100_generator|Add0~6\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[15]~q\,
	cin => \CLK_100_generator|Add0~70\,
	sumout => \CLK_100_generator|Add0~5_sumout\,
	cout => \CLK_100_generator|Add0~6\);

-- Location: FF_X43_Y2_N47
\CLK_100_generator|Clock_Gen_100Hz:loopcount[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~q\);

-- Location: LABCELL_X43_Y2_N48
\CLK_100_generator|Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~41_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[16]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~6\ ))
-- \CLK_100_generator|Add0~42\ = CARRY(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[16]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\,
	cin => \CLK_100_generator|Add0~6\,
	sumout => \CLK_100_generator|Add0~41_sumout\,
	cout => \CLK_100_generator|Add0~42\);

-- Location: FF_X43_Y2_N49
\CLK_100_generator|Clock_Gen_100Hz:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~41_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[16]~q\);

-- Location: LABCELL_X45_Y2_N54
\CLK_100_generator|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Equal0~1_combout\ = ( \CLK_100_generator|Clock_Gen_100Hz:loopcount[0]~q\ & ( \CLK_100_generator|Clock_Gen_100Hz:loopcount[1]~q\ & ( (\CLK_100_generator|Clock_Gen_100Hz:loopcount[2]~q\ & 
-- (\CLK_100_generator|Clock_Gen_100Hz:loopcount[16]~q\ & \CLK_100_generator|Clock_Gen_100Hz:loopcount[3]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[2]~q\,
	datab => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[16]~q\,
	datac => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[3]~q\,
	datae => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[0]~q\,
	dataf => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[1]~q\,
	combout => \CLK_100_generator|Equal0~1_combout\);

-- Location: LABCELL_X43_Y2_N51
\CLK_100_generator|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Add0~9_sumout\ = SUM(( \CLK_100_generator|Clock_Gen_100Hz:loopcount[17]~q\ ) + ( GND ) + ( \CLK_100_generator|Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\,
	cin => \CLK_100_generator|Add0~42\,
	sumout => \CLK_100_generator|Add0~9_sumout\);

-- Location: FF_X43_Y2_N53
\CLK_100_generator|Clock_Gen_100Hz:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~9_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[17]~q\);

-- Location: LABCELL_X43_Y2_N54
\CLK_100_generator|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Equal0~0_combout\ = ( \CLK_100_generator|Clock_Gen_100Hz:loopcount[7]~q\ & ( \CLK_100_generator|Clock_Gen_100Hz:loopcount[17]~q\ & ( (!\CLK_100_generator|Clock_Gen_100Hz:loopcount[11]~q\ & 
-- (!\CLK_100_generator|Clock_Gen_100Hz:loopcount[10]~q\ & (!\CLK_100_generator|Clock_Gen_100Hz:loopcount[9]~q\ & !\CLK_100_generator|Clock_Gen_100Hz:loopcount[8]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[11]~q\,
	datab => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[10]~q\,
	datac => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[9]~q\,
	datad => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[8]~q\,
	datae => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[7]~q\,
	dataf => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[17]~q\,
	combout => \CLK_100_generator|Equal0~0_combout\);

-- Location: FF_X43_Y2_N46
\CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~5_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\);

-- Location: FF_X43_Y2_N37
\CLK_100_generator|Clock_Gen_100Hz:loopcount[12]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~61_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\);

-- Location: MLABCELL_X47_Y2_N24
\CLK_100_generator|Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Equal0~2_combout\ = ( !\CLK_100_generator|Clock_Gen_100Hz:loopcount[6]~q\ & ( (!\CLK_100_generator|Clock_Gen_100Hz:loopcount[13]~q\ & (\CLK_100_generator|Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\ & 
-- (\CLK_100_generator|Clock_Gen_100Hz:loopcount[14]~q\ & !\CLK_100_generator|Clock_Gen_100Hz:loopcount[5]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000000000000100000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[13]~q\,
	datab => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[12]~DUPLICATE_q\,
	datac => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[14]~q\,
	datad => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[5]~q\,
	dataf => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[6]~q\,
	combout => \CLK_100_generator|Equal0~2_combout\);

-- Location: MLABCELL_X47_Y2_N36
\CLK_100_generator|Equal0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|Equal0~3_combout\ = ( \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ & ( \CLK_100_generator|Equal0~2_combout\ & ( (\CLK_100_generator|Equal0~1_combout\ & (\CLK_100_generator|Equal0~0_combout\ & 
-- !\CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Equal0~1_combout\,
	datab => \CLK_100_generator|ALT_INV_Equal0~0_combout\,
	datac => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\,
	datae => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\,
	dataf => \CLK_100_generator|ALT_INV_Equal0~2_combout\,
	combout => \CLK_100_generator|Equal0~3_combout\);

-- Location: FF_X43_Y2_N14
\CLK_100_generator|Clock_Gen_100Hz:loopcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~q\);

-- Location: FF_X43_Y2_N13
\CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \CLK_100_generator|Add0~1_sumout\,
	clrn => \KEY[0]~input_o\,
	sclr => \CLK_100_generator|Equal0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\);

-- Location: MLABCELL_X47_Y2_N18
\CLK_100_generator|CLK_100~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|CLK_100~0_combout\ = ( \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ & ( \CLK_100_generator|Equal0~2_combout\ & ( !\CLK_100_generator|CLK_100~q\ $ ((((!\CLK_100_generator|Equal0~0_combout\) # 
-- (!\CLK_100_generator|Equal0~1_combout\)) # (\CLK_100_generator|Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\))) ) ) ) # ( !\CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ & ( \CLK_100_generator|Equal0~2_combout\ & ( \CLK_100_generator|CLK_100~q\ 
-- ) ) ) # ( \CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ & ( !\CLK_100_generator|Equal0~2_combout\ & ( \CLK_100_generator|CLK_100~q\ ) ) ) # ( !\CLK_100_generator|Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\ & ( 
-- !\CLK_100_generator|Equal0~2_combout\ & ( \CLK_100_generator|CLK_100~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111111110000001011111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[4]~DUPLICATE_q\,
	datab => \CLK_100_generator|ALT_INV_Equal0~0_combout\,
	datac => \CLK_100_generator|ALT_INV_Equal0~1_combout\,
	datad => \CLK_100_generator|ALT_INV_CLK_100~q\,
	datae => \CLK_100_generator|ALT_INV_Clock_Gen_100Hz:loopcount[15]~DUPLICATE_q\,
	dataf => \CLK_100_generator|ALT_INV_Equal0~2_combout\,
	combout => \CLK_100_generator|CLK_100~0_combout\);

-- Location: MLABCELL_X47_Y2_N51
\CLK_100_generator|CLK_100~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \CLK_100_generator|CLK_100~feeder_combout\ = \CLK_100_generator|CLK_100~0_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \CLK_100_generator|ALT_INV_CLK_100~0_combout\,
	combout => \CLK_100_generator|CLK_100~feeder_combout\);

-- Location: FF_X47_Y2_N53
\CLK_100_generator|CLK_100\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~input_o\,
	d => \CLK_100_generator|CLK_100~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \CLK_100_generator|CLK_100~q\);

-- Location: MLABCELL_X47_Y2_N6
\BCD_counter_module|n0[0]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n0[0]~3_combout\ = ( !\BCD_counter_module|n0\(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \BCD_counter_module|ALT_INV_n0\(0),
	combout => \BCD_counter_module|n0[0]~3_combout\);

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

-- Location: LABCELL_X42_Y1_N6
\Controller_module|Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Controller_module|Selector3~0_combout\ = ( \Controller_module|FSM.wait3~q\ & ( (!\KEY[3]~input_o\) # (\Controller_module|FSM.act1~q\) ) ) # ( !\Controller_module|FSM.wait3~q\ & ( \Controller_module|FSM.act1~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101110111011101110101010101010101011101110111011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Controller_module|ALT_INV_FSM.act1~q\,
	datab => \ALT_INV_KEY[3]~input_o\,
	datae => \Controller_module|ALT_INV_FSM.wait3~q\,
	combout => \Controller_module|Selector3~0_combout\);

-- Location: FF_X42_Y1_N8
\Controller_module|FSM.wait3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Controller_module|Selector3~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Controller_module|FSM.wait3~q\);

-- Location: LABCELL_X42_Y1_N24
\Controller_module|Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Controller_module|Selector1~0_combout\ = ( \KEY[3]~input_o\ & ( \Controller_module|FSM.wait3~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Controller_module|ALT_INV_FSM.wait3~q\,
	dataf => \ALT_INV_KEY[3]~input_o\,
	combout => \Controller_module|Selector1~0_combout\);

-- Location: FF_X42_Y1_N26
\Controller_module|FSM.act2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Controller_module|Selector1~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Controller_module|FSM.act2~q\);

-- Location: LABCELL_X42_Y1_N45
\Controller_module|Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Controller_module|Selector5~0_combout\ = ( \KEY[3]~input_o\ & ( (\Controller_module|FSM.wait4~q\) # (\Controller_module|FSM.act2~q\) ) ) # ( !\KEY[3]~input_o\ & ( \Controller_module|FSM.act2~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Controller_module|ALT_INV_FSM.act2~q\,
	datad => \Controller_module|ALT_INV_FSM.wait4~q\,
	dataf => \ALT_INV_KEY[3]~input_o\,
	combout => \Controller_module|Selector5~0_combout\);

-- Location: FF_X42_Y1_N47
\Controller_module|FSM.wait4\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Controller_module|Selector5~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Controller_module|FSM.wait4~q\);

-- Location: LABCELL_X42_Y1_N42
\Controller_module|Selector6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Controller_module|Selector6~0_combout\ = ( !\KEY[3]~input_o\ & ( \Controller_module|FSM.wait4~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Controller_module|ALT_INV_FSM.wait4~q\,
	dataf => \ALT_INV_KEY[3]~input_o\,
	combout => \Controller_module|Selector6~0_combout\);

-- Location: FF_X42_Y1_N44
\Controller_module|FSM.act3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Controller_module|Selector6~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Controller_module|FSM.act3~q\);

-- Location: LABCELL_X42_Y1_N15
\Controller_module|Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Controller_module|Selector0~0_combout\ = (!\Controller_module|FSM.act3~q\ & ((\Controller_module|FSM.wait1~q\) # (\KEY[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110011001100000011001100110000001100110011000000110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Controller_module|ALT_INV_FSM.act3~q\,
	datac => \ALT_INV_KEY[3]~input_o\,
	datad => \Controller_module|ALT_INV_FSM.wait1~q\,
	combout => \Controller_module|Selector0~0_combout\);

-- Location: FF_X42_Y1_N16
\Controller_module|FSM.wait1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Controller_module|Selector0~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Controller_module|FSM.wait1~q\);

-- Location: LABCELL_X42_Y1_N12
\Controller_module|Selector8~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Controller_module|Selector8~1_combout\ = ( !\Controller_module|FSM.act3~q\ & ( !\Controller_module|FSM.act2~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Controller_module|ALT_INV_FSM.act2~q\,
	dataf => \Controller_module|ALT_INV_FSM.act3~q\,
	combout => \Controller_module|Selector8~1_combout\);

-- Location: LABCELL_X42_Y1_N30
\Controller_module|Selector1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Controller_module|Selector1~1_combout\ = ( \Controller_module|FSM.wait2~q\ & ( \Controller_module|Selector8~1_combout\ & ( (!\Controller_module|FSM.act1~q\ & (!\Controller_module|FSM.wait3~q\ & \KEY[3]~input_o\)) ) ) ) # ( 
-- !\Controller_module|FSM.wait2~q\ & ( \Controller_module|Selector8~1_combout\ & ( (!\Controller_module|FSM.act1~q\ & (!\Controller_module|FSM.wait3~q\ & (\KEY[3]~input_o\ & !\Controller_module|FSM.wait1~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001000000000000000100000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Controller_module|ALT_INV_FSM.act1~q\,
	datab => \Controller_module|ALT_INV_FSM.wait3~q\,
	datac => \ALT_INV_KEY[3]~input_o\,
	datad => \Controller_module|ALT_INV_FSM.wait1~q\,
	datae => \Controller_module|ALT_INV_FSM.wait2~q\,
	dataf => \Controller_module|ALT_INV_Selector8~1_combout\,
	combout => \Controller_module|Selector1~1_combout\);

-- Location: FF_X42_Y1_N31
\Controller_module|FSM.wait2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Controller_module|Selector1~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Controller_module|FSM.wait2~q\);

-- Location: LABCELL_X42_Y1_N51
\Controller_module|Selector6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Controller_module|Selector6~1_combout\ = ( \Controller_module|FSM.wait2~q\ & ( !\KEY[3]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_KEY[3]~input_o\,
	datae => \Controller_module|ALT_INV_FSM.wait2~q\,
	combout => \Controller_module|Selector6~1_combout\);

-- Location: FF_X42_Y1_N53
\Controller_module|FSM.act1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	d => \Controller_module|Selector6~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Controller_module|FSM.act1~q\);

-- Location: LABCELL_X42_Y1_N3
\Controller_module|Selector7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Controller_module|Selector7~0_combout\ = ( \Controller_module|brst~q\ & ( !\Controller_module|FSM.act3~q\ ) ) # ( !\Controller_module|brst~q\ & ( !\Controller_module|FSM.act3~q\ & ( (\Controller_module|FSM.act2~q\) # (\Controller_module|FSM.act1~q\) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Controller_module|ALT_INV_FSM.act1~q\,
	datad => \Controller_module|ALT_INV_FSM.act2~q\,
	datae => \Controller_module|ALT_INV_brst~q\,
	dataf => \Controller_module|ALT_INV_FSM.act3~q\,
	combout => \Controller_module|Selector7~0_combout\);

-- Location: FF_X42_Y1_N2
\Controller_module|brst\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	asdata => \Controller_module|Selector7~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Controller_module|brst~q\);

-- Location: LABCELL_X42_Y1_N36
\Controller_module|Selector8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Controller_module|Selector8~0_combout\ = ( \Controller_module|bgo~q\ & ( ((!\Controller_module|FSM.act2~q\ & !\Controller_module|FSM.act3~q\)) # (\Controller_module|FSM.act1~q\) ) ) # ( !\Controller_module|bgo~q\ & ( \Controller_module|FSM.act1~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111110001111100011111000111110001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Controller_module|ALT_INV_FSM.act2~q\,
	datab => \Controller_module|ALT_INV_FSM.act3~q\,
	datac => \Controller_module|ALT_INV_FSM.act1~q\,
	dataf => \Controller_module|ALT_INV_bgo~q\,
	combout => \Controller_module|Selector8~0_combout\);

-- Location: FF_X42_Y1_N41
\Controller_module|bgo\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputCLKENA0_outclk\,
	asdata => \Controller_module|Selector8~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Controller_module|bgo~q\);

-- Location: FF_X48_Y2_N17
\BCD_counter_module|n0[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n0[0]~3_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	ena => \Controller_module|bgo~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n0\(0));

-- Location: LABCELL_X45_Y2_N18
\BCD_counter_module|n0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n0~0_combout\ = ( \BCD_counter_module|n0\(3) & ( (!\BCD_counter_module|n0\(0)) # (!\BCD_counter_module|n0\(2) $ (!\BCD_counter_module|n0\(1))) ) ) # ( !\BCD_counter_module|n0\(3) & ( (\BCD_counter_module|n0\(2) & 
-- (\BCD_counter_module|n0\(0) & \BCD_counter_module|n0\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000001000000010000000111011110110111101101111011011110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(2),
	datab => \BCD_counter_module|ALT_INV_n0\(0),
	datac => \BCD_counter_module|ALT_INV_n0\(1),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \BCD_counter_module|n0~0_combout\);

-- Location: FF_X48_Y2_N32
\BCD_counter_module|n0[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n0~0_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	ena => \Controller_module|bgo~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n0\(3));

-- Location: LABCELL_X45_Y2_N0
\BCD_counter_module|n0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n0~2_combout\ = ( \BCD_counter_module|n0\(3) & ( (!\BCD_counter_module|n0\(0) & ((\BCD_counter_module|n0\(1)))) # (\BCD_counter_module|n0\(0) & (\BCD_counter_module|n0\(2) & !\BCD_counter_module|n0\(1))) ) ) # ( 
-- !\BCD_counter_module|n0\(3) & ( !\BCD_counter_module|n0\(0) $ (!\BCD_counter_module|n0\(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110000111100001111000011110000011100000111000001110000011100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(2),
	datab => \BCD_counter_module|ALT_INV_n0\(0),
	datac => \BCD_counter_module|ALT_INV_n0\(1),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \BCD_counter_module|n0~2_combout\);

-- Location: FF_X48_Y2_N11
\BCD_counter_module|n0[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n0~2_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	ena => \Controller_module|bgo~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n0\(1));

-- Location: LABCELL_X45_Y2_N27
\BCD_counter_module|n0[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n0[2]~1_combout\ = ( \BCD_counter_module|n0\(2) & ( (!\BCD_counter_module|n0\(0)) # ((!\BCD_counter_module|n0\(1)) # (!\Controller_module|bgo~q\)) ) ) # ( !\BCD_counter_module|n0\(2) & ( (\BCD_counter_module|n0\(0) & 
-- (\BCD_counter_module|n0\(1) & \Controller_module|bgo~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000001111111111111111001111111111111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \BCD_counter_module|ALT_INV_n0\(0),
	datac => \BCD_counter_module|ALT_INV_n0\(1),
	datad => \Controller_module|ALT_INV_bgo~q\,
	dataf => \BCD_counter_module|ALT_INV_n0\(2),
	combout => \BCD_counter_module|n0[2]~1_combout\);

-- Location: FF_X46_Y2_N32
\BCD_counter_module|n0[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n0[2]~1_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n0\(2));

-- Location: LABCELL_X45_Y2_N21
\display0|aout[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~6_combout\ = ( \BCD_counter_module|n0\(3) & ( (\BCD_counter_module|n0\(1)) # (\BCD_counter_module|n0\(2)) ) ) # ( !\BCD_counter_module|n0\(3) & ( (!\BCD_counter_module|n0\(1) & (!\BCD_counter_module|n0\(2) $ 
-- (!\BCD_counter_module|n0\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101101000000000010110100000000001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(2),
	datac => \BCD_counter_module|ALT_INV_n0\(0),
	datad => \BCD_counter_module|ALT_INV_n0\(1),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \display0|aout[0]~6_combout\);

-- Location: LABCELL_X45_Y2_N9
\display0|aout[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[1]~5_combout\ = ( \BCD_counter_module|n0\(3) & ( (\BCD_counter_module|n0\(1)) # (\BCD_counter_module|n0\(2)) ) ) # ( !\BCD_counter_module|n0\(3) & ( (\BCD_counter_module|n0\(2) & (!\BCD_counter_module|n0\(0) $ 
-- (!\BCD_counter_module|n0\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001010000010100000101000001010001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(2),
	datab => \BCD_counter_module|ALT_INV_n0\(0),
	datac => \BCD_counter_module|ALT_INV_n0\(1),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \display0|aout[1]~5_combout\);

-- Location: LABCELL_X45_Y2_N30
\display0|aout[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~0_combout\ = ( \BCD_counter_module|n0\(3) & ( (\BCD_counter_module|n0\(1)) # (\BCD_counter_module|n0\(2)) ) ) # ( !\BCD_counter_module|n0\(3) & ( (!\BCD_counter_module|n0\(2) & (!\BCD_counter_module|n0\(0) & \BCD_counter_module|n0\(1))) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000000010000000100001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(2),
	datab => \BCD_counter_module|ALT_INV_n0\(0),
	datac => \BCD_counter_module|ALT_INV_n0\(1),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \display0|aout[2]~0_combout\);

-- Location: LABCELL_X45_Y2_N24
\display0|aout[3]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~4_combout\ = ( \BCD_counter_module|n0\(3) & ( (!\BCD_counter_module|n0\(1) & (!\BCD_counter_module|n0\(0) & !\BCD_counter_module|n0\(2))) ) ) # ( !\BCD_counter_module|n0\(3) & ( (!\BCD_counter_module|n0\(1) & (!\BCD_counter_module|n0\(0) 
-- $ (\BCD_counter_module|n0\(2)))) # (\BCD_counter_module|n0\(1) & ((!\BCD_counter_module|n0\(0)) # (!\BCD_counter_module|n0\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101011011010110110101101101011010000000100000001000000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(1),
	datab => \BCD_counter_module|ALT_INV_n0\(0),
	datac => \BCD_counter_module|ALT_INV_n0\(2),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \display0|aout[3]~4_combout\);

-- Location: LABCELL_X45_Y2_N3
\display0|aout[4]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~3_combout\ = ( \BCD_counter_module|n0\(3) & ( ((\BCD_counter_module|n0\(1)) # (\BCD_counter_module|n0\(0))) # (\BCD_counter_module|n0\(2)) ) ) # ( !\BCD_counter_module|n0\(3) & ( ((\BCD_counter_module|n0\(2) & 
-- !\BCD_counter_module|n0\(1))) # (\BCD_counter_module|n0\(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111100001111010111110000111101011111111111110101111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(2),
	datac => \BCD_counter_module|ALT_INV_n0\(0),
	datad => \BCD_counter_module|ALT_INV_n0\(1),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \display0|aout[4]~3_combout\);

-- Location: LABCELL_X45_Y2_N33
\display0|aout[5]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~1_combout\ = ( \BCD_counter_module|n0\(3) & ( (\BCD_counter_module|n0\(1)) # (\BCD_counter_module|n0\(2)) ) ) # ( !\BCD_counter_module|n0\(3) & ( (!\BCD_counter_module|n0\(2) & ((\BCD_counter_module|n0\(1)) # 
-- (\BCD_counter_module|n0\(0)))) # (\BCD_counter_module|n0\(2) & (\BCD_counter_module|n0\(0) & \BCD_counter_module|n0\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101010101111000010101010111101010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(2),
	datac => \BCD_counter_module|ALT_INV_n0\(0),
	datad => \BCD_counter_module|ALT_INV_n0\(1),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \display0|aout[5]~1_combout\);

-- Location: LABCELL_X45_Y2_N36
\display0|aout[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~2_combout\ = ( \BCD_counter_module|n0\(3) & ( (\BCD_counter_module|n0\(1)) # (\BCD_counter_module|n0\(2)) ) ) # ( !\BCD_counter_module|n0\(3) & ( (!\BCD_counter_module|n0\(2) & ((!\BCD_counter_module|n0\(1)))) # 
-- (\BCD_counter_module|n0\(2) & (\BCD_counter_module|n0\(0) & \BCD_counter_module|n0\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000110100001101000011010000101011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(2),
	datab => \BCD_counter_module|ALT_INV_n0\(0),
	datac => \BCD_counter_module|ALT_INV_n0\(1),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \display0|aout[6]~2_combout\);

-- Location: LABCELL_X45_Y2_N48
\BCD_counter_module|n1[0]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n1[0]~4_combout\ = ( !\BCD_counter_module|n1\(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \BCD_counter_module|ALT_INV_n1\(0),
	combout => \BCD_counter_module|n1[0]~4_combout\);

-- Location: LABCELL_X45_Y2_N6
\BCD_counter_module|n1[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n1[0]~1_combout\ = ( \BCD_counter_module|n0\(3) & ( (!\BCD_counter_module|n0\(2) & (\BCD_counter_module|n0\(0) & (\Controller_module|bgo~q\ & !\BCD_counter_module|n0\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000010000000000000001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(2),
	datab => \BCD_counter_module|ALT_INV_n0\(0),
	datac => \Controller_module|ALT_INV_bgo~q\,
	datad => \BCD_counter_module|ALT_INV_n0\(1),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \BCD_counter_module|n1[0]~1_combout\);

-- Location: FF_X46_Y2_N53
\BCD_counter_module|n1[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n1[0]~4_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	ena => \BCD_counter_module|n1[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n1\(0));

-- Location: LABCELL_X46_Y2_N45
\BCD_counter_module|n1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n1~0_combout\ = ( \BCD_counter_module|n1\(0) & ( (!\BCD_counter_module|n1\(3) & (\BCD_counter_module|n1\(2) & \BCD_counter_module|n1\(1))) # (\BCD_counter_module|n1\(3) & (!\BCD_counter_module|n1\(2) $ (!\BCD_counter_module|n1\(1)))) ) 
-- ) # ( !\BCD_counter_module|n1\(0) & ( \BCD_counter_module|n1\(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100010001011001100001000101100110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n1\(3),
	datab => \BCD_counter_module|ALT_INV_n1\(2),
	datad => \BCD_counter_module|ALT_INV_n1\(1),
	dataf => \BCD_counter_module|ALT_INV_n1\(0),
	combout => \BCD_counter_module|n1~0_combout\);

-- Location: FF_X46_Y2_N38
\BCD_counter_module|n1[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n1~0_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	ena => \BCD_counter_module|n1[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n1\(3));

-- Location: LABCELL_X45_Y2_N51
\BCD_counter_module|n1~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n1~3_combout\ = ( \BCD_counter_module|n1\(1) & ( !\BCD_counter_module|n1\(0) ) ) # ( !\BCD_counter_module|n1\(1) & ( (\BCD_counter_module|n1\(0) & ((!\BCD_counter_module|n1\(3)) # (\BCD_counter_module|n1\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010101010100000101010110101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n1\(0),
	datac => \BCD_counter_module|ALT_INV_n1\(3),
	datad => \BCD_counter_module|ALT_INV_n1\(2),
	dataf => \BCD_counter_module|ALT_INV_n1\(1),
	combout => \BCD_counter_module|n1~3_combout\);

-- Location: FF_X46_Y2_N47
\BCD_counter_module|n1[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n1~3_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	ena => \BCD_counter_module|n1[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n1\(1));

-- Location: LABCELL_X45_Y2_N39
\display0|Equal9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|Equal9~0_combout\ = ( \BCD_counter_module|n0\(3) & ( (!\BCD_counter_module|n0\(2) & (\BCD_counter_module|n0\(0) & !\BCD_counter_module|n0\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000100000001000000010000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n0\(2),
	datab => \BCD_counter_module|ALT_INV_n0\(0),
	datac => \BCD_counter_module|ALT_INV_n0\(1),
	dataf => \BCD_counter_module|ALT_INV_n0\(3),
	combout => \display0|Equal9~0_combout\);

-- Location: LABCELL_X45_Y2_N45
\BCD_counter_module|n1[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n1[2]~2_combout\ = ( \BCD_counter_module|n1\(0) & ( !\BCD_counter_module|n1\(2) $ (((!\BCD_counter_module|n1\(1)) # ((!\display0|Equal9~0_combout\) # (!\Controller_module|bgo~q\)))) ) ) # ( !\BCD_counter_module|n1\(0) & ( 
-- \BCD_counter_module|n1\(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001101100011001100110110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n1\(1),
	datab => \BCD_counter_module|ALT_INV_n1\(2),
	datac => \display0|ALT_INV_Equal9~0_combout\,
	datad => \Controller_module|ALT_INV_bgo~q\,
	dataf => \BCD_counter_module|ALT_INV_n1\(0),
	combout => \BCD_counter_module|n1[2]~2_combout\);

-- Location: FF_X46_Y2_N35
\BCD_counter_module|n1[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n1[2]~2_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n1\(2));

-- Location: LABCELL_X46_Y2_N27
\display1|aout[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~6_combout\ = ( \BCD_counter_module|n1\(0) & ( !\BCD_counter_module|n1\(3) $ (((\BCD_counter_module|n1\(1)) # (\BCD_counter_module|n1\(2)))) ) ) # ( !\BCD_counter_module|n1\(0) & ( (!\BCD_counter_module|n1\(1) & 
-- (\BCD_counter_module|n1\(2))) # (\BCD_counter_module|n1\(1) & ((\BCD_counter_module|n1\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001011111010100000101111110100000010111111010000001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n1\(2),
	datac => \BCD_counter_module|ALT_INV_n1\(1),
	datad => \BCD_counter_module|ALT_INV_n1\(3),
	dataf => \BCD_counter_module|ALT_INV_n1\(0),
	combout => \display1|aout[0]~6_combout\);

-- Location: LABCELL_X46_Y2_N30
\display1|aout[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~5_combout\ = ( \BCD_counter_module|n1\(2) & ( (!\BCD_counter_module|n1\(1) $ (!\BCD_counter_module|n1\(0))) # (\BCD_counter_module|n1\(3)) ) ) # ( !\BCD_counter_module|n1\(2) & ( (\BCD_counter_module|n1\(3) & \BCD_counter_module|n1\(1)) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000101111101011111010111110101111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n1\(3),
	datab => \BCD_counter_module|ALT_INV_n1\(1),
	datac => \BCD_counter_module|ALT_INV_n1\(0),
	dataf => \BCD_counter_module|ALT_INV_n1\(2),
	combout => \display1|aout[1]~5_combout\);

-- Location: LABCELL_X46_Y2_N42
\display1|aout[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~0_combout\ = ( \BCD_counter_module|n1\(2) & ( \BCD_counter_module|n1\(3) ) ) # ( !\BCD_counter_module|n1\(2) & ( (\BCD_counter_module|n1\(1) & ((!\BCD_counter_module|n1\(0)) # (\BCD_counter_module|n1\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110101000000001111010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n1\(3),
	datac => \BCD_counter_module|ALT_INV_n1\(0),
	datad => \BCD_counter_module|ALT_INV_n1\(1),
	dataf => \BCD_counter_module|ALT_INV_n1\(2),
	combout => \display1|aout[2]~0_combout\);

-- Location: LABCELL_X45_Y2_N12
\display1|aout[3]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[3]~4_combout\ = (!\BCD_counter_module|n1\(0) & ((!\BCD_counter_module|n1\(1) & ((!\BCD_counter_module|n1\(2)))) # (\BCD_counter_module|n1\(1) & (!\BCD_counter_module|n1\(3))))) # (\BCD_counter_module|n1\(0) & (!\BCD_counter_module|n1\(3) & 
-- (!\BCD_counter_module|n1\(1) $ (!\BCD_counter_module|n1\(2)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010110001001000101011000100100010101100010010001010110001001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n1\(0),
	datab => \BCD_counter_module|ALT_INV_n1\(3),
	datac => \BCD_counter_module|ALT_INV_n1\(1),
	datad => \BCD_counter_module|ALT_INV_n1\(2),
	combout => \display1|aout[3]~4_combout\);

-- Location: LABCELL_X45_Y2_N42
\display1|aout[4]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~3_combout\ = ( \BCD_counter_module|n1\(0) ) # ( !\BCD_counter_module|n1\(0) & ( (!\BCD_counter_module|n1\(1) & (\BCD_counter_module|n1\(2))) # (\BCD_counter_module|n1\(1) & ((\BCD_counter_module|n1\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000111111001100000011111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \BCD_counter_module|ALT_INV_n1\(2),
	datac => \BCD_counter_module|ALT_INV_n1\(1),
	datad => \BCD_counter_module|ALT_INV_n1\(3),
	dataf => \BCD_counter_module|ALT_INV_n1\(0),
	combout => \display1|aout[4]~3_combout\);

-- Location: LABCELL_X45_Y2_N15
\display1|aout[5]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~1_combout\ = ( \BCD_counter_module|n1\(1) & ( ((!\BCD_counter_module|n1\(2)) # (\BCD_counter_module|n1\(3))) # (\BCD_counter_module|n1\(0)) ) ) # ( !\BCD_counter_module|n1\(1) & ( (!\BCD_counter_module|n1\(3) & 
-- (\BCD_counter_module|n1\(0) & !\BCD_counter_module|n1\(2))) # (\BCD_counter_module|n1\(3) & ((\BCD_counter_module|n1\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000000001111010100000000111111111111010111111111111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n1\(0),
	datac => \BCD_counter_module|ALT_INV_n1\(3),
	datad => \BCD_counter_module|ALT_INV_n1\(2),
	dataf => \BCD_counter_module|ALT_INV_n1\(1),
	combout => \display1|aout[5]~1_combout\);

-- Location: LABCELL_X46_Y2_N54
\display1|aout[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~2_combout\ = ( \BCD_counter_module|n1\(0) & ( (!\BCD_counter_module|n1\(1) & (!\BCD_counter_module|n1\(2) $ (\BCD_counter_module|n1\(3)))) # (\BCD_counter_module|n1\(1) & ((\BCD_counter_module|n1\(3)) # (\BCD_counter_module|n1\(2)))) ) ) 
-- # ( !\BCD_counter_module|n1\(0) & ( !\BCD_counter_module|n1\(3) $ (((\BCD_counter_module|n1\(2)) # (\BCD_counter_module|n1\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000111111110000000011111111000011001111111100001100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \BCD_counter_module|ALT_INV_n1\(1),
	datac => \BCD_counter_module|ALT_INV_n1\(2),
	datad => \BCD_counter_module|ALT_INV_n1\(3),
	dataf => \BCD_counter_module|ALT_INV_n1\(0),
	combout => \display1|aout[6]~2_combout\);

-- Location: LABCELL_X46_Y2_N33
\display1|Equal9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|Equal9~0_combout\ = ( \BCD_counter_module|n1\(0) & ( (\BCD_counter_module|n1\(3) & (!\BCD_counter_module|n1\(1) & !\BCD_counter_module|n1\(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000100000000000100010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n1\(3),
	datab => \BCD_counter_module|ALT_INV_n1\(1),
	datad => \BCD_counter_module|ALT_INV_n1\(2),
	dataf => \BCD_counter_module|ALT_INV_n1\(0),
	combout => \display1|Equal9~0_combout\);

-- Location: LABCELL_X48_Y2_N3
\BCD_counter_module|n2[0]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n2[0]~4_combout\ = ( !\BCD_counter_module|n2\(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \BCD_counter_module|n2[0]~4_combout\);

-- Location: LABCELL_X48_Y2_N0
\BCD_counter_module|n2[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n2[0]~1_combout\ = ( \display1|Equal9~0_combout\ & ( (\display0|Equal9~0_combout\ & \Controller_module|bgo~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \display0|ALT_INV_Equal9~0_combout\,
	datac => \Controller_module|ALT_INV_bgo~q\,
	dataf => \display1|ALT_INV_Equal9~0_combout\,
	combout => \BCD_counter_module|n2[0]~1_combout\);

-- Location: FF_X48_Y2_N28
\BCD_counter_module|n2[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n2[0]~4_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	ena => \BCD_counter_module|n2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n2\(0));

-- Location: FF_X48_Y2_N26
\BCD_counter_module|n2[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	d => \BCD_counter_module|n2[1]~feeder_combout\,
	clrn => \Controller_module|brst~q\,
	ena => \BCD_counter_module|n2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n2[1]~DUPLICATE_q\);

-- Location: LABCELL_X48_Y2_N36
\BCD_counter_module|n2[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n2[2]~2_combout\ = ( \display0|Equal9~0_combout\ & ( \BCD_counter_module|n2[1]~DUPLICATE_q\ & ( !\BCD_counter_module|n2\(2) $ (((!\display1|Equal9~0_combout\) # ((!\Controller_module|bgo~q\) # (!\BCD_counter_module|n2\(0))))) ) ) ) # ( 
-- !\display0|Equal9~0_combout\ & ( \BCD_counter_module|n2[1]~DUPLICATE_q\ & ( \BCD_counter_module|n2\(2) ) ) ) # ( \display0|Equal9~0_combout\ & ( !\BCD_counter_module|n2[1]~DUPLICATE_q\ & ( \BCD_counter_module|n2\(2) ) ) ) # ( !\display0|Equal9~0_combout\ 
-- & ( !\BCD_counter_module|n2[1]~DUPLICATE_q\ & ( \BCD_counter_module|n2\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \display1|ALT_INV_Equal9~0_combout\,
	datab => \BCD_counter_module|ALT_INV_n2\(2),
	datac => \Controller_module|ALT_INV_bgo~q\,
	datad => \BCD_counter_module|ALT_INV_n2\(0),
	datae => \display0|ALT_INV_Equal9~0_combout\,
	dataf => \BCD_counter_module|ALT_INV_n2[1]~DUPLICATE_q\,
	combout => \BCD_counter_module|n2[2]~2_combout\);

-- Location: FF_X47_Y2_N10
\BCD_counter_module|n2[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n2[2]~2_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n2\(2));

-- Location: LABCELL_X48_Y2_N42
\BCD_counter_module|n2~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n2~3_combout\ = ( \BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2[1]~DUPLICATE_q\ & ((!\BCD_counter_module|n2\(3)) # (\BCD_counter_module|n2\(2)))) ) ) # ( !\BCD_counter_module|n2\(0) & ( \BCD_counter_module|n2[1]~DUPLICATE_q\ 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111110110000101100001011000010110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n2\(3),
	datab => \BCD_counter_module|ALT_INV_n2\(2),
	datac => \BCD_counter_module|ALT_INV_n2[1]~DUPLICATE_q\,
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \BCD_counter_module|n2~3_combout\);

-- Location: LABCELL_X48_Y2_N24
\BCD_counter_module|n2[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n2[1]~feeder_combout\ = ( \BCD_counter_module|n2~3_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \BCD_counter_module|ALT_INV_n2~3_combout\,
	combout => \BCD_counter_module|n2[1]~feeder_combout\);

-- Location: FF_X48_Y2_N25
\BCD_counter_module|n2[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	d => \BCD_counter_module|n2[1]~feeder_combout\,
	clrn => \Controller_module|brst~q\,
	ena => \BCD_counter_module|n2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n2\(1));

-- Location: LABCELL_X48_Y2_N33
\BCD_counter_module|n2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n2~0_combout\ = ( \BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2\(3) & (\BCD_counter_module|n2\(1) & \BCD_counter_module|n2\(2))) # (\BCD_counter_module|n2\(3) & (!\BCD_counter_module|n2\(1) $ (!\BCD_counter_module|n2\(2)))) ) 
-- ) # ( !\BCD_counter_module|n2\(0) & ( \BCD_counter_module|n2\(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000101010110100000010101011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n2\(3),
	datac => \BCD_counter_module|ALT_INV_n2\(1),
	datad => \BCD_counter_module|ALT_INV_n2\(2),
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \BCD_counter_module|n2~0_combout\);

-- Location: LABCELL_X48_Y2_N18
\BCD_counter_module|n2[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n2[3]~feeder_combout\ = ( \BCD_counter_module|n2~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \BCD_counter_module|ALT_INV_n2~0_combout\,
	combout => \BCD_counter_module|n2[3]~feeder_combout\);

-- Location: FF_X48_Y2_N20
\BCD_counter_module|n2[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	d => \BCD_counter_module|n2[3]~feeder_combout\,
	clrn => \Controller_module|brst~q\,
	ena => \BCD_counter_module|n2[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n2\(3));

-- Location: LABCELL_X48_Y2_N51
\display2|aout[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~6_combout\ = ( \BCD_counter_module|n2\(0) & ( !\BCD_counter_module|n2\(3) $ (((\BCD_counter_module|n2\(1)) # (\BCD_counter_module|n2\(2)))) ) ) # ( !\BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2\(1) & 
-- ((\BCD_counter_module|n2\(2)))) # (\BCD_counter_module|n2\(1) & (\BCD_counter_module|n2\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011010100110101001101010011010110010101100101011001010110010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n2\(3),
	datab => \BCD_counter_module|ALT_INV_n2\(2),
	datac => \BCD_counter_module|ALT_INV_n2\(1),
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \display2|aout[0]~6_combout\);

-- Location: LABCELL_X48_Y2_N54
\display2|aout[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~5_combout\ = ( \BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2[1]~DUPLICATE_q\ & ((\BCD_counter_module|n2\(2)))) # (\BCD_counter_module|n2[1]~DUPLICATE_q\ & (\BCD_counter_module|n2\(3))) ) ) # ( !\BCD_counter_module|n2\(0) & ( 
-- (!\BCD_counter_module|n2\(3) & (\BCD_counter_module|n2\(2) & \BCD_counter_module|n2[1]~DUPLICATE_q\)) # (\BCD_counter_module|n2\(3) & ((\BCD_counter_module|n2[1]~DUPLICATE_q\) # (\BCD_counter_module|n2\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001011100010111000101110001011100110101001101010011010100110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n2\(3),
	datab => \BCD_counter_module|ALT_INV_n2\(2),
	datac => \BCD_counter_module|ALT_INV_n2[1]~DUPLICATE_q\,
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \display2|aout[1]~5_combout\);

-- Location: LABCELL_X48_Y2_N6
\display2|aout[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~0_combout\ = ( \BCD_counter_module|n2\(0) & ( (\BCD_counter_module|n2\(3) & ((\BCD_counter_module|n2[1]~DUPLICATE_q\) # (\BCD_counter_module|n2\(2)))) ) ) # ( !\BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2\(2) & 
-- ((\BCD_counter_module|n2[1]~DUPLICATE_q\))) # (\BCD_counter_module|n2\(2) & (\BCD_counter_module|n2\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001110100011101000111010001110100010101000101010001010100010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n2\(3),
	datab => \BCD_counter_module|ALT_INV_n2\(2),
	datac => \BCD_counter_module|ALT_INV_n2[1]~DUPLICATE_q\,
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \display2|aout[2]~0_combout\);

-- Location: LABCELL_X48_Y2_N30
\display2|aout[3]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~4_combout\ = ( \BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2\(3) & (!\BCD_counter_module|n2\(2) $ (!\BCD_counter_module|n2[1]~DUPLICATE_q\))) ) ) # ( !\BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2[1]~DUPLICATE_q\ & 
-- ((!\BCD_counter_module|n2\(2)))) # (\BCD_counter_module|n2[1]~DUPLICATE_q\ & (!\BCD_counter_module|n2\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100101011001010110010101100101000101000001010000010100000101000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n2\(3),
	datab => \BCD_counter_module|ALT_INV_n2\(2),
	datac => \BCD_counter_module|ALT_INV_n2[1]~DUPLICATE_q\,
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \display2|aout[3]~4_combout\);

-- Location: LABCELL_X48_Y2_N48
\display2|aout[4]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~3_combout\ = ( \BCD_counter_module|n2\(0) ) # ( !\BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2[1]~DUPLICATE_q\ & ((\BCD_counter_module|n2\(2)))) # (\BCD_counter_module|n2[1]~DUPLICATE_q\ & (\BCD_counter_module|n2\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011010100110101001101010011010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n2\(3),
	datab => \BCD_counter_module|ALT_INV_n2\(2),
	datac => \BCD_counter_module|ALT_INV_n2[1]~DUPLICATE_q\,
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \display2|aout[4]~3_combout\);

-- Location: LABCELL_X48_Y2_N9
\display2|aout[5]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~1_combout\ = ( \BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2\(3) $ (\BCD_counter_module|n2\(2))) # (\BCD_counter_module|n2\(1)) ) ) # ( !\BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2\(2) & 
-- ((\BCD_counter_module|n2\(1)))) # (\BCD_counter_module|n2\(2) & (\BCD_counter_module|n2\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001110100011101000111010001110110011111100111111001111110011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n2\(3),
	datab => \BCD_counter_module|ALT_INV_n2\(2),
	datac => \BCD_counter_module|ALT_INV_n2\(1),
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \display2|aout[5]~1_combout\);

-- Location: LABCELL_X48_Y2_N12
\display2|aout[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~2_combout\ = ( \BCD_counter_module|n2\(0) & ( (!\BCD_counter_module|n2\(3) & (!\BCD_counter_module|n2\(2) $ (\BCD_counter_module|n2[1]~DUPLICATE_q\))) # (\BCD_counter_module|n2\(3) & ((\BCD_counter_module|n2[1]~DUPLICATE_q\) # 
-- (\BCD_counter_module|n2\(2)))) ) ) # ( !\BCD_counter_module|n2\(0) & ( !\BCD_counter_module|n2\(3) $ (((\BCD_counter_module|n2[1]~DUPLICATE_q\) # (\BCD_counter_module|n2\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001010110010101100101011001010110010111100101111001011110010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n2\(3),
	datab => \BCD_counter_module|ALT_INV_n2\(2),
	datac => \BCD_counter_module|ALT_INV_n2[1]~DUPLICATE_q\,
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \display2|aout[6]~2_combout\);

-- Location: LABCELL_X46_Y2_N21
\BCD_counter_module|n3[0]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n3[0]~4_combout\ = !\BCD_counter_module|n3\(0)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \BCD_counter_module|ALT_INV_n3\(0),
	combout => \BCD_counter_module|n3[0]~4_combout\);

-- Location: LABCELL_X48_Y2_N15
\display2|Equal9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|Equal9~0_combout\ = ( \BCD_counter_module|n2\(0) & ( (\BCD_counter_module|n2\(3) & (!\BCD_counter_module|n2\(2) & !\BCD_counter_module|n2\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000000010000000100000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n2\(3),
	datab => \BCD_counter_module|ALT_INV_n2\(2),
	datac => \BCD_counter_module|ALT_INV_n2\(1),
	dataf => \BCD_counter_module|ALT_INV_n2\(0),
	combout => \display2|Equal9~0_combout\);

-- Location: LABCELL_X46_Y2_N57
\BCD_counter_module|n3[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n3[0]~1_combout\ = ( \display0|Equal9~0_combout\ & ( (\display1|Equal9~0_combout\ & (\display2|Equal9~0_combout\ & \Controller_module|bgo~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \display1|ALT_INV_Equal9~0_combout\,
	datac => \display2|ALT_INV_Equal9~0_combout\,
	datad => \Controller_module|ALT_INV_bgo~q\,
	dataf => \display0|ALT_INV_Equal9~0_combout\,
	combout => \BCD_counter_module|n3[0]~1_combout\);

-- Location: FF_X46_Y2_N14
\BCD_counter_module|n3[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n3[0]~4_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	ena => \BCD_counter_module|n3[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n3\(0));

-- Location: LABCELL_X46_Y2_N18
\BCD_counter_module|Add0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|Add0~0_combout\ = ( \BCD_counter_module|n3\(1) & ( \BCD_counter_module|n3\(0) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \BCD_counter_module|ALT_INV_n3\(0),
	dataf => \BCD_counter_module|ALT_INV_n3\(1),
	combout => \BCD_counter_module|Add0~0_combout\);

-- Location: LABCELL_X46_Y2_N0
\BCD_counter_module|n3[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n3[2]~2_combout\ = ( \Controller_module|bgo~q\ & ( \display0|Equal9~0_combout\ & ( !\BCD_counter_module|n3\(2) $ (((!\BCD_counter_module|Add0~0_combout\) # ((!\display2|Equal9~0_combout\) # (!\display1|Equal9~0_combout\)))) ) ) ) # ( 
-- !\Controller_module|bgo~q\ & ( \display0|Equal9~0_combout\ & ( \BCD_counter_module|n3\(2) ) ) ) # ( \Controller_module|bgo~q\ & ( !\display0|Equal9~0_combout\ & ( \BCD_counter_module|n3\(2) ) ) ) # ( !\Controller_module|bgo~q\ & ( 
-- !\display0|Equal9~0_combout\ & ( \BCD_counter_module|n3\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111111110000000111111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_Add0~0_combout\,
	datab => \display2|ALT_INV_Equal9~0_combout\,
	datac => \display1|ALT_INV_Equal9~0_combout\,
	datad => \BCD_counter_module|ALT_INV_n3\(2),
	datae => \Controller_module|ALT_INV_bgo~q\,
	dataf => \display0|ALT_INV_Equal9~0_combout\,
	combout => \BCD_counter_module|n3[2]~2_combout\);

-- Location: MLABCELL_X47_Y2_N30
\BCD_counter_module|n3[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n3[2]~feeder_combout\ = ( \BCD_counter_module|n3[2]~2_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \BCD_counter_module|ALT_INV_n3[2]~2_combout\,
	combout => \BCD_counter_module|n3[2]~feeder_combout\);

-- Location: FF_X47_Y2_N32
\BCD_counter_module|n3[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	d => \BCD_counter_module|n3[2]~feeder_combout\,
	clrn => \Controller_module|brst~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n3\(2));

-- Location: LABCELL_X46_Y2_N51
\BCD_counter_module|n3~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n3~3_combout\ = ( \BCD_counter_module|n3\(2) & ( !\BCD_counter_module|n3\(1) $ (!\BCD_counter_module|n3\(0)) ) ) # ( !\BCD_counter_module|n3\(2) & ( (!\BCD_counter_module|n3\(1) & (!\BCD_counter_module|n3\(3) & 
-- \BCD_counter_module|n3\(0))) # (\BCD_counter_module|n3\(1) & ((!\BCD_counter_module|n3\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011100000111000001110000011100000111100001111000011110000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n3\(3),
	datab => \BCD_counter_module|ALT_INV_n3\(1),
	datac => \BCD_counter_module|ALT_INV_n3\(0),
	dataf => \BCD_counter_module|ALT_INV_n3\(2),
	combout => \BCD_counter_module|n3~3_combout\);

-- Location: FF_X46_Y2_N11
\BCD_counter_module|n3[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n3~3_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	ena => \BCD_counter_module|n3[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n3\(1));

-- Location: LABCELL_X46_Y2_N48
\BCD_counter_module|n3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \BCD_counter_module|n3~0_combout\ = ( \BCD_counter_module|n3\(0) & ( (!\BCD_counter_module|n3\(3) & (\BCD_counter_module|n3\(1) & \BCD_counter_module|n3\(2))) # (\BCD_counter_module|n3\(3) & (!\BCD_counter_module|n3\(1) $ (!\BCD_counter_module|n3\(2)))) ) 
-- ) # ( !\BCD_counter_module|n3\(0) & ( \BCD_counter_module|n3\(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100010110000101100001011000010110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n3\(3),
	datab => \BCD_counter_module|ALT_INV_n3\(1),
	datac => \BCD_counter_module|ALT_INV_n3\(2),
	dataf => \BCD_counter_module|ALT_INV_n3\(0),
	combout => \BCD_counter_module|n3~0_combout\);

-- Location: FF_X46_Y2_N5
\BCD_counter_module|n3[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK_100_generator|CLK_100~q\,
	asdata => \BCD_counter_module|n3~0_combout\,
	clrn => \Controller_module|brst~q\,
	sload => VCC,
	ena => \BCD_counter_module|n3[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \BCD_counter_module|n3\(3));

-- Location: LABCELL_X46_Y2_N12
\display3|aout[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~6_combout\ = ( \BCD_counter_module|n3\(2) & ( ((!\BCD_counter_module|n3\(1) & !\BCD_counter_module|n3\(0))) # (\BCD_counter_module|n3\(3)) ) ) # ( !\BCD_counter_module|n3\(2) & ( (!\BCD_counter_module|n3\(3) & 
-- (!\BCD_counter_module|n3\(1) & \BCD_counter_module|n3\(0))) # (\BCD_counter_module|n3\(3) & (\BCD_counter_module|n3\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000110011001000100011001100111011101010101011101110101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n3\(3),
	datab => \BCD_counter_module|ALT_INV_n3\(1),
	datad => \BCD_counter_module|ALT_INV_n3\(0),
	dataf => \BCD_counter_module|ALT_INV_n3\(2),
	combout => \display3|aout[0]~6_combout\);

-- Location: LABCELL_X46_Y2_N9
\display3|aout[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~5_combout\ = ( \BCD_counter_module|n3\(2) & ( (!\BCD_counter_module|n3\(0) $ (!\BCD_counter_module|n3\(1))) # (\BCD_counter_module|n3\(3)) ) ) # ( !\BCD_counter_module|n3\(2) & ( (\BCD_counter_module|n3\(3) & \BCD_counter_module|n3\(1)) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010101110111110111010111011111011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n3\(3),
	datab => \BCD_counter_module|ALT_INV_n3\(0),
	datad => \BCD_counter_module|ALT_INV_n3\(1),
	dataf => \BCD_counter_module|ALT_INV_n3\(2),
	combout => \display3|aout[1]~5_combout\);

-- Location: LABCELL_X46_Y2_N15
\display3|aout[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~0_combout\ = ( \BCD_counter_module|n3\(2) & ( \BCD_counter_module|n3\(3) ) ) # ( !\BCD_counter_module|n3\(2) & ( (\BCD_counter_module|n3\(1) & ((!\BCD_counter_module|n3\(0)) # (\BCD_counter_module|n3\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000100110001001100010011000101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n3\(3),
	datab => \BCD_counter_module|ALT_INV_n3\(1),
	datac => \BCD_counter_module|ALT_INV_n3\(0),
	dataf => \BCD_counter_module|ALT_INV_n3\(2),
	combout => \display3|aout[2]~0_combout\);

-- Location: LABCELL_X46_Y2_N24
\display3|aout[3]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~4_combout\ = ( \BCD_counter_module|n3\(0) & ( (!\BCD_counter_module|n3\(3) & (!\BCD_counter_module|n3\(1) $ (!\BCD_counter_module|n3\(2)))) ) ) # ( !\BCD_counter_module|n3\(0) & ( (!\BCD_counter_module|n3\(1) & 
-- (!\BCD_counter_module|n3\(2))) # (\BCD_counter_module|n3\(1) & ((!\BCD_counter_module|n3\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111001111000000111100111100000000111100000000000011110000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \BCD_counter_module|ALT_INV_n3\(1),
	datac => \BCD_counter_module|ALT_INV_n3\(2),
	datad => \BCD_counter_module|ALT_INV_n3\(3),
	dataf => \BCD_counter_module|ALT_INV_n3\(0),
	combout => \display3|aout[3]~4_combout\);

-- Location: LABCELL_X46_Y2_N6
\display3|aout[4]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~3_combout\ = ( \BCD_counter_module|n3\(1) & ( (\BCD_counter_module|n3\(0)) # (\BCD_counter_module|n3\(3)) ) ) # ( !\BCD_counter_module|n3\(1) & ( (\BCD_counter_module|n3\(2)) # (\BCD_counter_module|n3\(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111100111111001111110011111101110111011101110111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n3\(3),
	datab => \BCD_counter_module|ALT_INV_n3\(0),
	datac => \BCD_counter_module|ALT_INV_n3\(2),
	dataf => \BCD_counter_module|ALT_INV_n3\(1),
	combout => \display3|aout[4]~3_combout\);

-- Location: LABCELL_X46_Y2_N36
\display3|aout[5]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~1_combout\ = ( \BCD_counter_module|n3\(0) & ( (!\BCD_counter_module|n3\(3) $ (\BCD_counter_module|n3\(2))) # (\BCD_counter_module|n3\(1)) ) ) # ( !\BCD_counter_module|n3\(0) & ( (!\BCD_counter_module|n3\(2) & 
-- ((\BCD_counter_module|n3\(1)))) # (\BCD_counter_module|n3\(2) & (\BCD_counter_module|n3\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011010100110101001101010011010110110111101101111011011110110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n3\(3),
	datab => \BCD_counter_module|ALT_INV_n3\(1),
	datac => \BCD_counter_module|ALT_INV_n3\(2),
	dataf => \BCD_counter_module|ALT_INV_n3\(0),
	combout => \display3|aout[5]~1_combout\);

-- Location: LABCELL_X46_Y2_N39
\display3|aout[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~2_combout\ = ( \BCD_counter_module|n3\(2) & ( ((\BCD_counter_module|n3\(1) & \BCD_counter_module|n3\(0))) # (\BCD_counter_module|n3\(3)) ) ) # ( !\BCD_counter_module|n3\(2) & ( !\BCD_counter_module|n3\(3) $ (\BCD_counter_module|n3\(1)) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001100110011001100110011001100101010111010101110101011101010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \BCD_counter_module|ALT_INV_n3\(3),
	datab => \BCD_counter_module|ALT_INV_n3\(1),
	datac => \BCD_counter_module|ALT_INV_n3\(0),
	dataf => \BCD_counter_module|ALT_INV_n3\(2),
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
END structure;


