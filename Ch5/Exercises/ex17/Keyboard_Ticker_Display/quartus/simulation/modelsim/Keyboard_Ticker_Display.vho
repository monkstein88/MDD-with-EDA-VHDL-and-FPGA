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

-- DATE "08/14/2022 19:43:43"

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

ENTITY 	Keyboard_Ticker_Display IS
    PORT (
	CLOCK_50M : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	HEX0 : OUT std_logic_vector(6 DOWNTO 0);
	HEX1 : OUT std_logic_vector(6 DOWNTO 0);
	HEX2 : OUT std_logic_vector(6 DOWNTO 0);
	HEX3 : OUT std_logic_vector(6 DOWNTO 0);
	HEX4 : OUT std_logic_vector(6 DOWNTO 0);
	HEX5 : OUT std_logic_vector(6 DOWNTO 0);
	ps2_clk : IN std_logic;
	ps2_dat : IN std_logic
	);
END Keyboard_Ticker_Display;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AC30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_W25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_V25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AD30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AC29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AA30,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- HEX4[0]	=>  Location: PIN_AD21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[1]	=>  Location: PIN_AG22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[2]	=>  Location: PIN_AE22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[3]	=>  Location: PIN_AE23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[4]	=>  Location: PIN_AG23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[5]	=>  Location: PIN_AF23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[6]	=>  Location: PIN_AH22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[0]	=>  Location: PIN_AF21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[1]	=>  Location: PIN_AG21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[2]	=>  Location: PIN_AF20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[3]	=>  Location: PIN_AG20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[4]	=>  Location: PIN_AE19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[5]	=>  Location: PIN_AF19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[6]	=>  Location: PIN_AB21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2_dat	=>  Location: PIN_AA25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2_clk	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF Keyboard_Ticker_Display IS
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
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX4 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX5 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_ps2_clk : std_logic;
SIGNAL ww_ps2_dat : std_logic;
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \CLOCK_50M~inputCLKENA0_outclk\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \ps2_clk~input_o\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|init_state~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~2_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift[3]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~3_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|is_LOW~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output~combout\ : std_logic;
SIGNAL \ps2_dat~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~feeder_combout\ : std_logic;
SIGNAL \KEY[0]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[2]~4_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[5]~5_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[5]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[6]~6_combout\ : std_logic;
SIGNAL \Equal5~0_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[1]~1_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[0]~2_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[0]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[4]~3_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[4]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~7_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[7]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[3]~8_combout\ : std_logic;
SIGNAL \Equal6~0_combout\ : std_logic;
SIGNAL \Equal6~2_combout\ : std_logic;
SIGNAL \Equal4~0_combout\ : std_logic;
SIGNAL \Equal6~1_combout\ : std_logic;
SIGNAL \SW_val~5_combout\ : std_logic;
SIGNAL \Equal7~0_combout\ : std_logic;
SIGNAL \SW_val~10_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \SW_val~11_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|done~0_combout\ : std_logic;
SIGNAL \ps2keyboard|done~q\ : std_logic;
SIGNAL \ps2keyboard|ready~feeder_combout\ : std_logic;
SIGNAL \KEYIN.DONE~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \KEYIN.wait_for_ready~q\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
SIGNAL \ack~q\ : std_logic;
SIGNAL \ps2keyboard|ready~q\ : std_logic;
SIGNAL \KEYIN~10_combout\ : std_logic;
SIGNAL \KEYIN.exam_code1~q\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \text_sel[1]~1_combout\ : std_logic;
SIGNAL \Equal18~0_combout\ : std_logic;
SIGNAL \Equal16~0_combout\ : std_logic;
SIGNAL \Equal19~0_combout\ : std_logic;
SIGNAL \text_sel[1]~2_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal3~0_combout\ : std_logic;
SIGNAL \Equal10~0_combout\ : std_logic;
SIGNAL \Equal11~0_combout\ : std_logic;
SIGNAL \Equal9~0_combout\ : std_logic;
SIGNAL \SW_val~2_combout\ : std_logic;
SIGNAL \SW_val~3_combout\ : std_logic;
SIGNAL \SW_val~1_combout\ : std_logic;
SIGNAL \SW_val~4_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \direction~0_combout\ : std_logic;
SIGNAL \SW_val[0]~9_combout\ : std_logic;
SIGNAL \SW_val~7_combout\ : std_logic;
SIGNAL \SW_val~6_combout\ : std_logic;
SIGNAL \SW_val~8_combout\ : std_logic;
SIGNAL \SW_val~12_combout\ : std_logic;
SIGNAL \Equal15~0_combout\ : std_logic;
SIGNAL \SW_val~13_combout\ : std_logic;
SIGNAL \SW_val[3]~DUPLICATE_q\ : std_logic;
SIGNAL \Add0~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_2~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_2~6\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_2~1_sumout\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_2~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_2~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~6\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~7\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\ : std_logic;
SIGNAL \Add0~3_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[6]~61_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\ : std_logic;
SIGNAL \Add0~1_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~22_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~6\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[14]~57_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[13]~62_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~26_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~6\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[27]~60_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[21]~58_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[21]~59_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[20]~63_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[19]~66_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~21_sumout\ : std_logic;
SIGNAL \Add0~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[27]~64_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[26]~67_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[25]~74_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[33]~65_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[33]~68_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[32]~75_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[31]~70_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~1_sumout\ : std_logic;
SIGNAL \LessThan0~19_combout\ : std_logic;
SIGNAL \LessThan0~20_combout\ : std_logic;
SIGNAL \LessThan0~24_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[39]~73_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[39]~76_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[38]~71_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[44]~32_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[45]~69_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[45]~72_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[43]~35_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[42]~39_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~1_sumout\ : std_logic;
SIGNAL \LessThan0~25_combout\ : std_logic;
SIGNAL \LessThan0~26_combout\ : std_logic;
SIGNAL \LessThan0~27_combout\ : std_logic;
SIGNAL \LessThan0~29_combout\ : std_logic;
SIGNAL \LessThan0~21_combout\ : std_logic;
SIGNAL \LessThan0~22_combout\ : std_logic;
SIGNAL \LessThan0~23_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[51]~31_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[51]~33_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[50]~36_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[63]~38_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[55]~43_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[54]~47_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[57]~34_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[57]~37_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[63]~41_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[62]~44_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[61]~48_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~1_sumout\ : std_logic;
SIGNAL \LessThan0~10_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[69]~42_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[69]~45_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[68]~49_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[67]~53_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[75]~46_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[75]~50_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[74]~54_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[73]~51_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~1_sumout\ : std_logic;
SIGNAL \LessThan0~12_combout\ : std_logic;
SIGNAL \display_clock:loopcount[11]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~11_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[81]~55_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[87]~52_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[85]~8_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[85]~9_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~1_sumout\ : std_logic;
SIGNAL \LessThan0~13_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[93]~81_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[91]~13_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[91]~14_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~1_sumout\ : std_logic;
SIGNAL \LessThan0~14_combout\ : std_logic;
SIGNAL \LessThan0~15_combout\ : std_logic;
SIGNAL \LessThan0~16_combout\ : std_logic;
SIGNAL \LessThan0~17_combout\ : std_logic;
SIGNAL \LessThan0~18_combout\ : std_logic;
SIGNAL \LessThan0~34_combout\ : std_logic;
SIGNAL \LessThan0~35_combout\ : std_logic;
SIGNAL \Add1~90\ : std_logic;
SIGNAL \Add1~101_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[25]~q\ : std_logic;
SIGNAL \Add1~102\ : std_logic;
SIGNAL \Add1~105_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[26]~q\ : std_logic;
SIGNAL \Add1~106\ : std_logic;
SIGNAL \Add1~109_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[27]~q\ : std_logic;
SIGNAL \Add1~110\ : std_logic;
SIGNAL \Add1~113_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[28]~q\ : std_logic;
SIGNAL \LessThan0~31_combout\ : std_logic;
SIGNAL \display_clock:loopcount[6]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[99]~7_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[98]~15_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[97]~17_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[97]~18_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[93]~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[93]~6_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[99]~11_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[96]~21_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[105]~12_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[105]~16_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[103]~22_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[102]~28_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~1_sumout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[111]~20_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[115]~24_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[115]~25_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[123]~30_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[121]~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[121]~1_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~1_sumout\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \LessThan0~6_combout\ : std_logic;
SIGNAL \display_clock:loopcount[1]~DUPLICATE_q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[129]~27_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[127]~77_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[127]~78_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~1_sumout\ : std_logic;
SIGNAL \LessThan0~7_combout\ : std_logic;
SIGNAL \LessThan0~8_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[135]~3_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[133]~82_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[133]~83_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~1_sumout\ : std_logic;
SIGNAL \LessThan0~9_combout\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \LessThan0~4_combout\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \LessThan0~5_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[141]~80_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[140]~84_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[139]~85_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[139]~86_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~26_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~22_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~18_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~14_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~10_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~1_sumout\ : std_logic;
SIGNAL \LessThan0~32_combout\ : std_logic;
SIGNAL \display_clock:loopcount[0]~q\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[1]~q\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[2]~q\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[3]~q\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[4]~q\ : std_logic;
SIGNAL \Add1~14\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[5]~q\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[6]~DUPLICATE_q\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[7]~q\ : std_logic;
SIGNAL \Add1~2\ : std_logic;
SIGNAL \Add1~53_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[8]~q\ : std_logic;
SIGNAL \Add1~54\ : std_logic;
SIGNAL \Add1~57_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[9]~q\ : std_logic;
SIGNAL \Add1~58\ : std_logic;
SIGNAL \Add1~49_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[10]~q\ : std_logic;
SIGNAL \Add1~50\ : std_logic;
SIGNAL \Add1~45_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[11]~q\ : std_logic;
SIGNAL \Add1~46\ : std_logic;
SIGNAL \Add1~41_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[12]~q\ : std_logic;
SIGNAL \Add1~42\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[13]~q\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[14]~q\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~81_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[15]~q\ : std_logic;
SIGNAL \Add1~82\ : std_logic;
SIGNAL \Add1~85_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[16]~q\ : std_logic;
SIGNAL \Add1~86\ : std_logic;
SIGNAL \Add1~77_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[17]~q\ : std_logic;
SIGNAL \Add1~78\ : std_logic;
SIGNAL \Add1~73_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[18]~q\ : std_logic;
SIGNAL \Add1~74\ : std_logic;
SIGNAL \Add1~69_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[19]~q\ : std_logic;
SIGNAL \Add1~70\ : std_logic;
SIGNAL \Add1~65_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[20]~q\ : std_logic;
SIGNAL \Add1~66\ : std_logic;
SIGNAL \Add1~61_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[21]~q\ : std_logic;
SIGNAL \Add1~62\ : std_logic;
SIGNAL \Add1~97_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[22]~q\ : std_logic;
SIGNAL \Add1~98\ : std_logic;
SIGNAL \Add1~93_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[23]~q\ : std_logic;
SIGNAL \Add1~94\ : std_logic;
SIGNAL \Add1~89_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[24]~q\ : std_logic;
SIGNAL \LessThan0~30_combout\ : std_logic;
SIGNAL \LessThan0~33_combout\ : std_logic;
SIGNAL \LessThan0~28_combout\ : std_logic;
SIGNAL \slow_clock~0_combout\ : std_logic;
SIGNAL \slow_clock~q\ : std_logic;
SIGNAL \go~0_combout\ : std_logic;
SIGNAL \go~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \TICKER.init1~q\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \TICKER.init2~q\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \TICKER.shift1~q\ : std_logic;
SIGNAL \TICKER.shift2~feeder_combout\ : std_logic;
SIGNAL \TICKER.shift2~q\ : std_logic;
SIGNAL \align[8]~feeder_combout\ : std_logic;
SIGNAL \align[9]~feeder_combout\ : std_logic;
SIGNAL \align[10]~feeder_combout\ : std_logic;
SIGNAL \align[11]~feeder_combout\ : std_logic;
SIGNAL \align[12]~feeder_combout\ : std_logic;
SIGNAL \align[13]~feeder_combout\ : std_logic;
SIGNAL \align[14]~feeder_combout\ : std_logic;
SIGNAL \align~0_combout\ : std_logic;
SIGNAL \align[15]~_wirecell_combout\ : std_logic;
SIGNAL \align[1]~feeder_combout\ : std_logic;
SIGNAL \align[2]~feeder_combout\ : std_logic;
SIGNAL \align[3]~feeder_combout\ : std_logic;
SIGNAL \align[4]~feeder_combout\ : std_logic;
SIGNAL \align[5]~feeder_combout\ : std_logic;
SIGNAL \align[6]~feeder_combout\ : std_logic;
SIGNAL \align[7]~feeder_combout\ : std_logic;
SIGNAL \Equal24~1_combout\ : std_logic;
SIGNAL \KEYIN.exam_code1~DUPLICATE_q\ : std_logic;
SIGNAL \direction~1_combout\ : std_logic;
SIGNAL \direction~q\ : std_logic;
SIGNAL \Equal24~0_combout\ : std_logic;
SIGNAL \Equal24~2_combout\ : std_logic;
SIGNAL \shift_dir~0_combout\ : std_logic;
SIGNAL \shift_dir~q\ : std_logic;
SIGNAL \text_sel~5_combout\ : std_logic;
SIGNAL \SW_val[0]~0_combout\ : std_logic;
SIGNAL \text_sel~0_combout\ : std_logic;
SIGNAL \text_sel[0]~3_combout\ : std_logic;
SIGNAL \text_sel[1]~4_combout\ : std_logic;
SIGNAL \Selector33~0_combout\ : std_logic;
SIGNAL \disp_buf[46]~4_combout\ : std_logic;
SIGNAL \Selector37~0_combout\ : std_logic;
SIGNAL \disp_buf[33]~23_combout\ : std_logic;
SIGNAL \Selector41~0_combout\ : std_logic;
SIGNAL \Selector45~0_combout\ : std_logic;
SIGNAL \Selector49~0_combout\ : std_logic;
SIGNAL \Selector53~0_combout\ : std_logic;
SIGNAL \Selector57~0_combout\ : std_logic;
SIGNAL \disp_buf[13]~30_combout\ : std_logic;
SIGNAL \Selector61~0_combout\ : std_logic;
SIGNAL \Selector65~0_combout\ : std_logic;
SIGNAL \disp_buf[5]~24_combout\ : std_logic;
SIGNAL \Selector69~0_combout\ : std_logic;
SIGNAL \disp_buf[57]~DUPLICATE_q\ : std_logic;
SIGNAL \Selector9~0_combout\ : std_logic;
SIGNAL \Selector13~0_combout\ : std_logic;
SIGNAL \Selector17~0_combout\ : std_logic;
SIGNAL \Selector21~0_combout\ : std_logic;
SIGNAL \Selector25~0_combout\ : std_logic;
SIGNAL \Selector29~0_combout\ : std_logic;
SIGNAL \disp_buf[41]~8_combout\ : std_logic;
SIGNAL \disp_buf[3]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[55]~DUPLICATE_q\ : std_logic;
SIGNAL \Selector23~0_combout\ : std_logic;
SIGNAL \Selector19~0_combout\ : std_logic;
SIGNAL \disp_buf[51]~10_combout\ : std_logic;
SIGNAL \Selector15~0_combout\ : std_logic;
SIGNAL \Selector11~0_combout\ : std_logic;
SIGNAL \Selector7~0_combout\ : std_logic;
SIGNAL \Selector67~0_combout\ : std_logic;
SIGNAL \Selector63~0_combout\ : std_logic;
SIGNAL \Selector59~0_combout\ : std_logic;
SIGNAL \disp_buf[11]~26_combout\ : std_logic;
SIGNAL \Selector55~0_combout\ : std_logic;
SIGNAL \Selector51~0_combout\ : std_logic;
SIGNAL \Selector47~0_combout\ : std_logic;
SIGNAL \disp_buf[23]~33_combout\ : std_logic;
SIGNAL \Selector43~0_combout\ : std_logic;
SIGNAL \Selector39~0_combout\ : std_logic;
SIGNAL \Selector35~0_combout\ : std_logic;
SIGNAL \disp_buf[35]~22_combout\ : std_logic;
SIGNAL \Selector31~0_combout\ : std_logic;
SIGNAL \disp_buf[39]~19_combout\ : std_logic;
SIGNAL \Selector27~0_combout\ : std_logic;
SIGNAL \displ_text~0_combout\ : std_logic;
SIGNAL \disp_buf[28]~1_combout\ : std_logic;
SIGNAL \Selector34~0_combout\ : std_logic;
SIGNAL \disp_buf[36]~20_combout\ : std_logic;
SIGNAL \Selector38~0_combout\ : std_logic;
SIGNAL \Selector42~0_combout\ : std_logic;
SIGNAL \disp_buf[28]~3_combout\ : std_logic;
SIGNAL \disp_buf[28]~_emulated_q\ : std_logic;
SIGNAL \disp_buf[28]~2_combout\ : std_logic;
SIGNAL \Selector46~0_combout\ : std_logic;
SIGNAL \disp_buf[24]~35_combout\ : std_logic;
SIGNAL \Selector50~0_combout\ : std_logic;
SIGNAL \Selector54~0_combout\ : std_logic;
SIGNAL \disp_buf[16]~37_combout\ : std_logic;
SIGNAL \Selector58~0_combout\ : std_logic;
SIGNAL \disp_buf[12]~31_combout\ : std_logic;
SIGNAL \Selector62~0_combout\ : std_logic;
SIGNAL \disp_buf[8]~27_combout\ : std_logic;
SIGNAL \Selector66~0_combout\ : std_logic;
SIGNAL \disp_buf[4]~25_combout\ : std_logic;
SIGNAL \Selector70~0_combout\ : std_logic;
SIGNAL \disp_buf[0]~DUPLICATE_q\ : std_logic;
SIGNAL \Selector10~0_combout\ : std_logic;
SIGNAL \disp_buf[60]~17_combout\ : std_logic;
SIGNAL \Selector14~0_combout\ : std_logic;
SIGNAL \Selector18~0_combout\ : std_logic;
SIGNAL \disp_buf[52]~13_combout\ : std_logic;
SIGNAL \Selector22~0_combout\ : std_logic;
SIGNAL \Selector26~0_combout\ : std_logic;
SIGNAL \Selector30~0_combout\ : std_logic;
SIGNAL \disp_buf[54]~DUPLICATE_q\ : std_logic;
SIGNAL \Selector32~0_combout\ : std_logic;
SIGNAL \disp_buf[38]~21_combout\ : std_logic;
SIGNAL \Selector36~0_combout\ : std_logic;
SIGNAL \Selector40~0_combout\ : std_logic;
SIGNAL \Selector44~0_combout\ : std_logic;
SIGNAL \disp_buf[26]~29_combout\ : std_logic;
SIGNAL \Selector48~0_combout\ : std_logic;
SIGNAL \disp_buf[22]~36_combout\ : std_logic;
SIGNAL \Selector52~0_combout\ : std_logic;
SIGNAL \disp_buf[18]~38_combout\ : std_logic;
SIGNAL \Selector56~0_combout\ : std_logic;
SIGNAL \disp_buf[14]~32_combout\ : std_logic;
SIGNAL \Selector60~0_combout\ : std_logic;
SIGNAL \Selector64~0_combout\ : std_logic;
SIGNAL \Selector68~0_combout\ : std_logic;
SIGNAL \Selector8~0_combout\ : std_logic;
SIGNAL \disp_buf[62]~18_combout\ : std_logic;
SIGNAL \Selector12~0_combout\ : std_logic;
SIGNAL \Selector16~0_combout\ : std_logic;
SIGNAL \Selector20~0_combout\ : std_logic;
SIGNAL \Selector24~0_combout\ : std_logic;
SIGNAL \Selector28~0_combout\ : std_logic;
SIGNAL \disp_buf[42]~9_combout\ : std_logic;
SIGNAL \display0|aout[0]~0_combout\ : std_logic;
SIGNAL \display0|aout[1]~1_combout\ : std_logic;
SIGNAL \display0|aout[2]~2_combout\ : std_logic;
SIGNAL \display0|aout[3]~3_combout\ : std_logic;
SIGNAL \display0|aout[4]~4_combout\ : std_logic;
SIGNAL \display0|aout[5]~5_combout\ : std_logic;
SIGNAL \display0|aout[6]~6_combout\ : std_logic;
SIGNAL \display1|aout[0]~0_combout\ : std_logic;
SIGNAL \display1|aout[1]~1_combout\ : std_logic;
SIGNAL \display1|aout[2]~2_combout\ : std_logic;
SIGNAL \display1|aout[3]~3_combout\ : std_logic;
SIGNAL \display1|aout[4]~4_combout\ : std_logic;
SIGNAL \display1|aout[5]~5_combout\ : std_logic;
SIGNAL \display1|aout[6]~6_combout\ : std_logic;
SIGNAL \display2|aout[0]~0_combout\ : std_logic;
SIGNAL \display2|aout[1]~1_combout\ : std_logic;
SIGNAL \display2|aout[2]~2_combout\ : std_logic;
SIGNAL \display2|aout[3]~3_combout\ : std_logic;
SIGNAL \display2|aout[4]~4_combout\ : std_logic;
SIGNAL \display2|aout[5]~5_combout\ : std_logic;
SIGNAL \display2|aout[6]~6_combout\ : std_logic;
SIGNAL \display3|aout[0]~0_combout\ : std_logic;
SIGNAL \display3|aout[1]~1_combout\ : std_logic;
SIGNAL \display3|aout[2]~2_combout\ : std_logic;
SIGNAL \display3|aout[3]~3_combout\ : std_logic;
SIGNAL \display3|aout[4]~4_combout\ : std_logic;
SIGNAL \display3|aout[5]~5_combout\ : std_logic;
SIGNAL \display3|aout[6]~6_combout\ : std_logic;
SIGNAL \display4|aout[0]~0_combout\ : std_logic;
SIGNAL \display4|aout[1]~1_combout\ : std_logic;
SIGNAL \display4|aout[2]~2_combout\ : std_logic;
SIGNAL \display4|aout[3]~3_combout\ : std_logic;
SIGNAL \display4|aout[4]~4_combout\ : std_logic;
SIGNAL \display4|aout[5]~5_combout\ : std_logic;
SIGNAL \display4|aout[6]~6_combout\ : std_logic;
SIGNAL \display5|aout[0]~0_combout\ : std_logic;
SIGNAL \display5|aout[1]~1_combout\ : std_logic;
SIGNAL \display5|aout[2]~2_combout\ : std_logic;
SIGNAL \display5|aout[3]~3_combout\ : std_logic;
SIGNAL \display5|aout[4]~4_combout\ : std_logic;
SIGNAL \display5|aout[5]~5_combout\ : std_logic;
SIGNAL \display5|aout[6]~6_combout\ : std_logic;
SIGNAL disp_buf : std_logic_vector(63 DOWNTO 0);
SIGNAL align : std_logic_vector(15 DOWNTO 0);
SIGNAL text_sel : std_logic_vector(1 DOWNTO 0);
SIGNAL \ps2keyboard|scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \Div0|auto_generated|divider|divider|selnose\ : std_logic_vector(649 DOWNTO 0);
SIGNAL SW_val : std_logic_vector(3 DOWNTO 0);
SIGNAL \Div0|auto_generated|divider|divider|sel\ : std_logic_vector(129 DOWNTO 0);
SIGNAL \Div0|auto_generated|divider|divider|StageOut\ : std_logic_vector(149 DOWNTO 0);
SIGNAL \ps2keyboard|rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_SW_val[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_KEYIN.exam_code1~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[57]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[55]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[6]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[54]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_ps2_clk~input_o\ : std_logic;
SIGNAL \ALT_INV_ps2_dat~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_disp_buf[28]~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~35_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~34_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~33_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~86_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~85_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[140]~84_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~83_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~82_combout\ : std_logic;
SIGNAL ALT_INV_disp_buf : std_logic_vector(63 DOWNTO 0);
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_shift~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~81_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[141]~80_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~79_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~78_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~77_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~4_combout\ : std_logic;
SIGNAL \ALT_INV_displ_text~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector42~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~76_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[32]~75_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[25]~74_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut\ : std_logic_vector(72 DOWNTO 12);
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~73_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~72_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[38]~71_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[31]~70_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~69_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~68_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[26]~67_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[19]~66_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~65_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~64_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[20]~63_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[13]~62_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[6]~61_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~60_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~59_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~58_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[14]~57_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~3_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~56_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[81]~55_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[74]~54_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[67]~53_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~52_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[73]~51_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~50_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[68]~49_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[61]~48_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[54]~47_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~46_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~45_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[62]~44_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[55]~43_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~42_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~41_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~40_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[42]~39_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~38_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~37_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[50]~36_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~35_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~34_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~33_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~32_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~31_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[123]~30_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[116]~29_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[102]~28_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[129]~27_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[122]~26_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~25_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~24_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~23_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[103]~22_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[96]~21_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[111]~20_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~19_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~18_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~17_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~16_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~15_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[91]~14_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[91]~13_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~12_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~11_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~10_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~9_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~8_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~7_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~6_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~5_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[135]~3_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[128]~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~1_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~0_combout\ : std_logic;
SIGNAL \ALT_INV_disp_buf[28]~2_combout\ : std_logic;
SIGNAL \ALT_INV_disp_buf[28]~_emulated_q\ : std_logic;
SIGNAL \ALT_INV_KEYIN.DONE~q\ : std_logic;
SIGNAL \ALT_INV_ack~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_done~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[7]~7_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[0]~2_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~12_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~10_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~7_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~6_combout\ : std_logic;
SIGNAL \ALT_INV_Equal6~2_combout\ : std_logic;
SIGNAL \ALT_INV_KEYIN.wait_for_ready~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_ready~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[0]~q\ : std_logic;
SIGNAL \ALT_INV_LessThan0~31_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~30_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~29_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_selnose\ : std_logic_vector(78 DOWNTO 26);
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_sel\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_Add0~2_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~28_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~27_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~26_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~25_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~24_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~23_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~22_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~21_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~20_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~19_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~0_combout\ : std_logic;
SIGNAL ALT_INV_SW_val : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_LessThan0~18_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~17_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~16_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~15_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~14_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~13_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~12_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~11_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~10_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~9_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~8_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~7_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~6_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~5_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~4_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~3_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~0_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel[0]~3_combout\ : std_logic;
SIGNAL \ALT_INV_Equal15~0_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel[1]~2_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel[1]~1_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~5_combout\ : std_logic;
SIGNAL \ALT_INV_Equal18~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal16~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal19~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~4_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~3_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal9~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal5~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal11~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal6~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal10~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~0_combout\ : std_logic;
SIGNAL \ALT_INV_direction~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_KEYIN.exam_code1~q\ : std_logic;
SIGNAL \ALT_INV_Equal2~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal7~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal6~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_go~q\ : std_logic;
SIGNAL \ALT_INV_slow_clock~q\ : std_logic;
SIGNAL \ALT_INV_direction~q\ : std_logic;
SIGNAL \ALT_INV_TICKER.shift1~q\ : std_logic;
SIGNAL ALT_INV_text_sel : std_logic_vector(1 DOWNTO 0);
SIGNAL \ALT_INV_TICKER.init2~q\ : std_logic;
SIGNAL \ALT_INV_TICKER.init1~q\ : std_logic;
SIGNAL \ALT_INV_Equal24~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal24~1_combout\ : std_logic;
SIGNAL ALT_INV_align : std_logic_vector(15 DOWNTO 0);
SIGNAL \ALT_INV_Equal24~0_combout\ : std_logic;
SIGNAL \ALT_INV_shift_dir~q\ : std_logic;
SIGNAL \ALT_INV_TICKER.shift2~q\ : std_logic;
SIGNAL \display5|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display4|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display3|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display2|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display1|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display0|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \ALT_INV_Selector29~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector28~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector19~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector18~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector10~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector8~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector31~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector34~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector32~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector35~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector37~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector65~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector66~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector59~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector62~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector44~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector57~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector58~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector56~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector47~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector46~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector48~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector54~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector52~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_21~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_21~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[0]~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_21~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[1]~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_2~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_21~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_21~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[2]~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_2~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~5_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[28]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[27]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[26]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[25]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[22]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_2~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[23]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[24]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[16]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[15]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[17]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[18]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[19]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[20]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[21]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[8]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[10]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[11]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[12]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[13]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[14]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[2]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[0]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[3]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[4]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[5]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[6]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[7]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_KEY <= KEY;
ww_SW <= SW;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
HEX4 <= ww_HEX4;
HEX5 <= ww_HEX5;
ww_ps2_clk <= ps2_clk;
ww_ps2_dat <= ps2_dat;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_SW_val[3]~DUPLICATE_q\ <= NOT \SW_val[3]~DUPLICATE_q\;
\ALT_INV_KEYIN.exam_code1~DUPLICATE_q\ <= NOT \KEYIN.exam_code1~DUPLICATE_q\;
\ALT_INV_disp_buf[57]~DUPLICATE_q\ <= NOT \disp_buf[57]~DUPLICATE_q\;
\ALT_INV_disp_buf[55]~DUPLICATE_q\ <= NOT \disp_buf[55]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\ <= NOT \display_clock:loopcount[11]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[1]~DUPLICATE_q\ <= NOT \display_clock:loopcount[1]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[6]~DUPLICATE_q\ <= NOT \display_clock:loopcount[6]~DUPLICATE_q\;
\ALT_INV_disp_buf[0]~DUPLICATE_q\ <= NOT \disp_buf[0]~DUPLICATE_q\;
\ALT_INV_disp_buf[3]~DUPLICATE_q\ <= NOT \disp_buf[3]~DUPLICATE_q\;
\ALT_INV_disp_buf[54]~DUPLICATE_q\ <= NOT \disp_buf[54]~DUPLICATE_q\;
\ALT_INV_ps2_clk~input_o\ <= NOT \ps2_clk~input_o\;
\ALT_INV_ps2_dat~input_o\ <= NOT \ps2_dat~input_o\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_disp_buf[28]~1_combout\ <= NOT \disp_buf[28]~1_combout\;
\ALT_INV_LessThan0~35_combout\ <= NOT \LessThan0~35_combout\;
\ALT_INV_LessThan0~34_combout\ <= NOT \LessThan0~34_combout\;
\ALT_INV_LessThan0~33_combout\ <= NOT \LessThan0~33_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~86_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[139]~86_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~85_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[139]~85_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[140]~84_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[140]~84_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~83_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[133]~83_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~82_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[133]~82_combout\;
ALT_INV_disp_buf(20) <= NOT disp_buf(20);
\ps2keyboard|clk_debounce|ALT_INV_shift~2_combout\ <= NOT \ps2keyboard|clk_debounce|shift~2_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~81_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[93]~81_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[141]~80_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[141]~80_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~79_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~78_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[127]~78_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~77_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[127]~77_combout\;
\ALT_INV_Add0~4_combout\ <= NOT \Add0~4_combout\;
ALT_INV_disp_buf(18) <= NOT disp_buf(18);
ALT_INV_disp_buf(16) <= NOT disp_buf(16);
ALT_INV_disp_buf(17) <= NOT disp_buf(17);
ALT_INV_disp_buf(19) <= NOT disp_buf(19);
ALT_INV_disp_buf(22) <= NOT disp_buf(22);
\ALT_INV_displ_text~0_combout\ <= NOT \displ_text~0_combout\;
\ALT_INV_Selector42~0_combout\ <= NOT \Selector42~0_combout\;
ALT_INV_disp_buf(24) <= NOT disp_buf(24);
ALT_INV_disp_buf(21) <= NOT disp_buf(21);
\ps2keyboard|ALT_INV_Equal1~1_combout\ <= NOT \ps2keyboard|Equal1~1_combout\;
\ps2keyboard|ALT_INV_Equal0~1_combout\ <= NOT \ps2keyboard|Equal0~1_combout\;
\ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\ <= NOT \ps2keyboard|clk_debounce|is_LOW~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_shift\(4) <= NOT \ps2keyboard|clk_debounce|shift\(4);
\ps2keyboard|clk_debounce|ALT_INV_shift\(3) <= NOT \ps2keyboard|clk_debounce|shift\(3);
\ps2keyboard|clk_debounce|ALT_INV_shift\(2) <= NOT \ps2keyboard|clk_debounce|shift\(2);
\ps2keyboard|clk_debounce|ALT_INV_shift\(1) <= NOT \ps2keyboard|clk_debounce|shift\(1);
\ps2keyboard|clk_debounce|ALT_INV_shift\(0) <= NOT \ps2keyboard|clk_debounce|shift\(0);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~76_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[39]~76_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[32]~75_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[32]~75_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[25]~74_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[25]~74_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(18) <= NOT \Div0|auto_generated|divider|divider|StageOut\(18);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~73_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[39]~73_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~72_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[45]~72_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[38]~71_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[38]~71_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[31]~70_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[31]~70_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(24) <= NOT \Div0|auto_generated|divider|divider|StageOut\(24);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~69_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[45]~69_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~68_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[33]~68_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[26]~67_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[26]~67_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[19]~66_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[19]~66_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(12) <= NOT \Div0|auto_generated|divider|divider|StageOut\(12);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~65_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[33]~65_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~64_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[27]~64_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[20]~63_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[20]~63_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[13]~62_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[13]~62_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[6]~61_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[6]~61_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~60_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[27]~60_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~59_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[21]~59_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~58_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[21]~58_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[14]~57_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[14]~57_combout\;
\ALT_INV_Add0~3_combout\ <= NOT \Add0~3_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~56_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[7]~56_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[81]~55_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[81]~55_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[74]~54_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[74]~54_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[67]~53_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[67]~53_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(60) <= NOT \Div0|auto_generated|divider|divider|StageOut\(60);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~52_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[87]~52_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[73]~51_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[73]~51_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(66) <= NOT \Div0|auto_generated|divider|divider|StageOut\(66);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~50_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[75]~50_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[68]~49_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[68]~49_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[61]~48_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[61]~48_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[54]~47_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[54]~47_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~46_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[75]~46_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~45_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[69]~45_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[62]~44_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[62]~44_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[55]~43_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[55]~43_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(48) <= NOT \Div0|auto_generated|divider|divider|StageOut\(48);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~42_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[69]~42_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~41_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[63]~41_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~40_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[42]~39_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[42]~39_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~38_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[63]~38_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~37_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[57]~37_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[50]~36_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[50]~36_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~35_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[43]~35_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(36) <= NOT \Div0|auto_generated|divider|divider|StageOut\(36);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~34_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[57]~34_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~33_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[51]~33_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~32_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[44]~32_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(30) <= NOT \Div0|auto_generated|divider|divider|StageOut\(30);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~31_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[51]~31_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[123]~30_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[123]~30_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[116]~29_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[102]~28_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[102]~28_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[129]~27_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[129]~27_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[122]~26_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~25_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[115]~25_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~24_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[115]~24_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~23_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[103]~22_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[103]~22_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[96]~21_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[96]~21_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[111]~20_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[111]~20_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~19_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~18_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[97]~18_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~17_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[97]~17_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~16_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[105]~16_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~15_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[98]~15_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[91]~14_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[91]~14_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[91]~13_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[91]~13_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~12_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[105]~12_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~11_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[99]~11_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~10_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~9_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[85]~9_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~8_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[85]~8_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~7_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[99]~7_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~6_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[93]~6_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~5_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(72) <= NOT \Div0|auto_generated|divider|divider|StageOut\(72);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~4_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[93]~4_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[135]~3_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[135]~3_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[128]~2_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~1_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[121]~1_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~0_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[121]~0_combout\;
ALT_INV_disp_buf(23) <= NOT disp_buf(23);
ALT_INV_disp_buf(14) <= NOT disp_buf(14);
ALT_INV_disp_buf(12) <= NOT disp_buf(12);
ALT_INV_disp_buf(13) <= NOT disp_buf(13);
ALT_INV_disp_buf(15) <= NOT disp_buf(15);
ALT_INV_disp_buf(26) <= NOT disp_buf(26);
\ALT_INV_disp_buf[28]~2_combout\ <= NOT \disp_buf[28]~2_combout\;
\ALT_INV_disp_buf[28]~_emulated_q\ <= NOT \disp_buf[28]~_emulated_q\;
ALT_INV_disp_buf(25) <= NOT disp_buf(25);
\ALT_INV_KEYIN.DONE~q\ <= NOT \KEYIN.DONE~q\;
\ALT_INV_ack~q\ <= NOT \ack~q\;
\ps2keyboard|ALT_INV_done~q\ <= NOT \ps2keyboard|done~q\;
\ps2keyboard|ALT_INV_rxbuf[7]~7_combout\ <= NOT \ps2keyboard|rxbuf[7]~7_combout\;
\ps2keyboard|ALT_INV_Equal0~0_combout\ <= NOT \ps2keyboard|Equal0~0_combout\;
\ps2keyboard|ALT_INV_rxbuf[0]~2_combout\ <= NOT \ps2keyboard|rxbuf[0]~2_combout\;
\ps2keyboard|ALT_INV_receiver:index[1]~0_combout\ <= NOT \ps2keyboard|receiver:index[1]~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_init_state~q\ <= NOT \ps2keyboard|clk_debounce|init_state~q\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ <= NOT \ps2keyboard|clk_debounce|output_deb~q\;
\ps2keyboard|ALT_INV_rxbuf[7]~0_combout\ <= NOT \ps2keyboard|rxbuf[7]~0_combout\;
\ps2keyboard|ALT_INV_Equal1~0_combout\ <= NOT \ps2keyboard|Equal1~0_combout\;
\ALT_INV_SW_val~12_combout\ <= NOT \SW_val~12_combout\;
\ALT_INV_SW_val~10_combout\ <= NOT \SW_val~10_combout\;
\ALT_INV_SW_val~7_combout\ <= NOT \SW_val~7_combout\;
\ALT_INV_SW_val~6_combout\ <= NOT \SW_val~6_combout\;
\ALT_INV_Equal6~2_combout\ <= NOT \Equal6~2_combout\;
ALT_INV_disp_buf(27) <= NOT disp_buf(27);
ALT_INV_disp_buf(10) <= NOT disp_buf(10);
ALT_INV_disp_buf(8) <= NOT disp_buf(8);
ALT_INV_disp_buf(9) <= NOT disp_buf(9);
ALT_INV_disp_buf(11) <= NOT disp_buf(11);
ALT_INV_disp_buf(30) <= NOT disp_buf(30);
ALT_INV_disp_buf(29) <= NOT disp_buf(29);
\ALT_INV_KEYIN.wait_for_ready~q\ <= NOT \KEYIN.wait_for_ready~q\;
\ps2keyboard|ALT_INV_ready~q\ <= NOT \ps2keyboard|ready~q\;
\ps2keyboard|ALT_INV_rxbuf\(3) <= NOT \ps2keyboard|rxbuf\(3);
\ps2keyboard|ALT_INV_rxbuf\(7) <= NOT \ps2keyboard|rxbuf\(7);
\ps2keyboard|ALT_INV_rxbuf\(6) <= NOT \ps2keyboard|rxbuf\(6);
\ps2keyboard|ALT_INV_rxbuf\(5) <= NOT \ps2keyboard|rxbuf\(5);
\ps2keyboard|ALT_INV_rxbuf\(2) <= NOT \ps2keyboard|rxbuf\(2);
\ps2keyboard|ALT_INV_rxbuf\(4) <= NOT \ps2keyboard|rxbuf\(4);
\ps2keyboard|ALT_INV_rxbuf\(0) <= NOT \ps2keyboard|rxbuf\(0);
\ps2keyboard|ALT_INV_receiver:index[1]~q\ <= NOT \ps2keyboard|receiver:index[1]~q\;
\ps2keyboard|ALT_INV_receiver:index[2]~q\ <= NOT \ps2keyboard|receiver:index[2]~q\;
\ps2keyboard|ALT_INV_receiver:index[3]~q\ <= NOT \ps2keyboard|receiver:index[3]~q\;
\ps2keyboard|ALT_INV_receiver:index[4]~q\ <= NOT \ps2keyboard|receiver:index[4]~q\;
\ps2keyboard|ALT_INV_receiver:index[0]~q\ <= NOT \ps2keyboard|receiver:index[0]~q\;
\ps2keyboard|ALT_INV_rxbuf\(1) <= NOT \ps2keyboard|rxbuf\(1);
\ALT_INV_LessThan0~31_combout\ <= NOT \LessThan0~31_combout\;
\ALT_INV_LessThan0~30_combout\ <= NOT \LessThan0~30_combout\;
\ALT_INV_LessThan0~29_combout\ <= NOT \LessThan0~29_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_selnose\(52) <= NOT \Div0|auto_generated|divider|divider|selnose\(52);
\Div0|auto_generated|divider|divider|ALT_INV_selnose\(26) <= NOT \Div0|auto_generated|divider|divider|selnose\(26);
\Div0|auto_generated|divider|divider|ALT_INV_sel\(0) <= NOT \Div0|auto_generated|divider|divider|sel\(0);
\Div0|auto_generated|divider|divider|ALT_INV_sel\(2) <= NOT \Div0|auto_generated|divider|divider|sel\(2);
\ALT_INV_Add0~2_combout\ <= NOT \Add0~2_combout\;
\ALT_INV_Add0~1_combout\ <= NOT \Add0~1_combout\;
\ALT_INV_LessThan0~28_combout\ <= NOT \LessThan0~28_combout\;
\ALT_INV_LessThan0~27_combout\ <= NOT \LessThan0~27_combout\;
\ALT_INV_LessThan0~26_combout\ <= NOT \LessThan0~26_combout\;
\ALT_INV_LessThan0~25_combout\ <= NOT \LessThan0~25_combout\;
\ALT_INV_LessThan0~24_combout\ <= NOT \LessThan0~24_combout\;
\ALT_INV_LessThan0~23_combout\ <= NOT \LessThan0~23_combout\;
\ALT_INV_LessThan0~22_combout\ <= NOT \LessThan0~22_combout\;
\ALT_INV_LessThan0~21_combout\ <= NOT \LessThan0~21_combout\;
\ALT_INV_LessThan0~20_combout\ <= NOT \LessThan0~20_combout\;
\ALT_INV_LessThan0~19_combout\ <= NOT \LessThan0~19_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_selnose\(78) <= NOT \Div0|auto_generated|divider|divider|selnose\(78);
\ALT_INV_Add0~0_combout\ <= NOT \Add0~0_combout\;
ALT_INV_SW_val(3) <= NOT SW_val(3);
ALT_INV_SW_val(2) <= NOT SW_val(2);
ALT_INV_SW_val(0) <= NOT SW_val(0);
ALT_INV_SW_val(1) <= NOT SW_val(1);
\ALT_INV_LessThan0~18_combout\ <= NOT \LessThan0~18_combout\;
\ALT_INV_LessThan0~17_combout\ <= NOT \LessThan0~17_combout\;
\ALT_INV_LessThan0~16_combout\ <= NOT \LessThan0~16_combout\;
\ALT_INV_LessThan0~15_combout\ <= NOT \LessThan0~15_combout\;
\ALT_INV_LessThan0~14_combout\ <= NOT \LessThan0~14_combout\;
\ALT_INV_LessThan0~13_combout\ <= NOT \LessThan0~13_combout\;
\ALT_INV_LessThan0~12_combout\ <= NOT \LessThan0~12_combout\;
\ALT_INV_LessThan0~11_combout\ <= NOT \LessThan0~11_combout\;
\ALT_INV_LessThan0~10_combout\ <= NOT \LessThan0~10_combout\;
\ALT_INV_LessThan0~9_combout\ <= NOT \LessThan0~9_combout\;
\ALT_INV_LessThan0~8_combout\ <= NOT \LessThan0~8_combout\;
\ALT_INV_LessThan0~7_combout\ <= NOT \LessThan0~7_combout\;
\ALT_INV_LessThan0~6_combout\ <= NOT \LessThan0~6_combout\;
\ALT_INV_LessThan0~5_combout\ <= NOT \LessThan0~5_combout\;
\ALT_INV_LessThan0~4_combout\ <= NOT \LessThan0~4_combout\;
\ALT_INV_LessThan0~3_combout\ <= NOT \LessThan0~3_combout\;
\ALT_INV_LessThan0~2_combout\ <= NOT \LessThan0~2_combout\;
\ALT_INV_LessThan0~1_combout\ <= NOT \LessThan0~1_combout\;
\ALT_INV_LessThan0~0_combout\ <= NOT \LessThan0~0_combout\;
ALT_INV_disp_buf(4) <= NOT disp_buf(4);
ALT_INV_disp_buf(5) <= NOT disp_buf(5);
ALT_INV_disp_buf(34) <= NOT disp_buf(34);
ALT_INV_disp_buf(32) <= NOT disp_buf(32);
ALT_INV_disp_buf(33) <= NOT disp_buf(33);
\ALT_INV_text_sel[0]~3_combout\ <= NOT \text_sel[0]~3_combout\;
\ALT_INV_Equal15~0_combout\ <= NOT \Equal15~0_combout\;
\ALT_INV_text_sel[1]~2_combout\ <= NOT \text_sel[1]~2_combout\;
\ALT_INV_text_sel[1]~1_combout\ <= NOT \text_sel[1]~1_combout\;
\ALT_INV_SW_val~5_combout\ <= NOT \SW_val~5_combout\;
\ALT_INV_Equal18~0_combout\ <= NOT \Equal18~0_combout\;
\ALT_INV_Equal16~0_combout\ <= NOT \Equal16~0_combout\;
\ALT_INV_Equal19~0_combout\ <= NOT \Equal19~0_combout\;
\ALT_INV_SW_val~4_combout\ <= NOT \SW_val~4_combout\;
\ALT_INV_SW_val~3_combout\ <= NOT \SW_val~3_combout\;
\ALT_INV_SW_val~2_combout\ <= NOT \SW_val~2_combout\;
\ALT_INV_Equal9~0_combout\ <= NOT \Equal9~0_combout\;
\ALT_INV_SW_val~1_combout\ <= NOT \SW_val~1_combout\;
\ALT_INV_Equal5~0_combout\ <= NOT \Equal5~0_combout\;
\ALT_INV_Equal4~0_combout\ <= NOT \Equal4~0_combout\;
\ALT_INV_Equal11~0_combout\ <= NOT \Equal11~0_combout\;
\ALT_INV_Equal6~1_combout\ <= NOT \Equal6~1_combout\;
\ALT_INV_Equal10~0_combout\ <= NOT \Equal10~0_combout\;
\ALT_INV_SW_val[0]~0_combout\ <= NOT \SW_val[0]~0_combout\;
\ALT_INV_direction~0_combout\ <= NOT \direction~0_combout\;
\ALT_INV_Equal1~1_combout\ <= NOT \Equal1~1_combout\;
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ALT_INV_KEYIN.exam_code1~q\ <= NOT \KEYIN.exam_code1~q\;
\ALT_INV_Equal2~1_combout\ <= NOT \Equal2~1_combout\;
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\ALT_INV_Equal3~0_combout\ <= NOT \Equal3~0_combout\;
\ALT_INV_Equal0~1_combout\ <= NOT \Equal0~1_combout\;
\ALT_INV_text_sel~0_combout\ <= NOT \text_sel~0_combout\;
\ALT_INV_Equal7~0_combout\ <= NOT \Equal7~0_combout\;
\ALT_INV_Equal6~0_combout\ <= NOT \Equal6~0_combout\;
\ps2keyboard|ALT_INV_scan_code\(3) <= NOT \ps2keyboard|scan_code\(3);
\ps2keyboard|ALT_INV_scan_code\(7) <= NOT \ps2keyboard|scan_code\(7);
\ps2keyboard|ALT_INV_scan_code\(6) <= NOT \ps2keyboard|scan_code\(6);
\ps2keyboard|ALT_INV_scan_code\(5) <= NOT \ps2keyboard|scan_code\(5);
\ps2keyboard|ALT_INV_scan_code\(2) <= NOT \ps2keyboard|scan_code\(2);
\ps2keyboard|ALT_INV_scan_code\(4) <= NOT \ps2keyboard|scan_code\(4);
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ps2keyboard|ALT_INV_scan_code\(0) <= NOT \ps2keyboard|scan_code\(0);
\ps2keyboard|ALT_INV_scan_code\(1) <= NOT \ps2keyboard|scan_code\(1);
\ALT_INV_go~q\ <= NOT \go~q\;
\ALT_INV_slow_clock~q\ <= NOT \slow_clock~q\;
ALT_INV_disp_buf(35) <= NOT disp_buf(35);
\ALT_INV_direction~q\ <= NOT \direction~q\;
\ALT_INV_TICKER.shift1~q\ <= NOT \TICKER.shift1~q\;
ALT_INV_disp_buf(38) <= NOT disp_buf(38);
ALT_INV_disp_buf(36) <= NOT disp_buf(36);
ALT_INV_disp_buf(37) <= NOT disp_buf(37);
ALT_INV_text_sel(1) <= NOT text_sel(1);
ALT_INV_text_sel(0) <= NOT text_sel(0);
\ALT_INV_TICKER.init2~q\ <= NOT \TICKER.init2~q\;
\ALT_INV_TICKER.init1~q\ <= NOT \TICKER.init1~q\;
\ALT_INV_Equal24~2_combout\ <= NOT \Equal24~2_combout\;
\ALT_INV_Equal24~1_combout\ <= NOT \Equal24~1_combout\;
ALT_INV_align(15) <= NOT align(15);
\ALT_INV_Equal24~0_combout\ <= NOT \Equal24~0_combout\;
ALT_INV_disp_buf(39) <= NOT disp_buf(39);
\ALT_INV_shift_dir~q\ <= NOT \shift_dir~q\;
\ALT_INV_TICKER.shift2~q\ <= NOT \TICKER.shift2~q\;
\display5|ALT_INV_aout[3]~3_combout\ <= NOT \display5|aout[3]~3_combout\;
ALT_INV_disp_buf(62) <= NOT disp_buf(62);
ALT_INV_disp_buf(60) <= NOT disp_buf(60);
ALT_INV_disp_buf(61) <= NOT disp_buf(61);
ALT_INV_disp_buf(63) <= NOT disp_buf(63);
\display4|ALT_INV_aout[3]~3_combout\ <= NOT \display4|aout[3]~3_combout\;
ALT_INV_disp_buf(58) <= NOT disp_buf(58);
ALT_INV_disp_buf(56) <= NOT disp_buf(56);
ALT_INV_disp_buf(57) <= NOT disp_buf(57);
\display3|ALT_INV_aout[3]~3_combout\ <= NOT \display3|aout[3]~3_combout\;
ALT_INV_disp_buf(52) <= NOT disp_buf(52);
ALT_INV_disp_buf(53) <= NOT disp_buf(53);
ALT_INV_disp_buf(55) <= NOT disp_buf(55);
\display2|ALT_INV_aout[3]~3_combout\ <= NOT \display2|aout[3]~3_combout\;
ALT_INV_disp_buf(50) <= NOT disp_buf(50);
ALT_INV_disp_buf(48) <= NOT disp_buf(48);
ALT_INV_disp_buf(49) <= NOT disp_buf(49);
ALT_INV_disp_buf(51) <= NOT disp_buf(51);
\display1|ALT_INV_aout[3]~3_combout\ <= NOT \display1|aout[3]~3_combout\;
ALT_INV_disp_buf(46) <= NOT disp_buf(46);
ALT_INV_disp_buf(44) <= NOT disp_buf(44);
\display0|ALT_INV_aout[3]~3_combout\ <= NOT \display0|aout[3]~3_combout\;
ALT_INV_disp_buf(42) <= NOT disp_buf(42);
ALT_INV_disp_buf(40) <= NOT disp_buf(40);
ALT_INV_disp_buf(41) <= NOT disp_buf(41);
ALT_INV_disp_buf(43) <= NOT disp_buf(43);
\ALT_INV_Selector29~0_combout\ <= NOT \Selector29~0_combout\;
\ALT_INV_Selector28~0_combout\ <= NOT \Selector28~0_combout\;
\ALT_INV_Selector19~0_combout\ <= NOT \Selector19~0_combout\;
\ALT_INV_Selector18~0_combout\ <= NOT \Selector18~0_combout\;
\ALT_INV_Selector10~0_combout\ <= NOT \Selector10~0_combout\;
\ALT_INV_Selector8~0_combout\ <= NOT \Selector8~0_combout\;
\ALT_INV_Selector31~0_combout\ <= NOT \Selector31~0_combout\;
\ALT_INV_Selector34~0_combout\ <= NOT \Selector34~0_combout\;
\ALT_INV_Selector32~0_combout\ <= NOT \Selector32~0_combout\;
\ALT_INV_Selector35~0_combout\ <= NOT \Selector35~0_combout\;
\ALT_INV_Selector37~0_combout\ <= NOT \Selector37~0_combout\;
\ALT_INV_Selector65~0_combout\ <= NOT \Selector65~0_combout\;
\ALT_INV_Selector66~0_combout\ <= NOT \Selector66~0_combout\;
\ALT_INV_Selector59~0_combout\ <= NOT \Selector59~0_combout\;
\ALT_INV_Selector62~0_combout\ <= NOT \Selector62~0_combout\;
\ALT_INV_Selector44~0_combout\ <= NOT \Selector44~0_combout\;
\ALT_INV_Selector57~0_combout\ <= NOT \Selector57~0_combout\;
\ALT_INV_Selector58~0_combout\ <= NOT \Selector58~0_combout\;
\ALT_INV_Selector56~0_combout\ <= NOT \Selector56~0_combout\;
\ALT_INV_Selector47~0_combout\ <= NOT \Selector47~0_combout\;
\ALT_INV_Selector46~0_combout\ <= NOT \Selector46~0_combout\;
\ALT_INV_Selector48~0_combout\ <= NOT \Selector48~0_combout\;
\ALT_INV_Selector54~0_combout\ <= NOT \Selector54~0_combout\;
\ALT_INV_Selector52~0_combout\ <= NOT \Selector52~0_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_21~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_21~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_21~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_21~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_23~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_23~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[0]~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_21~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_21~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[1]~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_2~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_2~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_21~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_21~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_23~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_23~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_23~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_21~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_21~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[2]~5_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_2~5_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_2~5_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~5_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~5_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~5_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~5_sumout\;
\ALT_INV_display_clock:loopcount[28]~q\ <= NOT \display_clock:loopcount[28]~q\;
\ALT_INV_display_clock:loopcount[27]~q\ <= NOT \display_clock:loopcount[27]~q\;
\ALT_INV_display_clock:loopcount[26]~q\ <= NOT \display_clock:loopcount[26]~q\;
\ALT_INV_display_clock:loopcount[25]~q\ <= NOT \display_clock:loopcount[25]~q\;
\ALT_INV_display_clock:loopcount[22]~q\ <= NOT \display_clock:loopcount[22]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_2~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_2~1_sumout\;
\ALT_INV_display_clock:loopcount[23]~q\ <= NOT \display_clock:loopcount[23]~q\;
\ALT_INV_display_clock:loopcount[24]~q\ <= NOT \display_clock:loopcount[24]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~1_sumout\;
\ALT_INV_display_clock:loopcount[16]~q\ <= NOT \display_clock:loopcount[16]~q\;
\ALT_INV_display_clock:loopcount[15]~q\ <= NOT \display_clock:loopcount[15]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~1_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~1_sumout\;
\ALT_INV_display_clock:loopcount[17]~q\ <= NOT \display_clock:loopcount[17]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~1_sumout\;
\ALT_INV_display_clock:loopcount[18]~q\ <= NOT \display_clock:loopcount[18]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_21~1_sumout\;
\ALT_INV_display_clock:loopcount[19]~q\ <= NOT \display_clock:loopcount[19]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~1_sumout\;
\ALT_INV_display_clock:loopcount[20]~q\ <= NOT \display_clock:loopcount[20]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~1_sumout\;
\ALT_INV_display_clock:loopcount[21]~q\ <= NOT \display_clock:loopcount[21]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~1_sumout\;
\ALT_INV_display_clock:loopcount[9]~q\ <= NOT \display_clock:loopcount[9]~q\;
\ALT_INV_display_clock:loopcount[8]~q\ <= NOT \display_clock:loopcount[8]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~1_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~1_sumout\;
\ALT_INV_display_clock:loopcount[10]~q\ <= NOT \display_clock:loopcount[10]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~1_sumout\;
\ALT_INV_display_clock:loopcount[11]~q\ <= NOT \display_clock:loopcount[11]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~1_sumout\;
\ALT_INV_display_clock:loopcount[12]~q\ <= NOT \display_clock:loopcount[12]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~1_sumout\;
\ALT_INV_display_clock:loopcount[13]~q\ <= NOT \display_clock:loopcount[13]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~1_sumout\;
\ALT_INV_display_clock:loopcount[14]~q\ <= NOT \display_clock:loopcount[14]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~1_sumout\;
\ALT_INV_display_clock:loopcount[2]~q\ <= NOT \display_clock:loopcount[2]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~1_sumout\;
\ALT_INV_display_clock:loopcount[1]~q\ <= NOT \display_clock:loopcount[1]~q\;
\ALT_INV_display_clock:loopcount[0]~q\ <= NOT \display_clock:loopcount[0]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~1_sumout\;
\ALT_INV_display_clock:loopcount[3]~q\ <= NOT \display_clock:loopcount[3]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~1_sumout\;
\ALT_INV_display_clock:loopcount[4]~q\ <= NOT \display_clock:loopcount[4]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~1_sumout\;
\ALT_INV_display_clock:loopcount[5]~q\ <= NOT \display_clock:loopcount[5]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~1_sumout\;
\ALT_INV_display_clock:loopcount[6]~q\ <= NOT \display_clock:loopcount[6]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~1_sumout\;
\ALT_INV_display_clock:loopcount[7]~q\ <= NOT \display_clock:loopcount[7]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_18~1_sumout\;
ALT_INV_disp_buf(31) <= NOT disp_buf(31);
ALT_INV_disp_buf(6) <= NOT disp_buf(6);
ALT_INV_disp_buf(7) <= NOT disp_buf(7);
ALT_INV_disp_buf(2) <= NOT disp_buf(2);
ALT_INV_disp_buf(0) <= NOT disp_buf(0);
ALT_INV_disp_buf(1) <= NOT disp_buf(1);
ALT_INV_disp_buf(3) <= NOT disp_buf(3);
ALT_INV_align(10) <= NOT align(10);
ALT_INV_align(11) <= NOT align(11);
ALT_INV_align(12) <= NOT align(12);
ALT_INV_align(13) <= NOT align(13);
ALT_INV_align(14) <= NOT align(14);
ALT_INV_align(3) <= NOT align(3);
ALT_INV_align(4) <= NOT align(4);
ALT_INV_align(5) <= NOT align(5);
ALT_INV_align(6) <= NOT align(6);
ALT_INV_align(7) <= NOT align(7);
ALT_INV_align(8) <= NOT align(8);
ALT_INV_align(9) <= NOT align(9);
ALT_INV_align(0) <= NOT align(0);
ALT_INV_align(1) <= NOT align(1);
ALT_INV_align(2) <= NOT align(2);
ALT_INV_disp_buf(59) <= NOT disp_buf(59);
ALT_INV_disp_buf(54) <= NOT disp_buf(54);
ALT_INV_disp_buf(47) <= NOT disp_buf(47);
ALT_INV_disp_buf(45) <= NOT disp_buf(45);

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
	i => \display0|ALT_INV_aout[3]~3_combout\,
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
	i => \display1|ALT_INV_aout[3]~3_combout\,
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
	i => \display2|ALT_INV_aout[3]~3_combout\,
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
	i => \display3|ALT_INV_aout[3]~3_combout\,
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

-- Location: IOOBUF_X82_Y0_N59
\HEX4[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display4|aout[0]~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(0));

-- Location: IOOBUF_X66_Y0_N76
\HEX4[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display4|aout[1]~1_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(1));

-- Location: IOOBUF_X78_Y0_N2
\HEX4[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display4|aout[2]~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(2));

-- Location: IOOBUF_X78_Y0_N19
\HEX4[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display4|ALT_INV_aout[3]~3_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(3));

-- Location: IOOBUF_X64_Y0_N36
\HEX4[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display4|aout[4]~4_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(4));

-- Location: IOOBUF_X74_Y0_N42
\HEX4[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display4|aout[5]~5_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(5));

-- Location: IOOBUF_X66_Y0_N93
\HEX4[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display4|aout[6]~6_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(6));

-- Location: IOOBUF_X70_Y0_N19
\HEX5[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display5|aout[0]~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(0));

-- Location: IOOBUF_X54_Y0_N2
\HEX5[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display5|aout[1]~1_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(1));

-- Location: IOOBUF_X70_Y0_N2
\HEX5[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display5|aout[2]~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(2));

-- Location: IOOBUF_X62_Y0_N19
\HEX5[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display5|ALT_INV_aout[3]~3_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(3));

-- Location: IOOBUF_X66_Y0_N59
\HEX5[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display5|aout[4]~4_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(4));

-- Location: IOOBUF_X62_Y0_N2
\HEX5[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display5|aout[5]~5_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(5));

-- Location: IOOBUF_X88_Y0_N20
\HEX5[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \display5|aout[6]~6_combout\,
	devoe => ww_devoe,
	o => ww_HEX5(6));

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

-- Location: IOIBUF_X89_Y11_N61
\ps2_clk~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ps2_clk,
	o => \ps2_clk~input_o\);

-- Location: LABCELL_X74_Y3_N24
\ps2keyboard|clk_debounce|init_state~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|init_state~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	combout => \ps2keyboard|clk_debounce|init_state~feeder_combout\);

-- Location: FF_X74_Y3_N26
\ps2keyboard|clk_debounce|init_state\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard|clk_debounce|init_state~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|init_state~q\);

-- Location: FF_X74_Y3_N59
\ps2keyboard|clk_debounce|shift[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2_clk~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(0));

-- Location: LABCELL_X74_Y3_N12
\ps2keyboard|clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~0_combout\ = ( \ps2_clk~input_o\ & ( \ps2keyboard|clk_debounce|shift\(0) ) ) # ( !\ps2_clk~input_o\ & ( \ps2keyboard|clk_debounce|shift\(0) & ( \ps2keyboard|clk_debounce|init_state~q\ ) ) ) # ( \ps2_clk~input_o\ & ( 
-- !\ps2keyboard|clk_debounce|shift\(0) & ( !\ps2keyboard|clk_debounce|init_state~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000001111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datae => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	combout => \ps2keyboard|clk_debounce|shift~0_combout\);

-- Location: FF_X74_Y3_N14
\ps2keyboard|clk_debounce|shift[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard|clk_debounce|shift~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(1));

-- Location: LABCELL_X74_Y3_N21
\ps2keyboard|clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~1_combout\ = ( \ps2_clk~input_o\ & ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(1) ) ) ) # ( !\ps2_clk~input_o\ & ( \ps2keyboard|clk_debounce|init_state~q\ & ( 
-- \ps2keyboard|clk_debounce|shift\(1) ) ) ) # ( \ps2_clk~input_o\ & ( !\ps2keyboard|clk_debounce|init_state~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	datae => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~1_combout\);

-- Location: FF_X74_Y3_N23
\ps2keyboard|clk_debounce|shift[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard|clk_debounce|shift~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(2));

-- Location: LABCELL_X74_Y3_N0
\ps2keyboard|clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~2_combout\ = ( \ps2_clk~input_o\ & ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(2) ) ) ) # ( !\ps2_clk~input_o\ & ( \ps2keyboard|clk_debounce|init_state~q\ & ( 
-- \ps2keyboard|clk_debounce|shift\(2) ) ) ) # ( \ps2_clk~input_o\ & ( !\ps2keyboard|clk_debounce|init_state~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datae => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~2_combout\);

-- Location: LABCELL_X75_Y3_N18
\ps2keyboard|clk_debounce|shift[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift[3]~feeder_combout\ = ( \ps2keyboard|clk_debounce|shift~2_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift~2_combout\,
	combout => \ps2keyboard|clk_debounce|shift[3]~feeder_combout\);

-- Location: FF_X75_Y3_N20
\ps2keyboard|clk_debounce|shift[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard|clk_debounce|shift[3]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(3));

-- Location: LABCELL_X74_Y3_N33
\ps2keyboard|clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~3_combout\ = ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(3) ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datad => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~3_combout\);

-- Location: FF_X74_Y3_N35
\ps2keyboard|clk_debounce|shift[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard|clk_debounce|shift~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(4));

-- Location: LABCELL_X74_Y3_N27
\ps2keyboard|clk_debounce|is_LOW~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|is_LOW~0_combout\ = ( !\ps2keyboard|clk_debounce|shift\(4) & ( (!\ps2keyboard|clk_debounce|shift\(2) & (!\ps2keyboard|clk_debounce|shift\(0) & (!\ps2keyboard|clk_debounce|shift\(3) & !\ps2keyboard|clk_debounce|shift\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	combout => \ps2keyboard|clk_debounce|is_LOW~0_combout\);

-- Location: LABCELL_X74_Y3_N30
\ps2keyboard|clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~0_combout\ = ( \ps2keyboard|clk_debounce|shift\(0) & ( (\ps2keyboard|clk_debounce|shift\(4) & (\ps2keyboard|clk_debounce|shift\(3) & (\ps2keyboard|clk_debounce|shift\(1) & \ps2keyboard|clk_debounce|shift\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	combout => \ps2keyboard|clk_debounce|output_deb~0_combout\);

-- Location: LABCELL_X74_Y3_N9
\ps2keyboard|clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~1_combout\ = ( \ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|output_deb~0_combout\ & ( (!\ps2keyboard|clk_debounce|init_state~q\ & ((\ps2_clk~input_o\))) # 
-- (\ps2keyboard|clk_debounce|init_state~q\ & (!\ps2keyboard|clk_debounce|is_LOW~0_combout\)) ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|output_deb~0_combout\ & ( (!\ps2keyboard|clk_debounce|init_state~q\ & 
-- ((\ps2_clk~input_o\))) # (\ps2keyboard|clk_debounce|init_state~q\ & (!\ps2keyboard|clk_debounce|is_LOW~0_combout\)) ) ) ) # ( \ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|output_deb~0_combout\ & ( 
-- (!\ps2keyboard|clk_debounce|init_state~q\ & ((\ps2_clk~input_o\))) # (\ps2keyboard|clk_debounce|init_state~q\ & (!\ps2keyboard|clk_debounce|is_LOW~0_combout\)) ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( 
-- !\ps2keyboard|clk_debounce|output_deb~0_combout\ & ( (\ps2_clk~input_o\ & !\ps2keyboard|clk_debounce|init_state~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100111010101000110011101010100011001110101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\,
	datab => \ALT_INV_ps2_clk~input_o\,
	datad => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datae => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\,
	combout => \ps2keyboard|clk_debounce|output_deb~1_combout\);

-- Location: FF_X74_Y3_N11
\ps2keyboard|clk_debounce|output_deb\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard|clk_debounce|output_deb~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|output_deb~q\);

-- Location: LABCELL_X74_Y3_N48
\ps2keyboard|clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output~combout\ = LCELL(( \ps2keyboard|clk_debounce|output_deb~q\ & ( (\ps2keyboard|clk_debounce|init_state~q\) # (\ps2_clk~input_o\) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( (\ps2_clk~input_o\ & 
-- !\ps2keyboard|clk_debounce|init_state~q\) ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000001100000011000000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2_clk~input_o\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	combout => \ps2keyboard|clk_debounce|output~combout\);

-- Location: IOIBUF_X89_Y9_N38
\ps2_dat~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ps2_dat,
	o => \ps2_dat~input_o\);

-- Location: LABCELL_X73_Y2_N12
\ps2keyboard|receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[1]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & ((!\ps2keyboard|receiver:index[4]~q\ & ((\ps2keyboard|receiver:index[1]~q\))) # 
-- (\ps2keyboard|receiver:index[4]~q\ & (\ps2keyboard|receiver:index[3]~q\ & !\ps2keyboard|receiver:index[1]~q\)))) # (\ps2keyboard|receiver:index[0]~q\ & (((\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( 
-- \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[1]~q\ $ ((((!\ps2keyboard|receiver:index[3]~q\) # (!\ps2keyboard|receiver:index[4]~q\)) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[2]~q\ & ( !\ps2_dat~input_o\ & ( 
-- !\ps2keyboard|receiver:index[1]~q\ $ ((((!\ps2keyboard|receiver:index[3]~q\) # (!\ps2keyboard|receiver:index[4]~q\)) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( !\ps2_dat~input_o\ & ( 
-- (!\ps2keyboard|receiver:index[0]~q\ & ((!\ps2keyboard|receiver:index[3]~q\ & ((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[4]~q\ $ 
-- (!\ps2keyboard|receiver:index[1]~q\))))) # (\ps2keyboard|receiver:index[0]~q\ & (((\ps2keyboard|receiver:index[1]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001011111101000000101111110100000010111111010000001011110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[1]~0_combout\);

-- Location: LABCELL_X73_Y3_N42
\ps2keyboard|receiver:index[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[1]~feeder_combout\ = ( \ps2keyboard|receiver:index[1]~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~0_combout\,
	combout => \ps2keyboard|receiver:index[1]~feeder_combout\);

-- Location: CLKCTRL_G7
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

-- Location: FF_X73_Y3_N44
\ps2keyboard|receiver:index[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|receiver:index[1]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[1]~q\);

-- Location: LABCELL_X73_Y2_N54
\ps2keyboard|receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[4]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ & ( (((!\ps2_dat~input_o\) # (!\ps2keyboard|receiver:index[1]~q\)) # (\ps2keyboard|receiver:index[3]~q\)) # 
-- (\ps2keyboard|receiver:index[0]~q\) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[4]~q\ & ( (!\ps2keyboard|receiver:index[0]~q\ & 
-- (!\ps2keyboard|receiver:index[3]~q\ & (!\ps2_dat~input_o\ & !\ps2keyboard|receiver:index[1]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000011111111111111111111111111110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|receiver:index[4]~0_combout\);

-- Location: FF_X73_Y2_N35
\ps2keyboard|receiver:index[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[4]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[4]~q\);

-- Location: LABCELL_X73_Y2_N0
\ps2keyboard|receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[3]~0_combout\ = ( \ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[3]~q\ & 
-- (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[2]~q\)) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[1]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( 
-- !\ps2keyboard|receiver:index[1]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & ((!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[4]~q\)) # (\ps2keyboard|receiver:index[2]~q\ & 
-- ((\ps2keyboard|receiver:index[3]~q\))))) # (\ps2keyboard|receiver:index[0]~q\ & (((\ps2keyboard|receiver:index[3]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000011110111000000001111111100000000111101110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[3]~0_combout\);

-- Location: FF_X73_Y2_N11
\ps2keyboard|receiver:index[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[3]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[3]~q\);

-- Location: LABCELL_X73_Y2_N6
\ps2keyboard|receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[0]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|receiver:index[3]~q\ & (\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[0]~q\ 
-- & ((!\ps2keyboard|receiver:index[4]~q\) # ((!\ps2keyboard|receiver:index[3]~q\ & !\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[0]~q\ $ 
-- (((!\ps2keyboard|receiver:index[3]~q\) # (!\ps2keyboard|receiver:index[4]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[2]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|receiver:index[3]~q\ & 
-- (\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[0]~q\ & ((!\ps2keyboard|receiver:index[4]~q\) # ((!\ps2keyboard|receiver:index[3]~q\ & !\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( 
-- !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[3]~q\ & (((!\ps2keyboard|receiver:index[4]~q\ & !\ps2keyboard|receiver:index[1]~q\)) # (\ps2keyboard|receiver:index[0]~q\))) # (\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[0]~q\ $ 
-- ((!\ps2keyboard|receiver:index[4]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101011001010110010101100101001001010110010101100101011001010010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[0]~0_combout\);

-- Location: FF_X73_Y2_N29
\ps2keyboard|receiver:index[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[0]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[0]~q\);

-- Location: LABCELL_X73_Y2_N24
\ps2keyboard|receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[2]~0_combout\ = ( \ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[2]~q\ & (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[3]~q\)) # 
-- (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[2]~q\ $ ((((!\ps2keyboard|receiver:index[4]~q\) # (!\ps2keyboard|receiver:index[3]~q\)) # 
-- (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[1]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[2]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[1]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & 
-- ((!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[4]~q\ $ (\ps2keyboard|receiver:index[3]~q\))) # (\ps2keyboard|receiver:index[2]~q\ & ((!\ps2keyboard|receiver:index[4]~q\) # (!\ps2keyboard|receiver:index[3]~q\))))) # 
-- (\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|receiver:index[2]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100111001001100110011001100110011001110010011000100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[2]~0_combout\);

-- Location: FF_X73_Y2_N59
\ps2keyboard|receiver:index[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[2]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[2]~q\);

-- Location: LABCELL_X73_Y2_N45
\ps2keyboard|rxbuf[7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~0_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[3]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|rxbuf[7]~0_combout\);

-- Location: LABCELL_X75_Y3_N57
\ps2keyboard|rxbuf[2]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[2]~4_combout\ = ( \ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(2) ) ) ) # ( !\ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver:index[2]~q\ & 
-- (\ps2keyboard|receiver:index[0]~q\ & \ps2keyboard|rxbuf[7]~0_combout\))) # (\ps2keyboard|rxbuf\(2)) ) ) ) # ( \ps2keyboard|receiver:index[1]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(2) ) ) ) # ( !\ps2keyboard|receiver:index[1]~q\ & ( 
-- !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(2) & ((!\ps2keyboard|receiver:index[2]~q\) # ((!\ps2keyboard|receiver:index[0]~q\) # (!\ps2keyboard|rxbuf[7]~0_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001110000011110000111100001111000111110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(2),
	datad => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datae => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[2]~4_combout\);

-- Location: FF_X75_Y3_N44
\ps2keyboard|rxbuf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[2]~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(2));

-- Location: LABCELL_X73_Y2_N30
\ps2keyboard|scan_code[7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[7]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & (\ps2keyboard|receiver:index[4]~q\ & \ps2keyboard|receiver:index[1]~q\))) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|scan_code[7]~0_combout\);

-- Location: FF_X74_Y3_N47
\ps2keyboard|scan_code[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(2),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(2));

-- Location: LABCELL_X75_Y3_N0
\ps2keyboard|rxbuf[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[5]~5_combout\ = ( \ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2_dat~input_o\ & ( ((!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & \ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|rxbuf\(5)) ) ) ) # ( 
-- !\ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( \ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(5) & (((!\ps2keyboard|receiver:index[1]~q\) # 
-- (\ps2keyboard|receiver:index[0]~q\)) # (\ps2keyboard|receiver:index[2]~q\))) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(5) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000011100001111000011110000111110001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(5),
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[5]~5_combout\);

-- Location: FF_X75_Y3_N50
\ps2keyboard|rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[5]~5_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(5));

-- Location: LABCELL_X73_Y3_N9
\ps2keyboard|scan_code[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[5]~feeder_combout\ = ( \ps2keyboard|rxbuf\(5) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf\(5),
	combout => \ps2keyboard|scan_code[5]~feeder_combout\);

-- Location: FF_X73_Y3_N11
\ps2keyboard|scan_code[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[5]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(5));

-- Location: LABCELL_X73_Y2_N36
\ps2keyboard|rxbuf[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[6]~6_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(6) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver:index[0]~q\ & 
-- (\ps2keyboard|rxbuf[7]~0_combout\ & !\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|rxbuf\(6)) ) ) ) # ( \ps2keyboard|receiver:index[2]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(6) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( 
-- !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(6) & ((!\ps2keyboard|receiver:index[0]~q\) # ((!\ps2keyboard|rxbuf[7]~0_combout\) # (\ps2keyboard|receiver:index[1]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111000001111000011110000111100011111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(6),
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[6]~6_combout\);

-- Location: FF_X73_Y2_N41
\ps2keyboard|rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[6]~6_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(6));

-- Location: FF_X74_Y2_N59
\ps2keyboard|scan_code[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(6),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(6));

-- Location: LABCELL_X74_Y2_N0
\Equal5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal5~0_combout\ = (\ps2keyboard|scan_code\(2) & (!\ps2keyboard|scan_code\(5) & !\ps2keyboard|scan_code\(6)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010000000000010001000000000001000100000000000100010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ps2keyboard|ALT_INV_scan_code\(5),
	datad => \ps2keyboard|ALT_INV_scan_code\(6),
	combout => \Equal5~0_combout\);

-- Location: LABCELL_X75_Y3_N27
\ps2keyboard|Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|Equal1~0_combout\);

-- Location: LABCELL_X75_Y3_N36
\ps2keyboard|rxbuf[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[1]~1_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(1) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|Equal1~0_combout\ & (((\ps2keyboard|rxbuf\(1))))) # (\ps2keyboard|Equal1~0_combout\ & 
-- ((!\ps2keyboard|rxbuf[7]~0_combout\ & ((\ps2keyboard|rxbuf\(1)))) # (\ps2keyboard|rxbuf[7]~0_combout\ & (\ps2_dat~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100011011000011110001101100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(1),
	datad => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|rxbuf[1]~1_combout\);

-- Location: FF_X74_Y3_N50
\ps2keyboard|rxbuf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[1]~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(1));

-- Location: FF_X75_Y3_N26
\ps2keyboard|scan_code[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(1),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(1));

-- Location: LABCELL_X75_Y3_N39
\ps2keyboard|rxbuf[0]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[0]~2_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|Equal1~0_combout\ & (((\ps2keyboard|rxbuf\(0))))) # (\ps2keyboard|Equal1~0_combout\ & ((!\ps2keyboard|rxbuf[7]~0_combout\ & ((\ps2keyboard|rxbuf\(0)))) # 
-- (\ps2keyboard|rxbuf[7]~0_combout\ & (\ps2_dat~input_o\)))) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(0) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000110110000111100011011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(0),
	datad => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|rxbuf[0]~2_combout\);

-- Location: LABCELL_X74_Y3_N39
\ps2keyboard|rxbuf[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[0]~feeder_combout\ = ( \ps2keyboard|rxbuf[0]~2_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf[0]~2_combout\,
	combout => \ps2keyboard|rxbuf[0]~feeder_combout\);

-- Location: FF_X74_Y3_N41
\ps2keyboard|rxbuf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|rxbuf[0]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(0));

-- Location: FF_X74_Y2_N29
\ps2keyboard|scan_code[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(0),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(0));

-- Location: LABCELL_X73_Y2_N18
\ps2keyboard|rxbuf[4]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[4]~3_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver:index[0]~q\ & 
-- (\ps2keyboard|rxbuf[7]~0_combout\ & \ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|rxbuf\(4)) ) ) ) # ( \ps2keyboard|receiver:index[2]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( 
-- !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(4) & ((!\ps2keyboard|receiver:index[0]~q\) # ((!\ps2keyboard|rxbuf[7]~0_combout\) # (!\ps2keyboard|receiver:index[1]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001110000011110000111100001111000111110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(4),
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[4]~3_combout\);

-- Location: FF_X74_Y3_N53
\ps2keyboard|rxbuf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[4]~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(4));

-- Location: LABCELL_X73_Y3_N48
\ps2keyboard|scan_code[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[4]~feeder_combout\ = ( \ps2keyboard|rxbuf\(4) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf\(4),
	combout => \ps2keyboard|scan_code[4]~feeder_combout\);

-- Location: FF_X73_Y3_N50
\ps2keyboard|scan_code[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[4]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(4));

-- Location: LABCELL_X75_Y3_N6
\ps2keyboard|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~0_combout\ = ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2keyboard|receiver:index[1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|Equal0~0_combout\);

-- Location: LABCELL_X75_Y3_N12
\ps2keyboard|rxbuf[7]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~7_combout\ = ( \ps2keyboard|rxbuf\(7) & ( ((!\ps2keyboard|Equal0~0_combout\) # ((!\ps2keyboard|rxbuf[7]~0_combout\) # (\ps2_dat~input_o\))) # (\ps2keyboard|receiver:index[2]~q\) ) ) # ( !\ps2keyboard|rxbuf\(7) & ( 
-- (!\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|Equal0~0_combout\ & (\ps2keyboard|rxbuf[7]~0_combout\ & \ps2_dat~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001011111101111111111111110111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datac => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datad => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(7),
	combout => \ps2keyboard|rxbuf[7]~7_combout\);

-- Location: LABCELL_X75_Y3_N30
\ps2keyboard|rxbuf[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~feeder_combout\ = ( \ps2keyboard|rxbuf[7]~7_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf[7]~7_combout\,
	combout => \ps2keyboard|rxbuf[7]~feeder_combout\);

-- Location: FF_X75_Y3_N32
\ps2keyboard|rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|rxbuf[7]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(7));

-- Location: LABCELL_X74_Y3_N42
\ps2keyboard|scan_code[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[7]~feeder_combout\ = ( \ps2keyboard|rxbuf\(7) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf\(7),
	combout => \ps2keyboard|scan_code[7]~feeder_combout\);

-- Location: FF_X74_Y3_N44
\ps2keyboard|scan_code[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[7]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(7));

-- Location: LABCELL_X75_Y3_N15
\ps2keyboard|rxbuf[3]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[3]~8_combout\ = ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|Equal0~0_combout\ & \ps2keyboard|rxbuf[7]~0_combout\))) # (\ps2keyboard|rxbuf\(3)) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(3) & 
-- ((!\ps2keyboard|receiver:index[2]~q\) # ((!\ps2keyboard|Equal0~0_combout\) # (!\ps2keyboard|rxbuf[7]~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001110000011110000111000001111000111110000111100011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(3),
	datad => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[3]~8_combout\);

-- Location: FF_X74_Y3_N38
\ps2keyboard|rxbuf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[3]~8_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(3));

-- Location: FF_X74_Y3_N5
\ps2keyboard|scan_code[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(3),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(3));

-- Location: LABCELL_X74_Y2_N24
\Equal6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~0_combout\ = ( !\ps2keyboard|scan_code\(6) & ( \ps2keyboard|scan_code\(3) & ( (\ps2keyboard|scan_code\(2) & (\ps2keyboard|scan_code\(4) & (!\ps2keyboard|scan_code\(7) & !\ps2keyboard|scan_code\(5)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ps2keyboard|ALT_INV_scan_code\(4),
	datac => \ps2keyboard|ALT_INV_scan_code\(7),
	datad => \ps2keyboard|ALT_INV_scan_code\(5),
	datae => \ps2keyboard|ALT_INV_scan_code\(6),
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \Equal6~0_combout\);

-- Location: MLABCELL_X72_Y2_N6
\Equal6~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~2_combout\ = ( \Equal6~0_combout\ & ( (\ps2keyboard|scan_code\(1) & !\ps2keyboard|scan_code\(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000100010001000100010001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(1),
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	dataf => \ALT_INV_Equal6~0_combout\,
	combout => \Equal6~2_combout\);

-- Location: LABCELL_X74_Y2_N6
\Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~0_combout\ = ( \ps2keyboard|scan_code\(6) & ( !\ps2keyboard|scan_code\(3) & ( (\ps2keyboard|scan_code\(2) & (!\ps2keyboard|scan_code\(4) & (!\ps2keyboard|scan_code\(7) & !\ps2keyboard|scan_code\(5)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ps2keyboard|ALT_INV_scan_code\(4),
	datac => \ps2keyboard|ALT_INV_scan_code\(7),
	datad => \ps2keyboard|ALT_INV_scan_code\(5),
	datae => \ps2keyboard|ALT_INV_scan_code\(6),
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \Equal4~0_combout\);

-- Location: LABCELL_X74_Y2_N15
\Equal6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~1_combout\ = ( \ps2keyboard|scan_code\(4) & ( (\ps2keyboard|scan_code\(2) & (!\ps2keyboard|scan_code\(6) & (\ps2keyboard|scan_code\(3) & !\ps2keyboard|scan_code\(7)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000000000000010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ps2keyboard|ALT_INV_scan_code\(6),
	datac => \ps2keyboard|ALT_INV_scan_code\(3),
	datad => \ps2keyboard|ALT_INV_scan_code\(7),
	dataf => \ps2keyboard|ALT_INV_scan_code\(4),
	combout => \Equal6~1_combout\);

-- Location: LABCELL_X74_Y2_N45
\SW_val~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~5_combout\ = ( \Equal6~1_combout\ & ( (!\ps2keyboard|scan_code\(0) & (!\ps2keyboard|scan_code\(5) $ (\ps2keyboard|scan_code\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010100101000000001010010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(5),
	datac => \ps2keyboard|ALT_INV_scan_code\(1),
	datad => \ps2keyboard|ALT_INV_scan_code\(0),
	dataf => \ALT_INV_Equal6~1_combout\,
	combout => \SW_val~5_combout\);

-- Location: LABCELL_X74_Y2_N36
\Equal7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal7~0_combout\ = ( \ps2keyboard|scan_code\(5) & ( (!\ps2keyboard|scan_code\(7) & (!\ps2keyboard|scan_code\(3) & !\ps2keyboard|scan_code\(6))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010001000000000001000100000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(7),
	datab => \ps2keyboard|ALT_INV_scan_code\(3),
	datad => \ps2keyboard|ALT_INV_scan_code\(6),
	dataf => \ps2keyboard|ALT_INV_scan_code\(5),
	combout => \Equal7~0_combout\);

-- Location: LABCELL_X73_Y3_N36
\SW_val~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~10_combout\ = ( \ps2keyboard|scan_code\(4) & ( \Equal7~0_combout\ & ( (!\SW_val~5_combout\ & ((!\ps2keyboard|scan_code\(2)) # ((!\ps2keyboard|scan_code\(1)) # (\ps2keyboard|scan_code\(0))))) ) ) ) # ( !\ps2keyboard|scan_code\(4) & ( 
-- \Equal7~0_combout\ & ( (!\ps2keyboard|scan_code\(1) & ((!\ps2keyboard|scan_code\(2) & (!\ps2keyboard|scan_code\(0) & !\SW_val~5_combout\)) # (\ps2keyboard|scan_code\(2) & (\ps2keyboard|scan_code\(0) & \SW_val~5_combout\)))) # (\ps2keyboard|scan_code\(1) & 
-- (((!\SW_val~5_combout\)))) ) ) ) # ( \ps2keyboard|scan_code\(4) & ( !\Equal7~0_combout\ & ( !\SW_val~5_combout\ ) ) ) # ( !\ps2keyboard|scan_code\(4) & ( !\Equal7~0_combout\ & ( !\SW_val~5_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000010001111000100001111101100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	datac => \ps2keyboard|ALT_INV_scan_code\(1),
	datad => \ALT_INV_SW_val~5_combout\,
	datae => \ps2keyboard|ALT_INV_scan_code\(4),
	dataf => \ALT_INV_Equal7~0_combout\,
	combout => \SW_val~10_combout\);

-- Location: LABCELL_X74_Y2_N39
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( \ps2keyboard|scan_code\(1) & ( (!\ps2keyboard|scan_code\(7) & (!\ps2keyboard|scan_code\(3) & (\ps2keyboard|scan_code\(4) & !\ps2keyboard|scan_code\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001000000000000000100000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(7),
	datab => \ps2keyboard|ALT_INV_scan_code\(3),
	datac => \ps2keyboard|ALT_INV_scan_code\(4),
	datad => \ps2keyboard|ALT_INV_scan_code\(0),
	dataf => \ps2keyboard|ALT_INV_scan_code\(1),
	combout => \Equal1~0_combout\);

-- Location: MLABCELL_X72_Y2_N33
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( \ps2keyboard|scan_code\(0) & ( !\ps2keyboard|scan_code\(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ps2keyboard|ALT_INV_scan_code\(0),
	combout => \Equal0~0_combout\);

-- Location: MLABCELL_X72_Y2_N48
\SW_val~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~11_combout\ = ( \Equal1~0_combout\ & ( \Equal0~0_combout\ & ( (!\Equal4~0_combout\ & (((!\Equal6~2_combout\ & \SW_val~10_combout\)) # (\Equal5~0_combout\))) ) ) ) # ( !\Equal1~0_combout\ & ( \Equal0~0_combout\ & ( (!\Equal6~2_combout\ & 
-- (!\Equal4~0_combout\ & \SW_val~10_combout\)) ) ) ) # ( \Equal1~0_combout\ & ( !\Equal0~0_combout\ & ( ((!\Equal6~2_combout\ & \SW_val~10_combout\)) # (\Equal5~0_combout\) ) ) ) # ( !\Equal1~0_combout\ & ( !\Equal0~0_combout\ & ( (!\Equal6~2_combout\ & 
-- \SW_val~10_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001100010101011101110100000000110000000101000011010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal5~0_combout\,
	datab => \ALT_INV_Equal6~2_combout\,
	datac => \ALT_INV_Equal4~0_combout\,
	datad => \ALT_INV_SW_val~10_combout\,
	datae => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \SW_val~11_combout\);

-- Location: LABCELL_X73_Y2_N51
\ps2keyboard|Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~1_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( (\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[3]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010000000100000001000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|Equal1~1_combout\);

-- Location: LABCELL_X73_Y2_N48
\ps2keyboard|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~1_combout\ = ( !\ps2keyboard|receiver:index[3]~q\ & ( (!\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[4]~q\ & !\ps2keyboard|receiver:index[0]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard|Equal0~1_combout\);

-- Location: LABCELL_X73_Y2_N42
\ps2keyboard|done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|done~0_combout\ = ( \ps2_dat~input_o\ & ( (!\ps2keyboard|Equal0~1_combout\ & (((\ps2keyboard|Equal1~1_combout\ & !\ps2keyboard|receiver:index[0]~q\)) # (\ps2keyboard|done~q\))) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|done~q\ & 
-- !\ps2keyboard|Equal0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000010100000101000001110000010100000111000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_done~q\,
	datab => \ps2keyboard|ALT_INV_Equal1~1_combout\,
	datac => \ps2keyboard|ALT_INV_Equal0~1_combout\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|done~0_combout\);

-- Location: FF_X73_Y2_N5
\ps2keyboard|done\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|done~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|done~q\);

-- Location: MLABCELL_X72_Y2_N54
\ps2keyboard|ready~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|ready~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	combout => \ps2keyboard|ready~feeder_combout\);

-- Location: FF_X66_Y2_N58
\KEYIN.DONE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \KEYIN.exam_code1~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEYIN.DONE~q\);

-- Location: LABCELL_X66_Y2_N54
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = ( \KEYIN.wait_for_ready~q\ & ( !\KEYIN.DONE~q\ ) ) # ( !\KEYIN.wait_for_ready~q\ & ( !\KEYIN.DONE~q\ & ( \ps2keyboard|ready~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_ready~q\,
	datae => \ALT_INV_KEYIN.wait_for_ready~q\,
	dataf => \ALT_INV_KEYIN.DONE~q\,
	combout => \Selector0~0_combout\);

-- Location: FF_X66_Y2_N55
\KEYIN.wait_for_ready\ : dffeas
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
	q => \KEYIN.wait_for_ready~q\);

-- Location: LABCELL_X66_Y2_N21
\Selector2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = ( \KEYIN.exam_code1~q\ & ( \ps2keyboard|ready~q\ & ( \ack~q\ ) ) ) # ( !\KEYIN.exam_code1~q\ & ( \ps2keyboard|ready~q\ & ( (\ack~q\) # (\KEYIN.wait_for_ready~q\) ) ) ) # ( \KEYIN.exam_code1~q\ & ( !\ps2keyboard|ready~q\ & ( 
-- (\KEYIN.wait_for_ready~q\ & \ack~q\) ) ) ) # ( !\KEYIN.exam_code1~q\ & ( !\ps2keyboard|ready~q\ & ( \KEYIN.wait_for_ready~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011000000110000001100111111001111110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_KEYIN.wait_for_ready~q\,
	datac => \ALT_INV_ack~q\,
	datae => \ALT_INV_KEYIN.exam_code1~q\,
	dataf => \ps2keyboard|ALT_INV_ready~q\,
	combout => \Selector2~0_combout\);

-- Location: FF_X65_Y2_N11
ack : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Selector2~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ack~q\);

-- Location: FF_X72_Y2_N55
\ps2keyboard|ready\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|done~q\,
	d => \ps2keyboard|ready~feeder_combout\,
	clrn => \ALT_INV_ack~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|ready~q\);

-- Location: LABCELL_X66_Y2_N27
\KEYIN~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \KEYIN~10_combout\ = ( !\KEYIN.wait_for_ready~q\ & ( \ps2keyboard|ready~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101000000000000000001010101010101010000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_ready~q\,
	datae => \ALT_INV_KEYIN.wait_for_ready~q\,
	combout => \KEYIN~10_combout\);

-- Location: FF_X66_Y2_N29
\KEYIN.exam_code1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \KEYIN~10_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEYIN.exam_code1~q\);

-- Location: LABCELL_X74_Y2_N48
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = (!\ps2keyboard|scan_code\(7) & (\ps2keyboard|scan_code\(3) & (\ps2keyboard|scan_code\(1) & \ps2keyboard|scan_code\(5))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001000000000000000100000000000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(7),
	datab => \ps2keyboard|ALT_INV_scan_code\(3),
	datac => \ps2keyboard|ALT_INV_scan_code\(1),
	datad => \ps2keyboard|ALT_INV_scan_code\(5),
	combout => \Equal2~0_combout\);

-- Location: LABCELL_X74_Y2_N33
\Equal2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = ( \Equal2~0_combout\ & ( (\ps2keyboard|scan_code\(0) & (!\ps2keyboard|scan_code\(4) & (\ps2keyboard|scan_code\(6) & !\ps2keyboard|scan_code\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000000000000010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(0),
	datab => \ps2keyboard|ALT_INV_scan_code\(4),
	datac => \ps2keyboard|ALT_INV_scan_code\(6),
	datad => \ps2keyboard|ALT_INV_scan_code\(2),
	dataf => \ALT_INV_Equal2~0_combout\,
	combout => \Equal2~1_combout\);

-- Location: LABCELL_X73_Y3_N33
\text_sel[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~1_combout\ = ( \ps2keyboard|scan_code\(4) & ( \Equal7~0_combout\ & ( (\ps2keyboard|scan_code\(1) & (!\ps2keyboard|scan_code\(0) & ((!\ps2keyboard|scan_code\(2)) # (\Equal4~0_combout\)))) ) ) ) # ( !\ps2keyboard|scan_code\(4) & ( 
-- \Equal7~0_combout\ & ( (\ps2keyboard|scan_code\(1) & ((!\ps2keyboard|scan_code\(0) & (\Equal4~0_combout\)) # (\ps2keyboard|scan_code\(0) & ((!\ps2keyboard|scan_code\(2)))))) ) ) ) # ( \ps2keyboard|scan_code\(4) & ( !\Equal7~0_combout\ & ( 
-- (\ps2keyboard|scan_code\(1) & (!\ps2keyboard|scan_code\(0) & \Equal4~0_combout\)) ) ) ) # ( !\ps2keyboard|scan_code\(4) & ( !\Equal7~0_combout\ & ( (\ps2keyboard|scan_code\(1) & (!\ps2keyboard|scan_code\(0) & \Equal4~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000100000001000000010000010101000001000100010000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(1),
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	datac => \ALT_INV_Equal4~0_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(2),
	datae => \ps2keyboard|ALT_INV_scan_code\(4),
	dataf => \ALT_INV_Equal7~0_combout\,
	combout => \text_sel[1]~1_combout\);

-- Location: LABCELL_X73_Y3_N24
\Equal18~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal18~0_combout\ = ( \Equal7~0_combout\ & ( (\ps2keyboard|scan_code\(2) & (!\ps2keyboard|scan_code\(0) & (!\ps2keyboard|scan_code\(1) & !\ps2keyboard|scan_code\(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000000000000000100000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	datac => \ps2keyboard|ALT_INV_scan_code\(1),
	datad => \ps2keyboard|ALT_INV_scan_code\(4),
	dataf => \ALT_INV_Equal7~0_combout\,
	combout => \Equal18~0_combout\);

-- Location: LABCELL_X73_Y3_N27
\Equal16~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal16~0_combout\ = ( !\ps2keyboard|scan_code\(1) & ( (!\ps2keyboard|scan_code\(2) & (\ps2keyboard|scan_code\(0) & (\Equal7~0_combout\ & !\ps2keyboard|scan_code\(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000000000000100000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	datac => \ALT_INV_Equal7~0_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(4),
	dataf => \ps2keyboard|ALT_INV_scan_code\(1),
	combout => \Equal16~0_combout\);

-- Location: LABCELL_X74_Y2_N12
\Equal19~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal19~0_combout\ = ( \Equal2~0_combout\ & ( (!\ps2keyboard|scan_code\(2) & (!\ps2keyboard|scan_code\(6) & (\ps2keyboard|scan_code\(0) & !\ps2keyboard|scan_code\(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001000000000000000100000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ps2keyboard|ALT_INV_scan_code\(6),
	datac => \ps2keyboard|ALT_INV_scan_code\(0),
	datad => \ps2keyboard|ALT_INV_scan_code\(4),
	dataf => \ALT_INV_Equal2~0_combout\,
	combout => \Equal19~0_combout\);

-- Location: LABCELL_X73_Y3_N12
\text_sel[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~2_combout\ = ( !\Equal16~0_combout\ & ( !\Equal19~0_combout\ & ( (!\text_sel[1]~1_combout\ & (!\SW_val~5_combout\ & !\Equal18~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_text_sel[1]~1_combout\,
	datab => \ALT_INV_SW_val~5_combout\,
	datac => \ALT_INV_Equal18~0_combout\,
	datae => \ALT_INV_Equal16~0_combout\,
	dataf => \ALT_INV_Equal19~0_combout\,
	combout => \text_sel[1]~2_combout\);

-- Location: LABCELL_X74_Y2_N54
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( \ps2keyboard|scan_code\(6) & ( !\ps2keyboard|scan_code\(3) & ( (\ps2keyboard|scan_code\(2) & (\ps2keyboard|scan_code\(4) & (!\ps2keyboard|scan_code\(7) & \ps2keyboard|scan_code\(5)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000001000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ps2keyboard|ALT_INV_scan_code\(4),
	datac => \ps2keyboard|ALT_INV_scan_code\(7),
	datad => \ps2keyboard|ALT_INV_scan_code\(5),
	datae => \ps2keyboard|ALT_INV_scan_code\(6),
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \Equal0~1_combout\);

-- Location: LABCELL_X74_Y2_N30
\Equal3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~0_combout\ = ( !\ps2keyboard|scan_code\(1) & ( (!\ps2keyboard|scan_code\(0) & \Equal0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010000000001010101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(0),
	datad => \ALT_INV_Equal0~1_combout\,
	dataf => \ps2keyboard|ALT_INV_scan_code\(1),
	combout => \Equal3~0_combout\);

-- Location: MLABCELL_X72_Y2_N9
\Equal10~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal10~0_combout\ = ( \Equal7~0_combout\ & ( (\ps2keyboard|scan_code\(1) & (!\ps2keyboard|scan_code\(0) & (\ps2keyboard|scan_code\(4) & \ps2keyboard|scan_code\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001000000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(1),
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	datac => \ps2keyboard|ALT_INV_scan_code\(4),
	datad => \ps2keyboard|ALT_INV_scan_code\(2),
	dataf => \ALT_INV_Equal7~0_combout\,
	combout => \Equal10~0_combout\);

-- Location: LABCELL_X77_Y2_N15
\Equal11~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal11~0_combout\ = ( \Equal6~1_combout\ & ( (\Equal0~0_combout\ & \ps2keyboard|scan_code\(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000101000001010000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datac => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ALT_INV_Equal6~1_combout\,
	combout => \Equal11~0_combout\);

-- Location: LABCELL_X74_Y2_N51
\Equal9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal9~0_combout\ = ( !\ps2keyboard|scan_code\(0) & ( (!\ps2keyboard|scan_code\(7) & (\ps2keyboard|scan_code\(3) & (!\ps2keyboard|scan_code\(6) & \ps2keyboard|scan_code\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100000000000000010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(7),
	datab => \ps2keyboard|ALT_INV_scan_code\(3),
	datac => \ps2keyboard|ALT_INV_scan_code\(6),
	datad => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ps2keyboard|ALT_INV_scan_code\(0),
	combout => \Equal9~0_combout\);

-- Location: MLABCELL_X72_Y2_N24
\SW_val~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~2_combout\ = ( \ps2keyboard|scan_code\(2) & ( \Equal0~0_combout\ & ( (!\ps2keyboard|scan_code\(4) & (((\ps2keyboard|scan_code\(5) & \Equal9~0_combout\)) # (\Equal7~0_combout\))) ) ) ) # ( \ps2keyboard|scan_code\(2) & ( !\Equal0~0_combout\ & ( 
-- (\ps2keyboard|scan_code\(5) & (!\ps2keyboard|scan_code\(4) & \Equal9~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000100010000000000000000000000110001001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(5),
	datab => \ps2keyboard|ALT_INV_scan_code\(4),
	datac => \ALT_INV_Equal7~0_combout\,
	datad => \ALT_INV_Equal9~0_combout\,
	datae => \ps2keyboard|ALT_INV_scan_code\(2),
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \SW_val~2_combout\);

-- Location: MLABCELL_X72_Y2_N42
\SW_val~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~3_combout\ = ( \ps2keyboard|scan_code\(1) & ( \Equal6~0_combout\ & ( !\ps2keyboard|scan_code\(0) ) ) ) # ( \ps2keyboard|scan_code\(1) & ( !\Equal6~0_combout\ & ( (\Equal7~0_combout\ & (!\ps2keyboard|scan_code\(0) & (\ps2keyboard|scan_code\(2) & 
-- !\ps2keyboard|scan_code\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001000000000000000000000000001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal7~0_combout\,
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	datac => \ps2keyboard|ALT_INV_scan_code\(2),
	datad => \ps2keyboard|ALT_INV_scan_code\(4),
	datae => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ALT_INV_Equal6~0_combout\,
	combout => \SW_val~3_combout\);

-- Location: MLABCELL_X72_Y2_N30
\SW_val~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~1_combout\ = ( \Equal0~0_combout\ & ( ((\Equal1~0_combout\ & \Equal5~0_combout\)) # (\Equal4~0_combout\) ) ) # ( !\Equal0~0_combout\ & ( (\Equal1~0_combout\ & \Equal5~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001101010111010101110101011101010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal4~0_combout\,
	datab => \ALT_INV_Equal1~0_combout\,
	datac => \ALT_INV_Equal5~0_combout\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \SW_val~1_combout\);

-- Location: LABCELL_X71_Y2_N27
\SW_val~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~4_combout\ = ( !\SW_val~3_combout\ & ( !\SW_val~1_combout\ & ( (!\Equal10~0_combout\ & (!\Equal11~0_combout\ & !\SW_val~2_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal10~0_combout\,
	datab => \ALT_INV_Equal11~0_combout\,
	datac => \ALT_INV_SW_val~2_combout\,
	datae => \ALT_INV_SW_val~3_combout\,
	dataf => \ALT_INV_SW_val~1_combout\,
	combout => \SW_val~4_combout\);

-- Location: LABCELL_X74_Y2_N18
\Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = (\ps2keyboard|scan_code\(5) & (!\ps2keyboard|scan_code\(2) & \ps2keyboard|scan_code\(6)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110000000000000011000000000000001100000000000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_scan_code\(5),
	datac => \ps2keyboard|ALT_INV_scan_code\(2),
	datad => \ps2keyboard|ALT_INV_scan_code\(6),
	combout => \Equal1~1_combout\);

-- Location: LABCELL_X66_Y2_N51
\direction~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~0_combout\ = ( \Equal1~1_combout\ & ( \Equal0~1_combout\ & ( (\Equal1~0_combout\) # (\Equal0~0_combout\) ) ) ) # ( !\Equal1~1_combout\ & ( \Equal0~1_combout\ & ( \Equal0~0_combout\ ) ) ) # ( \Equal1~1_combout\ & ( !\Equal0~1_combout\ & ( 
-- \Equal1~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111101010101010101010101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datac => \ALT_INV_Equal1~0_combout\,
	datae => \ALT_INV_Equal1~1_combout\,
	dataf => \ALT_INV_Equal0~1_combout\,
	combout => \direction~0_combout\);

-- Location: LABCELL_X66_Y2_N30
\SW_val[0]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~9_combout\ = ( \SW_val~4_combout\ & ( !\direction~0_combout\ & ( (\KEYIN.exam_code1~q\ & (!\Equal2~1_combout\ & (!\text_sel[1]~2_combout\ & !\Equal3~0_combout\))) ) ) ) # ( !\SW_val~4_combout\ & ( !\direction~0_combout\ & ( 
-- (\KEYIN.exam_code1~q\ & (!\Equal2~1_combout\ & !\Equal3~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010000000000010000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEYIN.exam_code1~q\,
	datab => \ALT_INV_Equal2~1_combout\,
	datac => \ALT_INV_text_sel[1]~2_combout\,
	datad => \ALT_INV_Equal3~0_combout\,
	datae => \ALT_INV_SW_val~4_combout\,
	dataf => \ALT_INV_direction~0_combout\,
	combout => \SW_val[0]~9_combout\);

-- Location: FF_X65_Y2_N41
\SW_val[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~11_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \SW_val[0]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(0));

-- Location: LABCELL_X74_Y2_N3
\SW_val~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~7_combout\ = ( \Equal7~0_combout\ & ( (!\ps2keyboard|scan_code\(2) & (!\ps2keyboard|scan_code\(4) & \ps2keyboard|scan_code\(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000101000000000000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datac => \ps2keyboard|ALT_INV_scan_code\(4),
	datad => \ps2keyboard|ALT_INV_scan_code\(0),
	dataf => \ALT_INV_Equal7~0_combout\,
	combout => \SW_val~7_combout\);

-- Location: LABCELL_X74_Y2_N21
\SW_val~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~6_combout\ = ( \Equal6~1_combout\ & ( (\ps2keyboard|scan_code\(1) & (!\ps2keyboard|scan_code\(0) & ((\Equal4~0_combout\) # (\ps2keyboard|scan_code\(5))))) ) ) # ( !\Equal6~1_combout\ & ( (\ps2keyboard|scan_code\(1) & (\Equal4~0_combout\ & 
-- !\ps2keyboard|scan_code\(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000000000001010000000000010101000000000001010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(1),
	datab => \ps2keyboard|ALT_INV_scan_code\(5),
	datac => \ALT_INV_Equal4~0_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(0),
	dataf => \ALT_INV_Equal6~1_combout\,
	combout => \SW_val~6_combout\);

-- Location: MLABCELL_X72_Y2_N57
\SW_val~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~8_combout\ = ( \SW_val~6_combout\ & ( (!\SW_val~1_combout\ & \Equal6~2_combout\) ) ) # ( !\SW_val~6_combout\ & ( (!\SW_val~1_combout\ & (((!\SW_val~2_combout\ & !\SW_val~7_combout\)) # (\Equal6~2_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000110000001100100011000000110000001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val~2_combout\,
	datab => \ALT_INV_SW_val~1_combout\,
	datac => \ALT_INV_Equal6~2_combout\,
	datad => \ALT_INV_SW_val~7_combout\,
	dataf => \ALT_INV_SW_val~6_combout\,
	combout => \SW_val~8_combout\);

-- Location: FF_X65_Y2_N59
\SW_val[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~8_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \SW_val[0]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(1));

-- Location: LABCELL_X74_Y2_N42
\SW_val~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~12_combout\ = ( \Equal4~0_combout\ & ( (!\ps2keyboard|scan_code\(0) & (((!\ps2keyboard|scan_code\(5) & \Equal6~1_combout\)) # (\ps2keyboard|scan_code\(1)))) ) ) # ( !\Equal4~0_combout\ & ( (\Equal6~1_combout\ & (!\ps2keyboard|scan_code\(0) & 
-- (!\ps2keyboard|scan_code\(5) $ (\ps2keyboard|scan_code\(1))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000010000001000000001000000100000111100000010000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(5),
	datab => \ALT_INV_Equal6~1_combout\,
	datac => \ps2keyboard|ALT_INV_scan_code\(0),
	datad => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ALT_INV_Equal4~0_combout\,
	combout => \SW_val~12_combout\);

-- Location: MLABCELL_X72_Y2_N36
\Equal15~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal15~0_combout\ = ( !\ps2keyboard|scan_code\(0) & ( (\Equal7~0_combout\ & (!\ps2keyboard|scan_code\(2) & \ps2keyboard|scan_code\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000100000001000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal7~0_combout\,
	datab => \ps2keyboard|ALT_INV_scan_code\(2),
	datac => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ps2keyboard|ALT_INV_scan_code\(0),
	combout => \Equal15~0_combout\);

-- Location: MLABCELL_X72_Y2_N18
\SW_val~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~13_combout\ = ( \ps2keyboard|scan_code\(4) & ( !\SW_val~3_combout\ & ( (!\SW_val~12_combout\ & (!\SW_val~1_combout\ & !\Equal15~0_combout\)) ) ) ) # ( !\ps2keyboard|scan_code\(4) & ( !\SW_val~3_combout\ & ( (!\SW_val~12_combout\ & 
-- !\SW_val~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010001000100000001000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val~12_combout\,
	datab => \ALT_INV_SW_val~1_combout\,
	datac => \ALT_INV_Equal15~0_combout\,
	datae => \ps2keyboard|ALT_INV_scan_code\(4),
	dataf => \ALT_INV_SW_val~3_combout\,
	combout => \SW_val~13_combout\);

-- Location: FF_X65_Y2_N38
\SW_val[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~13_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \SW_val[0]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(2));

-- Location: FF_X65_Y2_N26
\SW_val[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \SW_val[0]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SW_val[3]~DUPLICATE_q\);

-- Location: MLABCELL_X65_Y2_N21
\Div0|auto_generated|divider|divider|sel[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|sel\(2) = ( \SW_val[3]~DUPLICATE_q\ ) # ( !\SW_val[3]~DUPLICATE_q\ & ( (SW_val(0) & (SW_val(1) & SW_val(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000001111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(1),
	datad => ALT_INV_SW_val(2),
	dataf => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	combout => \Div0|auto_generated|divider|divider|sel\(2));

-- Location: MLABCELL_X65_Y2_N36
\Add0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~2_combout\ = ( SW_val(0) & ( !SW_val(1) $ (!SW_val(2)) ) ) # ( !SW_val(0) & ( SW_val(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100110011110011000011001111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(1),
	datad => ALT_INV_SW_val(2),
	dataf => ALT_INV_SW_val(0),
	combout => \Add0~2_combout\);

-- Location: MLABCELL_X65_Y2_N0
\Div0|auto_generated|divider|divider|op_2~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_2~9_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_2~10\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_2~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_2~10\);

-- Location: MLABCELL_X65_Y2_N3
\Div0|auto_generated|divider|divider|op_2~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_2~5_sumout\ = SUM(( (((\Div0|auto_generated|divider|divider|sel\(2)) # (SW_val(1))) # (SW_val(0))) # (SW_val(2)) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_2~10\ ))
-- \Div0|auto_generated|divider|divider|op_2~6\ = CARRY(( (((\Div0|auto_generated|divider|divider|sel\(2)) # (SW_val(1))) # (SW_val(0))) # (SW_val(2)) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_2~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001111000011110000000000000000000111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	cin => \Div0|auto_generated|divider|divider|op_2~10\,
	sumout => \Div0|auto_generated|divider|divider|op_2~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_2~6\);

-- Location: MLABCELL_X65_Y2_N6
\Div0|auto_generated|divider|divider|op_2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_2~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_2~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_2~6\,
	sumout => \Div0|auto_generated|divider|divider|op_2~1_sumout\);

-- Location: MLABCELL_X65_Y2_N15
\Div0|auto_generated|divider|divider|selnose[26]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|selnose\(26) = ( \Div0|auto_generated|divider|divider|op_2~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( (\Add0~2_combout\) # (\Div0|auto_generated|divider|divider|sel\(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111111111010101011111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datad => \ALT_INV_Add0~2_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_2~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|selnose\(26));

-- Location: LABCELL_X63_Y6_N30
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( \display_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add1~22\ = CARRY(( \display_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[0]~q\,
	cin => GND,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: MLABCELL_X65_Y2_N45
\Add0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = ( \SW_val[3]~DUPLICATE_q\ & ( (SW_val(0) & (SW_val(1) & SW_val(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000110000000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(1),
	datad => ALT_INV_SW_val(2),
	dataf => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	combout => \Add0~0_combout\);

-- Location: MLABCELL_X65_Y2_N27
\Div0|auto_generated|divider|divider|StageOut[7]~56\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ = ( \Div0|auto_generated|divider|divider|op_2~5_sumout\ & ( \Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( (((\SW_val[3]~DUPLICATE_q\) # (SW_val(0))) # (SW_val(1))) # (SW_val(2)) ) ) ) 
-- # ( !\Div0|auto_generated|divider|divider|op_2~5_sumout\ & ( \Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( (((\SW_val[3]~DUPLICATE_q\) # (SW_val(0))) # (SW_val(1))) # (SW_val(2)) ) ) ) # ( \Div0|auto_generated|divider|divider|op_2~5_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_2~1_sumout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_2~5_sumout\ & ( !\Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( (((SW_val(1) & SW_val(0))) # (\SW_val[3]~DUPLICATE_q\)) # (SW_val(2)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101011111111111111111111111111101111111111111110111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(1),
	datac => ALT_INV_SW_val(0),
	datad => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_2~5_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_2~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[7]~56_combout\);

-- Location: LABCELL_X64_Y2_N0
\Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\ = SUM(( SW_val(0) ) + ( !VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\ = CARRY(( SW_val(0) ) + ( !VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\ = SHARE(VCC)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sharein => GND,
	sumout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\,
	shareout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\);

-- Location: LABCELL_X64_Y2_N3
\Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\ = SUM(( !SW_val(0) $ (!SW_val(1) $ (((!\Div0|auto_generated|divider|divider|op_2~9_sumout\) # (\Div0|auto_generated|divider|divider|selnose\(26))))) ) + ( 
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\ ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\ ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\ = CARRY(( !SW_val(0) $ (!SW_val(1) $ (((!\Div0|auto_generated|divider|divider|op_2~9_sumout\) # (\Div0|auto_generated|divider|divider|selnose\(26))))) ) + ( 
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\ ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\ ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\ = SHARE((\Div0|auto_generated|divider|divider|op_2~9_sumout\ & (!\Div0|auto_generated|divider|divider|selnose\(26) & (!SW_val(0) $ (SW_val(1))))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000010010000000000000000000000001001011010011001",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(1),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_2~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(26),
	cin => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\,
	sharein => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\,
	sumout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\,
	shareout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\);

-- Location: LABCELL_X64_Y2_N6
\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\ = SUM(( !SW_val(2) $ (!\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ $ (((!SW_val(1)) # (!SW_val(0))))) ) + ( 
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\ ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\ ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~6\ = CARRY(( !SW_val(2) $ (!\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ $ (((!SW_val(1)) # (!SW_val(0))))) ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\ 
-- ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\ ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~7\ = SHARE((\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ & (!SW_val(2) $ (((SW_val(1) & SW_val(0)))))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001010100100000000000000001010100101010110",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(1),
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~56_combout\,
	cin => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\,
	sharein => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\,
	sumout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~6\,
	shareout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~7\);

-- Location: LABCELL_X64_Y2_N9
\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ = SUM(( VCC ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~7\ ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~6\,
	sharein => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~7\,
	sumout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\);

-- Location: LABCELL_X64_Y2_N57
\Div0|auto_generated|divider|divider|selnose[52]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|selnose\(52) = ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( \Div0|auto_generated|divider|divider|sel\(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|selnose\(52));

-- Location: MLABCELL_X65_Y2_N18
\Add0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~3_combout\ = ( SW_val(2) & ( (SW_val(0) & SW_val(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000001100110000000000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => ALT_INV_SW_val(2),
	combout => \Add0~3_combout\);

-- Location: MLABCELL_X65_Y2_N12
\Div0|auto_generated|divider|divider|StageOut[6]~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[6]~61_combout\ = ( !\Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|sel\(2) & (!\Add0~2_combout\ & \Div0|auto_generated|divider|divider|op_2~9_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010001000000000001000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datab => \ALT_INV_Add0~2_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_2~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_2~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[6]~61_combout\);

-- Location: MLABCELL_X65_Y2_N57
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_combout\ = ( SW_val(0) & ( !SW_val(1) ) ) # ( !SW_val(0) & ( SW_val(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(1),
	dataf => ALT_INV_SW_val(0),
	combout => \Add0~1_combout\);

-- Location: LABCELL_X64_Y2_N36
\Div0|auto_generated|divider|divider|op_19~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~22_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_19~22_cout\);

-- Location: LABCELL_X64_Y2_N39
\Div0|auto_generated|divider|divider|op_19~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~17_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_19~22_cout\ ))
-- \Div0|auto_generated|divider|divider|op_19~18\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_19~22_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_19~22_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_19~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~18\);

-- Location: LABCELL_X64_Y2_N42
\Div0|auto_generated|divider|divider|op_19~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~13_sumout\ = SUM(( ((\Div0|auto_generated|divider|divider|sel\(2)) # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\)) # 
-- (\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\) ) + ( !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_19~18\ ))
-- \Div0|auto_generated|divider|divider|op_19~14\ = CARRY(( ((\Div0|auto_generated|divider|divider|sel\(2)) # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\)) # 
-- (\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\) ) + ( !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_19~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[0]~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	dataf => \ALT_INV_Add0~1_combout\,
	cin => \Div0|auto_generated|divider|divider|op_19~18\,
	sumout => \Div0|auto_generated|divider|divider|op_19~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~14\);

-- Location: LABCELL_X64_Y2_N45
\Div0|auto_generated|divider|divider|op_19~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ((!\Div0|auto_generated|divider|divider|sel\(2) & 
-- (\Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\)) # (\Div0|auto_generated|divider|divider|sel\(2) & ((\Div0|auto_generated|divider|divider|StageOut[6]~61_combout\))))) # 
-- (\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & (((\Div0|auto_generated|divider|divider|StageOut[6]~61_combout\)))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_19~14\ ))
-- \Div0|auto_generated|divider|divider|op_19~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ((!\Div0|auto_generated|divider|divider|sel\(2) & (\Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\)) 
-- # (\Div0|auto_generated|divider|divider|sel\(2) & ((\Div0|auto_generated|divider|divider|StageOut[6]~61_combout\))))) # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[6]~61_combout\)))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_19~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000100011100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[1]~9_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[6]~61_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_19~14\,
	sumout => \Div0|auto_generated|divider|divider|op_19~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~10\);

-- Location: LABCELL_X64_Y2_N48
\Div0|auto_generated|divider|divider|op_19~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~5_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|selnose\(52) & ((\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(52) & 
-- (\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\)) ) + ( !\SW_val[3]~DUPLICATE_q\ $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_19~10\ ))
-- \Div0|auto_generated|divider|divider|op_19~6\ = CARRY(( (!\Div0|auto_generated|divider|divider|selnose\(52) & ((\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(52) & 
-- (\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\)) ) + ( !\SW_val[3]~DUPLICATE_q\ $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_19~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~56_combout\,
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(52),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[2]~5_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_19~10\,
	sumout => \Div0|auto_generated|divider|divider|op_19~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~6\);

-- Location: LABCELL_X64_Y2_N51
\Div0|auto_generated|divider|divider|op_19~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_19~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_19~6\,
	sumout => \Div0|auto_generated|divider|divider|op_19~1_sumout\);

-- Location: LABCELL_X64_Y2_N54
\Div0|auto_generated|divider|divider|selnose[78]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|selnose\(78) = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \Add0~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add0~0_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|selnose\(78));

-- Location: MLABCELL_X65_Y2_N33
\Div0|auto_generated|divider|divider|StageOut[14]~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[14]~57_combout\ = ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ ) ) # ( 
-- !\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|sel\(2) & ((\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\))) # (\Div0|auto_generated|divider|divider|sel\(2) & 
-- (\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010111110101000001011111010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~56_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[2]~5_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[14]~57_combout\);

-- Location: MLABCELL_X65_Y2_N54
\Div0|auto_generated|divider|divider|StageOut[13]~62\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[13]~62_combout\ = ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[6]~61_combout\ ) ) # ( 
-- !\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|sel\(2) & (\Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\)) # (\Div0|auto_generated|divider|divider|sel\(2) & 
-- ((\Div0|auto_generated|divider|divider|StageOut[6]~61_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000111111001100000011111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[1]~9_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[6]~61_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[13]~62_combout\);

-- Location: MLABCELL_X65_Y2_N39
\Div0|auto_generated|divider|divider|StageOut[12]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(12) = ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( 
-- (\Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\) # (\Div0|auto_generated|divider|divider|sel\(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101011111010111110101111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[0]~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(12));

-- Location: LABCELL_X64_Y2_N12
\Div0|auto_generated|divider|divider|op_20~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~26_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_20~26_cout\);

-- Location: LABCELL_X64_Y2_N15
\Div0|auto_generated|divider|divider|op_20~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~17_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_20~26_cout\ ))
-- \Div0|auto_generated|divider|divider|op_20~18\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_20~26_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_20~26_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_20~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~18\);

-- Location: LABCELL_X64_Y2_N18
\Div0|auto_generated|divider|divider|op_20~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~21_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( ((\Div0|auto_generated|divider|divider|op_19~17_sumout\) # (\Add0~0_combout\)) # (\Div0|auto_generated|divider|divider|op_19~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_20~18\ ))
-- \Div0|auto_generated|divider|divider|op_20~22\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( ((\Div0|auto_generated|divider|divider|op_19~17_sumout\) # (\Add0~0_combout\)) # (\Div0|auto_generated|divider|divider|op_19~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_20~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000100010000000000000000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	datab => \ALT_INV_Add0~0_combout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~17_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_20~18\,
	sumout => \Div0|auto_generated|divider|divider|op_20~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~22\);

-- Location: LABCELL_X64_Y2_N21
\Div0|auto_generated|divider|divider|op_20~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ((!\Add0~0_combout\ & (\Div0|auto_generated|divider|divider|op_19~13_sumout\)) # (\Add0~0_combout\ & 
-- ((\Div0|auto_generated|divider|divider|StageOut\(12)))))) # (\Div0|auto_generated|divider|divider|op_19~1_sumout\ & (((\Div0|auto_generated|divider|divider|StageOut\(12))))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_20~22\ ))
-- \Div0|auto_generated|divider|divider|op_20~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ((!\Add0~0_combout\ & (\Div0|auto_generated|divider|divider|op_19~13_sumout\)) # (\Add0~0_combout\ & 
-- ((\Div0|auto_generated|divider|divider|StageOut\(12)))))) # (\Div0|auto_generated|divider|divider|op_19~1_sumout\ & (((\Div0|auto_generated|divider|divider|StageOut\(12))))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_20~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000100001111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	datab => \ALT_INV_Add0~0_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_19~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(12),
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_20~22\,
	sumout => \Div0|auto_generated|divider|divider|op_20~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~14\);

-- Location: LABCELL_X64_Y2_N24
\Div0|auto_generated|divider|divider|op_20~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|selnose\(78) & ((\Div0|auto_generated|divider|divider|op_19~9_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(78) & 
-- (\Div0|auto_generated|divider|divider|StageOut[13]~62_combout\)) ) + ( !\SW_val[3]~DUPLICATE_q\ $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_20~14\ ))
-- \Div0|auto_generated|divider|divider|op_20~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|selnose\(78) & ((\Div0|auto_generated|divider|divider|op_19~9_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(78) & 
-- (\Div0|auto_generated|divider|divider|StageOut[13]~62_combout\)) ) + ( !\SW_val[3]~DUPLICATE_q\ $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_20~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(78),
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[13]~62_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~9_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_20~14\,
	sumout => \Div0|auto_generated|divider|divider|op_20~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~10\);

-- Location: LABCELL_X64_Y2_N27
\Div0|auto_generated|divider|divider|op_20~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~5_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|selnose\(78) & ((\Div0|auto_generated|divider|divider|op_19~5_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(78) & 
-- (\Div0|auto_generated|divider|divider|StageOut[14]~57_combout\)) ) + ( (!\SW_val[3]~DUPLICATE_q\) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_20~10\ ))
-- \Div0|auto_generated|divider|divider|op_20~6\ = CARRY(( (!\Div0|auto_generated|divider|divider|selnose\(78) & ((\Div0|auto_generated|divider|divider|op_19~5_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(78) & 
-- (\Div0|auto_generated|divider|divider|StageOut[14]~57_combout\)) ) + ( (!\SW_val[3]~DUPLICATE_q\) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_20~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(78),
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[14]~57_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~5_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_20~10\,
	sumout => \Div0|auto_generated|divider|divider|op_20~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~6\);

-- Location: LABCELL_X64_Y2_N30
\Div0|auto_generated|divider|divider|op_20~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_20~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_20~6\,
	sumout => \Div0|auto_generated|divider|divider|op_20~1_sumout\);

-- Location: LABCELL_X63_Y2_N0
\Div0|auto_generated|divider|divider|StageOut[27]~60\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[27]~60_combout\ = ( \Div0|auto_generated|divider|divider|op_20~9_sumout\ & ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~9_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[27]~60_combout\);

-- Location: LABCELL_X63_Y2_N9
\Div0|auto_generated|divider|divider|StageOut[21]~58\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[21]~58_combout\ = ( \Div0|auto_generated|divider|divider|op_19~5_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_19~1_sumout\ & !\Add0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010101010000000001010101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	datad => \ALT_INV_Add0~0_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~5_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[21]~58_combout\);

-- Location: MLABCELL_X65_Y2_N42
\Div0|auto_generated|divider|divider|StageOut[21]~59\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[21]~59_combout\ = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[14]~57_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( 
-- (\Div0|auto_generated|divider|divider|StageOut[14]~57_combout\ & \Add0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[14]~57_combout\,
	datad => \ALT_INV_Add0~0_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[21]~59_combout\);

-- Location: LABCELL_X63_Y2_N6
\Div0|auto_generated|divider|divider|StageOut[20]~63\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[20]~63_combout\ = ( \Div0|auto_generated|divider|divider|op_19~9_sumout\ & ( ((!\Add0~0_combout\ & !\Div0|auto_generated|divider|divider|op_19~1_sumout\)) # 
-- (\Div0|auto_generated|divider|divider|StageOut[13]~62_combout\) ) ) # ( !\Div0|auto_generated|divider|divider|op_19~9_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[13]~62_combout\ & ((\Div0|auto_generated|divider|divider|op_19~1_sumout\) # 
-- (\Add0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000111111000000000011111111000000111111111100000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add0~0_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[13]~62_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~9_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[20]~63_combout\);

-- Location: MLABCELL_X65_Y2_N51
\Div0|auto_generated|divider|divider|StageOut[19]~66\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[19]~66_combout\ = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(12) ) ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( 
-- (!\Add0~0_combout\ & ((\Div0|auto_generated|divider|divider|op_19~13_sumout\))) # (\Add0~0_combout\ & (\Div0|auto_generated|divider|divider|StageOut\(12))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000111011101000100011101110101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(12),
	datab => \ALT_INV_Add0~0_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[19]~66_combout\);

-- Location: LABCELL_X64_Y3_N30
\Div0|auto_generated|divider|divider|StageOut[18]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(18) = ( \Div0|auto_generated|divider|divider|op_19~17_sumout\ & ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_19~17_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_19~1_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_19~17_sumout\ & ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_19~17_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \Add0~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add0~0_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_19~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(18));

-- Location: LABCELL_X64_Y3_N57
\Add0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~4_combout\ = ( SW_val(1) & ( SW_val(0) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => ALT_INV_SW_val(1),
	dataf => ALT_INV_SW_val(0),
	combout => \Add0~4_combout\);

-- Location: LABCELL_X63_Y2_N36
\Div0|auto_generated|divider|divider|op_21~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_21~30_cout\);

-- Location: LABCELL_X63_Y2_N39
\Div0|auto_generated|divider|divider|op_21~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~9_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_21~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_21~10\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_21~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_21~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_21~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_21~10\);

-- Location: LABCELL_X63_Y2_N42
\Div0|auto_generated|divider|divider|op_21~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_20~17_sumout\) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_21~10\ ))
-- \Div0|auto_generated|divider|divider|op_21~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_20~17_sumout\) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_21~10\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~17_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_21~10\,
	sumout => \Div0|auto_generated|divider|divider|op_21~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_21~22\);

-- Location: LABCELL_X63_Y2_N45
\Div0|auto_generated|divider|divider|op_21~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(18))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~22\ ))
-- \Div0|auto_generated|divider|divider|op_21~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(18))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(18),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_21~22\,
	sumout => \Div0|auto_generated|divider|divider|op_21~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_21~26\);

-- Location: LABCELL_X63_Y2_N48
\Div0|auto_generated|divider|divider|op_21~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[19]~66_combout\)) ) + ( !\SW_val[3]~DUPLICATE_q\ $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~26\ ))
-- \Div0|auto_generated|divider|divider|op_21~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[19]~66_combout\)) ) + ( !\SW_val[3]~DUPLICATE_q\ $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[19]~66_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~13_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_21~26\,
	sumout => \Div0|auto_generated|divider|divider|op_21~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_21~18\);

-- Location: LABCELL_X63_Y2_N51
\Div0|auto_generated|divider|divider|op_21~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[20]~63_combout\)) ) + ( (!\SW_val[3]~DUPLICATE_q\) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~18\ ))
-- \Div0|auto_generated|divider|divider|op_21~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[20]~63_combout\)) ) + ( (!\SW_val[3]~DUPLICATE_q\) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[20]~63_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~9_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_21~18\,
	sumout => \Div0|auto_generated|divider|divider|op_21~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_21~14\);

-- Location: LABCELL_X63_Y2_N54
\Div0|auto_generated|divider|divider|op_21~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & (\Div0|auto_generated|divider|divider|op_20~5_sumout\)) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[21]~59_combout\) # (\Div0|auto_generated|divider|divider|StageOut[21]~58_combout\)))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_21~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101001101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_20~5_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~58_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~59_combout\,
	cin => \Div0|auto_generated|divider|divider|op_21~14\,
	cout => \Div0|auto_generated|divider|divider|op_21~6_cout\);

-- Location: LABCELL_X63_Y2_N57
\Div0|auto_generated|divider|divider|op_21~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_21~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_21~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_21~1_sumout\);

-- Location: LABCELL_X63_Y2_N3
\Div0|auto_generated|divider|divider|StageOut[27]~64\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[27]~64_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[20]~63_combout\ & ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[20]~63_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[27]~64_combout\);

-- Location: FF_X65_Y2_N25
\SW_val[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \SW_val[0]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(3));

-- Location: MLABCELL_X65_Y2_N30
\Div0|auto_generated|divider|divider|StageOut[26]~67\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[26]~67_combout\ = ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[19]~66_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_20~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_20~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[19]~66_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[26]~67_combout\);

-- Location: LABCELL_X64_Y3_N3
\Div0|auto_generated|divider|divider|StageOut[25]~74\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[25]~74_combout\ = ( \Div0|auto_generated|divider|divider|op_20~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(18) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_20~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(18) ) ) ) # ( \Div0|auto_generated|divider|divider|op_20~21_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_20~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(18),
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_20~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[25]~74_combout\);

-- Location: MLABCELL_X59_Y2_N12
\Div0|auto_generated|divider|divider|StageOut[24]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(24) = ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_20~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(24));

-- Location: LABCELL_X63_Y2_N12
\Div0|auto_generated|divider|divider|op_22~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_22~30_cout\);

-- Location: LABCELL_X63_Y2_N15
\Div0|auto_generated|divider|divider|op_22~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~13_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_22~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_22~14\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_22~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_22~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_22~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~14\);

-- Location: LABCELL_X63_Y2_N18
\Div0|auto_generated|divider|divider|op_22~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~9_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_21~9_sumout\) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_22~14\ ))
-- \Div0|auto_generated|divider|divider|op_22~10\ = CARRY(( (\Div0|auto_generated|divider|divider|op_21~9_sumout\) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_22~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~9_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_22~14\,
	sumout => \Div0|auto_generated|divider|divider|op_22~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~10\);

-- Location: LABCELL_X63_Y2_N21
\Div0|auto_generated|divider|divider|op_22~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(24))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_22~10\ ))
-- \Div0|auto_generated|divider|divider|op_22~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(24))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_22~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(24),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_22~10\,
	sumout => \Div0|auto_generated|divider|divider|op_22~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~22\);

-- Location: LABCELL_X63_Y2_N24
\Div0|auto_generated|divider|divider|op_22~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[25]~74_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_22~22\ ))
-- \Div0|auto_generated|divider|divider|op_22~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[25]~74_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_22~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[25]~74_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~25_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_22~22\,
	sumout => \Div0|auto_generated|divider|divider|op_22~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~26\);

-- Location: LABCELL_X63_Y2_N27
\Div0|auto_generated|divider|divider|op_22~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[26]~67_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_22~26\ ))
-- \Div0|auto_generated|divider|divider|op_22~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[26]~67_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_22~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000101010100000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[26]~67_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~17_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_22~26\,
	sumout => \Div0|auto_generated|divider|divider|op_22~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~18\);

-- Location: LABCELL_X63_Y2_N30
\Div0|auto_generated|divider|divider|op_22~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_21~13_sumout\)))) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[27]~64_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[27]~60_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_22~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~60_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_21~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~64_combout\,
	cin => \Div0|auto_generated|divider|divider|op_22~18\,
	cout => \Div0|auto_generated|divider|divider|op_22~6_cout\);

-- Location: LABCELL_X63_Y2_N33
\Div0|auto_generated|divider|divider|op_22~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_22~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_22~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_22~1_sumout\);

-- Location: LABCELL_X62_Y2_N24
\Div0|auto_generated|divider|divider|StageOut[33]~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[33]~65_combout\ = ( !\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_21~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[33]~65_combout\);

-- Location: MLABCELL_X65_Y2_N48
\Div0|auto_generated|divider|divider|StageOut[33]~68\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[33]~68_combout\ = ( \Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[26]~67_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[26]~67_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[33]~68_combout\);

-- Location: LABCELL_X62_Y3_N3
\Div0|auto_generated|divider|divider|StageOut[32]~75\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[32]~75_combout\ = ( \Div0|auto_generated|divider|divider|op_21~25_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[25]~74_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_21~25_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[25]~74_combout\ & \Div0|auto_generated|divider|divider|op_21~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[25]~74_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~25_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[32]~75_combout\);

-- Location: MLABCELL_X59_Y2_N57
\Div0|auto_generated|divider|divider|StageOut[31]~70\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[31]~70_combout\ = ( \Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(24) ) ) # ( !\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_21~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(24),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[31]~70_combout\);

-- Location: LABCELL_X66_Y2_N3
\Div0|auto_generated|divider|divider|StageOut[30]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(30) = ( \Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_21~9_sumout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_21~9_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_21~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~9_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(30));

-- Location: LABCELL_X62_Y2_N0
\Div0|auto_generated|divider|divider|op_23~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~17_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_23~18\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_23~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~18\);

-- Location: LABCELL_X62_Y2_N3
\Div0|auto_generated|divider|divider|op_23~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~13_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_22~13_sumout\) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_23~18\ ))
-- \Div0|auto_generated|divider|divider|op_23~14\ = CARRY(( (\Div0|auto_generated|divider|divider|op_22~13_sumout\) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( \Div0|auto_generated|divider|divider|op_23~18\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001111000011110000000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datab => ALT_INV_SW_val(1),
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_23~18\,
	sumout => \Div0|auto_generated|divider|divider|op_23~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~14\);

-- Location: LABCELL_X62_Y2_N6
\Div0|auto_generated|divider|divider|op_23~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_22~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(30))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_23~14\ ))
-- \Div0|auto_generated|divider|divider|op_23~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_22~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(30))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_23~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(30),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~9_sumout\,
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~14\,
	sumout => \Div0|auto_generated|divider|divider|op_23~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~10\);

-- Location: LABCELL_X62_Y2_N9
\Div0|auto_generated|divider|divider|op_23~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_22~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[31]~70_combout\)) ) + ( !\SW_val[3]~DUPLICATE_q\ $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_23~10\ ))
-- \Div0|auto_generated|divider|divider|op_23~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_22~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[31]~70_combout\)) ) + ( !\SW_val[3]~DUPLICATE_q\ $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_23~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[31]~70_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~21_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~10\,
	sumout => \Div0|auto_generated|divider|divider|op_23~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~26\);

-- Location: LABCELL_X62_Y2_N12
\Div0|auto_generated|divider|divider|op_23~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_22~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[32]~75_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_23~26\ ))
-- \Div0|auto_generated|divider|divider|op_23~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_22~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[32]~75_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_23~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[32]~75_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~25_sumout\,
	dataf => \ALT_INV_Add0~0_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~26\,
	sumout => \Div0|auto_generated|divider|divider|op_23~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~22\);

-- Location: LABCELL_X62_Y2_N15
\Div0|auto_generated|divider|divider|op_23~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_22~17_sumout\)))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[33]~68_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[33]~65_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_23~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~65_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_22~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~68_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~22\,
	cout => \Div0|auto_generated|divider|divider|op_23~6_cout\);

-- Location: LABCELL_X62_Y2_N18
\Div0|auto_generated|divider|divider|op_23~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_23~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_23~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_23~1_sumout\);

-- Location: LABCELL_X62_Y5_N24
\LessThan0~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~19_combout\ = ( \display_clock:loopcount[19]~q\ & ( \display_clock:loopcount[20]~q\ & ( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & (!\display_clock:loopcount[21]~q\ $ 
-- (!\Div0|auto_generated|divider|divider|selnose\(78))))) ) ) ) # ( !\display_clock:loopcount[19]~q\ & ( \display_clock:loopcount[20]~q\ & ( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (!\display_clock:loopcount[21]~q\ $ (!\Div0|auto_generated|divider|divider|selnose\(78))))) ) ) ) # ( \display_clock:loopcount[19]~q\ & ( !\display_clock:loopcount[20]~q\ & ( (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & (!\display_clock:loopcount[21]~q\ $ (!\Div0|auto_generated|divider|divider|selnose\(78))))) ) ) ) # ( !\display_clock:loopcount[19]~q\ & ( !\display_clock:loopcount[20]~q\ & ( 
-- (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & (!\display_clock:loopcount[21]~q\ $ (!\Div0|auto_generated|divider|divider|selnose\(78))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000110000001100000000000000000011000000110000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[21]~q\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(78),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[19]~q\,
	dataf => \ALT_INV_display_clock:loopcount[20]~q\,
	combout => \LessThan0~19_combout\);

-- Location: LABCELL_X62_Y5_N33
\LessThan0~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~20_combout\ = !\display_clock:loopcount[18]~q\ $ (!\Div0|auto_generated|divider|divider|op_22~1_sumout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111110000000011111111000000001111111100000000111111110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[18]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \LessThan0~20_combout\);

-- Location: LABCELL_X62_Y5_N30
\LessThan0~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~24_combout\ = ( \LessThan0~20_combout\ & ( (\LessThan0~19_combout\ & (!\display_clock:loopcount[17]~q\ $ (!\Div0|auto_generated|divider|divider|op_23~1_sumout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000110000001100000011000000110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[17]~q\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datac => \ALT_INV_LessThan0~19_combout\,
	dataf => \ALT_INV_LessThan0~20_combout\,
	combout => \LessThan0~24_combout\);

-- Location: LABCELL_X62_Y2_N27
\Div0|auto_generated|divider|divider|StageOut[39]~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[39]~73_combout\ = ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_22~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[39]~73_combout\);

-- Location: LABCELL_X62_Y2_N57
\Div0|auto_generated|divider|divider|StageOut[39]~76\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[39]~76_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[32]~75_combout\ & ( \Div0|auto_generated|divider|divider|op_22~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[32]~75_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[39]~76_combout\);

-- Location: MLABCELL_X59_Y2_N54
\Div0|auto_generated|divider|divider|StageOut[38]~71\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[38]~71_combout\ = ( \Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[31]~70_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_22~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_22~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[31]~70_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[38]~71_combout\);

-- Location: LABCELL_X62_Y2_N54
\Div0|auto_generated|divider|divider|StageOut[44]~32\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[44]~32_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & (\Div0|auto_generated|divider|divider|op_22~9_sumout\)) # 
-- (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|StageOut\(30)))) ) ) # ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_23~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001010010111110000101001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~9_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_22~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(30),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[44]~32_combout\);

-- Location: MLABCELL_X59_Y2_N24
\Div0|auto_generated|divider|divider|StageOut[36]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(36) = ( \Div0|auto_generated|divider|divider|op_22~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_22~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(36));

-- Location: LABCELL_X62_Y2_N30
\Div0|auto_generated|divider|divider|op_24~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_24~30_cout\);

-- Location: LABCELL_X62_Y2_N33
\Div0|auto_generated|divider|divider|op_24~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_24~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_24~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_24~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_24~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_24~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~22\);

-- Location: LABCELL_X62_Y2_N36
\Div0|auto_generated|divider|divider|op_24~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & \Div0|auto_generated|divider|divider|op_23~17_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_24~22\ ))
-- \Div0|auto_generated|divider|divider|op_24~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & \Div0|auto_generated|divider|divider|op_23~17_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_24~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~17_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_24~22\,
	sumout => \Div0|auto_generated|divider|divider|op_24~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~18\);

-- Location: LABCELL_X62_Y2_N39
\Div0|auto_generated|divider|divider|op_24~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(36))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~18\ ))
-- \Div0|auto_generated|divider|divider|op_24~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(36))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(36),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~13_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~18\,
	sumout => \Div0|auto_generated|divider|divider|op_24~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~14\);

-- Location: LABCELL_X62_Y2_N42
\Div0|auto_generated|divider|divider|op_24~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[44]~32_combout\ ) + ( !\SW_val[3]~DUPLICATE_q\ $ (((SW_val(2) & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_24~14\ ))
-- \Div0|auto_generated|divider|divider|op_24~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[44]~32_combout\ ) + ( !\SW_val[3]~DUPLICATE_q\ $ (((SW_val(2) & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_24~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011110000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~32_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~14\,
	sumout => \Div0|auto_generated|divider|divider|op_24~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~10\);

-- Location: LABCELL_X62_Y2_N45
\Div0|auto_generated|divider|divider|op_24~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[38]~71_combout\)) ) + ( (!\SW_val[3]~DUPLICATE_q\) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~10\ ))
-- \Div0|auto_generated|divider|divider|op_24~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[38]~71_combout\)) ) + ( (!\SW_val[3]~DUPLICATE_q\) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[38]~71_combout\,
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~25_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~10\,
	sumout => \Div0|auto_generated|divider|divider|op_24~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~26\);

-- Location: LABCELL_X62_Y2_N48
\Div0|auto_generated|divider|divider|op_24~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_23~21_sumout\)))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[39]~76_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[39]~73_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_24~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011010100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~73_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~21_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~76_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~26\,
	cout => \Div0|auto_generated|divider|divider|op_24~6_cout\);

-- Location: LABCELL_X62_Y2_N51
\Div0|auto_generated|divider|divider|op_24~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_24~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_24~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_24~1_sumout\);

-- Location: LABCELL_X62_Y3_N21
\Div0|auto_generated|divider|divider|StageOut[45]~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[45]~69_combout\ = ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_23~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[45]~69_combout\);

-- Location: MLABCELL_X59_Y2_N15
\Div0|auto_generated|divider|divider|StageOut[45]~72\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[45]~72_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[38]~71_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[38]~71_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[45]~72_combout\);

-- Location: MLABCELL_X59_Y2_N3
\Div0|auto_generated|divider|divider|StageOut[43]~35\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[43]~35_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(36) ) ) # ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_23~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(36),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[43]~35_combout\);

-- Location: LABCELL_X62_Y3_N6
\Div0|auto_generated|divider|divider|StageOut[42]~39\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[42]~39_combout\ = ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_23~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[42]~39_combout\);

-- Location: LABCELL_X61_Y2_N0
\Div0|auto_generated|divider|divider|op_25~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_25~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_25~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~26\);

-- Location: LABCELL_X61_Y2_N3
\Div0|auto_generated|divider|divider|op_25~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_24~21_sumout\) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_25~26\ ))
-- \Div0|auto_generated|divider|divider|op_25~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_24~21_sumout\) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_25~26\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_24~21_sumout\,
	datac => ALT_INV_SW_val(0),
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_25~26\,
	sumout => \Div0|auto_generated|divider|divider|op_25~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~22\);

-- Location: LABCELL_X61_Y2_N6
\Div0|auto_generated|divider|divider|op_25~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[42]~39_combout\)) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_25~22\ ))
-- \Div0|auto_generated|divider|divider|op_25~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[42]~39_combout\)) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_25~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[42]~39_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~17_sumout\,
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_25~22\,
	sumout => \Div0|auto_generated|divider|divider|op_25~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~18\);

-- Location: LABCELL_X61_Y2_N9
\Div0|auto_generated|divider|divider|op_25~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[43]~35_combout\)) ) + ( !\SW_val[3]~DUPLICATE_q\ $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_25~18\ ))
-- \Div0|auto_generated|divider|divider|op_25~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[43]~35_combout\)) ) + ( !\SW_val[3]~DUPLICATE_q\ $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_25~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~35_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~13_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_25~18\,
	sumout => \Div0|auto_generated|divider|divider|op_25~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~14\);

-- Location: LABCELL_X61_Y2_N12
\Div0|auto_generated|divider|divider|op_25~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[44]~32_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_25~14\ ))
-- \Div0|auto_generated|divider|divider|op_25~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[44]~32_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_25~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~32_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~9_sumout\,
	dataf => \ALT_INV_Add0~0_combout\,
	cin => \Div0|auto_generated|divider|divider|op_25~14\,
	sumout => \Div0|auto_generated|divider|divider|op_25~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~10\);

-- Location: LABCELL_X61_Y2_N15
\Div0|auto_generated|divider|divider|op_25~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_24~25_sumout\)))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[45]~72_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[45]~69_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_25~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~69_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_24~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~72_combout\,
	cin => \Div0|auto_generated|divider|divider|op_25~10\,
	cout => \Div0|auto_generated|divider|divider|op_25~6_cout\);

-- Location: LABCELL_X61_Y2_N18
\Div0|auto_generated|divider|divider|op_25~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_25~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_25~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_25~1_sumout\);

-- Location: LABCELL_X62_Y5_N48
\LessThan0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~25_combout\ = ( \display_clock:loopcount[19]~q\ & ( \display_clock:loopcount[20]~q\ & ( (!\display_clock:loopcount[21]~q\ & !\Div0|auto_generated|divider|divider|selnose\(78)) ) ) ) # ( !\display_clock:loopcount[19]~q\ & ( 
-- \display_clock:loopcount[20]~q\ & ( (!\display_clock:loopcount[21]~q\ & ((!\Div0|auto_generated|divider|divider|selnose\(78)) # ((!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & !\Div0|auto_generated|divider|divider|op_21~1_sumout\)))) # 
-- (\display_clock:loopcount[21]~q\ & (!\Div0|auto_generated|divider|divider|selnose\(78) & (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & !\Div0|auto_generated|divider|divider|op_21~1_sumout\))) ) ) ) # ( \display_clock:loopcount[19]~q\ & ( 
-- !\display_clock:loopcount[20]~q\ & ( (!\display_clock:loopcount[21]~q\ & ((!\Div0|auto_generated|divider|divider|selnose\(78)) # (!\Div0|auto_generated|divider|divider|op_20~1_sumout\))) # (\display_clock:loopcount[21]~q\ & 
-- (!\Div0|auto_generated|divider|divider|selnose\(78) & !\Div0|auto_generated|divider|divider|op_20~1_sumout\)) ) ) ) # ( !\display_clock:loopcount[19]~q\ & ( !\display_clock:loopcount[20]~q\ & ( (!\display_clock:loopcount[21]~q\ & 
-- ((!\Div0|auto_generated|divider|divider|selnose\(78)) # ((!\Div0|auto_generated|divider|divider|op_20~1_sumout\) # (!\Div0|auto_generated|divider|divider|op_21~1_sumout\)))) # (\display_clock:loopcount[21]~q\ & 
-- (!\Div0|auto_generated|divider|divider|selnose\(78) & ((!\Div0|auto_generated|divider|divider|op_20~1_sumout\) # (!\Div0|auto_generated|divider|divider|op_21~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111011101000111010001110100011101000100010001000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[21]~q\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(78),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[19]~q\,
	dataf => \ALT_INV_display_clock:loopcount[20]~q\,
	combout => \LessThan0~25_combout\);

-- Location: LABCELL_X62_Y5_N42
\LessThan0~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~26_combout\ = ( \display_clock:loopcount[17]~q\ & ( \display_clock:loopcount[18]~q\ & ( !\LessThan0~25_combout\ ) ) ) # ( !\display_clock:loopcount[17]~q\ & ( \display_clock:loopcount[18]~q\ & ( (!\LessThan0~25_combout\ & 
-- ((!\LessThan0~19_combout\) # ((\Div0|auto_generated|divider|divider|op_22~1_sumout\) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\)))) ) ) ) # ( \display_clock:loopcount[17]~q\ & ( !\display_clock:loopcount[18]~q\ & ( (!\LessThan0~25_combout\ & 
-- ((!\LessThan0~19_combout\) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\))) ) ) ) # ( !\display_clock:loopcount[17]~q\ & ( !\display_clock:loopcount[18]~q\ & ( (!\LessThan0~25_combout\ & ((!\LessThan0~19_combout\) # 
-- ((\Div0|auto_generated|divider|divider|op_23~1_sumout\ & \Div0|auto_generated|divider|divider|op_22~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010110000101000001111000010110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~19_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datac => \ALT_INV_LessThan0~25_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[17]~q\,
	dataf => \ALT_INV_display_clock:loopcount[18]~q\,
	combout => \LessThan0~26_combout\);

-- Location: LABCELL_X62_Y5_N36
\LessThan0~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~27_combout\ = ( \display_clock:loopcount[15]~q\ & ( \LessThan0~26_combout\ & ( ((!\LessThan0~24_combout\) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\)) # (\display_clock:loopcount[16]~q\) ) ) ) # ( !\display_clock:loopcount[15]~q\ & 
-- ( \LessThan0~26_combout\ & ( (!\LessThan0~24_combout\) # ((!\display_clock:loopcount[16]~q\ & (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & \Div0|auto_generated|divider|divider|op_24~1_sumout\)) # (\display_clock:loopcount[16]~q\ & 
-- ((\Div0|auto_generated|divider|divider|op_24~1_sumout\) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011001101110111111101110111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[16]~q\,
	datab => \ALT_INV_LessThan0~24_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[15]~q\,
	dataf => \ALT_INV_LessThan0~26_combout\,
	combout => \LessThan0~27_combout\);

-- Location: LABCELL_X64_Y4_N57
\Div0|auto_generated|divider|divider|sel[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|sel\(0) = ( !\Add0~2_combout\ & ( (!\Div0|auto_generated|divider|divider|sel\(2) & !\Add0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datad => \ALT_INV_Add0~1_combout\,
	dataf => \ALT_INV_Add0~2_combout\,
	combout => \Div0|auto_generated|divider|divider|sel\(0));

-- Location: LABCELL_X61_Y6_N12
\LessThan0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~29_combout\ = ( \Div0|auto_generated|divider|divider|sel\(0) & ( \Div0|auto_generated|divider|divider|selnose\(52) & ( (\display_clock:loopcount[24]~q\ & (!\display_clock:loopcount[22]~q\ & (!\Div0|auto_generated|divider|divider|selnose\(26) $ 
-- (!\display_clock:loopcount[23]~q\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|sel\(0) & ( \Div0|auto_generated|divider|divider|selnose\(52) & ( (!\display_clock:loopcount[24]~q\ & (!\display_clock:loopcount[22]~q\ & 
-- (!\Div0|auto_generated|divider|divider|selnose\(26) $ (!\display_clock:loopcount[23]~q\)))) ) ) ) # ( \Div0|auto_generated|divider|divider|sel\(0) & ( !\Div0|auto_generated|divider|divider|selnose\(52) & ( (\display_clock:loopcount[24]~q\ & 
-- (\display_clock:loopcount[22]~q\ & (!\Div0|auto_generated|divider|divider|selnose\(26) $ (!\display_clock:loopcount[23]~q\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|sel\(0) & ( !\Div0|auto_generated|divider|divider|selnose\(52) & ( 
-- (!\display_clock:loopcount[24]~q\ & (\display_clock:loopcount[22]~q\ & (!\Div0|auto_generated|divider|divider|selnose\(26) $ (!\display_clock:loopcount[23]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001001000000000000001001001001000000000000001001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(26),
	datab => \ALT_INV_display_clock:loopcount[24]~q\,
	datac => \ALT_INV_display_clock:loopcount[23]~q\,
	datad => \ALT_INV_display_clock:loopcount[22]~q\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_sel\(0),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(52),
	combout => \LessThan0~29_combout\);

-- Location: LABCELL_X62_Y5_N15
\LessThan0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~21_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( !\display_clock:loopcount[17]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \display_clock:loopcount[17]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010110101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[17]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \LessThan0~21_combout\);

-- Location: LABCELL_X62_Y5_N12
\LessThan0~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~22_combout\ = ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( !\display_clock:loopcount[16]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( \display_clock:loopcount[16]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[16]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	combout => \LessThan0~22_combout\);

-- Location: LABCELL_X62_Y5_N18
\LessThan0~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~23_combout\ = ( !\display_clock:loopcount[15]~q\ & ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (\LessThan0~19_combout\ & (\LessThan0~21_combout\ & (\LessThan0~20_combout\ & \LessThan0~22_combout\))) ) ) ) # ( 
-- \display_clock:loopcount[15]~q\ & ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (\LessThan0~19_combout\ & (\LessThan0~21_combout\ & (\LessThan0~20_combout\ & \LessThan0~22_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000100000000000000010000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~19_combout\,
	datab => \ALT_INV_LessThan0~21_combout\,
	datac => \ALT_INV_LessThan0~20_combout\,
	datad => \ALT_INV_LessThan0~22_combout\,
	datae => \ALT_INV_display_clock:loopcount[15]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \LessThan0~23_combout\);

-- Location: LABCELL_X61_Y2_N27
\Div0|auto_generated|divider|divider|StageOut[51]~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[51]~31_combout\ = ( !\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_24~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[51]~31_combout\);

-- Location: LABCELL_X61_Y2_N57
\Div0|auto_generated|divider|divider|StageOut[51]~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[51]~33_combout\ = ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[44]~32_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~32_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[51]~33_combout\);

-- Location: MLABCELL_X59_Y2_N6
\Div0|auto_generated|divider|divider|StageOut[50]~36\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[50]~36_combout\ = ( \Div0|auto_generated|divider|divider|op_24~13_sumout\ & ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[43]~35_combout\ ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_24~13_sumout\ & ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[43]~35_combout\ ) ) ) # ( \Div0|auto_generated|divider|divider|op_24~13_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_24~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~35_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_24~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[50]~36_combout\);

-- Location: LABCELL_X61_Y2_N54
\Div0|auto_generated|divider|divider|StageOut[56]~40\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\ = ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~17_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[42]~39_combout\)) ) ) # ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000101101011110000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_25~17_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[42]~39_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\);

-- Location: MLABCELL_X59_Y2_N18
\Div0|auto_generated|divider|divider|StageOut[48]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(48) = ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_24~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_24~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(48));

-- Location: LABCELL_X61_Y2_N30
\Div0|auto_generated|divider|divider|op_3~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_3~30_cout\);

-- Location: LABCELL_X61_Y2_N33
\Div0|auto_generated|divider|divider|op_3~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_3~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_3~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_3~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_3~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_3~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~26\);

-- Location: LABCELL_X61_Y2_N36
\Div0|auto_generated|divider|divider|op_3~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & \Div0|auto_generated|divider|divider|op_25~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_3~26\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_3~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & \Div0|auto_generated|divider|divider|op_25~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_3~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~25_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_3~26\,
	sumout => \Div0|auto_generated|divider|divider|op_3~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~22\);

-- Location: LABCELL_X61_Y2_N39
\Div0|auto_generated|divider|divider|op_3~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(48))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~22\ ))
-- \Div0|auto_generated|divider|divider|op_3~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(48))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(48),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_3~22\,
	sumout => \Div0|auto_generated|divider|divider|op_3~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~18\);

-- Location: LABCELL_X61_Y2_N42
\Div0|auto_generated|divider|divider|op_3~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\ ) + ( !\SW_val[3]~DUPLICATE_q\ $ (((SW_val(2) & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_3~18\ ))
-- \Div0|auto_generated|divider|divider|op_3~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\ ) + ( !\SW_val[3]~DUPLICATE_q\ $ (((SW_val(2) & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_3~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011110000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~40_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_3~18\,
	sumout => \Div0|auto_generated|divider|divider|op_3~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~14\);

-- Location: LABCELL_X61_Y2_N45
\Div0|auto_generated|divider|divider|op_3~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[50]~36_combout\)) ) + ( (!\SW_val[3]~DUPLICATE_q\) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~14\ ))
-- \Div0|auto_generated|divider|divider|op_3~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[50]~36_combout\)) ) + ( (!\SW_val[3]~DUPLICATE_q\) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[50]~36_combout\,
	datab => \ALT_INV_SW_val[3]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~13_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_3~14\,
	sumout => \Div0|auto_generated|divider|divider|op_3~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~10\);

-- Location: LABCELL_X61_Y2_N48
\Div0|auto_generated|divider|divider|op_3~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_25~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[51]~33_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[51]~31_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_3~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011010100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~31_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_25~9_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~33_combout\,
	cin => \Div0|auto_generated|divider|divider|op_3~10\,
	cout => \Div0|auto_generated|divider|divider|op_3~6_cout\);

-- Location: LABCELL_X61_Y2_N51
\Div0|auto_generated|divider|divider|op_3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_3~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_3~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_3~1_sumout\);

-- Location: LABCELL_X60_Y2_N54
\Div0|auto_generated|divider|divider|StageOut[63]~38\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[63]~38_combout\ = ( !\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_3~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[63]~38_combout\);

-- Location: MLABCELL_X59_Y2_N45
\Div0|auto_generated|divider|divider|StageOut[55]~43\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[55]~43_combout\ = ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(48) ) ) # ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_25~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(48),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[55]~43_combout\);

-- Location: LABCELL_X60_Y3_N15
\Div0|auto_generated|divider|divider|StageOut[54]~47\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[54]~47_combout\ = ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[54]~47_combout\);

-- Location: LABCELL_X60_Y2_N30
\Div0|auto_generated|divider|divider|op_4~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_4~30_cout\);

-- Location: LABCELL_X60_Y2_N33
\Div0|auto_generated|divider|divider|op_4~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_4~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_4~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_4~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_4~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_4~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~22\);

-- Location: LABCELL_X60_Y2_N36
\Div0|auto_generated|divider|divider|op_4~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~25_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_3~25_sumout\) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_4~22\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_4~26\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_3~25_sumout\) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_4~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100000000000000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_4~22\,
	sumout => \Div0|auto_generated|divider|divider|op_4~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~26\);

-- Location: LABCELL_X60_Y2_N39
\Div0|auto_generated|divider|divider|op_4~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[54]~47_combout\)) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_4~26\ ))
-- \Div0|auto_generated|divider|divider|op_4~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[54]~47_combout\)) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_4~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[54]~47_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_4~26\,
	sumout => \Div0|auto_generated|divider|divider|op_4~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~18\);

-- Location: LABCELL_X60_Y2_N42
\Div0|auto_generated|divider|divider|op_4~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[55]~43_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_4~18\ ))
-- \Div0|auto_generated|divider|divider|op_4~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[55]~43_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_4~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[55]~43_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~17_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_4~18\,
	sumout => \Div0|auto_generated|divider|divider|op_4~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~14\);

-- Location: LABCELL_X60_Y2_N45
\Div0|auto_generated|divider|divider|op_4~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[56]~40_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_4~14\ ))
-- \Div0|auto_generated|divider|divider|op_4~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[56]~40_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_4~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~40_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~13_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_4~14\,
	sumout => \Div0|auto_generated|divider|divider|op_4~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~10\);

-- Location: LABCELL_X60_Y2_N57
\Div0|auto_generated|divider|divider|StageOut[57]~34\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[57]~34_combout\ = ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[57]~34_combout\);

-- Location: MLABCELL_X59_Y2_N27
\Div0|auto_generated|divider|divider|StageOut[57]~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[57]~37_combout\ = ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[50]~36_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[50]~36_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[57]~37_combout\);

-- Location: LABCELL_X60_Y2_N48
\Div0|auto_generated|divider|divider|op_4~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & (\Div0|auto_generated|divider|divider|op_3~9_sumout\)) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[57]~37_combout\) # (\Div0|auto_generated|divider|divider|StageOut[57]~34_combout\)))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_4~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101001101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~9_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~34_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~37_combout\,
	cin => \Div0|auto_generated|divider|divider|op_4~10\,
	cout => \Div0|auto_generated|divider|divider|op_4~6_cout\);

-- Location: LABCELL_X60_Y2_N51
\Div0|auto_generated|divider|divider|op_4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_4~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_4~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_4~1_sumout\);

-- Location: LABCELL_X61_Y2_N24
\Div0|auto_generated|divider|divider|StageOut[63]~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[63]~41_combout\ = ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~40_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[63]~41_combout\);

-- Location: MLABCELL_X59_Y2_N42
\Div0|auto_generated|divider|divider|StageOut[62]~44\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[62]~44_combout\ = ( \Div0|auto_generated|divider|divider|op_3~17_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[55]~43_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_3~17_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[55]~43_combout\ & \Div0|auto_generated|divider|divider|op_3~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[55]~43_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~17_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[62]~44_combout\);

-- Location: LABCELL_X60_Y3_N18
\Div0|auto_generated|divider|divider|StageOut[61]~48\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[61]~48_combout\ = ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[54]~47_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_3~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[54]~47_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[61]~48_combout\);

-- Location: MLABCELL_X59_Y2_N48
\Div0|auto_generated|divider|divider|StageOut[60]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(60) = ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_3~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(60));

-- Location: LABCELL_X60_Y2_N6
\Div0|auto_generated|divider|divider|op_5~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_5~30_cout\);

-- Location: LABCELL_X60_Y2_N9
\Div0|auto_generated|divider|divider|op_5~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~9_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_5~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_5~10\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_5~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_5~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_5~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~10\);

-- Location: LABCELL_X60_Y2_N12
\Div0|auto_generated|divider|divider|op_5~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~21_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_4~21_sumout\) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_5~10\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_5~22\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_4~21_sumout\) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_5~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100000000000000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_5~10\,
	sumout => \Div0|auto_generated|divider|divider|op_5~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~22\);

-- Location: LABCELL_X60_Y2_N15
\Div0|auto_generated|divider|divider|op_5~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(60))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_5~22\ ))
-- \Div0|auto_generated|divider|divider|op_5~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(60))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_5~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(60),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~25_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_5~22\,
	sumout => \Div0|auto_generated|divider|divider|op_5~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~26\);

-- Location: LABCELL_X60_Y2_N18
\Div0|auto_generated|divider|divider|op_5~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[61]~48_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_5~26\ ))
-- \Div0|auto_generated|divider|divider|op_5~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[61]~48_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_5~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[61]~48_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~17_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_5~26\,
	sumout => \Div0|auto_generated|divider|divider|op_5~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~18\);

-- Location: LABCELL_X60_Y2_N21
\Div0|auto_generated|divider|divider|op_5~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[62]~44_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_5~18\ ))
-- \Div0|auto_generated|divider|divider|op_5~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[62]~44_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_5~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[62]~44_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~13_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_5~18\,
	sumout => \Div0|auto_generated|divider|divider|op_5~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~14\);

-- Location: LABCELL_X60_Y2_N24
\Div0|auto_generated|divider|divider|op_5~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_4~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[63]~41_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[63]~38_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_5~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011010100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~38_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_4~9_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~41_combout\,
	cin => \Div0|auto_generated|divider|divider|op_5~14\,
	cout => \Div0|auto_generated|divider|divider|op_5~6_cout\);

-- Location: LABCELL_X60_Y2_N27
\Div0|auto_generated|divider|divider|op_5~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_5~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_5~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_5~1_sumout\);

-- Location: LABCELL_X61_Y6_N0
\LessThan0~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~10_combout\ = ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( (!\display_clock:loopcount[13]~q\ & (!\display_clock:loopcount[12]~q\ & (!\display_clock:loopcount[14]~q\ $ 
-- (!\Div0|auto_generated|divider|divider|op_3~1_sumout\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( (!\display_clock:loopcount[13]~q\ & (\display_clock:loopcount[12]~q\ & 
-- (!\display_clock:loopcount[14]~q\ $ (!\Div0|auto_generated|divider|divider|op_3~1_sumout\)))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( (\display_clock:loopcount[13]~q\ & 
-- (!\display_clock:loopcount[12]~q\ & (!\display_clock:loopcount[14]~q\ $ (!\Div0|auto_generated|divider|divider|op_3~1_sumout\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( 
-- (\display_clock:loopcount[13]~q\ & (\display_clock:loopcount[12]~q\ & (!\display_clock:loopcount[14]~q\ $ (!\Div0|auto_generated|divider|divider|op_3~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100010000000001000100000000000010001000000000100010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[13]~q\,
	datab => \ALT_INV_display_clock:loopcount[12]~q\,
	datac => \ALT_INV_display_clock:loopcount[14]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \LessThan0~10_combout\);

-- Location: LABCELL_X60_Y2_N0
\Div0|auto_generated|divider|divider|StageOut[69]~42\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[69]~42_combout\ = ( \Div0|auto_generated|divider|divider|op_4~13_sumout\ & ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[69]~42_combout\);

-- Location: MLABCELL_X59_Y2_N21
\Div0|auto_generated|divider|divider|StageOut[69]~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[69]~45_combout\ = ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[62]~44_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[62]~44_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[69]~45_combout\);

-- Location: LABCELL_X60_Y3_N57
\Div0|auto_generated|divider|divider|StageOut[68]~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[68]~49_combout\ = ( \Div0|auto_generated|divider|divider|op_4~17_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[61]~48_combout\ ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_4~17_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[61]~48_combout\ ) ) ) # ( \Div0|auto_generated|divider|divider|op_4~17_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_4~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[61]~48_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_4~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[68]~49_combout\);

-- Location: MLABCELL_X59_Y2_N39
\Div0|auto_generated|divider|divider|StageOut[67]~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[67]~53_combout\ = ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(60) ) ) # ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_4~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(60),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[67]~53_combout\);

-- Location: MLABCELL_X59_Y2_N0
\Div0|auto_generated|divider|divider|StageOut[66]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(66) = ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(66));

-- Location: MLABCELL_X59_Y4_N30
\Div0|auto_generated|divider|divider|op_6~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_6~30_cout\);

-- Location: MLABCELL_X59_Y4_N33
\Div0|auto_generated|divider|divider|op_6~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~13_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_6~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_6~14\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_6~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_6~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_6~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~14\);

-- Location: MLABCELL_X59_Y4_N36
\Div0|auto_generated|divider|divider|op_6~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~9_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_5~9_sumout\) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_6~14\ ))
-- \Div0|auto_generated|divider|divider|op_6~10\ = CARRY(( (\Div0|auto_generated|divider|divider|op_5~9_sumout\) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_6~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~9_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_6~14\,
	sumout => \Div0|auto_generated|divider|divider|op_6~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~10\);

-- Location: MLABCELL_X59_Y4_N39
\Div0|auto_generated|divider|divider|op_6~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(66))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_6~10\ ))
-- \Div0|auto_generated|divider|divider|op_6~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(66))) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_6~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(66),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_6~10\,
	sumout => \Div0|auto_generated|divider|divider|op_6~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~22\);

-- Location: MLABCELL_X59_Y4_N42
\Div0|auto_generated|divider|divider|op_6~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[67]~53_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_6~22\ ))
-- \Div0|auto_generated|divider|divider|op_6~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[67]~53_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_6~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[67]~53_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~25_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_6~22\,
	sumout => \Div0|auto_generated|divider|divider|op_6~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~26\);

-- Location: MLABCELL_X59_Y4_N45
\Div0|auto_generated|divider|divider|op_6~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[68]~49_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_6~26\ ))
-- \Div0|auto_generated|divider|divider|op_6~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[68]~49_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_6~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000101010100000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[68]~49_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~17_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_6~26\,
	sumout => \Div0|auto_generated|divider|divider|op_6~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~18\);

-- Location: MLABCELL_X59_Y4_N48
\Div0|auto_generated|divider|divider|op_6~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_5~13_sumout\)))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[69]~45_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[69]~42_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_6~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~42_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_5~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~45_combout\,
	cin => \Div0|auto_generated|divider|divider|op_6~18\,
	cout => \Div0|auto_generated|divider|divider|op_6~6_cout\);

-- Location: MLABCELL_X59_Y4_N51
\Div0|auto_generated|divider|divider|op_6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_6~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_6~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_6~1_sumout\);

-- Location: LABCELL_X60_Y2_N3
\Div0|auto_generated|divider|divider|StageOut[75]~46\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[75]~46_combout\ = ( \Div0|auto_generated|divider|divider|op_5~17_sumout\ & ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~17_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[75]~46_combout\);

-- Location: LABCELL_X60_Y3_N51
\Div0|auto_generated|divider|divider|StageOut[75]~50\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[75]~50_combout\ = ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[68]~49_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[68]~49_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[75]~50_combout\);

-- Location: MLABCELL_X59_Y2_N36
\Div0|auto_generated|divider|divider|StageOut[74]~54\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[74]~54_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[67]~53_combout\ & ( (\Div0|auto_generated|divider|divider|op_5~1_sumout\) # (\Div0|auto_generated|divider|divider|op_5~25_sumout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|StageOut[67]~53_combout\ & ( (\Div0|auto_generated|divider|divider|op_5~25_sumout\ & !\Div0|auto_generated|divider|divider|op_5~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_5~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[67]~53_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[74]~54_combout\);

-- Location: MLABCELL_X59_Y2_N33
\Div0|auto_generated|divider|divider|StageOut[73]~51\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[73]~51_combout\ = ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_5~21_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(66) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_5~21_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_5~21_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|StageOut\(66) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111111111111111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(66),
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~21_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[73]~51_combout\);

-- Location: MLABCELL_X59_Y3_N21
\Div0|auto_generated|divider|divider|StageOut[72]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(72) = ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_5~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_5~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(72));

-- Location: MLABCELL_X59_Y4_N0
\Div0|auto_generated|divider|divider|op_7~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~17_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_7~18\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_7~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~18\);

-- Location: MLABCELL_X59_Y4_N3
\Div0|auto_generated|divider|divider|op_7~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~13_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_6~13_sumout\) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_7~18\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_7~14\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_6~13_sumout\) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_7~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100000000000000000000000001100001111000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_7~18\,
	sumout => \Div0|auto_generated|divider|divider|op_7~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~14\);

-- Location: MLABCELL_X59_Y4_N6
\Div0|auto_generated|divider|divider|op_7~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(72))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_7~14\ ))
-- \Div0|auto_generated|divider|divider|op_7~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(72))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_7~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(72),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~9_sumout\,
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_7~14\,
	sumout => \Div0|auto_generated|divider|divider|op_7~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~10\);

-- Location: MLABCELL_X59_Y4_N9
\Div0|auto_generated|divider|divider|op_7~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[73]~51_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_7~10\ ))
-- \Div0|auto_generated|divider|divider|op_7~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[73]~51_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_7~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[73]~51_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~21_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_7~10\,
	sumout => \Div0|auto_generated|divider|divider|op_7~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~26\);

-- Location: MLABCELL_X59_Y4_N12
\Div0|auto_generated|divider|divider|op_7~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[74]~54_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_7~26\ ))
-- \Div0|auto_generated|divider|divider|op_7~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[74]~54_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_7~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[74]~54_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~25_sumout\,
	dataf => \ALT_INV_Add0~0_combout\,
	cin => \Div0|auto_generated|divider|divider|op_7~26\,
	sumout => \Div0|auto_generated|divider|divider|op_7~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~22\);

-- Location: MLABCELL_X59_Y4_N15
\Div0|auto_generated|divider|divider|op_7~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_6~17_sumout\)))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[75]~50_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[75]~46_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_7~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~46_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~50_combout\,
	cin => \Div0|auto_generated|divider|divider|op_7~22\,
	cout => \Div0|auto_generated|divider|divider|op_7~6_cout\);

-- Location: MLABCELL_X59_Y4_N18
\Div0|auto_generated|divider|divider|op_7~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_7~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_7~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_7~1_sumout\);

-- Location: LABCELL_X61_Y6_N24
\LessThan0~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~12_combout\ = ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( !\display_clock:loopcount[10]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \display_clock:loopcount[10]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[10]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \LessThan0~12_combout\);

-- Location: FF_X63_Y5_N4
\display_clock:loopcount[11]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~45_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[11]~DUPLICATE_q\);

-- Location: LABCELL_X61_Y6_N9
\LessThan0~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~11_combout\ = ( \Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( !\display_clock:loopcount[11]~DUPLICATE_q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( \display_clock:loopcount[11]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	combout => \LessThan0~11_combout\);

-- Location: MLABCELL_X59_Y2_N51
\Div0|auto_generated|divider|divider|StageOut[81]~55\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[81]~55_combout\ = ( \Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[74]~54_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_6~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[74]~54_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[81]~55_combout\);

-- Location: MLABCELL_X59_Y4_N24
\Div0|auto_generated|divider|divider|StageOut[87]~52\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[87]~52_combout\ = ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~21_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[73]~51_combout\)) ) ) # ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_7~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100011011000110110001101100011011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[73]~51_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[87]~52_combout\);

-- Location: MLABCELL_X59_Y4_N57
\Div0|auto_generated|divider|divider|StageOut[86]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ = ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~9_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut\(72))) ) ) # ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_7~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100010001101110110001000110111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(72),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\);

-- Location: MLABCELL_X59_Y4_N54
\Div0|auto_generated|divider|divider|StageOut[85]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[85]~8_combout\ = ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_7~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[85]~8_combout\);

-- Location: MLABCELL_X59_Y4_N27
\Div0|auto_generated|divider|divider|StageOut[85]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[85]~9_combout\ = ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_6~13_sumout\) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[85]~9_combout\);

-- Location: LABCELL_X60_Y4_N30
\Div0|auto_generated|divider|divider|op_8~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_8~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_8~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~22\);

-- Location: LABCELL_X60_Y4_N33
\Div0|auto_generated|divider|divider|op_8~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_7~17_sumout\ & !\Div0|auto_generated|divider|divider|op_7~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_8~22\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_8~18\ = CARRY(( (\Div0|auto_generated|divider|divider|op_7~17_sumout\ & !\Div0|auto_generated|divider|divider|op_7~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_8~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_7~17_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_8~22\,
	sumout => \Div0|auto_generated|divider|divider|op_8~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~18\);

-- Location: LABCELL_X60_Y4_N36
\Div0|auto_generated|divider|divider|op_8~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~13_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[85]~9_combout\) # (\Div0|auto_generated|divider|divider|StageOut[85]~8_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_8~18\ ))
-- \Div0|auto_generated|divider|divider|op_8~14\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[85]~9_combout\) # (\Div0|auto_generated|divider|divider|StageOut[85]~8_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_8~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~8_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~9_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_8~18\,
	sumout => \Div0|auto_generated|divider|divider|op_8~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~14\);

-- Location: LABCELL_X60_Y4_N39
\Div0|auto_generated|divider|divider|op_8~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_8~14\ ))
-- \Div0|auto_generated|divider|divider|op_8~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_8~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~5_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_8~14\,
	sumout => \Div0|auto_generated|divider|divider|op_8~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~10\);

-- Location: LABCELL_X60_Y4_N42
\Div0|auto_generated|divider|divider|op_8~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~25_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[87]~52_combout\ ) + ( (!SW_val(2)) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_8~10\ ))
-- \Div0|auto_generated|divider|divider|op_8~26\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[87]~52_combout\ ) + ( (!SW_val(2)) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_8~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~52_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_8~10\,
	sumout => \Div0|auto_generated|divider|divider|op_8~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~26\);

-- Location: LABCELL_X60_Y4_N45
\Div0|auto_generated|divider|divider|op_8~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_7~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[81]~55_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_8~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[81]~55_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_8~26\,
	cout => \Div0|auto_generated|divider|divider|op_8~6_cout\);

-- Location: LABCELL_X60_Y4_N48
\Div0|auto_generated|divider|divider|op_8~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_8~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_8~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_8~1_sumout\);

-- Location: LABCELL_X61_Y6_N54
\LessThan0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~13_combout\ = ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( !\display_clock:loopcount[9]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \display_clock:loopcount[9]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[9]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \LessThan0~13_combout\);

-- Location: LABCELL_X60_Y4_N54
\Div0|auto_generated|divider|divider|StageOut[93]~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[93]~81_combout\ = ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_8~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_8~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~5_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[93]~81_combout\);

-- Location: LABCELL_X60_Y4_N27
\Div0|auto_generated|divider|divider|StageOut[92]~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\ = ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[85]~9_combout\) # (\Div0|auto_generated|divider|divider|StageOut[85]~8_combout\) ) ) # 
-- ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_8~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~8_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~9_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\);

-- Location: LABCELL_X60_Y4_N24
\Div0|auto_generated|divider|divider|StageOut[91]~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[91]~13_combout\ = ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_8~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[91]~13_combout\);

-- Location: LABCELL_X60_Y4_N57
\Div0|auto_generated|divider|divider|StageOut[91]~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[91]~14_combout\ = ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & \Div0|auto_generated|divider|divider|op_7~17_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[91]~14_combout\);

-- Location: LABCELL_X60_Y4_N0
\Div0|auto_generated|divider|divider|op_9~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_9~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_9~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~26\);

-- Location: LABCELL_X60_Y4_N3
\Div0|auto_generated|divider|divider|op_9~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~21_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & \Div0|auto_generated|divider|divider|op_8~21_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_9~26\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_9~22\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & \Div0|auto_generated|divider|divider|op_8~21_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_9~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110101010100000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_9~26\,
	sumout => \Div0|auto_generated|divider|divider|op_9~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~22\);

-- Location: LABCELL_X60_Y4_N6
\Div0|auto_generated|divider|divider|op_9~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[91]~14_combout\) # (\Div0|auto_generated|divider|divider|StageOut[91]~13_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_9~22\ ))
-- \Div0|auto_generated|divider|divider|op_9~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[91]~14_combout\) # (\Div0|auto_generated|divider|divider|StageOut[91]~13_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_9~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[91]~13_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[91]~14_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_9~22\,
	sumout => \Div0|auto_generated|divider|divider|op_9~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~18\);

-- Location: LABCELL_X60_Y4_N9
\Div0|auto_generated|divider|divider|op_9~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_9~18\ ))
-- \Div0|auto_generated|divider|divider|op_9~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_9~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~10_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_9~18\,
	sumout => \Div0|auto_generated|divider|divider|op_9~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~14\);

-- Location: LABCELL_X60_Y4_N12
\Div0|auto_generated|divider|divider|op_9~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[93]~81_combout\ ) + ( (!SW_val(2)) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_9~14\ ))
-- \Div0|auto_generated|divider|divider|op_9~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[93]~81_combout\ ) + ( (!SW_val(2)) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_9~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~81_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_9~14\,
	sumout => \Div0|auto_generated|divider|divider|op_9~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~10\);

-- Location: LABCELL_X60_Y4_N15
\Div0|auto_generated|divider|divider|op_9~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_8~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[87]~52_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_9~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~52_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_9~10\,
	cout => \Div0|auto_generated|divider|divider|op_9~6_cout\);

-- Location: LABCELL_X60_Y4_N18
\Div0|auto_generated|divider|divider|op_9~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_9~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_9~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_9~1_sumout\);

-- Location: LABCELL_X61_Y6_N48
\LessThan0~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~14_combout\ = ( \LessThan0~13_combout\ & ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( (\LessThan0~10_combout\ & (!\display_clock:loopcount[8]~q\ & (\LessThan0~12_combout\ & \LessThan0~11_combout\))) ) ) ) # ( \LessThan0~13_combout\ 
-- & ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( (\LessThan0~10_combout\ & (\display_clock:loopcount[8]~q\ & (\LessThan0~12_combout\ & \LessThan0~11_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000100000000000000000000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~10_combout\,
	datab => \ALT_INV_display_clock:loopcount[8]~q\,
	datac => \ALT_INV_LessThan0~12_combout\,
	datad => \ALT_INV_LessThan0~11_combout\,
	datae => \ALT_INV_LessThan0~13_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \LessThan0~14_combout\);

-- Location: LABCELL_X61_Y6_N57
\LessThan0~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~15_combout\ = ( \LessThan0~11_combout\ & ( (\LessThan0~10_combout\ & (!\display_clock:loopcount[10]~q\ $ (!\Div0|auto_generated|divider|divider|op_7~1_sumout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000010110100000000001011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[10]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datad => \ALT_INV_LessThan0~10_combout\,
	dataf => \ALT_INV_LessThan0~11_combout\,
	combout => \LessThan0~15_combout\);

-- Location: LABCELL_X61_Y6_N42
\LessThan0~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~16_combout\ = ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & !\display_clock:loopcount[14]~q\) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((!\display_clock:loopcount[14]~q\) # ((!\display_clock:loopcount[13]~q\ & 
-- !\display_clock:loopcount[12]~q\)))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & (!\display_clock:loopcount[13]~q\ & (!\display_clock:loopcount[14]~q\ & !\display_clock:loopcount[12]~q\))) ) ) ) # ( 
-- \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( (!\display_clock:loopcount[13]~q\ & ((!\Div0|auto_generated|divider|divider|op_3~1_sumout\) # (!\display_clock:loopcount[14]~q\))) # 
-- (\display_clock:loopcount[13]~q\ & (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & !\display_clock:loopcount[14]~q\)) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( 
-- (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((!\display_clock:loopcount[13]~q\) # ((!\display_clock:loopcount[14]~q\) # (!\display_clock:loopcount[12]~q\)))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (!\display_clock:loopcount[14]~q\ & ((!\display_clock:loopcount[13]~q\) # (!\display_clock:loopcount[12]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110011101000111010001110100011101000110000001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[13]~q\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datac => \ALT_INV_display_clock:loopcount[14]~q\,
	datad => \ALT_INV_display_clock:loopcount[12]~q\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \LessThan0~16_combout\);

-- Location: LABCELL_X61_Y6_N36
\LessThan0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~17_combout\ = ( \display_clock:loopcount[11]~DUPLICATE_q\ & ( \Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( !\LessThan0~16_combout\ ) ) ) # ( !\display_clock:loopcount[11]~DUPLICATE_q\ & ( 
-- \Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( (!\LessThan0~16_combout\ & ((!\LessThan0~10_combout\) # ((\Div0|auto_generated|divider|divider|op_7~1_sumout\) # (\display_clock:loopcount[10]~q\)))) ) ) ) # ( 
-- \display_clock:loopcount[11]~DUPLICATE_q\ & ( !\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( (!\LessThan0~16_combout\ & ((!\LessThan0~10_combout\) # ((\Div0|auto_generated|divider|divider|op_7~1_sumout\) # (\display_clock:loopcount[10]~q\)))) ) 
-- ) ) # ( !\display_clock:loopcount[11]~DUPLICATE_q\ & ( !\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( (!\LessThan0~10_combout\ & !\LessThan0~16_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010001000100011001100110010001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~10_combout\,
	datab => \ALT_INV_LessThan0~16_combout\,
	datac => \ALT_INV_display_clock:loopcount[10]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	combout => \LessThan0~17_combout\);

-- Location: LABCELL_X61_Y6_N18
\LessThan0~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~18_combout\ = ( \LessThan0~17_combout\ & ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( ((!\LessThan0~15_combout\) # (\display_clock:loopcount[9]~q\)) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\) ) ) ) # ( 
-- \LessThan0~17_combout\ & ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( (!\LessThan0~15_combout\) # ((!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & (\display_clock:loopcount[8]~q\ & \display_clock:loopcount[9]~q\)) # 
-- (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ((\display_clock:loopcount[9]~q\) # (\display_clock:loopcount[8]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110001011100000000000000001111111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datab => \ALT_INV_display_clock:loopcount[8]~q\,
	datac => \ALT_INV_display_clock:loopcount[9]~q\,
	datad => \ALT_INV_LessThan0~15_combout\,
	datae => \ALT_INV_LessThan0~17_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \LessThan0~18_combout\);

-- Location: LABCELL_X61_Y6_N6
\LessThan0~34\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~34_combout\ = ( \LessThan0~18_combout\ & ( (\LessThan0~29_combout\ & ((!\LessThan0~27_combout\) # ((\LessThan0~23_combout\ & \LessThan0~14_combout\)))) ) ) # ( !\LessThan0~18_combout\ & ( (\LessThan0~29_combout\ & ((!\LessThan0~27_combout\) # 
-- (\LessThan0~23_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001100100011001000110010001100100010001000110010001000100011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~27_combout\,
	datab => \ALT_INV_LessThan0~29_combout\,
	datac => \ALT_INV_LessThan0~23_combout\,
	datad => \ALT_INV_LessThan0~14_combout\,
	dataf => \ALT_INV_LessThan0~18_combout\,
	combout => \LessThan0~34_combout\);

-- Location: LABCELL_X61_Y6_N27
\LessThan0~35\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~35_combout\ = ( \LessThan0~18_combout\ & ( (!\LessThan0~30_combout\ & ((!\LessThan0~34_combout\) # (\LessThan0~27_combout\))) ) ) # ( !\LessThan0~18_combout\ & ( (!\LessThan0~34_combout\ & !\LessThan0~30_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000110000001100000011010000110100001101000011010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~27_combout\,
	datab => \ALT_INV_LessThan0~34_combout\,
	datac => \ALT_INV_LessThan0~30_combout\,
	dataf => \ALT_INV_LessThan0~18_combout\,
	combout => \LessThan0~35_combout\);

-- Location: LABCELL_X63_Y5_N42
\Add1~89\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~89_sumout\ = SUM(( \display_clock:loopcount[24]~q\ ) + ( GND ) + ( \Add1~94\ ))
-- \Add1~90\ = CARRY(( \display_clock:loopcount[24]~q\ ) + ( GND ) + ( \Add1~94\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[24]~q\,
	cin => \Add1~94\,
	sumout => \Add1~89_sumout\,
	cout => \Add1~90\);

-- Location: LABCELL_X63_Y5_N45
\Add1~101\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~101_sumout\ = SUM(( \display_clock:loopcount[25]~q\ ) + ( GND ) + ( \Add1~90\ ))
-- \Add1~102\ = CARRY(( \display_clock:loopcount[25]~q\ ) + ( GND ) + ( \Add1~90\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[25]~q\,
	cin => \Add1~90\,
	sumout => \Add1~101_sumout\,
	cout => \Add1~102\);

-- Location: FF_X63_Y5_N47
\display_clock:loopcount[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~101_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[25]~q\);

-- Location: LABCELL_X63_Y5_N48
\Add1~105\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~105_sumout\ = SUM(( \display_clock:loopcount[26]~q\ ) + ( GND ) + ( \Add1~102\ ))
-- \Add1~106\ = CARRY(( \display_clock:loopcount[26]~q\ ) + ( GND ) + ( \Add1~102\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[26]~q\,
	cin => \Add1~102\,
	sumout => \Add1~105_sumout\,
	cout => \Add1~106\);

-- Location: FF_X63_Y5_N50
\display_clock:loopcount[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~105_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[26]~q\);

-- Location: LABCELL_X63_Y5_N51
\Add1~109\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~109_sumout\ = SUM(( \display_clock:loopcount[27]~q\ ) + ( GND ) + ( \Add1~106\ ))
-- \Add1~110\ = CARRY(( \display_clock:loopcount[27]~q\ ) + ( GND ) + ( \Add1~106\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[27]~q\,
	cin => \Add1~106\,
	sumout => \Add1~109_sumout\,
	cout => \Add1~110\);

-- Location: FF_X63_Y5_N53
\display_clock:loopcount[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~109_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[27]~q\);

-- Location: LABCELL_X63_Y5_N54
\Add1~113\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~113_sumout\ = SUM(( \display_clock:loopcount[28]~q\ ) + ( GND ) + ( \Add1~110\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[28]~q\,
	cin => \Add1~110\,
	sumout => \Add1~113_sumout\);

-- Location: FF_X63_Y6_N28
\display_clock:loopcount[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~113_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[28]~q\);

-- Location: LABCELL_X62_Y5_N57
\LessThan0~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~31_combout\ = ( !\display_clock:loopcount[26]~q\ & ( !\display_clock:loopcount[25]~q\ & ( (!\display_clock:loopcount[27]~q\ & !\display_clock:loopcount[28]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[27]~q\,
	datac => \ALT_INV_display_clock:loopcount[28]~q\,
	datae => \ALT_INV_display_clock:loopcount[26]~q\,
	dataf => \ALT_INV_display_clock:loopcount[25]~q\,
	combout => \LessThan0~31_combout\);

-- Location: FF_X63_Y6_N50
\display_clock:loopcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[6]~q\);

-- Location: LABCELL_X61_Y4_N30
\Div0|auto_generated|divider|divider|StageOut[99]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[99]~7_combout\ = ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_9~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[99]~7_combout\);

-- Location: LABCELL_X61_Y4_N27
\Div0|auto_generated|divider|divider|StageOut[98]~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[98]~15_combout\ = ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[91]~14_combout\) # (\Div0|auto_generated|divider|divider|StageOut[91]~13_combout\) ) ) 
-- # ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[91]~13_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[91]~14_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_9~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[98]~15_combout\);

-- Location: LABCELL_X61_Y4_N33
\Div0|auto_generated|divider|divider|StageOut[97]~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[97]~17_combout\ = ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_9~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[97]~17_combout\);

-- Location: LABCELL_X62_Y4_N21
\Div0|auto_generated|divider|divider|StageOut[97]~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[97]~18_combout\ = ( \Div0|auto_generated|divider|divider|op_8~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_8~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[97]~18_combout\);

-- Location: LABCELL_X61_Y4_N0
\Div0|auto_generated|divider|divider|op_10~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_10~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_10~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~26\);

-- Location: LABCELL_X61_Y4_N3
\Div0|auto_generated|divider|divider|op_10~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \Div0|auto_generated|divider|divider|op_9~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_10~26\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_10~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \Div0|auto_generated|divider|divider|op_9~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_10~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000011001100110011000000000000000000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(1),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_9~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_10~26\,
	sumout => \Div0|auto_generated|divider|divider|op_10~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~22\);

-- Location: LABCELL_X61_Y4_N6
\Div0|auto_generated|divider|divider|op_10~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[97]~18_combout\) # (\Div0|auto_generated|divider|divider|StageOut[97]~17_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_10~22\ ))
-- \Div0|auto_generated|divider|divider|op_10~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[97]~18_combout\) # (\Div0|auto_generated|divider|divider|StageOut[97]~17_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_10~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~17_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~18_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_10~22\,
	sumout => \Div0|auto_generated|divider|divider|op_10~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~18\);

-- Location: LABCELL_X61_Y4_N9
\Div0|auto_generated|divider|divider|op_10~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[98]~15_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_10~18\ ))
-- \Div0|auto_generated|divider|divider|op_10~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[98]~15_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_10~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~15_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_10~18\,
	sumout => \Div0|auto_generated|divider|divider|op_10~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~14\);

-- Location: LABCELL_X61_Y4_N12
\Div0|auto_generated|divider|divider|op_10~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~9_sumout\ = SUM(( ((\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[99]~7_combout\) ) + ( 
-- !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_10~14\ ))
-- \Div0|auto_generated|divider|divider|op_10~10\ = CARRY(( ((\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[99]~7_combout\) ) + ( 
-- !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_10~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~7_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~10_combout\,
	dataf => \ALT_INV_Add0~0_combout\,
	cin => \Div0|auto_generated|divider|divider|op_10~14\,
	sumout => \Div0|auto_generated|divider|divider|op_10~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~10\);

-- Location: LABCELL_X62_Y4_N57
\Div0|auto_generated|divider|divider|StageOut[93]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[93]~4_combout\ = ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_8~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000000000000000000000111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~9_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[93]~4_combout\);

-- Location: LABCELL_X62_Y4_N36
\Div0|auto_generated|divider|divider|StageOut[93]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[93]~6_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ & ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~5_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[93]~6_combout\);

-- Location: LABCELL_X61_Y4_N15
\Div0|auto_generated|divider|divider|op_10~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_9~1_sumout\ & (\Div0|auto_generated|divider|divider|op_9~9_sumout\)) # (\Div0|auto_generated|divider|divider|op_9~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[93]~6_combout\) # (\Div0|auto_generated|divider|divider|StageOut[93]~4_combout\)))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_10~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000100011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_9~9_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~4_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~6_combout\,
	cin => \Div0|auto_generated|divider|divider|op_10~10\,
	cout => \Div0|auto_generated|divider|divider|op_10~6_cout\);

-- Location: LABCELL_X61_Y4_N18
\Div0|auto_generated|divider|divider|op_10~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_10~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_10~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_10~1_sumout\);

-- Location: LABCELL_X62_Y4_N3
\Div0|auto_generated|divider|divider|StageOut[99]~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[99]~11_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\ & ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~10_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[99]~11_combout\);

-- Location: LABCELL_X61_Y4_N24
\Div0|auto_generated|divider|divider|StageOut[104]~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\ = ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[97]~18_combout\) # (\Div0|auto_generated|divider|divider|StageOut[97]~17_combout\) ) 
-- ) # ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_10~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_10~17_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~17_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~18_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\);

-- Location: LABCELL_X61_Y3_N36
\Div0|auto_generated|divider|divider|StageOut[96]~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[96]~21_combout\ = ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_9~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[96]~21_combout\);

-- Location: LABCELL_X61_Y4_N36
\Div0|auto_generated|divider|divider|op_11~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_11~30_cout\);

-- Location: LABCELL_X61_Y4_N39
\Div0|auto_generated|divider|divider|op_11~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_11~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_11~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_11~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_11~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_11~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~22\);

-- Location: LABCELL_X61_Y4_N42
\Div0|auto_generated|divider|divider|op_11~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & \Div0|auto_generated|divider|divider|op_10~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_11~22\ ))
-- \Div0|auto_generated|divider|divider|op_11~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & \Div0|auto_generated|divider|divider|op_10~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_11~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~25_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_11~22\,
	sumout => \Div0|auto_generated|divider|divider|op_11~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~26\);

-- Location: LABCELL_X61_Y4_N45
\Div0|auto_generated|divider|divider|op_11~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[96]~21_combout\)) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_11~26\ ))
-- \Div0|auto_generated|divider|divider|op_11~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[96]~21_combout\)) ) + ( !SW_val(2) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_11~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[96]~21_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_11~26\,
	sumout => \Div0|auto_generated|divider|divider|op_11~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~18\);

-- Location: LABCELL_X61_Y4_N48
\Div0|auto_generated|divider|divider|op_11~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_11~18\ ))
-- \Div0|auto_generated|divider|divider|op_11~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_11~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101101000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~19_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_11~18\,
	sumout => \Div0|auto_generated|divider|divider|op_11~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~14\);

-- Location: LABCELL_X61_Y4_N51
\Div0|auto_generated|divider|divider|op_11~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[98]~15_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_11~14\ ))
-- \Div0|auto_generated|divider|divider|op_11~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[98]~15_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_11~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000101010100000000000000000000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~15_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~13_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_11~14\,
	sumout => \Div0|auto_generated|divider|divider|op_11~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~10\);

-- Location: LABCELL_X61_Y4_N54
\Div0|auto_generated|divider|divider|op_11~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_10~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[99]~11_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[99]~7_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_11~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011010100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~7_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_10~9_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~11_combout\,
	cin => \Div0|auto_generated|divider|divider|op_11~10\,
	cout => \Div0|auto_generated|divider|divider|op_11~6_cout\);

-- Location: LABCELL_X61_Y4_N57
\Div0|auto_generated|divider|divider|op_11~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_11~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_11~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_11~1_sumout\);

-- Location: LABCELL_X62_Y3_N9
\Div0|auto_generated|divider|divider|StageOut[105]~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[105]~12_combout\ = ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_10~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_10~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[105]~12_combout\);

-- Location: LABCELL_X62_Y3_N0
\Div0|auto_generated|divider|divider|StageOut[105]~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[105]~16_combout\ = ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[98]~15_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~15_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[105]~16_combout\);

-- Location: LABCELL_X62_Y3_N24
\Div0|auto_generated|divider|divider|StageOut[103]~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[103]~22_combout\ = ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[96]~21_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_10~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[96]~21_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[103]~22_combout\);

-- Location: LABCELL_X62_Y3_N18
\Div0|auto_generated|divider|divider|StageOut[102]~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[102]~28_combout\ = ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_10~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_10~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[102]~28_combout\);

-- Location: LABCELL_X62_Y3_N30
\Div0|auto_generated|divider|divider|op_12~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~9_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_12~10\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_12~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~10\);

-- Location: LABCELL_X62_Y3_N33
\Div0|auto_generated|divider|divider|op_12~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_11~1_sumout\) # (\Div0|auto_generated|divider|divider|op_11~21_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_12~10\ ))
-- \Div0|auto_generated|divider|divider|op_12~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_11~1_sumout\) # (\Div0|auto_generated|divider|divider|op_11~21_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_12~10\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_11~21_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_12~10\,
	sumout => \Div0|auto_generated|divider|divider|op_12~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~22\);

-- Location: LABCELL_X62_Y3_N36
\Div0|auto_generated|divider|divider|op_12~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[102]~28_combout\)) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~22\ ))
-- \Div0|auto_generated|divider|divider|op_12~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[102]~28_combout\)) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[102]~28_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~25_sumout\,
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~22\,
	sumout => \Div0|auto_generated|divider|divider|op_12~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~26\);

-- Location: LABCELL_X62_Y3_N39
\Div0|auto_generated|divider|divider|op_12~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[103]~22_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_12~26\ ))
-- \Div0|auto_generated|divider|divider|op_12~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[103]~22_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_12~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000001000111011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[103]~22_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~17_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~26\,
	sumout => \Div0|auto_generated|divider|divider|op_12~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~18\);

-- Location: LABCELL_X62_Y3_N42
\Div0|auto_generated|divider|divider|op_12~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[104]~19_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~18\ ))
-- \Div0|auto_generated|divider|divider|op_12~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[104]~19_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~19_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~13_sumout\,
	dataf => \ALT_INV_Add0~0_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~18\,
	sumout => \Div0|auto_generated|divider|divider|op_12~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~14\);

-- Location: LABCELL_X62_Y3_N45
\Div0|auto_generated|divider|divider|op_12~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_11~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[105]~16_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[105]~12_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_12~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~12_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~16_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~14\,
	cout => \Div0|auto_generated|divider|divider|op_12~6_cout\);

-- Location: LABCELL_X62_Y3_N48
\Div0|auto_generated|divider|divider|op_12~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_12~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_12~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_12~1_sumout\);

-- Location: LABCELL_X62_Y6_N30
\LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[5]~q\ & (!\display_clock:loopcount[7]~q\ & (!\display_clock:loopcount[6]~q\ $ 
-- (!\Div0|auto_generated|divider|divider|op_11~1_sumout\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[5]~q\ & (\display_clock:loopcount[7]~q\ & 
-- (!\display_clock:loopcount[6]~q\ $ (!\Div0|auto_generated|divider|divider|op_11~1_sumout\)))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (\display_clock:loopcount[5]~q\ & 
-- (!\display_clock:loopcount[7]~q\ & (!\display_clock:loopcount[6]~q\ $ (!\Div0|auto_generated|divider|divider|op_11~1_sumout\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( 
-- (\display_clock:loopcount[5]~q\ & (\display_clock:loopcount[7]~q\ & (!\display_clock:loopcount[6]~q\ $ (!\Div0|auto_generated|divider|divider|op_11~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000100000100000100000000000010000010000010000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[5]~q\,
	datab => \ALT_INV_display_clock:loopcount[6]~q\,
	datac => \ALT_INV_display_clock:loopcount[7]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \LessThan0~0_combout\);

-- Location: LABCELL_X62_Y3_N54
\Div0|auto_generated|divider|divider|StageOut[117]~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\ = ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~17_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[103]~22_combout\)) ) ) # ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000101111101010000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[103]~22_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_12~17_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\);

-- Location: LABCELL_X62_Y4_N45
\Div0|auto_generated|divider|divider|StageOut[111]~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[111]~20_combout\ = ( \Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\ & ( \Div0|auto_generated|divider|divider|op_11~13_sumout\ ) ) ) # ( !\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( !\Div0|auto_generated|divider|divider|StageOut[104]~19_combout\ & 
-- ( \Div0|auto_generated|divider|divider|op_11~13_sumout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000000000000000000001111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~13_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~19_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[111]~20_combout\);

-- Location: LABCELL_X62_Y3_N27
\Div0|auto_generated|divider|divider|StageOut[116]~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\ = ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~25_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[102]~28_combout\)) ) ) # ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100110101001101010011010100110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[102]~28_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_11~25_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_12~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\);

-- Location: LABCELL_X62_Y3_N12
\Div0|auto_generated|divider|divider|StageOut[115]~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[115]~24_combout\ = ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[115]~24_combout\);

-- Location: LABCELL_X62_Y3_N15
\Div0|auto_generated|divider|divider|StageOut[115]~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[115]~25_combout\ = ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_11~1_sumout\) # (\Div0|auto_generated|divider|divider|op_11~21_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~21_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[115]~25_combout\);

-- Location: LABCELL_X63_Y3_N30
\Div0|auto_generated|divider|divider|op_14~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_14~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_14~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~26\);

-- Location: LABCELL_X63_Y3_N33
\Div0|auto_generated|divider|divider|op_14~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~9_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & \Div0|auto_generated|divider|divider|op_12~9_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_14~26\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_14~10\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & \Div0|auto_generated|divider|divider|op_12~9_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_14~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000111100000000000000001001100110011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(1),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~9_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_14~26\,
	sumout => \Div0|auto_generated|divider|divider|op_14~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~10\);

-- Location: LABCELL_X63_Y3_N36
\Div0|auto_generated|divider|divider|op_14~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[115]~25_combout\) # (\Div0|auto_generated|divider|divider|StageOut[115]~24_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_14~10\ ))
-- \Div0|auto_generated|divider|divider|op_14~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[115]~25_combout\) # (\Div0|auto_generated|divider|divider|StageOut[115]~24_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_14~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~24_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~25_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_14~10\,
	sumout => \Div0|auto_generated|divider|divider|op_14~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~18\);

-- Location: LABCELL_X63_Y3_N39
\Div0|auto_generated|divider|divider|op_14~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~21_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_14~18\ ))
-- \Div0|auto_generated|divider|divider|op_14~22\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_14~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[116]~29_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_14~18\,
	sumout => \Div0|auto_generated|divider|divider|op_14~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~22\);

-- Location: LABCELL_X63_Y3_N42
\Div0|auto_generated|divider|divider|op_14~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_14~22\ ))
-- \Div0|auto_generated|divider|divider|op_14~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_14~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~23_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_14~22\,
	sumout => \Div0|auto_generated|divider|divider|op_14~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~14\);

-- Location: LABCELL_X63_Y3_N45
\Div0|auto_generated|divider|divider|op_14~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_12~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_12~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[111]~20_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_14~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[111]~20_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_12~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_14~14\,
	cout => \Div0|auto_generated|divider|divider|op_14~6_cout\);

-- Location: LABCELL_X63_Y3_N48
\Div0|auto_generated|divider|divider|op_14~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_14~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_14~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_14~1_sumout\);

-- Location: LABCELL_X63_Y3_N54
\Div0|auto_generated|divider|divider|StageOut[123]~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[123]~30_combout\ = ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_14~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_14~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[116]~29_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[123]~30_combout\);

-- Location: LABCELL_X63_Y3_N27
\Div0|auto_generated|divider|divider|StageOut[122]~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\ = ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[115]~25_combout\) # (\Div0|auto_generated|divider|divider|StageOut[115]~24_combout\) 
-- ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_14~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~24_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~25_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\);

-- Location: LABCELL_X63_Y3_N24
\Div0|auto_generated|divider|divider|StageOut[121]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[121]~0_combout\ = ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_14~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_14~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[121]~0_combout\);

-- Location: LABCELL_X62_Y3_N57
\Div0|auto_generated|divider|divider|StageOut[121]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[121]~1_combout\ = ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_12~9_sumout\ & \Div0|auto_generated|divider|divider|op_14~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[121]~1_combout\);

-- Location: LABCELL_X63_Y3_N0
\Div0|auto_generated|divider|divider|op_15~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_15~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_15~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~26\);

-- Location: LABCELL_X63_Y3_N3
\Div0|auto_generated|divider|divider|op_15~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_14~25_sumout\ & !\Div0|auto_generated|divider|divider|op_14~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_15~26\ ))
-- \Div0|auto_generated|divider|divider|op_15~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_14~25_sumout\ & !\Div0|auto_generated|divider|divider|op_14~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_15~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_14~25_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_15~26\,
	sumout => \Div0|auto_generated|divider|divider|op_15~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~22\);

-- Location: LABCELL_X63_Y3_N6
\Div0|auto_generated|divider|divider|op_15~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~9_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[121]~1_combout\) # (\Div0|auto_generated|divider|divider|StageOut[121]~0_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_15~22\ ))
-- \Div0|auto_generated|divider|divider|op_15~10\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[121]~1_combout\) # (\Div0|auto_generated|divider|divider|StageOut[121]~0_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_15~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~0_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~1_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_15~22\,
	sumout => \Div0|auto_generated|divider|divider|op_15~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~10\);

-- Location: LABCELL_X63_Y3_N9
\Div0|auto_generated|divider|divider|op_15~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~17_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_15~10\ ))
-- \Div0|auto_generated|divider|divider|op_15~18\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_15~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[122]~26_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_15~10\,
	sumout => \Div0|auto_generated|divider|divider|op_15~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~18\);

-- Location: LABCELL_X63_Y3_N12
\Div0|auto_generated|divider|divider|op_15~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[123]~30_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_15~18\ ))
-- \Div0|auto_generated|divider|divider|op_15~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[123]~30_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_15~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[123]~30_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_15~18\,
	sumout => \Div0|auto_generated|divider|divider|op_15~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~14\);

-- Location: LABCELL_X63_Y3_N15
\Div0|auto_generated|divider|divider|op_15~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_14~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[117]~23_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_15~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~23_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_15~14\,
	cout => \Div0|auto_generated|divider|divider|op_15~6_cout\);

-- Location: LABCELL_X63_Y3_N18
\Div0|auto_generated|divider|divider|op_15~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_15~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_15~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_15~1_sumout\);

-- Location: LABCELL_X62_Y6_N24
\LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = !\display_clock:loopcount[4]~q\ $ (!\Div0|auto_generated|divider|divider|op_14~1_sumout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001111001100001100111100110000110011110011000011001111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[4]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	combout => \LessThan0~1_combout\);

-- Location: LABCELL_X62_Y6_N54
\LessThan0~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~6_combout\ = ( \LessThan0~1_combout\ & ( (\LessThan0~0_combout\ & (!\display_clock:loopcount[3]~q\ $ (!\Div0|auto_generated|divider|divider|op_15~1_sumout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010010000100100001001000010010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[3]~q\,
	datab => \ALT_INV_LessThan0~0_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	dataf => \ALT_INV_LessThan0~1_combout\,
	combout => \LessThan0~6_combout\);

-- Location: FF_X63_Y6_N34
\display_clock:loopcount[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~25_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[1]~DUPLICATE_q\);

-- Location: LABCELL_X63_Y4_N54
\Div0|auto_generated|divider|divider|StageOut[129]~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[129]~27_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_15~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[122]~26_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_15~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[129]~27_combout\);

-- Location: LABCELL_X63_Y3_N57
\Div0|auto_generated|divider|divider|StageOut[128]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[121]~1_combout\) # (\Div0|auto_generated|divider|divider|StageOut[121]~0_combout\) ) 
-- ) # ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_15~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111101010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~0_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_15~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~1_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\);

-- Location: LABCELL_X62_Y4_N51
\Div0|auto_generated|divider|divider|StageOut[127]~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[127]~77_combout\ = ( \Div0|auto_generated|divider|divider|op_15~21_sumout\ & ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_15~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[127]~77_combout\);

-- Location: LABCELL_X62_Y4_N12
\Div0|auto_generated|divider|divider|StageOut[127]~78\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[127]~78_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_14~25_sumout\ & !\Div0|auto_generated|divider|divider|op_14~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_14~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[127]~78_combout\);

-- Location: LABCELL_X63_Y4_N30
\Div0|auto_generated|divider|divider|op_16~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_16~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_16~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~26\);

-- Location: LABCELL_X63_Y4_N33
\Div0|auto_generated|divider|divider|op_16~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~21_sumout\ = SUM(( !SW_val(1) $ (SW_val(0)) ) + ( (!\Div0|auto_generated|divider|divider|op_15~1_sumout\ & \Div0|auto_generated|divider|divider|op_15~25_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_16~26\ ))
-- \Div0|auto_generated|divider|divider|op_16~22\ = CARRY(( !SW_val(1) $ (SW_val(0)) ) + ( (!\Div0|auto_generated|divider|divider|op_15~1_sumout\ & \Div0|auto_generated|divider|divider|op_15~25_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_16~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000111100000000000000001001100110011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_16~26\,
	sumout => \Div0|auto_generated|divider|divider|op_16~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~22\);

-- Location: LABCELL_X63_Y4_N36
\Div0|auto_generated|divider|divider|op_16~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[127]~78_combout\) # (\Div0|auto_generated|divider|divider|StageOut[127]~77_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_16~22\ ))
-- \Div0|auto_generated|divider|divider|op_16~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[127]~78_combout\) # (\Div0|auto_generated|divider|divider|StageOut[127]~77_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_16~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~77_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~78_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_16~22\,
	sumout => \Div0|auto_generated|divider|divider|op_16~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~18\);

-- Location: LABCELL_X63_Y4_N39
\Div0|auto_generated|divider|divider|op_16~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_16~18\ ))
-- \Div0|auto_generated|divider|divider|op_16~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_16~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[128]~2_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_16~18\,
	sumout => \Div0|auto_generated|divider|divider|op_16~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~10\);

-- Location: LABCELL_X63_Y4_N42
\Div0|auto_generated|divider|divider|op_16~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[129]~27_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_16~10\ ))
-- \Div0|auto_generated|divider|divider|op_16~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[129]~27_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_16~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[129]~27_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_16~10\,
	sumout => \Div0|auto_generated|divider|divider|op_16~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~14\);

-- Location: LABCELL_X63_Y4_N45
\Div0|auto_generated|divider|divider|op_16~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_15~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_15~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[123]~30_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_16~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[123]~30_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_15~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_16~14\,
	cout => \Div0|auto_generated|divider|divider|op_16~6_cout\);

-- Location: LABCELL_X63_Y4_N48
\Div0|auto_generated|divider|divider|op_16~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_16~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_16~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_16~1_sumout\);

-- Location: LABCELL_X62_Y6_N18
\LessThan0~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~7_combout\ = ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[6]~q\ & (!\display_clock:loopcount[7]~q\ & 
-- !\Div0|auto_generated|divider|divider|op_11~1_sumout\)) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[7]~q\) # ((!\display_clock:loopcount[6]~q\ & 
-- !\Div0|auto_generated|divider|divider|op_11~1_sumout\)) ) ) ) # ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[7]~q\ & ((!\display_clock:loopcount[5]~q\ & 
-- ((!\display_clock:loopcount[6]~q\) # (!\Div0|auto_generated|divider|divider|op_11~1_sumout\))) # (\display_clock:loopcount[5]~q\ & (!\display_clock:loopcount[6]~q\ & !\Div0|auto_generated|divider|divider|op_11~1_sumout\)))) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[7]~q\) # ((!\display_clock:loopcount[5]~q\ & ((!\display_clock:loopcount[6]~q\) # 
-- (!\Div0|auto_generated|divider|divider|op_11~1_sumout\))) # (\display_clock:loopcount[5]~q\ & (!\display_clock:loopcount[6]~q\ & !\Div0|auto_generated|divider|divider|op_11~1_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111011111000111000001000000011111100111100001100000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[5]~q\,
	datab => \ALT_INV_display_clock:loopcount[6]~q\,
	datac => \ALT_INV_display_clock:loopcount[7]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \LessThan0~7_combout\);

-- Location: LABCELL_X62_Y6_N36
\LessThan0~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~8_combout\ = ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( !\LessThan0~7_combout\ ) ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (!\LessThan0~7_combout\ & ((!\LessThan0~0_combout\) # (\display_clock:loopcount[4]~q\))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (!\LessThan0~7_combout\ & (((!\LessThan0~0_combout\) # (\display_clock:loopcount[3]~q\)) # (\display_clock:loopcount[4]~q\))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (!\LessThan0~7_combout\ & ((!\LessThan0~0_combout\) # ((\display_clock:loopcount[4]~q\ & \display_clock:loopcount[3]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101000000010101010100010101010101010001000101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~7_combout\,
	datab => \ALT_INV_display_clock:loopcount[4]~q\,
	datac => \ALT_INV_display_clock:loopcount[3]~q\,
	datad => \ALT_INV_LessThan0~0_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \LessThan0~8_combout\);

-- Location: LABCELL_X63_Y4_N24
\Div0|auto_generated|divider|divider|StageOut[135]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[135]~3_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_16~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_16~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[128]~2_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[135]~3_combout\);

-- Location: LABCELL_X63_Y4_N57
\Div0|auto_generated|divider|divider|StageOut[134]~79\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[127]~77_combout\) # (\Div0|auto_generated|divider|divider|StageOut[127]~78_combout\) 
-- ) ) # ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_16~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~78_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~77_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_16~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\);

-- Location: LABCELL_X64_Y4_N30
\Div0|auto_generated|divider|divider|StageOut[133]~82\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[133]~82_combout\ = ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_16~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~21_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[133]~82_combout\);

-- Location: LABCELL_X64_Y4_N21
\Div0|auto_generated|divider|divider|StageOut[133]~83\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[133]~83_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_15~25_sumout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[133]~83_combout\);

-- Location: LABCELL_X63_Y4_N0
\Div0|auto_generated|divider|divider|op_17~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_17~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_17~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~26\);

-- Location: LABCELL_X63_Y4_N3
\Div0|auto_generated|divider|divider|op_17~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~21_sumout\ = SUM(( !SW_val(1) $ (SW_val(0)) ) + ( (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & \Div0|auto_generated|divider|divider|op_16~25_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_17~26\ ))
-- \Div0|auto_generated|divider|divider|op_17~22\ = CARRY(( !SW_val(1) $ (SW_val(0)) ) + ( (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & \Div0|auto_generated|divider|divider|op_16~25_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_17~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000111100000000000000001001100110011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_17~26\,
	sumout => \Div0|auto_generated|divider|divider|op_17~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~22\);

-- Location: LABCELL_X63_Y4_N6
\Div0|auto_generated|divider|divider|op_17~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[133]~83_combout\) # (\Div0|auto_generated|divider|divider|StageOut[133]~82_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_17~22\ ))
-- \Div0|auto_generated|divider|divider|op_17~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[133]~83_combout\) # (\Div0|auto_generated|divider|divider|StageOut[133]~82_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_17~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~82_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~83_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_17~22\,
	sumout => \Div0|auto_generated|divider|divider|op_17~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~18\);

-- Location: LABCELL_X63_Y4_N9
\Div0|auto_generated|divider|divider|op_17~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_17~18\ ))
-- \Div0|auto_generated|divider|divider|op_17~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_17~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~79_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_17~18\,
	sumout => \Div0|auto_generated|divider|divider|op_17~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~14\);

-- Location: LABCELL_X63_Y4_N12
\Div0|auto_generated|divider|divider|op_17~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[135]~3_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_17~14\ ))
-- \Div0|auto_generated|divider|divider|op_17~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[135]~3_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_17~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[135]~3_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_17~14\,
	sumout => \Div0|auto_generated|divider|divider|op_17~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~10\);

-- Location: LABCELL_X63_Y4_N15
\Div0|auto_generated|divider|divider|op_17~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_16~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_16~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[129]~27_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_17~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[129]~27_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_16~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_17~10\,
	cout => \Div0|auto_generated|divider|divider|op_17~6_cout\);

-- Location: LABCELL_X63_Y4_N18
\Div0|auto_generated|divider|divider|op_17~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_17~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_17~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_17~1_sumout\);

-- Location: LABCELL_X62_Y6_N3
\LessThan0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~9_combout\ = ( \LessThan0~8_combout\ & ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( (!\LessThan0~6_combout\) # ((\Div0|auto_generated|divider|divider|op_16~1_sumout\) # (\display_clock:loopcount[2]~q\)) ) ) ) # ( 
-- \LessThan0~8_combout\ & ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( (!\LessThan0~6_combout\) # ((!\display_clock:loopcount[2]~q\ & (\display_clock:loopcount[1]~DUPLICATE_q\ & \Div0|auto_generated|divider|divider|op_16~1_sumout\)) # 
-- (\display_clock:loopcount[2]~q\ & ((\Div0|auto_generated|divider|divider|op_16~1_sumout\) # (\display_clock:loopcount[1]~DUPLICATE_q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010111011111100000000000000001011101111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~6_combout\,
	datab => \ALT_INV_display_clock:loopcount[2]~q\,
	datac => \ALT_INV_display_clock:loopcount[1]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	datae => \ALT_INV_LessThan0~8_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \LessThan0~9_combout\);

-- Location: LABCELL_X62_Y6_N57
\LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( !\display_clock:loopcount[3]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \display_clock:loopcount[3]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010110101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[3]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \LessThan0~2_combout\);

-- Location: LABCELL_X62_Y6_N27
\LessThan0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~4_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( !\display_clock:loopcount[2]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \display_clock:loopcount[2]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010110101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[2]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \LessThan0~4_combout\);

-- Location: LABCELL_X62_Y6_N42
\LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( !\display_clock:loopcount[1]~DUPLICATE_q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( \display_clock:loopcount[1]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001111001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[1]~DUPLICATE_q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \LessThan0~3_combout\);

-- Location: LABCELL_X62_Y6_N12
\LessThan0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~5_combout\ = ( \LessThan0~4_combout\ & ( \LessThan0~3_combout\ & ( (!\display_clock:loopcount[0]~q\ & (\LessThan0~2_combout\ & (\LessThan0~1_combout\ & \LessThan0~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[0]~q\,
	datab => \ALT_INV_LessThan0~2_combout\,
	datac => \ALT_INV_LessThan0~1_combout\,
	datad => \ALT_INV_LessThan0~0_combout\,
	datae => \ALT_INV_LessThan0~4_combout\,
	dataf => \ALT_INV_LessThan0~3_combout\,
	combout => \LessThan0~5_combout\);

-- Location: LABCELL_X63_Y4_N27
\Div0|auto_generated|divider|divider|StageOut[141]~80\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[141]~80_combout\ = ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_17~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_17~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~79_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[141]~80_combout\);

-- Location: LABCELL_X64_Y4_N54
\Div0|auto_generated|divider|divider|StageOut[140]~84\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[140]~84_combout\ = ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[133]~83_combout\) # (\Div0|auto_generated|divider|divider|StageOut[133]~82_combout\) 
-- ) ) # ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_17~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~82_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~83_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_17~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[140]~84_combout\);

-- Location: LABCELL_X62_Y4_N6
\Div0|auto_generated|divider|divider|StageOut[139]~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[139]~85_combout\ = ( \Div0|auto_generated|divider|divider|op_17~21_sumout\ & ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_17~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[139]~85_combout\);

-- Location: LABCELL_X64_Y4_N9
\Div0|auto_generated|divider|divider|StageOut[139]~86\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[139]~86_combout\ = ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_16~25_sumout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[139]~86_combout\);

-- Location: LABCELL_X63_Y6_N0
\Div0|auto_generated|divider|divider|op_18~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~26_cout\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_18~26_cout\);

-- Location: LABCELL_X63_Y6_N3
\Div0|auto_generated|divider|divider|op_18~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~22_cout\ = CARRY(( (\Div0|auto_generated|divider|divider|op_17~25_sumout\ & !\Div0|auto_generated|divider|divider|op_17~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_18~26_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_17~25_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_18~26_cout\,
	cout => \Div0|auto_generated|divider|divider|op_18~22_cout\);

-- Location: LABCELL_X63_Y6_N6
\Div0|auto_generated|divider|divider|op_18~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~18_cout\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[139]~86_combout\) # (\Div0|auto_generated|divider|divider|StageOut[139]~85_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_18~22_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~85_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~86_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_18~22_cout\,
	cout => \Div0|auto_generated|divider|divider|op_18~18_cout\);

-- Location: LABCELL_X63_Y6_N9
\Div0|auto_generated|divider|divider|op_18~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~14_cout\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[140]~84_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_18~18_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[140]~84_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_18~18_cout\,
	cout => \Div0|auto_generated|divider|divider|op_18~14_cout\);

-- Location: LABCELL_X63_Y6_N12
\Div0|auto_generated|divider|divider|op_18~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~10_cout\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[141]~80_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_18~14_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[141]~80_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_18~14_cout\,
	cout => \Div0|auto_generated|divider|divider|op_18~10_cout\);

-- Location: LABCELL_X63_Y6_N15
\Div0|auto_generated|divider|divider|op_18~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_17~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_17~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[135]~3_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_18~10_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[135]~3_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_17~9_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_18~10_cout\,
	cout => \Div0|auto_generated|divider|divider|op_18~6_cout\);

-- Location: LABCELL_X63_Y6_N18
\Div0|auto_generated|divider|divider|op_18~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_18~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_18~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_18~1_sumout\);

-- Location: LABCELL_X63_Y6_N24
\LessThan0~32\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~32_combout\ = ( \LessThan0~5_combout\ & ( \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (!\LessThan0~31_combout\) # ((\LessThan0~35_combout\ & ((!\LessThan0~34_combout\) # (\LessThan0~9_combout\)))) ) ) ) # ( !\LessThan0~5_combout\ & 
-- ( \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (!\LessThan0~31_combout\) # ((\LessThan0~35_combout\ & ((!\LessThan0~34_combout\) # (\LessThan0~9_combout\)))) ) ) ) # ( \LessThan0~5_combout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (!\LessThan0~31_combout\) # ((!\LessThan0~34_combout\ & \LessThan0~35_combout\)) ) ) ) # ( !\LessThan0~5_combout\ & ( !\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( 
-- (!\LessThan0~31_combout\) # ((\LessThan0~35_combout\ & ((!\LessThan0~34_combout\) # (\LessThan0~9_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111001011110011111100101111001011110010111100111111001011110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~34_combout\,
	datab => \ALT_INV_LessThan0~35_combout\,
	datac => \ALT_INV_LessThan0~31_combout\,
	datad => \ALT_INV_LessThan0~9_combout\,
	datae => \ALT_INV_LessThan0~5_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	combout => \LessThan0~32_combout\);

-- Location: FF_X63_Y6_N31
\display_clock:loopcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~21_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[0]~q\);

-- Location: LABCELL_X63_Y6_N33
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( \display_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~26\ = CARRY(( \display_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[1]~q\,
	cin => \Add1~22\,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: FF_X63_Y6_N35
\display_clock:loopcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~25_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[1]~q\);

-- Location: LABCELL_X63_Y6_N36
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( \display_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~30\ = CARRY(( \display_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[2]~q\,
	cin => \Add1~26\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: FF_X63_Y6_N37
\display_clock:loopcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~29_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[2]~q\);

-- Location: LABCELL_X63_Y6_N39
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( \display_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~18\ = CARRY(( \display_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[3]~q\,
	cin => \Add1~30\,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: FF_X63_Y6_N41
\display_clock:loopcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~17_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[3]~q\);

-- Location: LABCELL_X63_Y6_N42
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( \display_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~14\ = CARRY(( \display_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[4]~q\,
	cin => \Add1~18\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\);

-- Location: FF_X63_Y6_N43
\display_clock:loopcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~13_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[4]~q\);

-- Location: LABCELL_X63_Y6_N45
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( \display_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add1~14\ ))
-- \Add1~10\ = CARRY(( \display_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[5]~q\,
	cin => \Add1~14\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: FF_X63_Y6_N47
\display_clock:loopcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~9_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[5]~q\);

-- Location: LABCELL_X63_Y6_N48
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( \display_clock:loopcount[6]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~6\ = CARRY(( \display_clock:loopcount[6]~DUPLICATE_q\ ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[6]~DUPLICATE_q\,
	cin => \Add1~10\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: FF_X63_Y6_N49
\display_clock:loopcount[6]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[6]~DUPLICATE_q\);

-- Location: LABCELL_X63_Y6_N51
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( \display_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add1~6\ ))
-- \Add1~2\ = CARRY(( \display_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[7]~q\,
	cin => \Add1~6\,
	sumout => \Add1~1_sumout\,
	cout => \Add1~2\);

-- Location: FF_X63_Y6_N53
\display_clock:loopcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~1_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[7]~q\);

-- Location: LABCELL_X63_Y6_N54
\Add1~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~53_sumout\ = SUM(( \display_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add1~2\ ))
-- \Add1~54\ = CARRY(( \display_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[8]~q\,
	cin => \Add1~2\,
	sumout => \Add1~53_sumout\,
	cout => \Add1~54\);

-- Location: FF_X63_Y6_N55
\display_clock:loopcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~53_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[8]~q\);

-- Location: LABCELL_X63_Y6_N57
\Add1~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~57_sumout\ = SUM(( \display_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add1~54\ ))
-- \Add1~58\ = CARRY(( \display_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add1~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[9]~q\,
	cin => \Add1~54\,
	sumout => \Add1~57_sumout\,
	cout => \Add1~58\);

-- Location: FF_X63_Y6_N58
\display_clock:loopcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~57_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[9]~q\);

-- Location: LABCELL_X63_Y5_N0
\Add1~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~49_sumout\ = SUM(( \display_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add1~58\ ))
-- \Add1~50\ = CARRY(( \display_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add1~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[10]~q\,
	cin => \Add1~58\,
	sumout => \Add1~49_sumout\,
	cout => \Add1~50\);

-- Location: FF_X62_Y6_N34
\display_clock:loopcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~49_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[10]~q\);

-- Location: LABCELL_X63_Y5_N3
\Add1~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~45_sumout\ = SUM(( \display_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add1~50\ ))
-- \Add1~46\ = CARRY(( \display_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add1~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[11]~q\,
	cin => \Add1~50\,
	sumout => \Add1~45_sumout\,
	cout => \Add1~46\);

-- Location: FF_X63_Y5_N5
\display_clock:loopcount[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~45_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[11]~q\);

-- Location: LABCELL_X63_Y5_N6
\Add1~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~41_sumout\ = SUM(( \display_clock:loopcount[12]~q\ ) + ( GND ) + ( \Add1~46\ ))
-- \Add1~42\ = CARRY(( \display_clock:loopcount[12]~q\ ) + ( GND ) + ( \Add1~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[12]~q\,
	cin => \Add1~46\,
	sumout => \Add1~41_sumout\,
	cout => \Add1~42\);

-- Location: FF_X63_Y5_N7
\display_clock:loopcount[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~41_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[12]~q\);

-- Location: LABCELL_X63_Y5_N9
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( \display_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add1~42\ ))
-- \Add1~38\ = CARRY(( \display_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add1~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[13]~q\,
	cin => \Add1~42\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: FF_X63_Y6_N20
\display_clock:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~37_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[13]~q\);

-- Location: LABCELL_X63_Y5_N12
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( \display_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~34\ = CARRY(( \display_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[14]~q\,
	cin => \Add1~38\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: FF_X62_Y6_N1
\display_clock:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~33_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[14]~q\);

-- Location: LABCELL_X63_Y5_N15
\Add1~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~81_sumout\ = SUM(( \display_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~82\ = CARRY(( \display_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[15]~q\,
	cin => \Add1~34\,
	sumout => \Add1~81_sumout\,
	cout => \Add1~82\);

-- Location: FF_X63_Y5_N17
\display_clock:loopcount[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~81_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[15]~q\);

-- Location: LABCELL_X63_Y5_N18
\Add1~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~85_sumout\ = SUM(( \display_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add1~82\ ))
-- \Add1~86\ = CARRY(( \display_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add1~82\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[16]~q\,
	cin => \Add1~82\,
	sumout => \Add1~85_sumout\,
	cout => \Add1~86\);

-- Location: FF_X63_Y5_N19
\display_clock:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~85_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[16]~q\);

-- Location: LABCELL_X63_Y5_N21
\Add1~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~77_sumout\ = SUM(( \display_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add1~86\ ))
-- \Add1~78\ = CARRY(( \display_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add1~86\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[17]~q\,
	cin => \Add1~86\,
	sumout => \Add1~77_sumout\,
	cout => \Add1~78\);

-- Location: FF_X63_Y6_N22
\display_clock:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~77_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[17]~q\);

-- Location: LABCELL_X63_Y5_N24
\Add1~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~73_sumout\ = SUM(( \display_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add1~78\ ))
-- \Add1~74\ = CARRY(( \display_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add1~78\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[18]~q\,
	cin => \Add1~78\,
	sumout => \Add1~73_sumout\,
	cout => \Add1~74\);

-- Location: FF_X63_Y5_N26
\display_clock:loopcount[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~73_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[18]~q\);

-- Location: LABCELL_X63_Y5_N27
\Add1~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~69_sumout\ = SUM(( \display_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add1~74\ ))
-- \Add1~70\ = CARRY(( \display_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add1~74\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[19]~q\,
	cin => \Add1~74\,
	sumout => \Add1~69_sumout\,
	cout => \Add1~70\);

-- Location: FF_X63_Y5_N29
\display_clock:loopcount[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~69_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[19]~q\);

-- Location: LABCELL_X63_Y5_N30
\Add1~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~65_sumout\ = SUM(( \display_clock:loopcount[20]~q\ ) + ( GND ) + ( \Add1~70\ ))
-- \Add1~66\ = CARRY(( \display_clock:loopcount[20]~q\ ) + ( GND ) + ( \Add1~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[20]~q\,
	cin => \Add1~70\,
	sumout => \Add1~65_sumout\,
	cout => \Add1~66\);

-- Location: FF_X63_Y5_N32
\display_clock:loopcount[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~65_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[20]~q\);

-- Location: LABCELL_X63_Y5_N33
\Add1~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~61_sumout\ = SUM(( \display_clock:loopcount[21]~q\ ) + ( GND ) + ( \Add1~66\ ))
-- \Add1~62\ = CARRY(( \display_clock:loopcount[21]~q\ ) + ( GND ) + ( \Add1~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[21]~q\,
	cin => \Add1~66\,
	sumout => \Add1~61_sumout\,
	cout => \Add1~62\);

-- Location: FF_X63_Y5_N35
\display_clock:loopcount[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~61_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[21]~q\);

-- Location: LABCELL_X63_Y5_N36
\Add1~97\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~97_sumout\ = SUM(( \display_clock:loopcount[22]~q\ ) + ( GND ) + ( \Add1~62\ ))
-- \Add1~98\ = CARRY(( \display_clock:loopcount[22]~q\ ) + ( GND ) + ( \Add1~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[22]~q\,
	cin => \Add1~62\,
	sumout => \Add1~97_sumout\,
	cout => \Add1~98\);

-- Location: FF_X63_Y5_N37
\display_clock:loopcount[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~97_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[22]~q\);

-- Location: LABCELL_X63_Y5_N39
\Add1~93\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~93_sumout\ = SUM(( \display_clock:loopcount[23]~q\ ) + ( GND ) + ( \Add1~98\ ))
-- \Add1~94\ = CARRY(( \display_clock:loopcount[23]~q\ ) + ( GND ) + ( \Add1~98\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[23]~q\,
	cin => \Add1~98\,
	sumout => \Add1~93_sumout\,
	cout => \Add1~94\);

-- Location: FF_X63_Y5_N41
\display_clock:loopcount[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~93_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[23]~q\);

-- Location: FF_X63_Y6_N26
\display_clock:loopcount[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~89_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[24]~q\);

-- Location: LABCELL_X61_Y6_N30
\LessThan0~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~30_combout\ = ( \Div0|auto_generated|divider|divider|sel\(0) & ( \Div0|auto_generated|divider|divider|selnose\(52) & ( (!\display_clock:loopcount[24]~q\) # ((!\Div0|auto_generated|divider|divider|selnose\(26) & 
-- !\display_clock:loopcount[23]~q\)) ) ) ) # ( !\Div0|auto_generated|divider|divider|sel\(0) & ( \Div0|auto_generated|divider|divider|selnose\(52) & ( (!\Div0|auto_generated|divider|divider|selnose\(26) & (!\display_clock:loopcount[24]~q\ & 
-- !\display_clock:loopcount[23]~q\)) ) ) ) # ( \Div0|auto_generated|divider|divider|sel\(0) & ( !\Div0|auto_generated|divider|divider|selnose\(52) & ( (!\display_clock:loopcount[24]~q\) # ((!\Div0|auto_generated|divider|divider|selnose\(26) & 
-- ((!\display_clock:loopcount[23]~q\) # (!\display_clock:loopcount[22]~q\))) # (\Div0|auto_generated|divider|divider|selnose\(26) & (!\display_clock:loopcount[23]~q\ & !\display_clock:loopcount[22]~q\))) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|sel\(0) & ( !\Div0|auto_generated|divider|divider|selnose\(52) & ( (!\display_clock:loopcount[24]~q\ & ((!\Div0|auto_generated|divider|divider|selnose\(26) & ((!\display_clock:loopcount[23]~q\) # 
-- (!\display_clock:loopcount[22]~q\))) # (\Div0|auto_generated|divider|divider|selnose\(26) & (!\display_clock:loopcount[23]~q\ & !\display_clock:loopcount[22]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100100010000000111111101110110010000000100000001110110011101100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(26),
	datab => \ALT_INV_display_clock:loopcount[24]~q\,
	datac => \ALT_INV_display_clock:loopcount[23]~q\,
	datad => \ALT_INV_display_clock:loopcount[22]~q\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_sel\(0),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(52),
	combout => \LessThan0~30_combout\);

-- Location: LABCELL_X62_Y6_N45
\LessThan0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~33_combout\ = ( \LessThan0~18_combout\ & ( \LessThan0~27_combout\ ) ) # ( !\LessThan0~18_combout\ & ( (!\LessThan0~23_combout\ & \LessThan0~27_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010100000101000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~23_combout\,
	datac => \ALT_INV_LessThan0~27_combout\,
	dataf => \ALT_INV_LessThan0~18_combout\,
	combout => \LessThan0~33_combout\);

-- Location: LABCELL_X62_Y6_N6
\LessThan0~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~28_combout\ = ( \LessThan0~9_combout\ & ( \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( \LessThan0~33_combout\ ) ) ) # ( !\LessThan0~9_combout\ & ( \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (\LessThan0~33_combout\ & 
-- ((!\LessThan0~14_combout\) # (!\LessThan0~23_combout\))) ) ) ) # ( \LessThan0~9_combout\ & ( !\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (\LessThan0~33_combout\ & ((!\LessThan0~14_combout\) # ((!\LessThan0~23_combout\) # 
-- (!\LessThan0~5_combout\)))) ) ) ) # ( !\LessThan0~9_combout\ & ( !\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (\LessThan0~33_combout\ & ((!\LessThan0~14_combout\) # (!\LessThan0~23_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010001010100010101010101010001010100010101000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~33_combout\,
	datab => \ALT_INV_LessThan0~14_combout\,
	datac => \ALT_INV_LessThan0~23_combout\,
	datad => \ALT_INV_LessThan0~5_combout\,
	datae => \ALT_INV_LessThan0~9_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	combout => \LessThan0~28_combout\);

-- Location: LABCELL_X62_Y6_N48
\slow_clock~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \slow_clock~0_combout\ = ( \slow_clock~q\ & ( \LessThan0~28_combout\ & ( (!\KEY[0]~input_o\) # ((\LessThan0~30_combout\ & \LessThan0~31_combout\)) ) ) ) # ( !\slow_clock~q\ & ( \LessThan0~28_combout\ & ( (\KEY[0]~input_o\ & ((!\LessThan0~30_combout\) # 
-- (!\LessThan0~31_combout\))) ) ) ) # ( \slow_clock~q\ & ( !\LessThan0~28_combout\ & ( (!\KEY[0]~input_o\) # ((\LessThan0~31_combout\ & ((\LessThan0~29_combout\) # (\LessThan0~30_combout\)))) ) ) ) # ( !\slow_clock~q\ & ( !\LessThan0~28_combout\ & ( 
-- (\KEY[0]~input_o\ & ((!\LessThan0~31_combout\) # ((!\LessThan0~30_combout\ & !\LessThan0~29_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101100111111110001001100000000111011101111111100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~30_combout\,
	datab => \ALT_INV_LessThan0~31_combout\,
	datac => \ALT_INV_LessThan0~29_combout\,
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_slow_clock~q\,
	dataf => \ALT_INV_LessThan0~28_combout\,
	combout => \slow_clock~0_combout\);

-- Location: FF_X62_Y6_N50
slow_clock : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \slow_clock~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \slow_clock~q\);

-- Location: LABCELL_X66_Y2_N36
\go~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \go~0_combout\ = ( \go~q\ & ( \Equal0~0_combout\ & ( (!\Equal1~1_combout\) # ((!\Equal1~0_combout\) # ((!\KEYIN.exam_code1~q\) # (\Equal0~1_combout\))) ) ) ) # ( !\go~q\ & ( \Equal0~0_combout\ & ( (\KEYIN.exam_code1~q\ & \Equal0~1_combout\) ) ) ) # ( 
-- \go~q\ & ( !\Equal0~0_combout\ & ( (!\Equal1~1_combout\) # ((!\Equal1~0_combout\) # (!\KEYIN.exam_code1~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111101111111000000000000011111111111011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal1~1_combout\,
	datab => \ALT_INV_Equal1~0_combout\,
	datac => \ALT_INV_KEYIN.exam_code1~q\,
	datad => \ALT_INV_Equal0~1_combout\,
	datae => \ALT_INV_go~q\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \go~0_combout\);

-- Location: FF_X66_Y2_N37
go : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \go~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \go~q\);

-- Location: LABCELL_X68_Y5_N18
\Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = ( \TICKER.init1~q\ & ( \TICKER.init2~q\ & ( (!\TICKER.shift2~q\ & ((!\slow_clock~q\) # (\go~q\))) ) ) ) # ( !\TICKER.init1~q\ & ( \TICKER.init2~q\ & ( (!\TICKER.shift2~q\ & !\slow_clock~q\) ) ) ) # ( \TICKER.init1~q\ & ( 
-- !\TICKER.init2~q\ & ( !\TICKER.shift2~q\ ) ) ) # ( !\TICKER.init1~q\ & ( !\TICKER.init2~q\ & ( (!\TICKER.shift2~q\ & !\slow_clock~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110000000000110011001100110011001100000000001100110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => \ALT_INV_go~q\,
	datad => \ALT_INV_slow_clock~q\,
	datae => \ALT_INV_TICKER.init1~q\,
	dataf => \ALT_INV_TICKER.init2~q\,
	combout => \Selector3~0_combout\);

-- Location: FF_X68_Y5_N19
\TICKER.init1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector3~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.init1~q\);

-- Location: LABCELL_X68_Y5_N3
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = ( \TICKER.init2~q\ & ( \TICKER.init1~q\ & ( !\slow_clock~q\ ) ) ) # ( \TICKER.init2~q\ & ( !\TICKER.init1~q\ & ( !\slow_clock~q\ ) ) ) # ( !\TICKER.init2~q\ & ( !\TICKER.init1~q\ & ( !\slow_clock~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000000000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_slow_clock~q\,
	datae => \ALT_INV_TICKER.init2~q\,
	dataf => \ALT_INV_TICKER.init1~q\,
	combout => \Selector4~0_combout\);

-- Location: FF_X68_Y5_N4
\TICKER.init2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector4~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.init2~q\);

-- Location: MLABCELL_X65_Y5_N39
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = ( \slow_clock~q\ & ( (\TICKER.init2~q\ & \go~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001010000010100000000000000000000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.init2~q\,
	datac => \ALT_INV_go~q\,
	datae => \ALT_INV_slow_clock~q\,
	combout => \Selector5~0_combout\);

-- Location: FF_X65_Y5_N41
\TICKER.shift1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector5~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.shift1~q\);

-- Location: LABCELL_X68_Y5_N42
\TICKER.shift2~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \TICKER.shift2~feeder_combout\ = \TICKER.shift1~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_TICKER.shift1~q\,
	combout => \TICKER.shift2~feeder_combout\);

-- Location: FF_X68_Y5_N44
\TICKER.shift2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \TICKER.shift2~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.shift2~q\);

-- Location: LABCELL_X70_Y5_N30
\align[8]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[8]~feeder_combout\ = align(7)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(7),
	combout => \align[8]~feeder_combout\);

-- Location: FF_X70_Y5_N32
\align[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[8]~feeder_combout\,
	asdata => align(9),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(8));

-- Location: LABCELL_X70_Y5_N0
\align[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[9]~feeder_combout\ = align(8)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(8),
	combout => \align[9]~feeder_combout\);

-- Location: FF_X70_Y5_N2
\align[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[9]~feeder_combout\,
	asdata => align(10),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(9));

-- Location: LABCELL_X70_Y5_N3
\align[10]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[10]~feeder_combout\ = align(9)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(9),
	combout => \align[10]~feeder_combout\);

-- Location: FF_X70_Y5_N5
\align[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[10]~feeder_combout\,
	asdata => align(11),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(10));

-- Location: LABCELL_X70_Y5_N18
\align[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[11]~feeder_combout\ = align(10)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(10),
	combout => \align[11]~feeder_combout\);

-- Location: FF_X70_Y5_N20
\align[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[11]~feeder_combout\,
	asdata => align(12),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(11));

-- Location: LABCELL_X70_Y5_N21
\align[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[12]~feeder_combout\ = align(11)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(11),
	combout => \align[12]~feeder_combout\);

-- Location: FF_X70_Y5_N22
\align[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[12]~feeder_combout\,
	asdata => align(13),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(12));

-- Location: LABCELL_X70_Y5_N36
\align[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[13]~feeder_combout\ = ( align(12) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_align(12),
	combout => \align[13]~feeder_combout\);

-- Location: FF_X70_Y5_N38
\align[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[13]~feeder_combout\,
	asdata => align(14),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(13));

-- Location: LABCELL_X70_Y5_N39
\align[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[14]~feeder_combout\ = align(13)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(13),
	combout => \align[14]~feeder_combout\);

-- Location: FF_X70_Y5_N40
\align[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[14]~feeder_combout\,
	asdata => \align[15]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(14));

-- Location: LABCELL_X66_Y5_N39
\align~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \align~0_combout\ = ( align(0) & ( (!\shift_dir~q\ & !align(14)) ) ) # ( !align(0) & ( (!align(14)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111001111110011110000001100000011110011111100111100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_align(14),
	datae => ALT_INV_align(0),
	combout => \align~0_combout\);

-- Location: FF_X66_Y5_N40
\align[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(15));

-- Location: LABCELL_X70_Y5_N57
\align[15]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[15]~_wirecell_combout\ = !align(15)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(15),
	combout => \align[15]~_wirecell_combout\);

-- Location: FF_X70_Y5_N59
\align[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[15]~_wirecell_combout\,
	asdata => align(1),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(0));

-- Location: LABCELL_X70_Y5_N54
\align[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[1]~feeder_combout\ = ( align(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_align(0),
	combout => \align[1]~feeder_combout\);

-- Location: FF_X70_Y5_N56
\align[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[1]~feeder_combout\,
	asdata => align(2),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(1));

-- Location: LABCELL_X70_Y5_N24
\align[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[2]~feeder_combout\ = align(1)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(1),
	combout => \align[2]~feeder_combout\);

-- Location: FF_X70_Y5_N26
\align[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[2]~feeder_combout\,
	asdata => align(3),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(2));

-- Location: LABCELL_X70_Y5_N33
\align[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[3]~feeder_combout\ = align(2)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(2),
	combout => \align[3]~feeder_combout\);

-- Location: FF_X70_Y5_N35
\align[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[3]~feeder_combout\,
	asdata => align(4),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(3));

-- Location: LABCELL_X70_Y5_N9
\align[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[4]~feeder_combout\ = align(3)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(3),
	combout => \align[4]~feeder_combout\);

-- Location: FF_X70_Y5_N11
\align[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[4]~feeder_combout\,
	asdata => align(5),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(4));

-- Location: LABCELL_X70_Y5_N51
\align[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[5]~feeder_combout\ = align(4)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(4),
	combout => \align[5]~feeder_combout\);

-- Location: FF_X70_Y5_N53
\align[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[5]~feeder_combout\,
	asdata => align(6),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(5));

-- Location: LABCELL_X70_Y5_N6
\align[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[6]~feeder_combout\ = align(5)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(5),
	combout => \align[6]~feeder_combout\);

-- Location: FF_X70_Y5_N8
\align[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[6]~feeder_combout\,
	asdata => align(7),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(6));

-- Location: LABCELL_X70_Y5_N48
\align[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[7]~feeder_combout\ = align(6)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(6),
	combout => \align[7]~feeder_combout\);

-- Location: FF_X70_Y5_N50
\align[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[7]~feeder_combout\,
	asdata => align(8),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(7));

-- Location: LABCELL_X70_Y5_N12
\Equal24~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal24~1_combout\ = ( !align(15) & ( !align(8) & ( (!align(7) & (!align(4) & (!align(5) & !align(6)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(7),
	datab => ALT_INV_align(4),
	datac => ALT_INV_align(5),
	datad => ALT_INV_align(6),
	datae => ALT_INV_align(15),
	dataf => ALT_INV_align(8),
	combout => \Equal24~1_combout\);

-- Location: FF_X66_Y2_N28
\KEYIN.exam_code1~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \KEYIN~10_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEYIN.exam_code1~DUPLICATE_q\);

-- Location: LABCELL_X67_Y2_N39
\direction~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~1_combout\ = ( \direction~q\ & ( \Equal3~0_combout\ & ( (!\Equal2~1_combout\) # ((!\KEYIN.exam_code1~DUPLICATE_q\) # (\direction~0_combout\)) ) ) ) # ( !\direction~q\ & ( \Equal3~0_combout\ & ( (!\Equal2~1_combout\ & 
-- (\KEYIN.exam_code1~DUPLICATE_q\ & !\direction~0_combout\)) ) ) ) # ( \direction~q\ & ( !\Equal3~0_combout\ & ( (!\Equal2~1_combout\) # ((!\KEYIN.exam_code1~DUPLICATE_q\) # (\direction~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111011101111111100100010000000001110111011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~1_combout\,
	datab => \ALT_INV_KEYIN.exam_code1~DUPLICATE_q\,
	datad => \ALT_INV_direction~0_combout\,
	datae => \ALT_INV_direction~q\,
	dataf => \ALT_INV_Equal3~0_combout\,
	combout => \direction~1_combout\);

-- Location: FF_X67_Y2_N40
direction : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \direction~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \direction~q\);

-- Location: LABCELL_X70_Y5_N27
\Equal24~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal24~0_combout\ = ( !align(2) & ( (!align(1) & (!align(0) & !align(9))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(1),
	datac => ALT_INV_align(0),
	datad => ALT_INV_align(9),
	dataf => ALT_INV_align(2),
	combout => \Equal24~0_combout\);

-- Location: LABCELL_X70_Y5_N42
\Equal24~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal24~2_combout\ = ( !align(10) & ( !align(3) & ( (!align(11) & (!align(12) & (!align(13) & !align(14)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(11),
	datab => ALT_INV_align(12),
	datac => ALT_INV_align(13),
	datad => ALT_INV_align(14),
	datae => ALT_INV_align(10),
	dataf => ALT_INV_align(3),
	combout => \Equal24~2_combout\);

-- Location: LABCELL_X68_Y5_N48
\shift_dir~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~0_combout\ = ( \shift_dir~q\ & ( \TICKER.shift2~q\ & ( (!\Equal24~1_combout\) # (((!\Equal24~0_combout\) # (!\Equal24~2_combout\)) # (\direction~q\)) ) ) ) # ( !\shift_dir~q\ & ( \TICKER.shift2~q\ & ( (\Equal24~1_combout\ & (\direction~q\ & 
-- (\Equal24~0_combout\ & \Equal24~2_combout\))) ) ) ) # ( \shift_dir~q\ & ( !\TICKER.shift2~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000011111111111111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal24~1_combout\,
	datab => \ALT_INV_direction~q\,
	datac => \ALT_INV_Equal24~0_combout\,
	datad => \ALT_INV_Equal24~2_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_TICKER.shift2~q\,
	combout => \shift_dir~0_combout\);

-- Location: FF_X68_Y5_N50
shift_dir : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \shift_dir~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \shift_dir~q\);

-- Location: MLABCELL_X72_Y2_N12
\text_sel~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel~5_combout\ = ( \ps2keyboard|scan_code\(4) & ( \Equal7~0_combout\ & ( ((!\Equal6~0_combout\) # (!\ps2keyboard|scan_code\(0))) # (\ps2keyboard|scan_code\(1)) ) ) ) # ( !\ps2keyboard|scan_code\(4) & ( \Equal7~0_combout\ & ( 
-- (!\ps2keyboard|scan_code\(1) & ((!\Equal6~0_combout\) # ((!\ps2keyboard|scan_code\(0))))) # (\ps2keyboard|scan_code\(1) & (((\ps2keyboard|scan_code\(0)) # (\ps2keyboard|scan_code\(2))))) ) ) ) # ( \ps2keyboard|scan_code\(4) & ( !\Equal7~0_combout\ & ( 
-- ((!\Equal6~0_combout\) # (!\ps2keyboard|scan_code\(0))) # (\ps2keyboard|scan_code\(1)) ) ) ) # ( !\ps2keyboard|scan_code\(4) & ( !\Equal7~0_combout\ & ( ((!\Equal6~0_combout\) # (!\ps2keyboard|scan_code\(0))) # (\ps2keyboard|scan_code\(1)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111011101111111111101110110101111110111011111111111011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(1),
	datab => \ALT_INV_Equal6~0_combout\,
	datac => \ps2keyboard|ALT_INV_scan_code\(2),
	datad => \ps2keyboard|ALT_INV_scan_code\(0),
	datae => \ps2keyboard|ALT_INV_scan_code\(4),
	dataf => \ALT_INV_Equal7~0_combout\,
	combout => \text_sel~5_combout\);

-- Location: LABCELL_X66_Y2_N42
\SW_val[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~0_combout\ = ( !\direction~0_combout\ & ( (!\Equal3~0_combout\ & (\KEYIN.exam_code1~q\ & !\Equal2~1_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000000000000011000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Equal3~0_combout\,
	datac => \ALT_INV_KEYIN.exam_code1~q\,
	datad => \ALT_INV_Equal2~1_combout\,
	dataf => \ALT_INV_direction~0_combout\,
	combout => \SW_val[0]~0_combout\);

-- Location: MLABCELL_X72_Y2_N39
\text_sel~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel~0_combout\ = ( \Equal0~0_combout\ & ( (!\Equal6~0_combout\ & ((!\Equal7~0_combout\) # ((!\ps2keyboard|scan_code\(2)) # (!\ps2keyboard|scan_code\(4))))) ) ) # ( !\Equal0~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111111110000111000001111000011100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal7~0_combout\,
	datab => \ps2keyboard|ALT_INV_scan_code\(2),
	datac => \ALT_INV_Equal6~0_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(4),
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \text_sel~0_combout\);

-- Location: MLABCELL_X72_Y2_N3
\text_sel[0]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[0]~3_combout\ = ( \ps2keyboard|scan_code\(5) & ( \text_sel~0_combout\ & ( (!\Equal15~0_combout\) # (\ps2keyboard|scan_code\(4)) ) ) ) # ( !\ps2keyboard|scan_code\(5) & ( \text_sel~0_combout\ & ( (!\ps2keyboard|scan_code\(4) & 
-- (((!\Equal15~0_combout\)))) # (\ps2keyboard|scan_code\(4) & (((!\Equal9~0_combout\)) # (\ps2keyboard|scan_code\(2)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111101000011011111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ALT_INV_Equal9~0_combout\,
	datac => \ps2keyboard|ALT_INV_scan_code\(4),
	datad => \ALT_INV_Equal15~0_combout\,
	datae => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ALT_INV_text_sel~0_combout\,
	combout => \text_sel[0]~3_combout\);

-- Location: LABCELL_X66_Y2_N45
\text_sel[1]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~4_combout\ = ( \text_sel[1]~2_combout\ & ( (\SW_val~4_combout\ & (\SW_val[0]~0_combout\ & !\text_sel[0]~3_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000101000000000000010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val~4_combout\,
	datac => \ALT_INV_SW_val[0]~0_combout\,
	datad => \ALT_INV_text_sel[0]~3_combout\,
	dataf => \ALT_INV_text_sel[1]~2_combout\,
	combout => \text_sel[1]~4_combout\);

-- Location: FF_X72_Y2_N13
\text_sel[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \text_sel~5_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \text_sel[1]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => text_sel(1));

-- Location: FF_X68_Y3_N10
\text_sel[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \text_sel~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \text_sel[1]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => text_sel(0));

-- Location: LABCELL_X60_Y3_N9
\Selector33~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector33~0_combout\ = ( disp_buf(41) & ( disp_buf(33) & ( (\KEY[0]~input_o\ & (\TICKER.shift2~q\ & text_sel(0))) ) ) ) # ( !disp_buf(41) & ( disp_buf(33) & ( (!\TICKER.shift2~q\ & (((\shift_dir~q\)))) # (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & 
-- (text_sel(0)))) ) ) ) # ( disp_buf(41) & ( !disp_buf(33) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)))) # (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & (text_sel(0)))) ) ) ) # ( !disp_buf(41) & ( !disp_buf(33) & ( (!\TICKER.shift2~q\) # ((\KEY[0]~input_o\ & 
-- text_sel(0))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110111001101110011010000000100000001110011010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_text_sel(0),
	datad => \ALT_INV_shift_dir~q\,
	datae => ALT_INV_disp_buf(41),
	dataf => ALT_INV_disp_buf(33),
	combout => \Selector33~0_combout\);

-- Location: LABCELL_X68_Y5_N9
\disp_buf[46]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[46]~4_combout\ = ( \Equal24~1_combout\ & ( \TICKER.init1~q\ & ( (!\TICKER.init2~q\ & ((!\TICKER.shift2~q\) # ((\Equal24~2_combout\ & \Equal24~0_combout\)))) ) ) ) # ( !\Equal24~1_combout\ & ( \TICKER.init1~q\ & ( (!\TICKER.shift2~q\ & 
-- !\TICKER.init2~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010001000100010001000100010001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_TICKER.init2~q\,
	datac => \ALT_INV_Equal24~2_combout\,
	datad => \ALT_INV_Equal24~0_combout\,
	datae => \ALT_INV_Equal24~1_combout\,
	dataf => \ALT_INV_TICKER.init1~q\,
	combout => \disp_buf[46]~4_combout\);

-- Location: FF_X60_Y3_N11
\disp_buf[37]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector33~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(37));

-- Location: LABCELL_X60_Y3_N24
\Selector37~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector37~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(29))))) # (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(37))))) # 
-- (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0011111100101110001111110010111000101110001011100010111000101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(37),
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(29),
	combout => \Selector37~0_combout\);

-- Location: LABCELL_X61_Y3_N33
\disp_buf[33]~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[33]~23_combout\ = ( !\Selector37~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector37~0_combout\,
	combout => \disp_buf[33]~23_combout\);

-- Location: FF_X61_Y3_N35
\disp_buf[33]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[33]~23_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(33));

-- Location: LABCELL_X60_Y3_N45
\Selector41~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector41~0_combout\ = ( disp_buf(25) & ( text_sel(1) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\) # (!disp_buf(33))))) # (\TICKER.shift2~q\ & (\KEY[0]~input_o\)) ) ) ) # ( !disp_buf(25) & ( text_sel(1) & ( (!\TICKER.shift2~q\ & (((\shift_dir~q\ & 
-- !disp_buf(33))))) # (\TICKER.shift2~q\ & (\KEY[0]~input_o\)) ) ) ) # ( disp_buf(25) & ( !text_sel(1) & ( (!\TICKER.shift2~q\ & ((!\shift_dir~q\) # (!disp_buf(33)))) ) ) ) # ( !disp_buf(25) & ( !text_sel(1) & ( (!\TICKER.shift2~q\ & (\shift_dir~q\ & 
-- !disp_buf(33))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000000000110011001100000000011101000100011101110111010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(33),
	datae => ALT_INV_disp_buf(25),
	dataf => ALT_INV_text_sel(1),
	combout => \Selector41~0_combout\);

-- Location: FF_X60_Y3_N47
\disp_buf[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector41~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(29));

-- Location: MLABCELL_X65_Y3_N12
\Selector45~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector45~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(21))))) # (\TICKER.shift2~q\ & (!text_sel(1) & (((text_sel(0) & \KEY[0]~input_o\))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(29))))) # (\TICKER.shift2~q\ 
-- & (!text_sel(1) & (((text_sel(0) & \KEY[0]~input_o\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1010000010100000000010100000101010100000111001000000101001001110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(29),
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_KEY[0]~input_o\,
	datag => ALT_INV_disp_buf(21),
	combout => \Selector45~0_combout\);

-- Location: FF_X65_Y3_N14
\disp_buf[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector45~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(25));

-- Location: LABCELL_X60_Y3_N6
\Selector49~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector49~0_combout\ = ( disp_buf(25) & ( disp_buf(17) & ( (\KEY[0]~input_o\ & (\TICKER.shift2~q\ & text_sel(0))) ) ) ) # ( !disp_buf(25) & ( disp_buf(17) & ( (!\TICKER.shift2~q\ & (((\shift_dir~q\)))) # (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & 
-- ((text_sel(0))))) ) ) ) # ( disp_buf(25) & ( !disp_buf(17) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)))) # (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & ((text_sel(0))))) ) ) ) # ( !disp_buf(25) & ( !disp_buf(17) & ( (!\TICKER.shift2~q\) # ((\KEY[0]~input_o\ 
-- & text_sel(0))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011011101110000001101000100001100000111010000000000010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_text_sel(0),
	datae => ALT_INV_disp_buf(25),
	dataf => ALT_INV_disp_buf(17),
	combout => \Selector49~0_combout\);

-- Location: FF_X60_Y3_N8
\disp_buf[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector49~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(21));

-- Location: LABCELL_X68_Y5_N30
\Selector53~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector53~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(13))))) # (\TICKER.shift2~q\ & (((\KEY[0]~input_o\ & ((text_sel(1)) # (text_sel(0))))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(21))))) # 
-- (\TICKER.shift2~q\ & (((\KEY[0]~input_o\ & ((text_sel(1)) # (text_sel(0))))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1010000010110001101000001011000110100000111101011010000011110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(21),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(13),
	combout => \Selector53~0_combout\);

-- Location: FF_X68_Y5_N32
\disp_buf[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector53~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(17));

-- Location: LABCELL_X68_Y5_N24
\Selector57~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector57~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(9))))) # (\TICKER.shift2~q\ & ((!text_sel(0)) # (((!\KEY[0]~input_o\) # (!text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(17))))) # 
-- (\TICKER.shift2~q\ & ((!text_sel(0)) # (((!\KEY[0]~input_o\) # (!text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101011111010111110101111101011111010011100101111101001110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(17),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(9),
	combout => \Selector57~0_combout\);

-- Location: LABCELL_X67_Y5_N15
\disp_buf[13]~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[13]~30_combout\ = ( !\Selector57~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector57~0_combout\,
	combout => \disp_buf[13]~30_combout\);

-- Location: FF_X67_Y5_N17
\disp_buf[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[13]~30_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(13));

-- Location: LABCELL_X68_Y5_N54
\Selector61~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector61~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(5))))) # (\TICKER.shift2~q\ & (text_sel(0) & (((\KEY[0]~input_o\ & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(13))))) # (\TICKER.shift2~q\ 
-- & (text_sel(0) & (((\KEY[0]~input_o\ & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1010000010110001101000001011000110100000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(13),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(5),
	combout => \Selector61~0_combout\);

-- Location: FF_X68_Y5_N56
\disp_buf[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector61~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(9));

-- Location: LABCELL_X68_Y5_N12
\Selector65~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector65~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(1))))) # (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(9))))) # 
-- (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101001110010111110100111001011111000010100101111100001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(9),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(1),
	combout => \Selector65~0_combout\);

-- Location: LABCELL_X68_Y5_N39
\disp_buf[5]~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[5]~24_combout\ = ( !\Selector65~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector65~0_combout\,
	combout => \disp_buf[5]~24_combout\);

-- Location: FF_X68_Y5_N41
\disp_buf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[5]~24_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(5));

-- Location: LABCELL_X68_Y5_N36
\Selector69~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector69~0_combout\ = ( \shift_dir~q\ & ( !disp_buf(5) ) ) # ( !\shift_dir~q\ & ( !disp_buf(61) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(5),
	datac => ALT_INV_disp_buf(61),
	dataf => \ALT_INV_shift_dir~q\,
	combout => \Selector69~0_combout\);

-- Location: FF_X68_Y5_N37
\disp_buf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector69~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(1));

-- Location: FF_X65_Y3_N55
\disp_buf[57]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector13~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[57]~DUPLICATE_q\);

-- Location: LABCELL_X61_Y5_N15
\Selector9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector9~0_combout\ = ( disp_buf(1) & ( \disp_buf[57]~DUPLICATE_q\ & ( (!\TICKER.shift2~q\ & (!\shift_dir~q\)) # (\TICKER.shift2~q\ & (((text_sel(0) & \KEY[0]~input_o\)))) ) ) ) # ( !disp_buf(1) & ( \disp_buf[57]~DUPLICATE_q\ & ( (!\TICKER.shift2~q\) # 
-- ((text_sel(0) & \KEY[0]~input_o\)) ) ) ) # ( disp_buf(1) & ( !\disp_buf[57]~DUPLICATE_q\ & ( (text_sel(0) & (\KEY[0]~input_o\ & \TICKER.shift2~q\)) ) ) ) # ( !disp_buf(1) & ( !\disp_buf[57]~DUPLICATE_q\ & ( (!\TICKER.shift2~q\ & (\shift_dir~q\)) # 
-- (\TICKER.shift2~q\ & (((text_sel(0) & \KEY[0]~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100000011000000000000001111111111000000111010101000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => ALT_INV_text_sel(0),
	datac => \ALT_INV_KEY[0]~input_o\,
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => ALT_INV_disp_buf(1),
	dataf => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	combout => \Selector9~0_combout\);

-- Location: FF_X61_Y5_N17
\disp_buf[61]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector9~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(61));

-- Location: MLABCELL_X65_Y3_N54
\Selector13~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector13~0_combout\ = ( \shift_dir~q\ & ( disp_buf(53) & ( (!\TICKER.shift2~q\ & disp_buf(61)) ) ) ) # ( \shift_dir~q\ & ( !disp_buf(53) & ( (!\TICKER.shift2~q\ & disp_buf(61)) ) ) ) # ( !\shift_dir~q\ & ( !disp_buf(53) & ( !\TICKER.shift2~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010001000100010001000000000000000000010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_disp_buf(61),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(53),
	combout => \Selector13~0_combout\);

-- Location: FF_X65_Y3_N56
\disp_buf[57]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector13~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(57));

-- Location: MLABCELL_X65_Y3_N36
\Selector17~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector17~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(49))))) # (\TICKER.shift2~q\ & (text_sel(1) & (((!text_sel(0) & \KEY[0]~input_o\))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(57))))) # 
-- (\TICKER.shift2~q\ & (text_sel(1) & (((!text_sel(0) & \KEY[0]~input_o\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1010000010100000101000001010000010110001101000001011000110100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(57),
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_KEY[0]~input_o\,
	datag => ALT_INV_disp_buf(49),
	combout => \Selector17~0_combout\);

-- Location: FF_X65_Y3_N38
\disp_buf[53]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector17~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(53));

-- Location: LABCELL_X66_Y3_N36
\Selector21~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector21~0_combout\ = ( disp_buf(45) & ( (!disp_buf(53) & (\shift_dir~q\ & !\TICKER.shift2~q\)) ) ) # ( !disp_buf(45) & ( (!\TICKER.shift2~q\ & ((!disp_buf(53)) # (!\shift_dir~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110000011100000111000001110000000100000001000000010000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(53),
	datab => \ALT_INV_shift_dir~q\,
	datac => \ALT_INV_TICKER.shift2~q\,
	dataf => ALT_INV_disp_buf(45),
	combout => \Selector21~0_combout\);

-- Location: FF_X66_Y3_N37
\disp_buf[49]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector21~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(49));

-- Location: LABCELL_X66_Y3_N3
\Selector25~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector25~0_combout\ = ( disp_buf(49) & ( (!disp_buf(41) & !\shift_dir~q\) ) ) # ( !disp_buf(49) & ( (!disp_buf(41)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011101110111011101110111011101110001000100010001000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(41),
	datab => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(49),
	combout => \Selector25~0_combout\);

-- Location: FF_X66_Y3_N5
\disp_buf[45]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector25~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(45));

-- Location: LABCELL_X60_Y3_N0
\Selector29~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector29~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(37))))) # (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(1)) # (text_sel(0)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(45))))) # 
-- (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(1)) # (text_sel(0)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0011111100111111001111110011111100101110001111110010111000111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(45),
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(37),
	combout => \Selector29~0_combout\);

-- Location: LABCELL_X61_Y3_N48
\disp_buf[41]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[41]~8_combout\ = ( !\Selector29~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector29~0_combout\,
	combout => \disp_buf[41]~8_combout\);

-- Location: FF_X61_Y3_N50
\disp_buf[41]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[41]~8_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(41));

-- Location: FF_X61_Y5_N4
\disp_buf[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector67~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[3]~DUPLICATE_q\);

-- Location: FF_X68_Y3_N16
\disp_buf[55]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector15~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[55]~DUPLICATE_q\);

-- Location: LABCELL_X61_Y3_N45
\Selector23~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector23~0_combout\ = ( \shift_dir~q\ & ( disp_buf(43) & ( !disp_buf(51) ) ) ) # ( \shift_dir~q\ & ( !disp_buf(43) & ( !disp_buf(51) ) ) ) # ( !\shift_dir~q\ & ( !disp_buf(43) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111101010101010101000000000000000001010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(43),
	combout => \Selector23~0_combout\);

-- Location: FF_X61_Y3_N46
\disp_buf[47]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector23~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(47));

-- Location: LABCELL_X68_Y3_N18
\Selector19~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector19~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(47))))) # (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!\disp_buf[55]~DUPLICATE_q\)))) # 
-- (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101001110111101011110010001001110010011101110010011100100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_KEY[0]~input_o\,
	datac => \ALT_INV_disp_buf[55]~DUPLICATE_q\,
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(47),
	combout => \Selector19~0_combout\);

-- Location: LABCELL_X66_Y3_N39
\disp_buf[51]~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[51]~10_combout\ = !\Selector19~0_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Selector19~0_combout\,
	combout => \disp_buf[51]~10_combout\);

-- Location: FF_X66_Y3_N41
\disp_buf[51]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[51]~10_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(51));

-- Location: LABCELL_X68_Y3_N15
\Selector15~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector15~0_combout\ = ( disp_buf(59) & ( (!\shift_dir~q\ & (disp_buf(51) & !\TICKER.shift2~q\)) ) ) # ( !disp_buf(59) & ( (!\TICKER.shift2~q\ & ((disp_buf(51)) # (\shift_dir~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111100000000010111110000000000001010000000000000101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(51),
	datad => \ALT_INV_TICKER.shift2~q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \Selector15~0_combout\);

-- Location: FF_X68_Y3_N17
\disp_buf[55]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector15~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(55));

-- Location: LABCELL_X68_Y3_N12
\Selector11~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector11~0_combout\ = ( disp_buf(63) & ( (!\shift_dir~q\ & !disp_buf(55)) ) ) # ( !disp_buf(63) & ( (!disp_buf(55)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101110111011101110111011101110110001000100010001000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => ALT_INV_disp_buf(55),
	dataf => ALT_INV_disp_buf(63),
	combout => \Selector11~0_combout\);

-- Location: FF_X68_Y3_N13
\disp_buf[59]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector11~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(59));

-- Location: LABCELL_X67_Y3_N51
\Selector7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector7~0_combout\ = ( disp_buf(59) & ( (!\TICKER.shift2~q\ & (\shift_dir~q\ & !\disp_buf[3]~DUPLICATE_q\)) ) ) # ( !disp_buf(59) & ( (!\TICKER.shift2~q\ & ((!\shift_dir~q\) # (!\disp_buf[3]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010100000101010101010000000001010000000000000101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datac => \ALT_INV_shift_dir~q\,
	datad => \ALT_INV_disp_buf[3]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \Selector7~0_combout\);

-- Location: FF_X67_Y3_N52
\disp_buf[63]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector7~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(63));

-- Location: LABCELL_X61_Y5_N3
\Selector67~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector67~0_combout\ = ( disp_buf(7) & ( (!disp_buf(63)) # (\shift_dir~q\) ) ) # ( !disp_buf(7) & ( (!disp_buf(63) & !\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000101000001010000010101111101011111010111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(63),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(7),
	combout => \Selector67~0_combout\);

-- Location: FF_X61_Y5_N5
\disp_buf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector67~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(3));

-- Location: LABCELL_X61_Y5_N18
\Selector63~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector63~0_combout\ = ( disp_buf(3) & ( (!\shift_dir~q\) # (!disp_buf(11)) ) ) # ( !disp_buf(3) & ( (\shift_dir~q\ & !disp_buf(11)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000001100000011000011111100111111001111110011111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(11),
	dataf => ALT_INV_disp_buf(3),
	combout => \Selector63~0_combout\);

-- Location: FF_X61_Y5_N19
\disp_buf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector63~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(7));

-- Location: LABCELL_X61_Y5_N42
\Selector59~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector59~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(7))))) # (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(15))))) # 
-- (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101001110010111110100111001011111000010100101111100001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(15),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(7),
	combout => \Selector59~0_combout\);

-- Location: LABCELL_X61_Y5_N21
\disp_buf[11]~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[11]~26_combout\ = ( !\Selector59~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector59~0_combout\,
	combout => \disp_buf[11]~26_combout\);

-- Location: FF_X61_Y5_N23
\disp_buf[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[11]~26_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(11));

-- Location: LABCELL_X61_Y5_N54
\Selector55~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector55~0_combout\ = ( \shift_dir~q\ & ( \KEY[0]~input_o\ & ( (!\TICKER.shift2~q\ & (disp_buf(19))) # (\TICKER.shift2~q\ & ((text_sel(0)))) ) ) ) # ( !\shift_dir~q\ & ( \KEY[0]~input_o\ & ( (!\TICKER.shift2~q\ & (!disp_buf(11))) # (\TICKER.shift2~q\ & 
-- ((text_sel(0)))) ) ) ) # ( \shift_dir~q\ & ( !\KEY[0]~input_o\ & ( (disp_buf(19) & !\TICKER.shift2~q\) ) ) ) # ( !\shift_dir~q\ & ( !\KEY[0]~input_o\ & ( (!disp_buf(11) & !\TICKER.shift2~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000001100000011000010100000101011110011000000111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(11),
	datab => ALT_INV_disp_buf(19),
	datac => \ALT_INV_TICKER.shift2~q\,
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_KEY[0]~input_o\,
	combout => \Selector55~0_combout\);

-- Location: FF_X61_Y5_N56
\disp_buf[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector55~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(15));

-- Location: LABCELL_X61_Y5_N6
\Selector51~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector51~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(15))))) # (\TICKER.shift2~q\ & (!text_sel(0) & (((\KEY[0]~input_o\ & text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(23))))) # (\TICKER.shift2~q\ 
-- & (!text_sel(0) & (((\KEY[0]~input_o\ & text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000101000001010101000001010000000001010010011101010000011100100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(23),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(15),
	combout => \Selector51~0_combout\);

-- Location: FF_X61_Y5_N8
\disp_buf[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector51~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(19));

-- Location: LABCELL_X61_Y5_N48
\Selector47~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector47~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(19))))) # (\TICKER.shift2~q\ & ((((!\KEY[0]~input_o\) # (!text_sel(1)))) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(27))))) # 
-- (\TICKER.shift2~q\ & ((((!\KEY[0]~input_o\) # (!text_sel(1)))) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101011111111101011111010101011111000110111111010110110001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(27),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(19),
	combout => \Selector47~0_combout\);

-- Location: LABCELL_X61_Y5_N36
\disp_buf[23]~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[23]~33_combout\ = ( !\Selector47~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector47~0_combout\,
	combout => \disp_buf[23]~33_combout\);

-- Location: FF_X61_Y5_N38
\disp_buf[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[23]~33_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(23));

-- Location: LABCELL_X61_Y5_N12
\Selector43~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector43~0_combout\ = ( disp_buf(31) & ( disp_buf(23) & ( (!\TICKER.shift2~q\ & (!\shift_dir~q\)) # (\TICKER.shift2~q\ & (((text_sel(0) & \KEY[0]~input_o\)))) ) ) ) # ( !disp_buf(31) & ( disp_buf(23) & ( (!\TICKER.shift2~q\) # ((text_sel(0) & 
-- \KEY[0]~input_o\)) ) ) ) # ( disp_buf(31) & ( !disp_buf(23) & ( (text_sel(0) & (\TICKER.shift2~q\ & \KEY[0]~input_o\)) ) ) ) # ( !disp_buf(31) & ( !disp_buf(23) & ( (!\TICKER.shift2~q\ & (\shift_dir~q\)) # (\TICKER.shift2~q\ & (((text_sel(0) & 
-- \KEY[0]~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010011000000000000001111110000111100111010000010100011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => ALT_INV_text_sel(0),
	datac => \ALT_INV_TICKER.shift2~q\,
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => ALT_INV_disp_buf(31),
	dataf => ALT_INV_disp_buf(23),
	combout => \Selector43~0_combout\);

-- Location: FF_X61_Y5_N14
\disp_buf[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector43~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(27));

-- Location: LABCELL_X61_Y5_N39
\Selector39~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector39~0_combout\ = (!\shift_dir~q\ & ((!disp_buf(27)))) # (\shift_dir~q\ & (!disp_buf(35)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110001011100010111000101110001011100010111000101110001011100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(35),
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(27),
	combout => \Selector39~0_combout\);

-- Location: FF_X61_Y5_N40
\disp_buf[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector39~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(31));

-- Location: LABCELL_X61_Y5_N24
\Selector35~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector35~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(31))))) # (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(39))))) # 
-- (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101001110111101011110010001011111000010101111010110100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(39),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(31),
	combout => \Selector35~0_combout\);

-- Location: LABCELL_X61_Y5_N0
\disp_buf[35]~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[35]~22_combout\ = ( !\Selector35~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector35~0_combout\,
	combout => \disp_buf[35]~22_combout\);

-- Location: FF_X61_Y5_N2
\disp_buf[35]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[35]~22_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(35));

-- Location: LABCELL_X61_Y5_N30
\Selector31~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector31~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(35))))) # (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(43))))) # 
-- (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111010111100100111101011110010011110101101000001111010110100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(43),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(35),
	combout => \Selector31~0_combout\);

-- Location: LABCELL_X60_Y5_N48
\disp_buf[39]~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[39]~19_combout\ = ( !\Selector31~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector31~0_combout\,
	combout => \disp_buf[39]~19_combout\);

-- Location: FF_X60_Y5_N50
\disp_buf[39]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[39]~19_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(39));

-- Location: LABCELL_X60_Y3_N21
\Selector27~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector27~0_combout\ = ( disp_buf(47) & ( (!\shift_dir~q\ & (!\TICKER.shift2~q\ & disp_buf(39))) ) ) # ( !disp_buf(47) & ( (!\TICKER.shift2~q\ & ((disp_buf(39)) # (\shift_dir~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000011110000010100001111000000000000101000000000000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => \ALT_INV_TICKER.shift2~q\,
	datad => ALT_INV_disp_buf(39),
	dataf => ALT_INV_disp_buf(47),
	combout => \Selector27~0_combout\);

-- Location: FF_X60_Y3_N22
\disp_buf[43]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector27~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(43));

-- Location: LABCELL_X66_Y3_N21
\displ_text~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \displ_text~0_combout\ = ( text_sel(1) & ( (!\KEY[0]~input_o\) # (text_sel(0)) ) ) # ( !text_sel(1) & ( (!\KEY[0]~input_o\) # (!text_sel(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101011111010111110101111101010101111101011111010111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datac => ALT_INV_text_sel(0),
	dataf => ALT_INV_text_sel(1),
	combout => \displ_text~0_combout\);

-- Location: LABCELL_X66_Y3_N48
\disp_buf[28]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[28]~1_combout\ = ( \disp_buf[28]~1_combout\ & ( (!\displ_text~0_combout\) # (\KEY[0]~input_o\) ) ) # ( !\disp_buf[28]~1_combout\ & ( (!\KEY[0]~input_o\ & !\displ_text~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010001000100010001000100011011101110111011101110111011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => \ALT_INV_displ_text~0_combout\,
	dataf => \ALT_INV_disp_buf[28]~1_combout\,
	combout => \disp_buf[28]~1_combout\);

-- Location: LABCELL_X66_Y3_N24
\Selector34~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector34~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(32))))) # (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(40))))) # 
-- (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0011111100101110001111110010111000101110001011100010111000101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(40),
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(32),
	combout => \Selector34~0_combout\);

-- Location: LABCELL_X66_Y3_N0
\disp_buf[36]~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[36]~20_combout\ = ( !\Selector34~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector34~0_combout\,
	combout => \disp_buf[36]~20_combout\);

-- Location: FF_X66_Y3_N2
\disp_buf[36]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[36]~20_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(36));

-- Location: LABCELL_X66_Y3_N42
\Selector38~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector38~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((\disp_buf[28]~2_combout\))))) # (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & (!text_sel(0) & ((text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(36)))))) # 
-- (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & (!text_sel(0) & ((text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111100000000111100000000000000001111010001001111000001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(36),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => \ALT_INV_disp_buf[28]~2_combout\,
	combout => \Selector38~0_combout\);

-- Location: FF_X66_Y3_N44
\disp_buf[32]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector38~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(32));

-- Location: LABCELL_X66_Y3_N57
\Selector42~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector42~0_combout\ = ( disp_buf(32) & ( (!disp_buf(24)) # (\shift_dir~q\) ) ) # ( !disp_buf(32) & ( (!\shift_dir~q\ & !disp_buf(24)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000110000001100000011110011111100111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(24),
	dataf => ALT_INV_disp_buf(32),
	combout => \Selector42~0_combout\);

-- Location: LABCELL_X66_Y3_N54
\disp_buf[28]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[28]~3_combout\ = ( \displ_text~0_combout\ & ( !\disp_buf[28]~1_combout\ $ (((!\Selector42~0_combout\) # (\TICKER.shift2~q\))) ) ) # ( !\displ_text~0_combout\ & ( !\disp_buf[28]~1_combout\ $ (((!\TICKER.shift2~q\ & !\Selector42~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101101010101010010110101010101001010101101001010101010110100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[28]~1_combout\,
	datac => \ALT_INV_TICKER.shift2~q\,
	datad => \ALT_INV_Selector42~0_combout\,
	dataf => \ALT_INV_displ_text~0_combout\,
	combout => \disp_buf[28]~3_combout\);

-- Location: FF_X66_Y3_N56
\disp_buf[28]~_emulated\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[28]~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[28]~_emulated_q\);

-- Location: LABCELL_X66_Y3_N51
\disp_buf[28]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[28]~2_combout\ = ( \disp_buf[28]~1_combout\ & ( (!\KEY[0]~input_o\ & (!\displ_text~0_combout\)) # (\KEY[0]~input_o\ & ((!\disp_buf[28]~_emulated_q\))) ) ) # ( !\disp_buf[28]~1_combout\ & ( (!\KEY[0]~input_o\ & (!\displ_text~0_combout\)) # 
-- (\KEY[0]~input_o\ & ((\disp_buf[28]~_emulated_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100011011101100010001101110111011101100010001101110110001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => \ALT_INV_displ_text~0_combout\,
	datad => \ALT_INV_disp_buf[28]~_emulated_q\,
	dataf => \ALT_INV_disp_buf[28]~1_combout\,
	combout => \disp_buf[28]~2_combout\);

-- Location: LABCELL_X67_Y5_N18
\Selector46~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector46~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(20))))) # (\TICKER.shift2~q\ & ((!text_sel(0)) # (((!\KEY[0]~input_o\) # (!text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((\disp_buf[28]~2_combout\)))) # 
-- (\TICKER.shift2~q\ & ((!text_sel(0)) # (((!\KEY[0]~input_o\) # (!text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101011111010111110101111101011111010011100101111101001110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => \ALT_INV_disp_buf[28]~2_combout\,
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(20),
	combout => \Selector46~0_combout\);

-- Location: LABCELL_X67_Y5_N6
\disp_buf[24]~35\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[24]~35_combout\ = ( !\Selector46~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector46~0_combout\,
	combout => \disp_buf[24]~35_combout\);

-- Location: FF_X67_Y5_N8
\disp_buf[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[24]~35_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(24));

-- Location: LABCELL_X67_Y5_N54
\Selector50~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector50~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(16))))) # (\TICKER.shift2~q\ & (((\KEY[0]~input_o\ & ((text_sel(1)) # (text_sel(0))))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(24))))) # 
-- (\TICKER.shift2~q\ & (((\KEY[0]~input_o\ & ((text_sel(1)) # (text_sel(0))))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1010000010110001101000001011000110100000111101011010000011110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(24),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(16),
	combout => \Selector50~0_combout\);

-- Location: FF_X67_Y5_N56
\disp_buf[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector50~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(20));

-- Location: LABCELL_X67_Y5_N24
\Selector54~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector54~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(12))))) # (\TICKER.shift2~q\ & ((((!\KEY[0]~input_o\) # (!text_sel(1)))) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(20))))) # 
-- (\TICKER.shift2~q\ & ((((!\KEY[0]~input_o\) # (!text_sel(1)))) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111010111110101010111110101111111110101101100010101111100011011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(20),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(12),
	combout => \Selector54~0_combout\);

-- Location: LABCELL_X67_Y5_N9
\disp_buf[16]~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[16]~37_combout\ = ( !\Selector54~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector54~0_combout\,
	combout => \disp_buf[16]~37_combout\);

-- Location: FF_X67_Y5_N11
\disp_buf[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[16]~37_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(16));

-- Location: LABCELL_X67_Y5_N48
\Selector58~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector58~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(8))))) # (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(16))))) # 
-- (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111010111100100111101011110010011110101101000001111010110100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(16),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(8),
	combout => \Selector58~0_combout\);

-- Location: LABCELL_X67_Y5_N45
\disp_buf[12]~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[12]~31_combout\ = ( !\Selector58~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector58~0_combout\,
	combout => \disp_buf[12]~31_combout\);

-- Location: FF_X67_Y5_N47
\disp_buf[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[12]~31_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(12));

-- Location: LABCELL_X67_Y5_N30
\Selector62~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector62~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(4))))) # (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(12))))) # 
-- (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111010111100100111101011110010011110101101000001111010110100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(12),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(4),
	combout => \Selector62~0_combout\);

-- Location: LABCELL_X67_Y5_N36
\disp_buf[8]~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[8]~27_combout\ = ( !\Selector62~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector62~0_combout\,
	combout => \disp_buf[8]~27_combout\);

-- Location: FF_X67_Y5_N38
\disp_buf[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[8]~27_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(8));

-- Location: FF_X67_Y5_N40
\disp_buf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector70~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(0));

-- Location: LABCELL_X67_Y5_N0
\Selector66~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector66~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(0))))) # (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(8))))) # 
-- (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101001110111101011110010001011111000010101111010110100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(8),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(0),
	combout => \Selector66~0_combout\);

-- Location: LABCELL_X67_Y5_N42
\disp_buf[4]~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[4]~25_combout\ = !\Selector66~0_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Selector66~0_combout\,
	combout => \disp_buf[4]~25_combout\);

-- Location: FF_X67_Y5_N44
\disp_buf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[4]~25_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(4));

-- Location: LABCELL_X67_Y5_N39
\Selector70~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector70~0_combout\ = ( \shift_dir~q\ & ( !disp_buf(4) ) ) # ( !\shift_dir~q\ & ( !disp_buf(60) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(60),
	datac => ALT_INV_disp_buf(4),
	dataf => \ALT_INV_shift_dir~q\,
	combout => \Selector70~0_combout\);

-- Location: FF_X67_Y5_N41
\disp_buf[0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector70~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[0]~DUPLICATE_q\);

-- Location: LABCELL_X67_Y3_N30
\Selector10~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector10~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(56))))) # (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(1)) # (text_sel(0)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((\disp_buf[0]~DUPLICATE_q\)))) # 
-- (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(1)) # (text_sel(0)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101011111010111110101111101001110010111110100111001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_KEY[0]~input_o\,
	datac => \ALT_INV_disp_buf[0]~DUPLICATE_q\,
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(56),
	combout => \Selector10~0_combout\);

-- Location: LABCELL_X67_Y3_N42
\disp_buf[60]~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[60]~17_combout\ = ( !\Selector10~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector10~0_combout\,
	combout => \disp_buf[60]~17_combout\);

-- Location: FF_X67_Y3_N44
\disp_buf[60]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[60]~17_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(60));

-- Location: MLABCELL_X65_Y3_N18
\Selector14~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector14~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(52))))) # (\TICKER.shift2~q\ & (((\KEY[0]~input_o\ & ((text_sel(0)) # (text_sel(1))))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(60))))) # 
-- (\TICKER.shift2~q\ & (((\KEY[0]~input_o\ & ((text_sel(0)) # (text_sel(1))))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1010000010100000101000001010000010110001111101011011000111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(60),
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_KEY[0]~input_o\,
	datag => ALT_INV_disp_buf(52),
	combout => \Selector14~0_combout\);

-- Location: FF_X65_Y3_N20
\disp_buf[56]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector14~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(56));

-- Location: LABCELL_X67_Y3_N24
\Selector18~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector18~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(48))))) # (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(1)) # (text_sel(0)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(56))))) # 
-- (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(1)) # (text_sel(0)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101011111010111110101111101001110010111110100111001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_KEY[0]~input_o\,
	datac => ALT_INV_disp_buf(56),
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(48),
	combout => \Selector18~0_combout\);

-- Location: LABCELL_X67_Y3_N48
\disp_buf[52]~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[52]~13_combout\ = ( !\Selector18~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector18~0_combout\,
	combout => \disp_buf[52]~13_combout\);

-- Location: FF_X67_Y3_N50
\disp_buf[52]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[52]~13_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(52));

-- Location: LABCELL_X67_Y3_N9
\Selector22~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector22~0_combout\ = ( disp_buf(44) & ( disp_buf(52) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)))) # (\TICKER.shift2~q\ & (text_sel(0) & ((\KEY[0]~input_o\)))) ) ) ) # ( !disp_buf(44) & ( disp_buf(52) & ( (\TICKER.shift2~q\ & (text_sel(0) & 
-- \KEY[0]~input_o\)) ) ) ) # ( disp_buf(44) & ( !disp_buf(52) & ( (!\TICKER.shift2~q\) # ((text_sel(0) & \KEY[0]~input_o\)) ) ) ) # ( !disp_buf(44) & ( !disp_buf(52) & ( (!\TICKER.shift2~q\ & (((\shift_dir~q\)))) # (\TICKER.shift2~q\ & (text_sel(0) & 
-- ((\KEY[0]~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000011011101010101011101100000000000100011010000010110001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => \ALT_INV_shift_dir~q\,
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => ALT_INV_disp_buf(44),
	dataf => ALT_INV_disp_buf(52),
	combout => \Selector22~0_combout\);

-- Location: FF_X67_Y3_N11
\disp_buf[48]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector22~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(48));

-- Location: LABCELL_X66_Y3_N6
\Selector26~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector26~0_combout\ = ( \shift_dir~q\ & ( disp_buf(40) & ( (!\TICKER.shift2~q\ & (((disp_buf(48))))) # (\TICKER.shift2~q\ & (text_sel(0) & ((\KEY[0]~input_o\)))) ) ) ) # ( !\shift_dir~q\ & ( disp_buf(40) & ( (!\TICKER.shift2~q\) # ((text_sel(0) & 
-- \KEY[0]~input_o\)) ) ) ) # ( \shift_dir~q\ & ( !disp_buf(40) & ( (!\TICKER.shift2~q\ & (((disp_buf(48))))) # (\TICKER.shift2~q\ & (text_sel(0) & ((\KEY[0]~input_o\)))) ) ) ) # ( !\shift_dir~q\ & ( !disp_buf(40) & ( (text_sel(0) & (\KEY[0]~input_o\ & 
-- \TICKER.shift2~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101001100110000010111111111000001010011001100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_disp_buf(48),
	datac => \ALT_INV_KEY[0]~input_o\,
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(40),
	combout => \Selector26~0_combout\);

-- Location: FF_X66_Y3_N8
\disp_buf[44]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector26~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(44));

-- Location: LABCELL_X66_Y3_N12
\Selector30~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector30~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(36)))))) # (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & (!text_sel(0) & ((text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(44)))))) # 
-- (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & (!text_sel(0) & ((text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000000000000000011110000000011110000010001000000111101000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(44),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(36),
	combout => \Selector30~0_combout\);

-- Location: FF_X66_Y3_N14
\disp_buf[40]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector30~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(40));

-- Location: FF_X67_Y3_N37
\disp_buf[54]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector16~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[54]~DUPLICATE_q\);

-- Location: LABCELL_X66_Y4_N18
\Selector32~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector32~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(34))))) # (\TICKER.shift2~q\ & ((((!\KEY[0]~input_o\) # (!text_sel(1)))) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(42))))) # 
-- (\TICKER.shift2~q\ & ((((!\KEY[0]~input_o\) # (!text_sel(1)))) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0011111100111111111100111111001100111111000111011111001111010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(42),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(34),
	combout => \Selector32~0_combout\);

-- Location: MLABCELL_X65_Y4_N48
\disp_buf[38]~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[38]~21_combout\ = ( !\Selector32~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector32~0_combout\,
	combout => \disp_buf[38]~21_combout\);

-- Location: FF_X65_Y4_N50
\disp_buf[38]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[38]~21_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(38));

-- Location: LABCELL_X66_Y4_N24
\Selector36~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector36~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(30))))) # (\TICKER.shift2~q\ & (!text_sel(0) & (((\KEY[0]~input_o\ & text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(38))))) # (\TICKER.shift2~q\ 
-- & (!text_sel(0) & (((\KEY[0]~input_o\ & text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000110000001100110000001100000000001100001011101100000011100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(38),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(30),
	combout => \Selector36~0_combout\);

-- Location: FF_X66_Y4_N26
\disp_buf[34]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector36~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(34));

-- Location: LABCELL_X66_Y4_N30
\Selector40~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector40~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(26))))) # (\TICKER.shift2~q\ & (((\KEY[0]~input_o\ & ((text_sel(1)) # (text_sel(0))))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(34))))) # 
-- (\TICKER.shift2~q\ & (((\KEY[0]~input_o\ & ((text_sel(1)) # (text_sel(0))))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1100000011010001000011000001110111000000111100110000110000111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(34),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(26),
	combout => \Selector40~0_combout\);

-- Location: FF_X66_Y4_N32
\disp_buf[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector40~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(30));

-- Location: LABCELL_X66_Y4_N6
\Selector44~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector44~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(22))))) # (\TICKER.shift2~q\ & ((((!\KEY[0]~input_o\) # (!text_sel(1)))) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(30))))) # 
-- (\TICKER.shift2~q\ & ((((!\KEY[0]~input_o\) # (!text_sel(1)))) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111001111110011001111110011111111110011110100010011111100011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(30),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(22),
	combout => \Selector44~0_combout\);

-- Location: LABCELL_X66_Y4_N0
\disp_buf[26]~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[26]~29_combout\ = ( !\Selector44~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector44~0_combout\,
	combout => \disp_buf[26]~29_combout\);

-- Location: FF_X66_Y4_N2
\disp_buf[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[26]~29_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(26));

-- Location: LABCELL_X66_Y4_N42
\Selector48~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector48~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(18))))) # (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(26))))) # 
-- (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # ((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111001111100010111100111110001011110011110000001111001111000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(26),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(18),
	combout => \Selector48~0_combout\);

-- Location: LABCELL_X66_Y4_N54
\disp_buf[22]~36\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[22]~36_combout\ = ( !\Selector48~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector48~0_combout\,
	combout => \disp_buf[22]~36_combout\);

-- Location: FF_X66_Y4_N56
\disp_buf[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[22]~36_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(22));

-- Location: LABCELL_X66_Y4_N12
\Selector52~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector52~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(14))))) # (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # (!text_sel(0) $ (text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(22))))) # 
-- (\TICKER.shift2~q\ & (((!\KEY[0]~input_o\) # (!text_sel(0) $ (text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111001111100010111100111110001011110011110100011111001111010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(22),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(14),
	combout => \Selector52~0_combout\);

-- Location: LABCELL_X66_Y4_N3
\disp_buf[18]~38\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[18]~38_combout\ = ( !\Selector52~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector52~0_combout\,
	combout => \disp_buf[18]~38_combout\);

-- Location: FF_X66_Y4_N5
\disp_buf[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[18]~38_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(18));

-- Location: LABCELL_X66_Y4_N48
\Selector56~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector56~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(10))))) # (\TICKER.shift2~q\ & ((!text_sel(0)) # (((!\KEY[0]~input_o\) # (text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(18))))) # 
-- (\TICKER.shift2~q\ & ((!text_sel(0)) # (((!\KEY[0]~input_o\) # (text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0011111100101110111100111110001000111111001111111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(18),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(10),
	combout => \Selector56~0_combout\);

-- Location: LABCELL_X66_Y4_N57
\disp_buf[14]~32\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[14]~32_combout\ = ( !\Selector56~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector56~0_combout\,
	combout => \disp_buf[14]~32_combout\);

-- Location: FF_X66_Y4_N59
\disp_buf[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[14]~32_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(14));

-- Location: LABCELL_X66_Y4_N36
\Selector60~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector60~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(6))))) # (\TICKER.shift2~q\ & (text_sel(0) & (((\KEY[0]~input_o\ & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(14))))) # (\TICKER.shift2~q\ 
-- & (text_sel(0) & (((\KEY[0]~input_o\ & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000110000011101110000001101000100001100000011001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(14),
	datad => \ALT_INV_KEY[0]~input_o\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(6),
	combout => \Selector60~0_combout\);

-- Location: FF_X66_Y4_N38
\disp_buf[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector60~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(10));

-- Location: LABCELL_X67_Y3_N54
\Selector64~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector64~0_combout\ = ( disp_buf(2) & ( (!\shift_dir~q\) # (disp_buf(10)) ) ) # ( !disp_buf(2) & ( (\shift_dir~q\ & disp_buf(10)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001111001111110011111100111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(10),
	dataf => ALT_INV_disp_buf(2),
	combout => \Selector64~0_combout\);

-- Location: FF_X67_Y3_N55
\disp_buf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector64~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(6));

-- Location: LABCELL_X67_Y3_N57
\Selector68~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector68~0_combout\ = ( disp_buf(6) & ( (!disp_buf(62)) # (\shift_dir~q\) ) ) # ( !disp_buf(6) & ( (!\shift_dir~q\ & !disp_buf(62)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000110000001100000011110011111100111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(62),
	dataf => ALT_INV_disp_buf(6),
	combout => \Selector68~0_combout\);

-- Location: FF_X67_Y3_N58
\disp_buf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector68~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(2));

-- Location: LABCELL_X67_Y3_N0
\Selector8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector8~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(58))))) # (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(1)) # (text_sel(0)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(2))))) # 
-- (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(1)) # (text_sel(0)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101011111010111110101111101001110010111110100111001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_KEY[0]~input_o\,
	datac => ALT_INV_disp_buf(2),
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(58),
	combout => \Selector8~0_combout\);

-- Location: LABCELL_X67_Y3_N45
\disp_buf[62]~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[62]~18_combout\ = !\Selector8~0_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector8~0_combout\,
	combout => \disp_buf[62]~18_combout\);

-- Location: FF_X67_Y3_N47
\disp_buf[62]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[62]~18_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(62));

-- Location: LABCELL_X67_Y3_N6
\Selector12~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector12~0_combout\ = ( \disp_buf[54]~DUPLICATE_q\ & ( disp_buf(62) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)))) # (\TICKER.shift2~q\ & (text_sel(0) & (\KEY[0]~input_o\))) ) ) ) # ( !\disp_buf[54]~DUPLICATE_q\ & ( disp_buf(62) & ( (\TICKER.shift2~q\ 
-- & (text_sel(0) & \KEY[0]~input_o\)) ) ) ) # ( \disp_buf[54]~DUPLICATE_q\ & ( !disp_buf(62) & ( (!\TICKER.shift2~q\) # ((text_sel(0) & \KEY[0]~input_o\)) ) ) ) # ( !\disp_buf[54]~DUPLICATE_q\ & ( !disp_buf(62) & ( (!\TICKER.shift2~q\ & (((\shift_dir~q\)))) 
-- # (\TICKER.shift2~q\ & (text_sel(0) & (\KEY[0]~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000110101011101010111010101100000001000000011010101100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => ALT_INV_text_sel(0),
	datac => \ALT_INV_KEY[0]~input_o\,
	datad => \ALT_INV_shift_dir~q\,
	datae => \ALT_INV_disp_buf[54]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(62),
	combout => \Selector12~0_combout\);

-- Location: FF_X67_Y3_N8
\disp_buf[58]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector12~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(58));

-- Location: LABCELL_X67_Y3_N36
\Selector16~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector16~0_combout\ = ( disp_buf(58) & ( (disp_buf(50)) # (\shift_dir~q\) ) ) # ( !disp_buf(58) & ( (!\shift_dir~q\ & disp_buf(50)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000011000000110000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(50),
	dataf => ALT_INV_disp_buf(58),
	combout => \Selector16~0_combout\);

-- Location: FF_X67_Y3_N38
\disp_buf[54]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector16~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(54));

-- Location: LABCELL_X67_Y3_N18
\Selector20~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector20~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(46))))) # (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & (((text_sel(1)) # (text_sel(0)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(54))))) # (\TICKER.shift2~q\ 
-- & (\KEY[0]~input_o\ & (((text_sel(1)) # (text_sel(0)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000101000011011000010100001101100011011000110110001101100011011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_KEY[0]~input_o\,
	datac => ALT_INV_disp_buf(54),
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(46),
	combout => \Selector20~0_combout\);

-- Location: FF_X67_Y3_N20
\disp_buf[50]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector20~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(50));

-- Location: LABCELL_X66_Y3_N30
\Selector24~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector24~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(42)))))) # (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & (!text_sel(0) & ((text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(50)))))) # 
-- (\TICKER.shift2~q\ & (\KEY[0]~input_o\ & (!text_sel(0) & ((text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000000000000000011110000000011110000010001000000111101000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(50),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(42),
	combout => \Selector24~0_combout\);

-- Location: FF_X66_Y3_N32
\disp_buf[46]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector24~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(46));

-- Location: LABCELL_X67_Y3_N12
\Selector28~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector28~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(38))))) # (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(0) & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(46))))) # 
-- (\TICKER.shift2~q\ & ((!\KEY[0]~input_o\) # (((!text_sel(0) & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111010111100100010111110100111011100100111001000100111001001110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_KEY[0]~input_o\,
	datac => ALT_INV_disp_buf(46),
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(38),
	combout => \Selector28~0_combout\);

-- Location: LABCELL_X60_Y3_N36
\disp_buf[42]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[42]~9_combout\ = ( !\Selector28~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector28~0_combout\,
	combout => \disp_buf[42]~9_combout\);

-- Location: FF_X60_Y3_N38
\disp_buf[42]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[42]~9_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \disp_buf[46]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(42));

-- Location: LABCELL_X60_Y3_N33
\display0|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~0_combout\ = ( disp_buf(40) & ( disp_buf(42) & ( (!disp_buf(41)) # (disp_buf(43)) ) ) ) # ( !disp_buf(40) & ( disp_buf(42) & ( disp_buf(41) ) ) ) # ( disp_buf(40) & ( !disp_buf(42) & ( !disp_buf(41) $ (!disp_buf(43)) ) ) ) # ( 
-- !disp_buf(40) & ( !disp_buf(42) & ( disp_buf(43) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111001111000011110000110011001100111100111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(41),
	datac => ALT_INV_disp_buf(43),
	datae => ALT_INV_disp_buf(40),
	dataf => ALT_INV_disp_buf(42),
	combout => \display0|aout[0]~0_combout\);

-- Location: LABCELL_X57_Y4_N48
\display0|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[1]~1_combout\ = ( disp_buf(40) & ( disp_buf(43) ) ) # ( !disp_buf(40) & ( disp_buf(43) & ( (!disp_buf(42)) # (disp_buf(41)) ) ) ) # ( disp_buf(40) & ( !disp_buf(43) & ( !disp_buf(41) ) ) ) # ( !disp_buf(40) & ( !disp_buf(43) & ( 
-- (!disp_buf(42)) # (disp_buf(41)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111111001111111100001111000011001111110011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(42),
	datac => ALT_INV_disp_buf(41),
	datae => ALT_INV_disp_buf(40),
	dataf => ALT_INV_disp_buf(43),
	combout => \display0|aout[1]~1_combout\);

-- Location: LABCELL_X60_Y3_N48
\display0|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~2_combout\ = ( disp_buf(42) & ( (disp_buf(43) & ((!disp_buf(40)) # (disp_buf(41)))) ) ) # ( !disp_buf(42) & ( (!disp_buf(40) & ((!disp_buf(43)) # (!disp_buf(41)))) # (disp_buf(40) & (!disp_buf(43) & !disp_buf(41))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111010001000111011101000100000100010001100110010001000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(40),
	datab => ALT_INV_disp_buf(43),
	datad => ALT_INV_disp_buf(41),
	dataf => ALT_INV_disp_buf(42),
	combout => \display0|aout[2]~2_combout\);

-- Location: LABCELL_X61_Y3_N54
\display0|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~3_combout\ = ( disp_buf(40) & ( disp_buf(43) & ( disp_buf(41) ) ) ) # ( !disp_buf(40) & ( disp_buf(43) & ( !disp_buf(42) ) ) ) # ( disp_buf(40) & ( !disp_buf(43) & ( (disp_buf(42)) # (disp_buf(41)) ) ) ) # ( !disp_buf(40) & ( 
-- !disp_buf(43) & ( !disp_buf(42) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000010111110101111111110000111100000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(41),
	datac => ALT_INV_disp_buf(42),
	datae => ALT_INV_disp_buf(40),
	dataf => ALT_INV_disp_buf(43),
	combout => \display0|aout[3]~3_combout\);

-- Location: LABCELL_X60_Y3_N12
\display0|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~4_combout\ = ( disp_buf(42) & ( (disp_buf(41) & (!disp_buf(40) $ (!disp_buf(43)))) ) ) # ( !disp_buf(42) & ( (disp_buf(40) & disp_buf(43)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000100000000011001100000000001100110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(40),
	datab => ALT_INV_disp_buf(43),
	datad => ALT_INV_disp_buf(41),
	dataf => ALT_INV_disp_buf(42),
	combout => \display0|aout[4]~4_combout\);

-- Location: LABCELL_X57_Y4_N54
\display0|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~5_combout\ = ( disp_buf(40) & ( disp_buf(43) & ( !disp_buf(41) ) ) ) # ( !disp_buf(40) & ( disp_buf(43) & ( disp_buf(41) ) ) ) # ( disp_buf(40) & ( !disp_buf(43) & ( (!disp_buf(42) & disp_buf(41)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011000000110000001111000011111111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(42),
	datac => ALT_INV_disp_buf(41),
	datae => ALT_INV_disp_buf(40),
	dataf => ALT_INV_disp_buf(43),
	combout => \display0|aout[5]~5_combout\);

-- Location: LABCELL_X57_Y4_N36
\display0|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~6_combout\ = ( disp_buf(40) & ( disp_buf(43) & ( (!disp_buf(42) & !disp_buf(41)) ) ) ) # ( !disp_buf(40) & ( disp_buf(43) & ( !disp_buf(42) $ (disp_buf(41)) ) ) ) # ( !disp_buf(40) & ( !disp_buf(43) & ( (!disp_buf(42) & disp_buf(41)) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000000000000000011000011110000111100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(42),
	datac => ALT_INV_disp_buf(41),
	datae => ALT_INV_disp_buf(40),
	dataf => ALT_INV_disp_buf(43),
	combout => \display0|aout[6]~6_combout\);

-- Location: LABCELL_X64_Y1_N39
\display1|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~0_combout\ = ( disp_buf(47) & ( (!disp_buf(46) & (!disp_buf(44) $ (disp_buf(45)))) # (disp_buf(46) & (disp_buf(44) & !disp_buf(45))) ) ) # ( !disp_buf(47) & ( (!disp_buf(46) & ((!disp_buf(45)) # (disp_buf(44)))) # (disp_buf(46) & 
-- ((!disp_buf(44)) # (disp_buf(45)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111001110111111011100111011110011001001000101001100100100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(46),
	datab => ALT_INV_disp_buf(44),
	datad => ALT_INV_disp_buf(45),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[0]~0_combout\);

-- Location: LABCELL_X64_Y1_N33
\display1|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~1_combout\ = ( disp_buf(47) & ( (!disp_buf(44) & ((!disp_buf(45)) # (disp_buf(46)))) # (disp_buf(44) & ((disp_buf(45)))) ) ) # ( !disp_buf(47) & ( ((!disp_buf(45)) # (disp_buf(44))) # (disp_buf(46)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111101110111111111110111011111001100011101111100110001110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(46),
	datab => ALT_INV_disp_buf(44),
	datad => ALT_INV_disp_buf(45),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[1]~1_combout\);

-- Location: LABCELL_X64_Y1_N12
\display1|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~2_combout\ = ( disp_buf(47) & ( (disp_buf(46) & ((!disp_buf(44)) # (disp_buf(45)))) ) ) # ( !disp_buf(47) & ( (!disp_buf(45) & ((!disp_buf(46)))) # (disp_buf(45) & (!disp_buf(44))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011001100111100001100110000001100000011110000110000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(44),
	datac => ALT_INV_disp_buf(46),
	datad => ALT_INV_disp_buf(45),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[2]~2_combout\);

-- Location: LABCELL_X64_Y1_N30
\display1|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[3]~3_combout\ = ( disp_buf(47) & ( (!disp_buf(46) & (disp_buf(44))) # (disp_buf(46) & ((!disp_buf(44)) # (!disp_buf(45)))) ) ) # ( !disp_buf(47) & ( (!disp_buf(44) & (disp_buf(46))) # (disp_buf(44) & ((!disp_buf(45)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111010001110100011101000111010001110110011101100111011001110110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(46),
	datab => ALT_INV_disp_buf(44),
	datac => ALT_INV_disp_buf(45),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[3]~3_combout\);

-- Location: LABCELL_X64_Y1_N36
\display1|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~4_combout\ = ( disp_buf(47) & ( (disp_buf(44) & (!disp_buf(46) & !disp_buf(45))) ) ) # ( !disp_buf(47) & ( (!disp_buf(44) & (!disp_buf(46) & !disp_buf(45))) # (disp_buf(44) & (disp_buf(46))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001100000011110000110000001100110000000000000011000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(44),
	datac => ALT_INV_disp_buf(46),
	datad => ALT_INV_disp_buf(45),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[4]~4_combout\);

-- Location: LABCELL_X64_Y1_N15
\display1|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~5_combout\ = ( disp_buf(47) & ( (disp_buf(46) & (disp_buf(44) & !disp_buf(45))) ) ) # ( !disp_buf(47) & ( !disp_buf(44) $ (disp_buf(45)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110000110011110011000011001100010001000000000001000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(46),
	datab => ALT_INV_disp_buf(44),
	datad => ALT_INV_disp_buf(45),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[5]~5_combout\);

-- Location: LABCELL_X64_Y1_N42
\display1|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~6_combout\ = ( disp_buf(47) & ( (!disp_buf(44) & (disp_buf(46) & !disp_buf(45))) ) ) # ( !disp_buf(47) & ( (!disp_buf(46) & (!disp_buf(44) & !disp_buf(45))) # (disp_buf(46) & ((disp_buf(45)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000001111110000000000111100001100000000000000110000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(44),
	datac => ALT_INV_disp_buf(46),
	datad => ALT_INV_disp_buf(45),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[6]~6_combout\);

-- Location: LABCELL_X64_Y1_N27
\display2|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~0_combout\ = ( disp_buf(50) & ( !disp_buf(51) $ (((!disp_buf(49)) # (!disp_buf(48)))) ) ) # ( !disp_buf(50) & ( (!disp_buf(49) & ((disp_buf(48)))) # (disp_buf(49) & ((!disp_buf(48)) # (disp_buf(51)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010110101111010101011010111100001111010110100000111101011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(49),
	datac => ALT_INV_disp_buf(51),
	datad => ALT_INV_disp_buf(48),
	dataf => ALT_INV_disp_buf(50),
	combout => \display2|aout[0]~0_combout\);

-- Location: LABCELL_X64_Y1_N54
\display2|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~1_combout\ = ( disp_buf(50) & ( ((!disp_buf(49)) # (!disp_buf(48))) # (disp_buf(51)) ) ) # ( !disp_buf(50) & ( (!disp_buf(49) & ((disp_buf(48)))) # (disp_buf(49) & ((!disp_buf(48)) # (disp_buf(51)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111110011000011111111001111111111111100111111111111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(51),
	datac => ALT_INV_disp_buf(49),
	datad => ALT_INV_disp_buf(48),
	dataf => ALT_INV_disp_buf(50),
	combout => \display2|aout[1]~1_combout\);

-- Location: LABCELL_X64_Y1_N3
\display2|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~2_combout\ = ( disp_buf(50) & ( (!disp_buf(49) & ((!disp_buf(51)) # (!disp_buf(48)))) # (disp_buf(49) & (!disp_buf(51) & !disp_buf(48))) ) ) # ( !disp_buf(50) & ( (disp_buf(51) & ((!disp_buf(48)) # (disp_buf(49)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000101000011110000010111111010101000001111101010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(49),
	datac => ALT_INV_disp_buf(51),
	datad => ALT_INV_disp_buf(48),
	dataf => ALT_INV_disp_buf(50),
	combout => \display2|aout[2]~2_combout\);

-- Location: LABCELL_X64_Y1_N0
\display2|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~3_combout\ = ( disp_buf(50) & ( (!disp_buf(48)) # (disp_buf(49)) ) ) # ( !disp_buf(50) & ( (disp_buf(48) & ((!disp_buf(51)) # (disp_buf(49)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001111000000001100111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(51),
	datac => ALT_INV_disp_buf(49),
	datad => ALT_INV_disp_buf(48),
	dataf => ALT_INV_disp_buf(50),
	combout => \display2|aout[3]~3_combout\);

-- Location: LABCELL_X64_Y1_N6
\display2|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~4_combout\ = ( disp_buf(49) & ( (!disp_buf(50) & (!disp_buf(48) $ (!disp_buf(51)))) # (disp_buf(50) & (disp_buf(48) & disp_buf(51))) ) ) # ( !disp_buf(49) & ( (disp_buf(50) & (disp_buf(48) & disp_buf(51))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000001100001100110000110000110011000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(50),
	datac => ALT_INV_disp_buf(48),
	datad => ALT_INV_disp_buf(51),
	dataf => ALT_INV_disp_buf(49),
	combout => \display2|aout[4]~4_combout\);

-- Location: LABCELL_X64_Y1_N57
\display2|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~5_combout\ = ( disp_buf(50) & ( (!disp_buf(49) & (disp_buf(51) & disp_buf(48))) # (disp_buf(49) & (!disp_buf(51) $ (!disp_buf(48)))) ) ) # ( !disp_buf(50) & ( (disp_buf(51) & (!disp_buf(49) $ (!disp_buf(48)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100001010000001010000101000000101010110100000010101011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(49),
	datac => ALT_INV_disp_buf(51),
	datad => ALT_INV_disp_buf(48),
	dataf => ALT_INV_disp_buf(50),
	combout => \display2|aout[5]~5_combout\);

-- Location: LABCELL_X64_Y1_N24
\display2|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~6_combout\ = ( disp_buf(50) & ( (!disp_buf(51) & (disp_buf(49) & !disp_buf(48))) # (disp_buf(51) & (!disp_buf(49))) ) ) # ( !disp_buf(50) & ( (disp_buf(51) & (disp_buf(49) & !disp_buf(48))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000000000000110000000000111100001100000011110000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(51),
	datac => ALT_INV_disp_buf(49),
	datad => ALT_INV_disp_buf(48),
	dataf => ALT_INV_disp_buf(50),
	combout => \display2|aout[6]~6_combout\);

-- Location: LABCELL_X68_Y3_N48
\display3|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~0_combout\ = ( \disp_buf[54]~DUPLICATE_q\ & ( !\disp_buf[55]~DUPLICATE_q\ $ (((disp_buf(53)) # (disp_buf(52)))) ) ) # ( !\disp_buf[54]~DUPLICATE_q\ & ( (!disp_buf(52) & ((disp_buf(53)) # (\disp_buf[55]~DUPLICATE_q\))) # (disp_buf(52) & 
-- ((!disp_buf(53)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111111001100001111111100110011000011000011111100001100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(52),
	datac => \ALT_INV_disp_buf[55]~DUPLICATE_q\,
	datad => ALT_INV_disp_buf(53),
	dataf => \ALT_INV_disp_buf[54]~DUPLICATE_q\,
	combout => \display3|aout[0]~0_combout\);

-- Location: LABCELL_X68_Y3_N30
\display3|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~1_combout\ = ( \disp_buf[54]~DUPLICATE_q\ & ( ((disp_buf(53)) # (\disp_buf[55]~DUPLICATE_q\)) # (disp_buf(52)) ) ) # ( !\disp_buf[54]~DUPLICATE_q\ & ( (!disp_buf(52) & ((disp_buf(53)) # (\disp_buf[55]~DUPLICATE_q\))) # (disp_buf(52) & 
-- ((!disp_buf(53)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111111001100001111111100110000111111111111110011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(52),
	datac => \ALT_INV_disp_buf[55]~DUPLICATE_q\,
	datad => ALT_INV_disp_buf(53),
	dataf => \ALT_INV_disp_buf[54]~DUPLICATE_q\,
	combout => \display3|aout[1]~1_combout\);

-- Location: LABCELL_X68_Y3_N51
\display3|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~2_combout\ = ( \disp_buf[54]~DUPLICATE_q\ & ( (!\disp_buf[55]~DUPLICATE_q\ & ((disp_buf(53)) # (disp_buf(52)))) # (\disp_buf[55]~DUPLICATE_q\ & (disp_buf(52) & disp_buf(53))) ) ) # ( !\disp_buf[54]~DUPLICATE_q\ & ( 
-- (\disp_buf[55]~DUPLICATE_q\ & ((!disp_buf(53)) # (disp_buf(52)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000101010001010100010101000100101011001010110010101100101011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[55]~DUPLICATE_q\,
	datab => ALT_INV_disp_buf(52),
	datac => ALT_INV_disp_buf(53),
	dataf => \ALT_INV_disp_buf[54]~DUPLICATE_q\,
	combout => \display3|aout[2]~2_combout\);

-- Location: LABCELL_X68_Y3_N33
\display3|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~3_combout\ = ( \disp_buf[54]~DUPLICATE_q\ & ( (!disp_buf(53)) # (disp_buf(52)) ) ) # ( !\disp_buf[54]~DUPLICATE_q\ & ( (!disp_buf(52) & ((!\disp_buf[55]~DUPLICATE_q\) # (!disp_buf(53)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100100011001000110010001100100011110011111100111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[55]~DUPLICATE_q\,
	datab => ALT_INV_disp_buf(52),
	datac => ALT_INV_disp_buf(53),
	dataf => \ALT_INV_disp_buf[54]~DUPLICATE_q\,
	combout => \display3|aout[3]~3_combout\);

-- Location: LABCELL_X68_Y3_N24
\display3|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~4_combout\ = ( disp_buf(53) & ( (\disp_buf[55]~DUPLICATE_q\ & (\disp_buf[54]~DUPLICATE_q\ & !disp_buf(52))) ) ) # ( !disp_buf(53) & ( (!\disp_buf[55]~DUPLICATE_q\ & (!\disp_buf[54]~DUPLICATE_q\ & !disp_buf(52))) # 
-- (\disp_buf[55]~DUPLICATE_q\ & (!\disp_buf[54]~DUPLICATE_q\ $ (!disp_buf(52)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010010101010000101001010101000000000101000000000000010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[55]~DUPLICATE_q\,
	datac => \ALT_INV_disp_buf[54]~DUPLICATE_q\,
	datad => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(53),
	combout => \display3|aout[4]~4_combout\);

-- Location: LABCELL_X68_Y3_N27
\display3|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~5_combout\ = ( \disp_buf[54]~DUPLICATE_q\ & ( (!\disp_buf[55]~DUPLICATE_q\ & (!disp_buf(53) & !disp_buf(52))) # (\disp_buf[55]~DUPLICATE_q\ & (!disp_buf(53) $ (!disp_buf(52)))) ) ) # ( !\disp_buf[54]~DUPLICATE_q\ & ( 
-- (\disp_buf[55]~DUPLICATE_q\ & (!disp_buf(53) $ (!disp_buf(52)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001010000010100000101000001010010010100100101001001010010010100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[55]~DUPLICATE_q\,
	datab => ALT_INV_disp_buf(53),
	datac => ALT_INV_disp_buf(52),
	dataf => \ALT_INV_disp_buf[54]~DUPLICATE_q\,
	combout => \display3|aout[5]~5_combout\);

-- Location: LABCELL_X68_Y3_N6
\display3|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~6_combout\ = ( \disp_buf[55]~DUPLICATE_q\ & ( (!disp_buf(53) & (disp_buf(52) & !\disp_buf[54]~DUPLICATE_q\)) # (disp_buf(53) & ((\disp_buf[54]~DUPLICATE_q\))) ) ) # ( !\disp_buf[55]~DUPLICATE_q\ & ( (!disp_buf(53) & (disp_buf(52) & 
-- \disp_buf[54]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000010000000100000001000100101001001010010010100100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(53),
	datab => ALT_INV_disp_buf(52),
	datac => \ALT_INV_disp_buf[54]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[55]~DUPLICATE_q\,
	combout => \display3|aout[6]~6_combout\);

-- Location: LABCELL_X68_Y3_N0
\display4|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[0]~0_combout\ = ( disp_buf(59) & ( (!disp_buf(58) & (!disp_buf(56) $ (!\disp_buf[57]~DUPLICATE_q\))) # (disp_buf(58) & (disp_buf(56) & \disp_buf[57]~DUPLICATE_q\)) ) ) # ( !disp_buf(59) & ( (!disp_buf(58) & ((\disp_buf[57]~DUPLICATE_q\) # 
-- (disp_buf(56)))) # (disp_buf(58) & ((!disp_buf(56)) # (!\disp_buf[57]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111011111101110011101111110111000100010100110010010001010011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datab => ALT_INV_disp_buf(56),
	datad => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \display4|aout[0]~0_combout\);

-- Location: LABCELL_X68_Y3_N45
\display4|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[1]~1_combout\ = ( disp_buf(59) & ( (!disp_buf(56) & ((\disp_buf[57]~DUPLICATE_q\) # (disp_buf(58)))) # (disp_buf(56) & ((!\disp_buf[57]~DUPLICATE_q\))) ) ) # ( !disp_buf(59) & ( ((\disp_buf[57]~DUPLICATE_q\) # (disp_buf(56))) # 
-- (disp_buf(58)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111111101111111011111110111111101111100011111000111110001111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datab => ALT_INV_disp_buf(56),
	datac => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \display4|aout[1]~1_combout\);

-- Location: LABCELL_X68_Y3_N3
\display4|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[2]~2_combout\ = ( disp_buf(59) & ( (disp_buf(58) & ((!disp_buf(56)) # (!\disp_buf[57]~DUPLICATE_q\))) ) ) # ( !disp_buf(59) & ( (!\disp_buf[57]~DUPLICATE_q\ & ((!disp_buf(56)))) # (\disp_buf[57]~DUPLICATE_q\ & (!disp_buf(58))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100101011001010110010101100101001010100010101000101010001010100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datab => ALT_INV_disp_buf(56),
	datac => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \display4|aout[2]~2_combout\);

-- Location: LABCELL_X68_Y3_N36
\display4|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[3]~3_combout\ = ( disp_buf(59) & ( (!disp_buf(58) & (disp_buf(56))) # (disp_buf(58) & ((!disp_buf(56)) # (\disp_buf[57]~DUPLICATE_q\))) ) ) # ( !disp_buf(59) & ( (!disp_buf(56) & (disp_buf(58))) # (disp_buf(56) & 
-- ((\disp_buf[57]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001110111010001000111011101100110011101110110011001110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datab => ALT_INV_disp_buf(56),
	datad => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \display4|aout[3]~3_combout\);

-- Location: LABCELL_X68_Y3_N57
\display4|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[4]~4_combout\ = ( \disp_buf[57]~DUPLICATE_q\ & ( disp_buf(59) & ( (!disp_buf(58) & disp_buf(56)) ) ) ) # ( \disp_buf[57]~DUPLICATE_q\ & ( !disp_buf(59) & ( !disp_buf(58) $ (disp_buf(56)) ) ) ) # ( !\disp_buf[57]~DUPLICATE_q\ & ( 
-- !disp_buf(59) & ( (disp_buf(58) & disp_buf(56)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101101001011010010100000000000000000000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datac => ALT_INV_disp_buf(56),
	datae => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \display4|aout[4]~4_combout\);

-- Location: LABCELL_X68_Y3_N39
\display4|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[5]~5_combout\ = ( disp_buf(59) & ( (disp_buf(58) & (disp_buf(56) & \disp_buf[57]~DUPLICATE_q\)) ) ) # ( !disp_buf(59) & ( !disp_buf(56) $ (!\disp_buf[57]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110000111100001111000011110000000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datab => ALT_INV_disp_buf(56),
	datac => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \display4|aout[5]~5_combout\);

-- Location: LABCELL_X68_Y3_N42
\display4|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[6]~6_combout\ = ( disp_buf(59) & ( (disp_buf(58) & (!disp_buf(56) & \disp_buf[57]~DUPLICATE_q\)) ) ) # ( !disp_buf(59) & ( (!disp_buf(58) & (!disp_buf(56) & \disp_buf[57]~DUPLICATE_q\)) # (disp_buf(58) & ((!\disp_buf[57]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010110001000010101011000100000000000010001000000000001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datab => ALT_INV_disp_buf(56),
	datad => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \display4|aout[6]~6_combout\);

-- Location: LABCELL_X64_Y1_N48
\display5|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[0]~0_combout\ = ( disp_buf(60) & ( disp_buf(63) & ( (!disp_buf(62)) # (disp_buf(61)) ) ) ) # ( !disp_buf(60) & ( disp_buf(63) & ( (!disp_buf(61)) # (disp_buf(62)) ) ) ) # ( disp_buf(60) & ( !disp_buf(63) & ( (disp_buf(61) & disp_buf(62)) ) 
-- ) ) # ( !disp_buf(60) & ( !disp_buf(63) & ( !disp_buf(61) $ (!disp_buf(62)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110000111100000000110000001111001111110011111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(61),
	datac => ALT_INV_disp_buf(62),
	datae => ALT_INV_disp_buf(60),
	dataf => ALT_INV_disp_buf(63),
	combout => \display5|aout[0]~0_combout\);

-- Location: LABCELL_X64_Y1_N45
\display5|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[1]~1_combout\ = ( disp_buf(63) & ( (!disp_buf(62)) # ((!disp_buf(60)) # (disp_buf(61))) ) ) # ( !disp_buf(63) & ( (!disp_buf(61) & ((!disp_buf(62)) # (!disp_buf(60)))) # (disp_buf(61) & ((disp_buf(60)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000010101111111100001010111111111111101011111111111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datac => ALT_INV_disp_buf(61),
	datad => ALT_INV_disp_buf(60),
	dataf => ALT_INV_disp_buf(63),
	combout => \display5|aout[1]~1_combout\);

-- Location: LABCELL_X64_Y1_N9
\display5|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[2]~2_combout\ = ( disp_buf(63) & ( (!disp_buf(61) & ((disp_buf(60)))) # (disp_buf(61) & (disp_buf(62))) ) ) # ( !disp_buf(63) & ( (!disp_buf(62) & ((!disp_buf(61)) # (disp_buf(60)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010101010101000001010101000000101111101010000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datac => ALT_INV_disp_buf(61),
	datad => ALT_INV_disp_buf(60),
	dataf => ALT_INV_disp_buf(63),
	combout => \display5|aout[2]~2_combout\);

-- Location: LABCELL_X64_Y1_N18
\display5|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[3]~3_combout\ = ( disp_buf(61) & ( (!disp_buf(62)) # (!disp_buf(60)) ) ) # ( !disp_buf(61) & ( (!disp_buf(62) & (disp_buf(60))) # (disp_buf(62) & (!disp_buf(60) & !disp_buf(63))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110001001100010011000100110001011101110111011101110111011101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datab => ALT_INV_disp_buf(60),
	datac => ALT_INV_disp_buf(63),
	dataf => ALT_INV_disp_buf(61),
	combout => \display5|aout[3]~3_combout\);

-- Location: MLABCELL_X65_Y3_N27
\display5|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[4]~4_combout\ = ( disp_buf(60) & ( disp_buf(63) & ( (disp_buf(61) & disp_buf(62)) ) ) ) # ( !disp_buf(60) & ( disp_buf(63) & ( !disp_buf(62) ) ) ) # ( !disp_buf(60) & ( !disp_buf(63) & ( (disp_buf(61) & disp_buf(62)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000000000000011110000111100000000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(61),
	datac => ALT_INV_disp_buf(62),
	datae => ALT_INV_disp_buf(60),
	dataf => ALT_INV_disp_buf(63),
	combout => \display5|aout[4]~4_combout\);

-- Location: LABCELL_X64_Y1_N21
\display5|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[5]~5_combout\ = ( disp_buf(63) & ( !disp_buf(60) $ (disp_buf(61)) ) ) # ( !disp_buf(63) & ( (!disp_buf(62) & (!disp_buf(60) & disp_buf(61))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000000010000000100011000011110000111100001111000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datab => ALT_INV_disp_buf(60),
	datac => ALT_INV_disp_buf(61),
	dataf => ALT_INV_disp_buf(63),
	combout => \display5|aout[5]~5_combout\);

-- Location: LABCELL_X67_Y3_N39
\display5|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[6]~6_combout\ = ( disp_buf(60) & ( (!disp_buf(62) & (!disp_buf(61) $ (!disp_buf(63)))) # (disp_buf(62) & (disp_buf(61) & disp_buf(63))) ) ) # ( !disp_buf(60) & ( (!disp_buf(62) & (!disp_buf(61) & disp_buf(63))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010100000000000001010000000001010101001010000101010100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datac => ALT_INV_disp_buf(61),
	datad => ALT_INV_disp_buf(63),
	dataf => ALT_INV_disp_buf(60),
	combout => \display5|aout[6]~6_combout\);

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

-- Location: LABCELL_X53_Y2_N3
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


