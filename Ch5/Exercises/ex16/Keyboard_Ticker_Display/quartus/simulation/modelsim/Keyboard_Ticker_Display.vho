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

-- DATE "08/14/2022 17:51:53"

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
SIGNAL \ps2_clk~input_o\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift[0]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|init_state~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~2_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~3_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|is_LOW~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output~combout\ : std_logic;
SIGNAL \ps2_dat~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~feeder_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \KEY[0]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~q\ : std_logic;
SIGNAL \ps2keyboard|Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[0]~1_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[0]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[5]~4_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[5]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[5]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~3_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[3]~5_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[3]~feeder_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[6]~2_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[2]~7_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[1]~8_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[4]~6_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[4]~feeder_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~1_combout\ : std_logic;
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
SIGNAL \go~0_combout\ : std_logic;
SIGNAL \go~q\ : std_logic;
SIGNAL \Equal7~0_combout\ : std_logic;
SIGNAL \Equal5~1_combout\ : std_logic;
SIGNAL \Equal7~1_combout\ : std_logic;
SIGNAL \SW_val~13_combout\ : std_logic;
SIGNAL \Equal5~0_combout\ : std_logic;
SIGNAL \Equal4~0_combout\ : std_logic;
SIGNAL \SW_val~4_combout\ : std_logic;
SIGNAL \Equal1~2_combout\ : std_logic;
SIGNAL \Equal13~0_combout\ : std_logic;
SIGNAL \SW_val~14_combout\ : std_logic;
SIGNAL \Equal8~0_combout\ : std_logic;
SIGNAL \Equal17~0_combout\ : std_logic;
SIGNAL \Equal16~0_combout\ : std_logic;
SIGNAL \SW_val~1_combout\ : std_logic;
SIGNAL \Equal11~0_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \SW_val[0]~9_combout\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \SW_val[0]~7_combout\ : std_logic;
SIGNAL \SW_val[0]~8_combout\ : std_logic;
SIGNAL \Equal11~1_combout\ : std_logic;
SIGNAL \SW_val[0]~5_combout\ : std_logic;
SIGNAL \SW_val~0_combout\ : std_logic;
SIGNAL \SW_val[0]~6_combout\ : std_logic;
SIGNAL \SW_val[0]~10_combout\ : std_logic;
SIGNAL \Equal4~1_combout\ : std_logic;
SIGNAL \SW_val~11_combout\ : std_logic;
SIGNAL \Equal5~2_combout\ : std_logic;
SIGNAL \Equal8~1_combout\ : std_logic;
SIGNAL \Equal6~0_combout\ : std_logic;
SIGNAL \SW_val~12_combout\ : std_logic;
SIGNAL \SW_val~2_combout\ : std_logic;
SIGNAL \SW_val~3_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|sel[0]~0_combout\ : std_logic;
SIGNAL \Add0~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~11\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~6\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~7\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[7]~87_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~9_sumout\ : std_logic;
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
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\ : std_logic;
SIGNAL \Add0~4_combout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~5_sumout\ : std_logic;
SIGNAL \Add0~1_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~6\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[21]~88_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[14]~89_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[13]~59_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~26_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~6\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[21]~90_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[20]~60_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[19]~63_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[18]~67_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~17_sumout\ : std_logic;
SIGNAL \Add0~5_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~1_sumout\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[21]~DUPLICATE_q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[27]~58_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[27]~61_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[26]~64_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[25]~68_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_24~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[39]~66_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[33]~62_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[33]~65_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[32]~69_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[31]~72_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_25~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[39]~70_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[45]~71_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[38]~73_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[44]~76_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[43]~95_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[43]~96_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_26~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~1_sumout\ : std_logic;
SIGNAL \LessThan0~20_combout\ : std_logic;
SIGNAL \display_clock:loopcount[18]~DUPLICATE_q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[45]~74_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[51]~75_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[43]~84_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[42]~79_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_27~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~1_sumout\ : std_logic;
SIGNAL \LessThan0~21_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[49]~80_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[48]~31_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[51]~77_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[50]~85_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_28~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[63]~78_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[57]~83_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[57]~86_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[56]~81_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[55]~32_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[63]~82_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[62]~33_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[68]~36_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~1_sumout\ : std_logic;
SIGNAL \LessThan0~23_combout\ : std_logic;
SIGNAL \LessThan0~22_combout\ : std_logic;
SIGNAL \LessThan0~24_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[75]~35_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[67]~39_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[66]~43_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[69]~30_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[69]~34_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[75]~37_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[74]~40_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[80]~44_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_6~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[81]~38_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[81]~41_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[79]~47_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[78]~54_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_7~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[85]~55_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[87]~42_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[87]~45_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[86]~48_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_8~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[99]~53_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[92]~56_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[98]~51_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[97]~5_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[97]~6_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[93]~46_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[93]~49_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[99]~57_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[104]~7_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[96]~10_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_10~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[105]~50_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[105]~52_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[103]~11_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[102]~14_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~1_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~17_combout\ : std_logic;
SIGNAL \display_clock:loopcount[11]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~11_combout\ : std_logic;
SIGNAL \LessThan0~18_combout\ : std_logic;
SIGNAL \LessThan0~12_combout\ : std_logic;
SIGNAL \LessThan0~16_combout\ : std_logic;
SIGNAL \LessThan0~19_combout\ : std_logic;
SIGNAL \LessThan0~26_combout\ : std_logic;
SIGNAL \LessThan0~27_combout\ : std_logic;
SIGNAL \LessThan0~28_combout\ : std_logic;
SIGNAL \LessThan0~29_combout\ : std_logic;
SIGNAL \Add1~106\ : std_logic;
SIGNAL \Add1~101_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[25]~q\ : std_logic;
SIGNAL \LessThan0~31_combout\ : std_logic;
SIGNAL \LessThan0~32_combout\ : std_logic;
SIGNAL \LessThan0~33_combout\ : std_logic;
SIGNAL \Add1~102\ : std_logic;
SIGNAL \Add1~97_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[26]~q\ : std_logic;
SIGNAL \Add1~98\ : std_logic;
SIGNAL \Add1~93_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[27]~q\ : std_logic;
SIGNAL \Add1~94\ : std_logic;
SIGNAL \Add1~89_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[28]~q\ : std_logic;
SIGNAL \display_clock:loopcount[27]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~30_combout\ : std_logic;
SIGNAL \LessThan0~34_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[111]~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[111]~8_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[110]~12_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[116]~15_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~30_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[114]~19_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[117]~9_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[117]~13_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[115]~17_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[128]~20_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[127]~26_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[127]~27_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[123]~16_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_15~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[129]~18_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[135]~21_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[134]~28_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[133]~22_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[133]~23_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_16~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[141]~29_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[140]~24_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[139]~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[139]~1_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_17~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~1_sumout\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[147]~25_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[146]~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[145]~91_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[145]~92_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_18~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~1_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \display_clock:loopcount[4]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \LessThan0~7_combout\ : std_logic;
SIGNAL \LessThan0~14_combout\ : std_logic;
SIGNAL \LessThan0~13_combout\ : std_logic;
SIGNAL \LessThan0~15_combout\ : std_logic;
SIGNAL \LessThan0~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[153]~3_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[152]~93_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[151]~97_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[151]~98_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_19~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~1_sumout\ : std_logic;
SIGNAL \LessThan0~39_combout\ : std_logic;
SIGNAL \LessThan0~8_combout\ : std_logic;
SIGNAL \LessThan0~9_combout\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \LessThan0~5_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[159]~94_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[158]~99_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[157]~100_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[157]~101_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~26_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~22_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~18_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~14_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~10_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~1_sumout\ : std_logic;
SIGNAL \LessThan0~40_combout\ : std_logic;
SIGNAL \LessThan0~41_combout\ : std_logic;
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
SIGNAL \display_clock:loopcount[6]~q\ : std_logic;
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
SIGNAL \Add1~109_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[22]~q\ : std_logic;
SIGNAL \Add1~110\ : std_logic;
SIGNAL \Add1~113_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[23]~q\ : std_logic;
SIGNAL \Add1~114\ : std_logic;
SIGNAL \Add1~105_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[24]~q\ : std_logic;
SIGNAL \LessThan0~35_combout\ : std_logic;
SIGNAL \LessThan0~36_combout\ : std_logic;
SIGNAL \LessThan0~37_combout\ : std_logic;
SIGNAL \LessThan0~38_combout\ : std_logic;
SIGNAL \display_clock:loopcount[1]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~6_combout\ : std_logic;
SIGNAL \LessThan0~10_combout\ : std_logic;
SIGNAL \LessThan0~25_combout\ : std_logic;
SIGNAL \slow_clock~0_combout\ : std_logic;
SIGNAL \slow_clock~q\ : std_logic;
SIGNAL \TICKER.init2~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \TICKER.init1~q\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \TICKER.init2~DUPLICATE_q\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \TICKER.shift1~q\ : std_logic;
SIGNAL \TICKER.shift2~q\ : std_logic;
SIGNAL \direction~0_combout\ : std_logic;
SIGNAL \direction~q\ : std_logic;
SIGNAL \align[10]~feeder_combout\ : std_logic;
SIGNAL \align[11]~feeder_combout\ : std_logic;
SIGNAL \align[12]~feeder_combout\ : std_logic;
SIGNAL \align[13]~feeder_combout\ : std_logic;
SIGNAL \align[14]~DUPLICATE_q\ : std_logic;
SIGNAL \align[14]~feeder_combout\ : std_logic;
SIGNAL \align~0_combout\ : std_logic;
SIGNAL \align[15]~_wirecell_combout\ : std_logic;
SIGNAL \align[1]~feeder_combout\ : std_logic;
SIGNAL \align[2]~feeder_combout\ : std_logic;
SIGNAL \align[2]~DUPLICATE_q\ : std_logic;
SIGNAL \align[3]~feeder_combout\ : std_logic;
SIGNAL \align[3]~DUPLICATE_q\ : std_logic;
SIGNAL \align[4]~feeder_combout\ : std_logic;
SIGNAL \align[5]~feeder_combout\ : std_logic;
SIGNAL \align[6]~feeder_combout\ : std_logic;
SIGNAL \align[7]~feeder_combout\ : std_logic;
SIGNAL \align[8]~feeder_combout\ : std_logic;
SIGNAL \align[9]~feeder_combout\ : std_logic;
SIGNAL \shift_dir~2_combout\ : std_logic;
SIGNAL \shift_dir~1_combout\ : std_logic;
SIGNAL \shift_dir~3_combout\ : std_logic;
SIGNAL \shift_dir~0_combout\ : std_logic;
SIGNAL \shift_dir~4_combout\ : std_logic;
SIGNAL \shift_dir~q\ : std_logic;
SIGNAL \disp_buf[60]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf~2_combout\ : std_logic;
SIGNAL \disp_buf~4_combout\ : std_logic;
SIGNAL \disp_buf[48]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf~7_combout\ : std_logic;
SIGNAL \disp_buf~9_combout\ : std_logic;
SIGNAL \disp_buf~11_combout\ : std_logic;
SIGNAL \disp_buf[60]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[0]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[4]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[8]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[12]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[16]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~27_combout\ : std_logic;
SIGNAL \disp_buf~26_combout\ : std_logic;
SIGNAL \disp_buf[20]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf~21_combout\ : std_logic;
SIGNAL \disp_buf~16_combout\ : std_logic;
SIGNAL \disp_buf[28]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[36]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[40]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[44]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[21]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[41]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[45]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf~3_combout\ : std_logic;
SIGNAL \disp_buf[49]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~8_combout\ : std_logic;
SIGNAL \disp_buf[57]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[1]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[5]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[9]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~18_combout\ : std_logic;
SIGNAL \disp_buf~23_combout\ : std_logic;
SIGNAL \disp_buf~28_combout\ : std_logic;
SIGNAL \disp_buf[17]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[17]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~20_combout\ : std_logic;
SIGNAL \disp_buf[25]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[33]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[37]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~14_combout\ : std_logic;
SIGNAL \disp_buf~1_combout\ : std_logic;
SIGNAL \disp_buf[46]~feeder_combout\ : std_logic;
SIGNAL \disp_buf~5_combout\ : std_logic;
SIGNAL \disp_buf[50]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[58]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~10_combout\ : std_logic;
SIGNAL \disp_buf~13_combout\ : std_logic;
SIGNAL \disp_buf[62]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[6]~feeder_combout\ : std_logic;
SIGNAL \disp_buf~19_combout\ : std_logic;
SIGNAL \disp_buf[10]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[18]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[22]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[26]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~22_combout\ : std_logic;
SIGNAL \disp_buf[34]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf~17_combout\ : std_logic;
SIGNAL \disp_buf[30]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~15_combout\ : std_logic;
SIGNAL \disp_buf[38]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[43]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[51]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[7]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[11]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[31]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[35]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[39]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[39]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[35]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf~25_combout\ : std_logic;
SIGNAL \disp_buf[23]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~24_combout\ : std_logic;
SIGNAL \disp_buf[15]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[11]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf~12_combout\ : std_logic;
SIGNAL \disp_buf[63]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~6_combout\ : std_logic;
SIGNAL \disp_buf[55]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~0_combout\ : std_logic;
SIGNAL \disp_buf[43]~DUPLICATE_q\ : std_logic;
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
SIGNAL \disp_buf[49]~DUPLICATE_q\ : std_logic;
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
SIGNAL \disp_buf[58]~DUPLICATE_q\ : std_logic;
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
SIGNAL \Div0|auto_generated|divider|divider|selnose\ : std_logic_vector(811 DOWNTO 0);
SIGNAL align : std_logic_vector(15 DOWNTO 0);
SIGNAL \ps2keyboard|scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \Div0|auto_generated|divider|divider|sel\ : std_logic_vector(144 DOWNTO 0);
SIGNAL SW_val : std_logic_vector(3 DOWNTO 0);
SIGNAL \Div0|auto_generated|divider|divider|StageOut\ : std_logic_vector(167 DOWNTO 0);
SIGNAL \ps2keyboard|rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_Equal11~1_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~4_combout\ : std_logic;
SIGNAL \ALT_INV_Equal7~1_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~2_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal16~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal7~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal5~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal17~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal8~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal6~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal5~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~40_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~39_combout\ : std_logic;
SIGNAL \ALT_INV_KEYIN.wait_for_ready~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_ready~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[0]~q\ : std_logic;
SIGNAL ALT_INV_disp_buf : std_logic_vector(63 DOWNTO 0);
SIGNAL \ALT_INV_TICKER.init1~q\ : std_logic;
SIGNAL \ALT_INV_LessThan0~38_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~37_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~36_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_selnose\ : std_logic_vector(87 DOWNTO 29);
SIGNAL \ALT_INV_LessThan0~35_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~34_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~33_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~32_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~31_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_sel\ : std_logic_vector(2 DOWNTO 2);
SIGNAL \ALT_INV_LessThan0~30_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_sel[0]~0_combout\ : std_logic;
SIGNAL ALT_INV_SW_val : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_Add0~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~29_combout\ : std_logic;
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
SIGNAL \ALT_INV_KEYIN.exam_code1~q\ : std_logic;
SIGNAL \ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal11~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_TICKER.init2~q\ : std_logic;
SIGNAL \ALT_INV_go~q\ : std_logic;
SIGNAL \ALT_INV_slow_clock~q\ : std_logic;
SIGNAL \ALT_INV_shift_dir~3_combout\ : std_logic;
SIGNAL \ALT_INV_shift_dir~2_combout\ : std_logic;
SIGNAL \ALT_INV_shift_dir~1_combout\ : std_logic;
SIGNAL ALT_INV_align : std_logic_vector(15 DOWNTO 0);
SIGNAL \ALT_INV_shift_dir~0_combout\ : std_logic;
SIGNAL \ALT_INV_TICKER.shift2~q\ : std_logic;
SIGNAL \ALT_INV_direction~q\ : std_logic;
SIGNAL \ALT_INV_shift_dir~q\ : std_logic;
SIGNAL \display5|ALT_INV_aout[6]~6_combout\ : std_logic;
SIGNAL \display5|ALT_INV_aout[5]~5_combout\ : std_logic;
SIGNAL \display5|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display4|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display3|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display2|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display1|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display0|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_18~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_18~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_27~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_26~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_28~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_28~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_27~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_26~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_26~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_27~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_28~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_26~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_27~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_26~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[0]~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[0]~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[1]~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_28~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_28~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_27~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_18~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_18~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_18~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[2]~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[1]~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[23]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[22]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[24]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[25]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[2]~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[26]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[27]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[28]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[16]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[15]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[17]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[18]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[19]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[20]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[21]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[8]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[10]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[11]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[12]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[13]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[14]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[2]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[0]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[3]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[4]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[5]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[6]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[7]~q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\ : std_logic;
SIGNAL \ALT_INV_disp_buf[17]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[20]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_TICKER.init2~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[60]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[58]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[48]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[49]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[43]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[21]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[27]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[18]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[21]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[34]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_align[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_align[2]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_align[14]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[45]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_ps2_clk~input_o\ : std_logic;
SIGNAL \ALT_INV_ps2_dat~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[157]~101_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[157]~100_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[158]~99_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[151]~98_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[151]~97_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~96_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~95_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[159]~94_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[152]~93_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[145]~92_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[145]~91_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~5_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_Add0~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~90_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[14]~89_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~88_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~3_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~87_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~86_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[50]~85_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~84_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~83_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~82_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~81_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[49]~80_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[42]~79_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~78_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~77_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~76_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut\ : std_logic_vector(108 DOWNTO 6);
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~75_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~74_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[38]~73_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[31]~72_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~71_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~70_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[32]~69_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[25]~68_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[18]~67_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~66_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~65_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[26]~64_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[19]~63_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~62_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~61_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[20]~60_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[13]~59_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~58_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~57_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~56_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~55_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[78]~54_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~53_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~52_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~51_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~50_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~49_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~48_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[79]~47_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~46_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~45_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[80]~44_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[66]~43_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~42_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[81]~41_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[74]~40_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[67]~39_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[81]~38_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~37_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[68]~36_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~35_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~34_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[62]~33_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[55]~32_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[48]~31_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~30_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[141]~29_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~28_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~27_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~26_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[147]~25_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[140]~24_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~23_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~22_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[135]~21_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[128]~20_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[114]~19_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[129]~18_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~17_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[123]~16_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[116]~15_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[102]~14_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~13_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[110]~12_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[103]~11_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[96]~10_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~9_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[111]~8_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~7_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~6_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~5_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[111]~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[153]~3_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[146]~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~1_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~0_combout\ : std_logic;
SIGNAL \ALT_INV_KEYIN.DONE~q\ : std_logic;
SIGNAL \ALT_INV_ack~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_done~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[3]~5_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[5]~4_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~13_combout\ : std_logic;
SIGNAL \ALT_INV_Equal13~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~11_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal5~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal8~1_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~9_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~8_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~7_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~1_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~6_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~5_combout\ : std_logic;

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
\ALT_INV_Equal11~1_combout\ <= NOT \Equal11~1_combout\;
\ALT_INV_SW_val~4_combout\ <= NOT \SW_val~4_combout\;
\ALT_INV_Equal7~1_combout\ <= NOT \Equal7~1_combout\;
\ALT_INV_SW_val~2_combout\ <= NOT \SW_val~2_combout\;
\ALT_INV_SW_val~1_combout\ <= NOT \SW_val~1_combout\;
\ALT_INV_Equal4~0_combout\ <= NOT \Equal4~0_combout\;
\ALT_INV_Equal16~0_combout\ <= NOT \Equal16~0_combout\;
\ALT_INV_SW_val~0_combout\ <= NOT \SW_val~0_combout\;
\ALT_INV_Equal7~0_combout\ <= NOT \Equal7~0_combout\;
\ALT_INV_Equal5~1_combout\ <= NOT \Equal5~1_combout\;
\ALT_INV_Equal17~0_combout\ <= NOT \Equal17~0_combout\;
\ALT_INV_Equal8~0_combout\ <= NOT \Equal8~0_combout\;
\ALT_INV_Equal6~0_combout\ <= NOT \Equal6~0_combout\;
\ALT_INV_Equal5~0_combout\ <= NOT \Equal5~0_combout\;
\ALT_INV_LessThan0~40_combout\ <= NOT \LessThan0~40_combout\;
\ALT_INV_LessThan0~39_combout\ <= NOT \LessThan0~39_combout\;
\ALT_INV_KEYIN.wait_for_ready~q\ <= NOT \KEYIN.wait_for_ready~q\;
\ps2keyboard|ALT_INV_ready~q\ <= NOT \ps2keyboard|ready~q\;
\ps2keyboard|ALT_INV_rxbuf\(1) <= NOT \ps2keyboard|rxbuf\(1);
\ps2keyboard|ALT_INV_rxbuf\(2) <= NOT \ps2keyboard|rxbuf\(2);
\ps2keyboard|ALT_INV_rxbuf\(4) <= NOT \ps2keyboard|rxbuf\(4);
\ps2keyboard|ALT_INV_rxbuf\(3) <= NOT \ps2keyboard|rxbuf\(3);
\ps2keyboard|ALT_INV_rxbuf\(5) <= NOT \ps2keyboard|rxbuf\(5);
\ps2keyboard|ALT_INV_rxbuf\(7) <= NOT \ps2keyboard|rxbuf\(7);
\ps2keyboard|ALT_INV_rxbuf\(6) <= NOT \ps2keyboard|rxbuf\(6);
\ps2keyboard|ALT_INV_receiver:index[1]~q\ <= NOT \ps2keyboard|receiver:index[1]~q\;
\ps2keyboard|ALT_INV_receiver:index[2]~q\ <= NOT \ps2keyboard|receiver:index[2]~q\;
\ps2keyboard|ALT_INV_receiver:index[3]~q\ <= NOT \ps2keyboard|receiver:index[3]~q\;
\ps2keyboard|ALT_INV_receiver:index[4]~q\ <= NOT \ps2keyboard|receiver:index[4]~q\;
\ps2keyboard|ALT_INV_receiver:index[0]~q\ <= NOT \ps2keyboard|receiver:index[0]~q\;
\ps2keyboard|ALT_INV_rxbuf\(0) <= NOT \ps2keyboard|rxbuf\(0);
ALT_INV_disp_buf(10) <= NOT disp_buf(10);
ALT_INV_disp_buf(9) <= NOT disp_buf(9);
ALT_INV_disp_buf(30) <= NOT disp_buf(30);
ALT_INV_disp_buf(28) <= NOT disp_buf(28);
\ALT_INV_TICKER.init1~q\ <= NOT \TICKER.init1~q\;
\ALT_INV_LessThan0~38_combout\ <= NOT \LessThan0~38_combout\;
\ALT_INV_LessThan0~37_combout\ <= NOT \LessThan0~37_combout\;
\ALT_INV_LessThan0~36_combout\ <= NOT \LessThan0~36_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_selnose\(58) <= NOT \Div0|auto_generated|divider|divider|selnose\(58);
\ALT_INV_LessThan0~35_combout\ <= NOT \LessThan0~35_combout\;
\ALT_INV_LessThan0~34_combout\ <= NOT \LessThan0~34_combout\;
\ALT_INV_LessThan0~33_combout\ <= NOT \LessThan0~33_combout\;
\ALT_INV_LessThan0~32_combout\ <= NOT \LessThan0~32_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_selnose\(87) <= NOT \Div0|auto_generated|divider|divider|selnose\(87);
\ALT_INV_Add0~1_combout\ <= NOT \Add0~1_combout\;
\ALT_INV_LessThan0~31_combout\ <= NOT \LessThan0~31_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_sel\(2) <= NOT \Div0|auto_generated|divider|divider|sel\(2);
\ALT_INV_LessThan0~30_combout\ <= NOT \LessThan0~30_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_sel[0]~0_combout\ <= NOT \Div0|auto_generated|divider|divider|sel[0]~0_combout\;
ALT_INV_SW_val(3) <= NOT SW_val(3);
ALT_INV_SW_val(2) <= NOT SW_val(2);
\ALT_INV_Add0~0_combout\ <= NOT \Add0~0_combout\;
ALT_INV_SW_val(0) <= NOT SW_val(0);
ALT_INV_SW_val(1) <= NOT SW_val(1);
\ALT_INV_LessThan0~29_combout\ <= NOT \LessThan0~29_combout\;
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
\ALT_INV_KEYIN.exam_code1~q\ <= NOT \KEYIN.exam_code1~q\;
\ALT_INV_Equal1~1_combout\ <= NOT \Equal1~1_combout\;
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\ALT_INV_Equal11~0_combout\ <= NOT \Equal11~0_combout\;
\ALT_INV_Equal0~1_combout\ <= NOT \Equal0~1_combout\;
\ps2keyboard|ALT_INV_scan_code\(1) <= NOT \ps2keyboard|scan_code\(1);
\ps2keyboard|ALT_INV_scan_code\(2) <= NOT \ps2keyboard|scan_code\(2);
\ps2keyboard|ALT_INV_scan_code\(4) <= NOT \ps2keyboard|scan_code\(4);
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ps2keyboard|ALT_INV_scan_code\(3) <= NOT \ps2keyboard|scan_code\(3);
\ps2keyboard|ALT_INV_scan_code\(5) <= NOT \ps2keyboard|scan_code\(5);
\ps2keyboard|ALT_INV_scan_code\(7) <= NOT \ps2keyboard|scan_code\(7);
\ps2keyboard|ALT_INV_scan_code\(6) <= NOT \ps2keyboard|scan_code\(6);
\ps2keyboard|ALT_INV_scan_code\(0) <= NOT \ps2keyboard|scan_code\(0);
\ALT_INV_TICKER.init2~q\ <= NOT \TICKER.init2~q\;
\ALT_INV_go~q\ <= NOT \go~q\;
\ALT_INV_slow_clock~q\ <= NOT \slow_clock~q\;
\ALT_INV_shift_dir~3_combout\ <= NOT \shift_dir~3_combout\;
\ALT_INV_shift_dir~2_combout\ <= NOT \shift_dir~2_combout\;
\ALT_INV_shift_dir~1_combout\ <= NOT \shift_dir~1_combout\;
ALT_INV_align(15) <= NOT align(15);
\ALT_INV_shift_dir~0_combout\ <= NOT \shift_dir~0_combout\;
\ALT_INV_TICKER.shift2~q\ <= NOT \TICKER.shift2~q\;
\ALT_INV_direction~q\ <= NOT \direction~q\;
ALT_INV_disp_buf(38) <= NOT disp_buf(38);
ALT_INV_disp_buf(37) <= NOT disp_buf(37);
\ALT_INV_shift_dir~q\ <= NOT \shift_dir~q\;
\display5|ALT_INV_aout[6]~6_combout\ <= NOT \display5|aout[6]~6_combout\;
\display5|ALT_INV_aout[5]~5_combout\ <= NOT \display5|aout[5]~5_combout\;
\display5|ALT_INV_aout[3]~3_combout\ <= NOT \display5|aout[3]~3_combout\;
ALT_INV_disp_buf(62) <= NOT disp_buf(62);
ALT_INV_disp_buf(63) <= NOT disp_buf(63);
ALT_INV_disp_buf(60) <= NOT disp_buf(60);
\display4|ALT_INV_aout[3]~3_combout\ <= NOT \display4|aout[3]~3_combout\;
ALT_INV_disp_buf(58) <= NOT disp_buf(58);
ALT_INV_disp_buf(56) <= NOT disp_buf(56);
ALT_INV_disp_buf(57) <= NOT disp_buf(57);
\display3|ALT_INV_aout[3]~3_combout\ <= NOT \display3|aout[3]~3_combout\;
ALT_INV_disp_buf(52) <= NOT disp_buf(52);
ALT_INV_disp_buf(55) <= NOT disp_buf(55);
\display2|ALT_INV_aout[3]~3_combout\ <= NOT \display2|aout[3]~3_combout\;
ALT_INV_disp_buf(50) <= NOT disp_buf(50);
ALT_INV_disp_buf(48) <= NOT disp_buf(48);
ALT_INV_disp_buf(49) <= NOT disp_buf(49);
\display1|ALT_INV_aout[3]~3_combout\ <= NOT \display1|aout[3]~3_combout\;
ALT_INV_disp_buf(44) <= NOT disp_buf(44);
\display0|ALT_INV_aout[3]~3_combout\ <= NOT \display0|aout[3]~3_combout\;
ALT_INV_disp_buf(41) <= NOT disp_buf(41);
ALT_INV_disp_buf(43) <= NOT disp_buf(43);
\Div0|auto_generated|divider|divider|ALT_INV_op_20~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_18~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_18~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_18~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_18~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~25_sumout\;
ALT_INV_disp_buf(18) <= NOT disp_buf(18);
ALT_INV_disp_buf(19) <= NOT disp_buf(19);
ALT_INV_disp_buf(22) <= NOT disp_buf(22);
ALT_INV_disp_buf(21) <= NOT disp_buf(21);
\Div0|auto_generated|divider|divider|ALT_INV_op_27~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_27~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_26~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_26~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_28~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_28~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_28~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_28~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_27~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_27~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_26~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_26~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_26~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_26~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_27~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_27~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_28~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_28~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_23~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_26~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_26~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_27~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_27~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_23~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_26~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_26~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_23~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[0]~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[0]~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[1]~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_23~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_28~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_28~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_28~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_28~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_27~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_27~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_18~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_18~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_18~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_18~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~13_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~13_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_18~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_18~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~9_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~9_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~9_sumout\;
ALT_INV_disp_buf(14) <= NOT disp_buf(14);
ALT_INV_disp_buf(12) <= NOT disp_buf(12);
\Div0|auto_generated|divider|divider|ALT_INV_op_23~5_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~5_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~5_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~5_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[2]~5_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[1]~5_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~5_sumout\;
ALT_INV_disp_buf(27) <= NOT disp_buf(27);
ALT_INV_disp_buf(11) <= NOT disp_buf(11);
ALT_INV_disp_buf(8) <= NOT disp_buf(8);
ALT_INV_disp_buf(29) <= NOT disp_buf(29);
\Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_23~1_sumout\;
\ALT_INV_display_clock:loopcount[23]~q\ <= NOT \display_clock:loopcount[23]~q\;
\ALT_INV_display_clock:loopcount[22]~q\ <= NOT \display_clock:loopcount[22]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_24~1_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_22~1_sumout\;
\ALT_INV_display_clock:loopcount[24]~q\ <= NOT \display_clock:loopcount[24]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\;
\ALT_INV_display_clock:loopcount[25]~q\ <= NOT \display_clock:loopcount[25]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[2]~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\;
\ALT_INV_display_clock:loopcount[26]~q\ <= NOT \display_clock:loopcount[26]~q\;
\ALT_INV_display_clock:loopcount[27]~q\ <= NOT \display_clock:loopcount[27]~q\;
\ALT_INV_display_clock:loopcount[28]~q\ <= NOT \display_clock:loopcount[28]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_4~1_sumout\;
\ALT_INV_display_clock:loopcount[16]~q\ <= NOT \display_clock:loopcount[16]~q\;
\ALT_INV_display_clock:loopcount[15]~q\ <= NOT \display_clock:loopcount[15]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_5~1_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_3~1_sumout\;
\ALT_INV_display_clock:loopcount[17]~q\ <= NOT \display_clock:loopcount[17]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_28~1_sumout\;
\ALT_INV_display_clock:loopcount[18]~q\ <= NOT \display_clock:loopcount[18]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_27~1_sumout\;
\ALT_INV_display_clock:loopcount[19]~q\ <= NOT \display_clock:loopcount[19]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_26~1_sumout\;
\ALT_INV_display_clock:loopcount[20]~q\ <= NOT \display_clock:loopcount[20]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_25~1_sumout\;
\ALT_INV_display_clock:loopcount[21]~q\ <= NOT \display_clock:loopcount[21]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_11~1_sumout\;
\ALT_INV_display_clock:loopcount[9]~q\ <= NOT \display_clock:loopcount[9]~q\;
\ALT_INV_display_clock:loopcount[8]~q\ <= NOT \display_clock:loopcount[8]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_12~1_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_10~1_sumout\;
\ALT_INV_display_clock:loopcount[10]~q\ <= NOT \display_clock:loopcount[10]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_9~1_sumout\;
\ALT_INV_display_clock:loopcount[11]~q\ <= NOT \display_clock:loopcount[11]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_8~1_sumout\;
\ALT_INV_display_clock:loopcount[12]~q\ <= NOT \display_clock:loopcount[12]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_7~1_sumout\;
\ALT_INV_display_clock:loopcount[13]~q\ <= NOT \display_clock:loopcount[13]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_6~1_sumout\;
\ALT_INV_display_clock:loopcount[14]~q\ <= NOT \display_clock:loopcount[14]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_19~1_sumout\;
\ALT_INV_display_clock:loopcount[2]~q\ <= NOT \display_clock:loopcount[2]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_20~1_sumout\;
\ALT_INV_display_clock:loopcount[1]~q\ <= NOT \display_clock:loopcount[1]~q\;
\ALT_INV_display_clock:loopcount[0]~q\ <= NOT \display_clock:loopcount[0]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_18~1_sumout\;
\ALT_INV_display_clock:loopcount[3]~q\ <= NOT \display_clock:loopcount[3]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~1_sumout\;
\ALT_INV_display_clock:loopcount[4]~q\ <= NOT \display_clock:loopcount[4]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~1_sumout\;
\ALT_INV_display_clock:loopcount[5]~q\ <= NOT \display_clock:loopcount[5]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~1_sumout\;
\ALT_INV_display_clock:loopcount[6]~q\ <= NOT \display_clock:loopcount[6]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_14~1_sumout\;
\ALT_INV_display_clock:loopcount[7]~q\ <= NOT \display_clock:loopcount[7]~q\;
\Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_21~1_sumout\;
ALT_INV_disp_buf(31) <= NOT disp_buf(31);
ALT_INV_disp_buf(6) <= NOT disp_buf(6);
ALT_INV_disp_buf(7) <= NOT disp_buf(7);
ALT_INV_disp_buf(5) <= NOT disp_buf(5);
ALT_INV_disp_buf(4) <= NOT disp_buf(4);
ALT_INV_disp_buf(34) <= NOT disp_buf(34);
ALT_INV_disp_buf(32) <= NOT disp_buf(32);
ALT_INV_disp_buf(33) <= NOT disp_buf(33);
ALT_INV_disp_buf(35) <= NOT disp_buf(35);
ALT_INV_align(6) <= NOT align(6);
ALT_INV_align(4) <= NOT align(4);
ALT_INV_align(3) <= NOT align(3);
ALT_INV_align(0) <= NOT align(0);
ALT_INV_align(13) <= NOT align(13);
ALT_INV_align(5) <= NOT align(5);
ALT_INV_align(14) <= NOT align(14);
ALT_INV_align(10) <= NOT align(10);
ALT_INV_align(9) <= NOT align(9);
ALT_INV_align(1) <= NOT align(1);
ALT_INV_align(7) <= NOT align(7);
ALT_INV_align(12) <= NOT align(12);
ALT_INV_align(8) <= NOT align(8);
ALT_INV_align(11) <= NOT align(11);
ALT_INV_disp_buf(2) <= NOT disp_buf(2);
ALT_INV_disp_buf(3) <= NOT disp_buf(3);
ALT_INV_disp_buf(1) <= NOT disp_buf(1);
ALT_INV_disp_buf(0) <= NOT disp_buf(0);
ALT_INV_disp_buf(36) <= NOT disp_buf(36);
ALT_INV_disp_buf(39) <= NOT disp_buf(39);
ALT_INV_disp_buf(61) <= NOT disp_buf(61);
ALT_INV_disp_buf(59) <= NOT disp_buf(59);
ALT_INV_disp_buf(54) <= NOT disp_buf(54);
ALT_INV_disp_buf(53) <= NOT disp_buf(53);
ALT_INV_disp_buf(51) <= NOT disp_buf(51);
ALT_INV_disp_buf(46) <= NOT disp_buf(46);
ALT_INV_disp_buf(45) <= NOT disp_buf(45);
ALT_INV_disp_buf(47) <= NOT disp_buf(47);
ALT_INV_disp_buf(42) <= NOT disp_buf(42);
ALT_INV_disp_buf(40) <= NOT disp_buf(40);
\ALT_INV_disp_buf[17]~DUPLICATE_q\ <= NOT \disp_buf[17]~DUPLICATE_q\;
\ALT_INV_disp_buf[20]~DUPLICATE_q\ <= NOT \disp_buf[20]~DUPLICATE_q\;
\ALT_INV_TICKER.init2~DUPLICATE_q\ <= NOT \TICKER.init2~DUPLICATE_q\;
\ALT_INV_disp_buf[60]~DUPLICATE_q\ <= NOT \disp_buf[60]~DUPLICATE_q\;
\ALT_INV_disp_buf[58]~DUPLICATE_q\ <= NOT \disp_buf[58]~DUPLICATE_q\;
\ALT_INV_disp_buf[48]~DUPLICATE_q\ <= NOT \disp_buf[48]~DUPLICATE_q\;
\ALT_INV_disp_buf[49]~DUPLICATE_q\ <= NOT \disp_buf[49]~DUPLICATE_q\;
\ALT_INV_disp_buf[43]~DUPLICATE_q\ <= NOT \disp_buf[43]~DUPLICATE_q\;
\ALT_INV_disp_buf[21]~DUPLICATE_q\ <= NOT \disp_buf[21]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[27]~DUPLICATE_q\ <= NOT \display_clock:loopcount[27]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[18]~DUPLICATE_q\ <= NOT \display_clock:loopcount[18]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[21]~DUPLICATE_q\ <= NOT \display_clock:loopcount[21]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[8]~DUPLICATE_q\ <= NOT \display_clock:loopcount[8]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\ <= NOT \display_clock:loopcount[11]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[1]~DUPLICATE_q\ <= NOT \display_clock:loopcount[1]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[4]~DUPLICATE_q\ <= NOT \display_clock:loopcount[4]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\ <= NOT \display_clock:loopcount[7]~DUPLICATE_q\;
\ALT_INV_disp_buf[34]~DUPLICATE_q\ <= NOT \disp_buf[34]~DUPLICATE_q\;
\ALT_INV_align[3]~DUPLICATE_q\ <= NOT \align[3]~DUPLICATE_q\;
\ALT_INV_align[2]~DUPLICATE_q\ <= NOT \align[2]~DUPLICATE_q\;
\ALT_INV_align[14]~DUPLICATE_q\ <= NOT \align[14]~DUPLICATE_q\;
\ALT_INV_disp_buf[0]~DUPLICATE_q\ <= NOT \disp_buf[0]~DUPLICATE_q\;
\ALT_INV_disp_buf[45]~DUPLICATE_q\ <= NOT \disp_buf[45]~DUPLICATE_q\;
\ALT_INV_ps2_clk~input_o\ <= NOT \ps2_clk~input_o\;
\ALT_INV_ps2_dat~input_o\ <= NOT \ps2_dat~input_o\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[157]~101_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[157]~101_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[157]~100_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[157]~100_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[158]~99_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[158]~99_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[151]~98_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[151]~98_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[151]~97_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[151]~97_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~96_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[43]~96_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~95_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[43]~95_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_selnose\(29) <= NOT \Div0|auto_generated|divider|divider|selnose\(29);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[159]~94_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[159]~94_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[152]~93_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[152]~93_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[145]~92_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[145]~92_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[145]~91_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[145]~91_combout\;
\ALT_INV_Add0~5_combout\ <= NOT \Add0~5_combout\;
\ps2keyboard|ALT_INV_Equal1~1_combout\ <= NOT \ps2keyboard|Equal1~1_combout\;
\ps2keyboard|ALT_INV_Equal0~1_combout\ <= NOT \ps2keyboard|Equal0~1_combout\;
\ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\ <= NOT \ps2keyboard|clk_debounce|is_LOW~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_shift\(4) <= NOT \ps2keyboard|clk_debounce|shift\(4);
\ps2keyboard|clk_debounce|ALT_INV_shift\(3) <= NOT \ps2keyboard|clk_debounce|shift\(3);
\ps2keyboard|clk_debounce|ALT_INV_shift\(2) <= NOT \ps2keyboard|clk_debounce|shift\(2);
\ps2keyboard|clk_debounce|ALT_INV_shift\(1) <= NOT \ps2keyboard|clk_debounce|shift\(1);
\ps2keyboard|clk_debounce|ALT_INV_shift\(0) <= NOT \ps2keyboard|clk_debounce|shift\(0);
ALT_INV_disp_buf(17) <= NOT disp_buf(17);
ALT_INV_disp_buf(16) <= NOT disp_buf(16);
ALT_INV_disp_buf(20) <= NOT disp_buf(20);
\ALT_INV_Add0~4_combout\ <= NOT \Add0~4_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~90_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[21]~90_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[14]~89_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[14]~89_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~88_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[21]~88_combout\;
\ALT_INV_Add0~3_combout\ <= NOT \Add0~3_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~87_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[7]~87_combout\;
\ALT_INV_Add0~2_combout\ <= NOT \Add0~2_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~86_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[57]~86_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[50]~85_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[50]~85_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~84_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[43]~84_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~83_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[57]~83_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~82_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[63]~82_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~81_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[56]~81_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[49]~80_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[49]~80_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[42]~79_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[42]~79_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~78_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[63]~78_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~77_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[51]~77_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~76_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[44]~76_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(30) <= NOT \Div0|auto_generated|divider|divider|StageOut\(30);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~75_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[51]~75_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~74_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[45]~74_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[38]~73_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[38]~73_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[31]~72_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[31]~72_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(24) <= NOT \Div0|auto_generated|divider|divider|StageOut\(24);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~71_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[45]~71_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~70_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[39]~70_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[32]~69_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[32]~69_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[25]~68_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[25]~68_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[18]~67_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[18]~67_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~66_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[39]~66_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~65_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[33]~65_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[26]~64_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[26]~64_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[19]~63_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[19]~63_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(12) <= NOT \Div0|auto_generated|divider|divider|StageOut\(12);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~62_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[33]~62_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~61_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[27]~61_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[20]~60_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[20]~60_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[13]~59_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[13]~59_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(6) <= NOT \Div0|auto_generated|divider|divider|StageOut\(6);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~58_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[27]~58_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~57_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[99]~57_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~56_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[92]~56_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~55_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[85]~55_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[78]~54_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[78]~54_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~53_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[99]~53_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~52_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[105]~52_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~51_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[98]~51_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(84) <= NOT \Div0|auto_generated|divider|divider|StageOut\(84);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~50_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[105]~50_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~49_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[93]~49_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~48_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[86]~48_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[79]~47_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[79]~47_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(72) <= NOT \Div0|auto_generated|divider|divider|StageOut\(72);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~46_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[93]~46_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~45_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[87]~45_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[80]~44_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[80]~44_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[66]~43_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[66]~43_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~42_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[87]~42_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[81]~41_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[81]~41_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[74]~40_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[74]~40_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[67]~39_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[67]~39_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(60) <= NOT \Div0|auto_generated|divider|divider|StageOut\(60);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[81]~38_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[81]~38_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~37_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[75]~37_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[68]~36_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[68]~36_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(54) <= NOT \Div0|auto_generated|divider|divider|StageOut\(54);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~35_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[75]~35_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~34_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[69]~34_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[62]~33_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[62]~33_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[55]~32_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[55]~32_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[48]~31_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[48]~31_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~30_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[69]~30_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[141]~29_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[141]~29_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~28_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[134]~28_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~27_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[127]~27_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~26_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[127]~26_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[147]~25_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[147]~25_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[140]~24_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[140]~24_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~23_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[133]~23_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~22_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[133]~22_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[135]~21_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[135]~21_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[128]~20_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[128]~20_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[114]~19_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[114]~19_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[129]~18_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[129]~18_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~17_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[115]~17_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut\(108) <= NOT \Div0|auto_generated|divider|divider|StageOut\(108);
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[123]~16_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[123]~16_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[116]~15_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[116]~15_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[102]~14_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[102]~14_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~13_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[117]~13_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[110]~12_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[110]~12_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[103]~11_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[103]~11_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[96]~10_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[96]~10_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~9_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[117]~9_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[111]~8_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[111]~8_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~7_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[104]~7_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~6_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[97]~6_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~5_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[97]~5_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[111]~4_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[111]~4_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[153]~3_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[153]~3_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[146]~2_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[146]~2_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~1_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[139]~1_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~0_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[139]~0_combout\;
ALT_INV_disp_buf(23) <= NOT disp_buf(23);
\ALT_INV_KEYIN.DONE~q\ <= NOT \KEYIN.DONE~q\;
\ALT_INV_ack~q\ <= NOT \ack~q\;
\ps2keyboard|ALT_INV_done~q\ <= NOT \ps2keyboard|done~q\;
\ps2keyboard|ALT_INV_rxbuf[3]~5_combout\ <= NOT \ps2keyboard|rxbuf[3]~5_combout\;
\ps2keyboard|ALT_INV_rxbuf[5]~4_combout\ <= NOT \ps2keyboard|rxbuf[5]~4_combout\;
\ps2keyboard|ALT_INV_Equal0~0_combout\ <= NOT \ps2keyboard|Equal0~0_combout\;
\ps2keyboard|ALT_INV_receiver:index[3]~0_combout\ <= NOT \ps2keyboard|receiver:index[3]~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_init_state~q\ <= NOT \ps2keyboard|clk_debounce|init_state~q\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ <= NOT \ps2keyboard|clk_debounce|output_deb~q\;
\ps2keyboard|ALT_INV_rxbuf[7]~0_combout\ <= NOT \ps2keyboard|rxbuf[7]~0_combout\;
\ps2keyboard|ALT_INV_Equal1~0_combout\ <= NOT \ps2keyboard|Equal1~0_combout\;
ALT_INV_disp_buf(15) <= NOT disp_buf(15);
ALT_INV_disp_buf(13) <= NOT disp_buf(13);
ALT_INV_disp_buf(26) <= NOT disp_buf(26);
ALT_INV_disp_buf(24) <= NOT disp_buf(24);
ALT_INV_disp_buf(25) <= NOT disp_buf(25);
\ALT_INV_SW_val~13_combout\ <= NOT \SW_val~13_combout\;
\ALT_INV_Equal13~0_combout\ <= NOT \Equal13~0_combout\;
\ALT_INV_SW_val~11_combout\ <= NOT \SW_val~11_combout\;
\ALT_INV_Equal4~1_combout\ <= NOT \Equal4~1_combout\;
\ALT_INV_Equal5~2_combout\ <= NOT \Equal5~2_combout\;
\ALT_INV_Equal8~1_combout\ <= NOT \Equal8~1_combout\;
\ALT_INV_SW_val[0]~9_combout\ <= NOT \SW_val[0]~9_combout\;
\ALT_INV_SW_val[0]~8_combout\ <= NOT \SW_val[0]~8_combout\;
\ALT_INV_SW_val[0]~7_combout\ <= NOT \SW_val[0]~7_combout\;
\ALT_INV_Equal1~2_combout\ <= NOT \Equal1~2_combout\;
\ALT_INV_Equal2~1_combout\ <= NOT \Equal2~1_combout\;
\ALT_INV_SW_val[0]~6_combout\ <= NOT \SW_val[0]~6_combout\;
\ALT_INV_SW_val[0]~5_combout\ <= NOT \SW_val[0]~5_combout\;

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
	i => \display5|ALT_INV_aout[5]~5_combout\,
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
	i => \display5|ALT_INV_aout[6]~6_combout\,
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

-- Location: LABCELL_X67_Y7_N24
\ps2keyboard|clk_debounce|shift[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift[0]~feeder_combout\ = ( \ps2_clk~input_o\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_ps2_clk~input_o\,
	combout => \ps2keyboard|clk_debounce|shift[0]~feeder_combout\);

-- Location: FF_X67_Y7_N26
\ps2keyboard|clk_debounce|shift[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard|clk_debounce|shift[0]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(0));

-- Location: LABCELL_X66_Y7_N42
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

-- Location: FF_X66_Y7_N44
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

-- Location: LABCELL_X66_Y7_N12
\ps2keyboard|clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~0_combout\ = ( \ps2_clk~input_o\ & ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(0) ) ) ) # ( !\ps2_clk~input_o\ & ( \ps2keyboard|clk_debounce|init_state~q\ & ( 
-- \ps2keyboard|clk_debounce|shift\(0) ) ) ) # ( \ps2_clk~input_o\ & ( !\ps2keyboard|clk_debounce|init_state~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datae => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~0_combout\);

-- Location: FF_X66_Y7_N14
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

-- Location: LABCELL_X66_Y7_N33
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

-- Location: FF_X66_Y7_N35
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

-- Location: LABCELL_X66_Y7_N39
\ps2keyboard|clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~2_combout\ = ( \ps2_clk~input_o\ & ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(2) ) ) ) # ( !\ps2_clk~input_o\ & ( \ps2keyboard|clk_debounce|init_state~q\ & ( 
-- \ps2keyboard|clk_debounce|shift\(2) ) ) ) # ( \ps2_clk~input_o\ & ( !\ps2keyboard|clk_debounce|init_state~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datae => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~2_combout\);

-- Location: FF_X66_Y7_N41
\ps2keyboard|clk_debounce|shift[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard|clk_debounce|shift~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(3));

-- Location: LABCELL_X66_Y7_N27
\ps2keyboard|clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~3_combout\ = ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(3) ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datad => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~3_combout\);

-- Location: FF_X66_Y7_N29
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

-- Location: LABCELL_X66_Y7_N24
\ps2keyboard|clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~0_combout\ = ( \ps2keyboard|clk_debounce|shift\(1) & ( (\ps2keyboard|clk_debounce|shift\(0) & (\ps2keyboard|clk_debounce|shift\(3) & (\ps2keyboard|clk_debounce|shift\(2) & \ps2keyboard|clk_debounce|shift\(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|output_deb~0_combout\);

-- Location: LABCELL_X66_Y7_N45
\ps2keyboard|clk_debounce|is_LOW~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|is_LOW~0_combout\ = ( !\ps2keyboard|clk_debounce|shift\(0) & ( (!\ps2keyboard|clk_debounce|shift\(2) & (!\ps2keyboard|clk_debounce|shift\(3) & (!\ps2keyboard|clk_debounce|shift\(1) & !\ps2keyboard|clk_debounce|shift\(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	combout => \ps2keyboard|clk_debounce|is_LOW~0_combout\);

-- Location: LABCELL_X66_Y7_N3
\ps2keyboard|clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~1_combout\ = ( \ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|init_state~q\ & ( !\ps2keyboard|clk_debounce|is_LOW~0_combout\ ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( 
-- \ps2keyboard|clk_debounce|init_state~q\ & ( (\ps2keyboard|clk_debounce|output_deb~0_combout\ & !\ps2keyboard|clk_debounce|is_LOW~0_combout\) ) ) ) # ( \ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( 
-- \ps2_clk~input_o\ ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101010000010100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\,
	datad => \ALT_INV_ps2_clk~input_o\,
	datae => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|output_deb~1_combout\);

-- Location: FF_X66_Y7_N5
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

-- Location: LABCELL_X66_Y7_N57
\ps2keyboard|clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output~combout\ = LCELL(( \ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|init_state~q\ ) ) # ( \ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) 
-- ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_clk~input_o\,
	datae => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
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

-- Location: LABCELL_X67_Y6_N18
\ps2keyboard|receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[3]~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[2]~q\ ) ) # ( \ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( ((!\ps2keyboard|receiver:index[4]~q\) # 
-- (\ps2keyboard|receiver:index[1]~q\)) # (\ps2keyboard|receiver:index[0]~q\) ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & 
-- (!\ps2_dat~input_o\ & !\ps2keyboard|receiver:index[4]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000111111110111011100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|receiver:index[3]~0_combout\);

-- Location: LABCELL_X67_Y6_N27
\ps2keyboard|receiver:index[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[3]~feeder_combout\ = ( \ps2keyboard|receiver:index[3]~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_receiver:index[3]~0_combout\,
	combout => \ps2keyboard|receiver:index[3]~feeder_combout\);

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

-- Location: CLKCTRL_G4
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

-- Location: FF_X67_Y6_N29
\ps2keyboard|receiver:index[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|receiver:index[3]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[3]~q\);

-- Location: LABCELL_X67_Y6_N36
\ps2keyboard|receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[4]~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[2]~q\ & ( 
-- (\ps2keyboard|receiver:index[4]~q\ & (((!\ps2keyboard|receiver:index[1]~q\) # (!\ps2_dat~input_o\)) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( 
-- \ps2keyboard|receiver:index[4]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( ((!\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & !\ps2_dat~input_o\))) # 
-- (\ps2keyboard|receiver:index[4]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000011111111000000001111111100000000111111010000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|receiver:index[4]~0_combout\);

-- Location: FF_X67_Y6_N59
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

-- Location: LABCELL_X67_Y6_N48
\ps2keyboard|receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[2]~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[2]~q\ & ( ((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[1]~q\)) # (\ps2keyboard|receiver:index[0]~q\) ) ) ) # ( 
-- !\ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[2]~q\ & ( ((!\ps2keyboard|receiver:index[1]~q\) # ((!\ps2_dat~input_o\) # (!\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[0]~q\) ) ) ) # ( 
-- \ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & \ps2keyboard|receiver:index[4]~q\)) ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( 
-- !\ps2keyboard|receiver:index[2]~q\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & (!\ps2_dat~input_o\ & !\ps2keyboard|receiver:index[4]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000001000100011111111111111011111111101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|receiver:index[2]~0_combout\);

-- Location: FF_X67_Y6_N35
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

-- Location: LABCELL_X67_Y6_N54
\ps2keyboard|receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[1]~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[1]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( 
-- !\ps2keyboard|receiver:index[3]~q\ & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[2]~q\) # ((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[0]~q\)))) ) ) ) # ( 
-- \ps2keyboard|receiver:index[3]~q\ & ( !\ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[1]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( !\ps2_dat~input_o\ & ( 
-- ((!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & !\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[1]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100110011001100111100001100110011001000110011001111000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[1]~0_combout\);

-- Location: FF_X67_Y6_N41
\ps2keyboard|receiver:index[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[1]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[1]~q\);

-- Location: LABCELL_X67_Y6_N30
\ps2keyboard|receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[0]~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[0]~q\ $ (!\ps2keyboard|receiver:index[4]~q\) ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( 
-- \ps2keyboard|receiver:index[2]~q\ & ( (\ps2keyboard|receiver:index[0]~q\ & ((!\ps2keyboard|receiver:index[1]~q\) # (!\ps2keyboard|receiver:index[4]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( 
-- !\ps2keyboard|receiver:index[0]~q\ $ (!\ps2keyboard|receiver:index[4]~q\) ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( ((!\ps2keyboard|receiver:index[1]~q\ & (!\ps2_dat~input_o\ & 
-- !\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[0]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101011010101001010101010001000101010110101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|receiver:index[0]~0_combout\);

-- Location: FF_X67_Y6_N53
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

-- Location: LABCELL_X66_Y6_N57
\ps2keyboard|Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|Equal1~0_combout\);

-- Location: LABCELL_X67_Y6_N3
\ps2keyboard|rxbuf[7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~0_combout\ = (\ps2keyboard|receiver:index[4]~q\ & \ps2keyboard|receiver:index[3]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard|rxbuf[7]~0_combout\);

-- Location: LABCELL_X66_Y6_N0
\ps2keyboard|rxbuf[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[0]~1_combout\ = ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|Equal1~0_combout\ & \ps2keyboard|rxbuf[7]~0_combout\))) # (\ps2keyboard|rxbuf\(0)) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(0) & 
-- ((!\ps2keyboard|receiver:index[0]~q\) # ((!\ps2keyboard|Equal1~0_combout\) # (!\ps2keyboard|rxbuf[7]~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001110000011110000111000001111000111110000111100011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(0),
	datad => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[0]~1_combout\);

-- Location: FF_X66_Y6_N26
\ps2keyboard|rxbuf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[0]~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(0));

-- Location: LABCELL_X66_Y7_N18
\ps2keyboard|scan_code[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[0]~feeder_combout\ = ( \ps2keyboard|rxbuf\(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf\(0),
	combout => \ps2keyboard|scan_code[0]~feeder_combout\);

-- Location: LABCELL_X66_Y6_N42
\ps2keyboard|scan_code[7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[7]~0_combout\ = ( !\ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[1]~q\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|receiver:index[4]~q\ & (\ps2keyboard|receiver:index[2]~q\ & \ps2_dat~input_o\))) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000100000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|scan_code[7]~0_combout\);

-- Location: FF_X66_Y7_N20
\ps2keyboard|scan_code[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[0]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(0));

-- Location: LABCELL_X66_Y6_N6
\ps2keyboard|rxbuf[5]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[5]~4_combout\ = ( \ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( 
-- \ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[1]~q\ & (((\ps2keyboard|rxbuf\(5))))) # (\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[2]~q\ & (\ps2_dat~input_o\)) # 
-- (\ps2keyboard|receiver:index[2]~q\ & ((\ps2keyboard|rxbuf\(5)))))) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000100001011111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(5),
	datae => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|rxbuf[5]~4_combout\);

-- Location: LABCELL_X66_Y6_N27
\ps2keyboard|rxbuf[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[5]~feeder_combout\ = ( \ps2keyboard|rxbuf[5]~4_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf[5]~4_combout\,
	combout => \ps2keyboard|rxbuf[5]~feeder_combout\);

-- Location: FF_X66_Y6_N29
\ps2keyboard|rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|rxbuf[5]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(5));

-- Location: MLABCELL_X65_Y7_N18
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

-- Location: FF_X65_Y7_N20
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

-- Location: LABCELL_X66_Y6_N12
\ps2keyboard|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~0_combout\ = (!\ps2keyboard|receiver:index[0]~q\ & !\ps2keyboard|receiver:index[1]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000101000001010000010100000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|Equal0~0_combout\);

-- Location: LABCELL_X66_Y6_N36
\ps2keyboard|rxbuf[7]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~3_combout\ = ( \ps2_dat~input_o\ & ( ((!\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|Equal0~0_combout\ & \ps2keyboard|rxbuf[7]~0_combout\))) # (\ps2keyboard|rxbuf\(7)) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(7) & 
-- (((!\ps2keyboard|Equal0~0_combout\) # (!\ps2keyboard|rxbuf[7]~0_combout\)) # (\ps2keyboard|receiver:index[2]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111101000000001111110100000010111111110000001011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datac => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(7),
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[7]~3_combout\);

-- Location: FF_X66_Y6_N47
\ps2keyboard|rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[7]~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(7));

-- Location: FF_X66_Y4_N29
\ps2keyboard|scan_code[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(7),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(7));

-- Location: LABCELL_X66_Y6_N39
\ps2keyboard|rxbuf[3]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[3]~5_combout\ = ( \ps2keyboard|rxbuf\(3) & ( (!\ps2keyboard|receiver:index[2]~q\) # ((!\ps2keyboard|Equal0~0_combout\) # ((!\ps2keyboard|rxbuf[7]~0_combout\) # (\ps2_dat~input_o\))) ) ) # ( !\ps2keyboard|rxbuf\(3) & ( 
-- (\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|Equal0~0_combout\ & (\ps2_dat~input_o\ & \ps2keyboard|rxbuf[7]~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000111111111111011111111111111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(3),
	combout => \ps2keyboard|rxbuf[3]~5_combout\);

-- Location: LABCELL_X66_Y6_N48
\ps2keyboard|rxbuf[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[3]~feeder_combout\ = ( \ps2keyboard|rxbuf[3]~5_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf[3]~5_combout\,
	combout => \ps2keyboard|rxbuf[3]~feeder_combout\);

-- Location: FF_X66_Y6_N50
\ps2keyboard|rxbuf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|rxbuf[3]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(3));

-- Location: FF_X66_Y6_N17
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

-- Location: MLABCELL_X65_Y4_N51
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( !\ps2keyboard|scan_code\(7) & ( !\ps2keyboard|scan_code\(3) & ( \ps2keyboard|scan_code\(5) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(5),
	datae => \ps2keyboard|ALT_INV_scan_code\(7),
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \Equal0~0_combout\);

-- Location: LABCELL_X67_Y6_N42
\ps2keyboard|rxbuf[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[6]~2_combout\ = ( \ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[2]~q\ & (\ps2_dat~input_o\)) # (\ps2keyboard|receiver:index[2]~q\ & 
-- ((\ps2keyboard|rxbuf\(6)))))) # (\ps2keyboard|receiver:index[1]~q\ & (((\ps2keyboard|rxbuf\(6))))) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(6) ) ) ) # ( \ps2keyboard|rxbuf[7]~0_combout\ & ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(6) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(6) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111111110100000001111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_dat~input_o\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(6),
	datae => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|rxbuf[6]~2_combout\);

-- Location: FF_X66_Y7_N56
\ps2keyboard|rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[6]~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(6));

-- Location: FF_X66_Y7_N23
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

-- Location: LABCELL_X66_Y6_N30
\ps2keyboard|rxbuf[2]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[2]~7_combout\ = ( \ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[2]~q\ & ((\ps2keyboard|rxbuf\(2)))) # (\ps2keyboard|receiver:index[2]~q\ & 
-- (\ps2_dat~input_o\)))) # (\ps2keyboard|receiver:index[1]~q\ & (((\ps2keyboard|rxbuf\(2))))) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(2) ) ) ) # ( \ps2keyboard|rxbuf[7]~0_combout\ & ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(2) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111111110000001011110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(2),
	datae => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|rxbuf[2]~7_combout\);

-- Location: FF_X66_Y7_N59
\ps2keyboard|rxbuf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[2]~7_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(2));

-- Location: FF_X66_Y7_N50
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

-- Location: LABCELL_X66_Y6_N3
\ps2keyboard|rxbuf[1]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[1]~8_combout\ = ( \ps2keyboard|rxbuf\(1) & ( ((!\ps2keyboard|Equal1~0_combout\) # ((!\ps2keyboard|rxbuf[7]~0_combout\) # (\ps2_dat~input_o\))) # (\ps2keyboard|receiver:index[0]~q\) ) ) # ( !\ps2keyboard|rxbuf\(1) & ( 
-- (!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|Equal1~0_combout\ & (\ps2_dat~input_o\ & \ps2keyboard|rxbuf[7]~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001011111111110111111111111111011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(1),
	combout => \ps2keyboard|rxbuf[1]~8_combout\);

-- Location: FF_X66_Y6_N35
\ps2keyboard|rxbuf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[1]~8_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(1));

-- Location: FF_X66_Y7_N53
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

-- Location: LABCELL_X67_Y6_N12
\ps2keyboard|rxbuf[4]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[4]~6_combout\ = ( \ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2_dat~input_o\ & ( ((!\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|receiver:index[1]~q\ & \ps2keyboard|receiver:index[0]~q\))) # (\ps2keyboard|rxbuf\(4)) ) ) ) # ( 
-- !\ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) ) # ( \ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(4) & (((!\ps2keyboard|receiver:index[1]~q\) # 
-- (!\ps2keyboard|receiver:index[0]~q\)) # (\ps2keyboard|receiver:index[2]~q\))) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111110100000000111111110000001011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(4),
	datae => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[4]~6_combout\);

-- Location: FF_X67_Y6_N23
\ps2keyboard|rxbuf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[4]~6_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(4));

-- Location: LABCELL_X66_Y7_N6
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

-- Location: FF_X66_Y7_N8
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

-- Location: LABCELL_X66_Y4_N33
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( \ps2keyboard|scan_code\(4) & ( (!\ps2keyboard|scan_code\(0) & (!\ps2keyboard|scan_code\(2) & \ps2keyboard|scan_code\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000101000000000000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(0),
	datac => \ps2keyboard|ALT_INV_scan_code\(2),
	datad => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ps2keyboard|ALT_INV_scan_code\(4),
	combout => \Equal1~0_combout\);

-- Location: MLABCELL_X65_Y6_N42
\Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = ( \ps2keyboard|scan_code\(6) & ( \Equal1~0_combout\ & ( \Equal0~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Equal0~0_combout\,
	datae => \ps2keyboard|ALT_INV_scan_code\(6),
	dataf => \ALT_INV_Equal1~0_combout\,
	combout => \Equal1~1_combout\);

-- Location: MLABCELL_X65_Y6_N51
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( \ps2keyboard|scan_code\(6) & ( \Equal0~0_combout\ & ( (\ps2keyboard|scan_code\(2) & (!\ps2keyboard|scan_code\(1) & \ps2keyboard|scan_code\(4))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(2),
	datab => \ps2keyboard|ALT_INV_scan_code\(1),
	datac => \ps2keyboard|ALT_INV_scan_code\(4),
	datae => \ps2keyboard|ALT_INV_scan_code\(6),
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \Equal0~1_combout\);

-- Location: LABCELL_X67_Y6_N6
\ps2keyboard|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~1_combout\ = ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[4]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|Equal0~1_combout\);

-- Location: LABCELL_X67_Y6_N9
\ps2keyboard|Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~1_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( (!\ps2keyboard|receiver:index[3]~q\ & (\ps2keyboard|receiver:index[1]~q\ & \ps2keyboard|receiver:index[4]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000010000000100000001000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|Equal1~1_combout\);

-- Location: LABCELL_X67_Y6_N0
\ps2keyboard|done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|done~0_combout\ = ( \ps2keyboard|Equal1~1_combout\ & ( (!\ps2keyboard|Equal0~1_combout\ & (((\ps2_dat~input_o\ & !\ps2keyboard|receiver:index[0]~q\)) # (\ps2keyboard|done~q\))) ) ) # ( !\ps2keyboard|Equal1~1_combout\ & ( 
-- (!\ps2keyboard|Equal0~1_combout\ & \ps2keyboard|done~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001100000000001100110001000000110011000100000011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_dat~input_o\,
	datab => \ps2keyboard|ALT_INV_Equal0~1_combout\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard|ALT_INV_done~q\,
	dataf => \ps2keyboard|ALT_INV_Equal1~1_combout\,
	combout => \ps2keyboard|done~0_combout\);

-- Location: FF_X66_Y6_N11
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

-- Location: MLABCELL_X65_Y6_N30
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

-- Location: FF_X64_Y6_N4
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

-- Location: MLABCELL_X65_Y6_N39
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

-- Location: FF_X65_Y6_N40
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

-- Location: MLABCELL_X65_Y6_N57
\Selector2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = ( \ps2keyboard|ready~q\ & ( ((\KEYIN.wait_for_ready~q\ & !\KEYIN.exam_code1~q\)) # (\ack~q\) ) ) # ( !\ps2keyboard|ready~q\ & ( (\KEYIN.wait_for_ready~q\ & ((!\KEYIN.exam_code1~q\) # (\ack~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010101000101010001010100010101001111010011110100111101001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEYIN.wait_for_ready~q\,
	datab => \ALT_INV_KEYIN.exam_code1~q\,
	datac => \ALT_INV_ack~q\,
	dataf => \ps2keyboard|ALT_INV_ready~q\,
	combout => \Selector2~0_combout\);

-- Location: FF_X63_Y6_N29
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

-- Location: FF_X65_Y6_N32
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

-- Location: MLABCELL_X65_Y6_N12
\KEYIN~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \KEYIN~10_combout\ = ( !\KEYIN.wait_for_ready~q\ & ( \ps2keyboard|ready~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_ready~q\,
	dataf => \ALT_INV_KEYIN.wait_for_ready~q\,
	combout => \KEYIN~10_combout\);

-- Location: FF_X65_Y6_N14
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

-- Location: MLABCELL_X65_Y6_N6
\go~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \go~0_combout\ = ( \go~q\ & ( (!\Equal1~1_combout\) # ((!\KEYIN.exam_code1~q\) # ((\ps2keyboard|scan_code\(0) & \Equal0~1_combout\))) ) ) # ( !\go~q\ & ( (\ps2keyboard|scan_code\(0) & (\Equal0~1_combout\ & \KEYIN.exam_code1~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101111111111100110100000000000001011111111111001101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(0),
	datab => \ALT_INV_Equal1~1_combout\,
	datac => \ALT_INV_Equal0~1_combout\,
	datad => \ALT_INV_KEYIN.exam_code1~q\,
	datae => \ALT_INV_go~q\,
	combout => \go~0_combout\);

-- Location: FF_X65_Y6_N8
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

-- Location: LABCELL_X66_Y4_N21
\Equal7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal7~0_combout\ = ( !\ps2keyboard|scan_code\(4) & ( \ps2keyboard|scan_code\(5) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ps2keyboard|ALT_INV_scan_code\(4),
	combout => \Equal7~0_combout\);

-- Location: LABCELL_X66_Y4_N3
\Equal5~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal5~1_combout\ = ( !\ps2keyboard|scan_code\(0) & ( (!\ps2keyboard|scan_code\(6) & (\ps2keyboard|scan_code\(2) & !\ps2keyboard|scan_code\(7))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000000000000000000000000000001010000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(6),
	datac => \ps2keyboard|ALT_INV_scan_code\(2),
	datad => \ps2keyboard|ALT_INV_scan_code\(7),
	datae => \ps2keyboard|ALT_INV_scan_code\(0),
	combout => \Equal5~1_combout\);

-- Location: LABCELL_X66_Y4_N18
\Equal7~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal7~1_combout\ = ( \Equal5~1_combout\ & ( (!\ps2keyboard|scan_code\(3) & (\Equal7~0_combout\ & \ps2keyboard|scan_code\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000011000000000000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_scan_code\(3),
	datac => \ALT_INV_Equal7~0_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ALT_INV_Equal5~1_combout\,
	combout => \Equal7~1_combout\);

-- Location: LABCELL_X66_Y4_N45
\SW_val~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~13_combout\ = ( \ps2keyboard|scan_code\(4) & ( (\ps2keyboard|scan_code\(3) & (\Equal5~1_combout\ & (!\ps2keyboard|scan_code\(1) $ (\ps2keyboard|scan_code\(5))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000000010000010000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(3),
	datab => \ps2keyboard|ALT_INV_scan_code\(1),
	datac => \ALT_INV_Equal5~1_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ps2keyboard|ALT_INV_scan_code\(4),
	combout => \SW_val~13_combout\);

-- Location: LABCELL_X64_Y4_N24
\Equal5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal5~0_combout\ = ( \ps2keyboard|scan_code\(1) & ( \ps2keyboard|scan_code\(2) & ( (\ps2keyboard|scan_code\(4) & (!\ps2keyboard|scan_code\(6) & (!\ps2keyboard|scan_code\(0) & !\ps2keyboard|scan_code\(7)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000100000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(4),
	datab => \ps2keyboard|ALT_INV_scan_code\(6),
	datac => \ps2keyboard|ALT_INV_scan_code\(0),
	datad => \ps2keyboard|ALT_INV_scan_code\(7),
	datae => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ps2keyboard|ALT_INV_scan_code\(2),
	combout => \Equal5~0_combout\);

-- Location: LABCELL_X66_Y4_N57
\Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~0_combout\ = ( \ps2keyboard|scan_code\(6) & ( !\ps2keyboard|scan_code\(4) & ( (!\ps2keyboard|scan_code\(7) & (\ps2keyboard|scan_code\(2) & (!\ps2keyboard|scan_code\(3) & !\ps2keyboard|scan_code\(5)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(7),
	datab => \ps2keyboard|ALT_INV_scan_code\(2),
	datac => \ps2keyboard|ALT_INV_scan_code\(3),
	datad => \ps2keyboard|ALT_INV_scan_code\(5),
	datae => \ps2keyboard|ALT_INV_scan_code\(6),
	dataf => \ps2keyboard|ALT_INV_scan_code\(4),
	combout => \Equal4~0_combout\);

-- Location: LABCELL_X64_Y4_N51
\SW_val~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~4_combout\ = ( \ps2keyboard|scan_code\(1) & ( (\Equal5~0_combout\ & !\ps2keyboard|scan_code\(5)) ) ) # ( !\ps2keyboard|scan_code\(1) & ( (!\Equal5~0_combout\ & (((\Equal4~0_combout\ & \ps2keyboard|scan_code\(0))))) # (\Equal5~0_combout\ & 
-- ((!\ps2keyboard|scan_code\(5)) # ((\Equal4~0_combout\ & \ps2keyboard|scan_code\(0))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001001111010001000100111101000100010001000100010001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal5~0_combout\,
	datab => \ps2keyboard|ALT_INV_scan_code\(5),
	datac => \ALT_INV_Equal4~0_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(0),
	dataf => \ps2keyboard|ALT_INV_scan_code\(1),
	combout => \SW_val~4_combout\);

-- Location: MLABCELL_X65_Y6_N18
\Equal1~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~2_combout\ = ( \Equal1~0_combout\ & ( \Equal0~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Equal0~0_combout\,
	dataf => \ALT_INV_Equal1~0_combout\,
	combout => \Equal1~2_combout\);

-- Location: LABCELL_X66_Y4_N42
\Equal13~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal13~0_combout\ = ( \Equal4~0_combout\ & ( (\ps2keyboard|scan_code\(1) & !\ps2keyboard|scan_code\(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_scan_code\(1),
	datac => \ps2keyboard|ALT_INV_scan_code\(0),
	dataf => \ALT_INV_Equal4~0_combout\,
	combout => \Equal13~0_combout\);

-- Location: LABCELL_X66_Y4_N24
\SW_val~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~14_combout\ = ( \ps2keyboard|scan_code\(6) & ( !\Equal13~0_combout\ & ( (!\Equal7~1_combout\ & (!\SW_val~13_combout\ & !\SW_val~4_combout\)) ) ) ) # ( !\ps2keyboard|scan_code\(6) & ( !\Equal13~0_combout\ & ( (!\Equal7~1_combout\ & 
-- (!\SW_val~13_combout\ & (!\SW_val~4_combout\ & !\Equal1~2_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000001000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal7~1_combout\,
	datab => \ALT_INV_SW_val~13_combout\,
	datac => \ALT_INV_SW_val~4_combout\,
	datad => \ALT_INV_Equal1~2_combout\,
	datae => \ps2keyboard|ALT_INV_scan_code\(6),
	dataf => \ALT_INV_Equal13~0_combout\,
	combout => \SW_val~14_combout\);

-- Location: LABCELL_X66_Y4_N6
\Equal8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal8~0_combout\ = ( \ps2keyboard|scan_code\(5) & ( !\ps2keyboard|scan_code\(4) & ( (!\ps2keyboard|scan_code\(6) & (!\ps2keyboard|scan_code\(3) & (!\ps2keyboard|scan_code\(7) & \ps2keyboard|scan_code\(0)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(6),
	datab => \ps2keyboard|ALT_INV_scan_code\(3),
	datac => \ps2keyboard|ALT_INV_scan_code\(7),
	datad => \ps2keyboard|ALT_INV_scan_code\(0),
	datae => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ps2keyboard|ALT_INV_scan_code\(4),
	combout => \Equal8~0_combout\);

-- Location: LABCELL_X66_Y6_N21
\Equal17~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal17~0_combout\ = ( \Equal8~0_combout\ & ( !\ps2keyboard|scan_code\(2) & ( \ps2keyboard|scan_code\(1) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_scan_code\(1),
	datae => \ALT_INV_Equal8~0_combout\,
	dataf => \ps2keyboard|ALT_INV_scan_code\(2),
	combout => \Equal17~0_combout\);

-- Location: LABCELL_X64_Y4_N39
\Equal16~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal16~0_combout\ = ( !\ps2keyboard|scan_code\(1) & ( !\ps2keyboard|scan_code\(2) & ( \Equal8~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Equal8~0_combout\,
	datae => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ps2keyboard|ALT_INV_scan_code\(2),
	combout => \Equal16~0_combout\);

-- Location: LABCELL_X64_Y4_N6
\SW_val~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~1_combout\ = ( \ps2keyboard|scan_code\(1) & ( \ps2keyboard|scan_code\(5) & ( (!\Equal5~0_combout\ & (\Equal4~0_combout\ & (!\ps2keyboard|scan_code\(0)))) # (\Equal5~0_combout\ & (((\Equal4~0_combout\ & !\ps2keyboard|scan_code\(0))) # 
-- (\ps2keyboard|scan_code\(3)))) ) ) ) # ( !\ps2keyboard|scan_code\(1) & ( \ps2keyboard|scan_code\(5) & ( (\Equal5~0_combout\ & \ps2keyboard|scan_code\(3)) ) ) ) # ( \ps2keyboard|scan_code\(1) & ( !\ps2keyboard|scan_code\(5) & ( (\Equal4~0_combout\ & 
-- !\ps2keyboard|scan_code\(0)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100000011000000000000010101010011000001110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal5~0_combout\,
	datab => \ALT_INV_Equal4~0_combout\,
	datac => \ps2keyboard|ALT_INV_scan_code\(0),
	datad => \ps2keyboard|ALT_INV_scan_code\(3),
	datae => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ps2keyboard|ALT_INV_scan_code\(5),
	combout => \SW_val~1_combout\);

-- Location: LABCELL_X66_Y4_N30
\Equal11~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal11~0_combout\ = ( \ps2keyboard|scan_code\(3) & ( (\ps2keyboard|scan_code\(0) & (!\ps2keyboard|scan_code\(7) & \ps2keyboard|scan_code\(5))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000010100000000000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(0),
	datac => \ps2keyboard|ALT_INV_scan_code\(7),
	datad => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \Equal11~0_combout\);

-- Location: LABCELL_X66_Y4_N12
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = ( \Equal11~0_combout\ & ( (!\ps2keyboard|scan_code\(4) & (\ps2keyboard|scan_code\(1) & (\ps2keyboard|scan_code\(6) & !\ps2keyboard|scan_code\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000010000000000000001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(4),
	datab => \ps2keyboard|ALT_INV_scan_code\(1),
	datac => \ps2keyboard|ALT_INV_scan_code\(6),
	datad => \ps2keyboard|ALT_INV_scan_code\(2),
	dataf => \ALT_INV_Equal11~0_combout\,
	combout => \Equal2~0_combout\);

-- Location: MLABCELL_X65_Y6_N3
\SW_val[0]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~9_combout\ = ( !\Equal2~0_combout\ & ( !\Equal0~1_combout\ & ( (!\Equal1~1_combout\ & \KEYIN.exam_code1~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Equal1~1_combout\,
	datac => \ALT_INV_KEYIN.exam_code1~q\,
	datae => \ALT_INV_Equal2~0_combout\,
	dataf => \ALT_INV_Equal0~1_combout\,
	combout => \SW_val[0]~9_combout\);

-- Location: LABCELL_X66_Y4_N51
\Equal2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = ( !\ps2keyboard|scan_code\(4) & ( (\ps2keyboard|scan_code\(1) & (\Equal11~0_combout\ & !\ps2keyboard|scan_code\(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000000000001010000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(1),
	datac => \ALT_INV_Equal11~0_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(2),
	dataf => \ps2keyboard|ALT_INV_scan_code\(4),
	combout => \Equal2~1_combout\);

-- Location: LABCELL_X66_Y4_N15
\SW_val[0]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~7_combout\ = ( \ps2keyboard|scan_code\(3) & ( (\ps2keyboard|scan_code\(4) & (!\ps2keyboard|scan_code\(1) & (\Equal5~1_combout\ & !\ps2keyboard|scan_code\(5)))) ) ) # ( !\ps2keyboard|scan_code\(3) & ( (!\ps2keyboard|scan_code\(4) & 
-- (!\ps2keyboard|scan_code\(1) & (\Equal5~1_combout\ & \ps2keyboard|scan_code\(5)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000000000000000100000000100000000000000010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(4),
	datab => \ps2keyboard|ALT_INV_scan_code\(1),
	datac => \ALT_INV_Equal5~1_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \SW_val[0]~7_combout\);

-- Location: LABCELL_X66_Y4_N48
\SW_val[0]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~8_combout\ = ( !\SW_val[0]~7_combout\ & ( ((!\Equal1~2_combout\ & !\Equal2~1_combout\)) # (\ps2keyboard|scan_code\(6)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111100001111110011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Equal1~2_combout\,
	datac => \ps2keyboard|ALT_INV_scan_code\(6),
	datad => \ALT_INV_Equal2~1_combout\,
	dataf => \ALT_INV_SW_val[0]~7_combout\,
	combout => \SW_val[0]~8_combout\);

-- Location: LABCELL_X66_Y5_N48
\Equal11~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal11~1_combout\ = ( \ps2keyboard|scan_code\(2) & ( (!\ps2keyboard|scan_code\(6) & (!\ps2keyboard|scan_code\(1) & \ps2keyboard|scan_code\(4))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001100000000000000000000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_scan_code\(6),
	datac => \ps2keyboard|ALT_INV_scan_code\(1),
	datad => \ps2keyboard|ALT_INV_scan_code\(4),
	datae => \ps2keyboard|ALT_INV_scan_code\(2),
	combout => \Equal11~1_combout\);

-- Location: MLABCELL_X65_Y4_N18
\SW_val[0]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~5_combout\ = ( \Equal5~0_combout\ & ( \ps2keyboard|scan_code\(3) & ( (\Equal11~0_combout\ & \Equal11~1_combout\) ) ) ) # ( !\Equal5~0_combout\ & ( \ps2keyboard|scan_code\(3) & ( (\Equal11~0_combout\ & \Equal11~1_combout\) ) ) ) # ( 
-- \Equal5~0_combout\ & ( !\ps2keyboard|scan_code\(3) & ( ((\Equal11~0_combout\ & \Equal11~1_combout\)) # (\ps2keyboard|scan_code\(5)) ) ) ) # ( !\Equal5~0_combout\ & ( !\ps2keyboard|scan_code\(3) & ( (\Equal11~0_combout\ & \Equal11~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000111110001111100010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal11~0_combout\,
	datab => \ALT_INV_Equal11~1_combout\,
	datac => \ps2keyboard|ALT_INV_scan_code\(5),
	datae => \ALT_INV_Equal5~0_combout\,
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \SW_val[0]~5_combout\);

-- Location: LABCELL_X66_Y4_N36
\SW_val~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~0_combout\ = ( \ps2keyboard|scan_code\(2) & ( \Equal5~1_combout\ & ( (!\ps2keyboard|scan_code\(1) & (\Equal8~0_combout\)) # (\ps2keyboard|scan_code\(1) & (((\Equal7~0_combout\ & \ps2keyboard|scan_code\(3))))) ) ) ) # ( !\ps2keyboard|scan_code\(2) 
-- & ( \Equal5~1_combout\ & ( (\ps2keyboard|scan_code\(1) & (\Equal7~0_combout\ & \ps2keyboard|scan_code\(3))) ) ) ) # ( \ps2keyboard|scan_code\(2) & ( !\Equal5~1_combout\ & ( (!\ps2keyboard|scan_code\(1) & \Equal8~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001000100010001000000000000001010010001000100111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(1),
	datab => \ALT_INV_Equal8~0_combout\,
	datac => \ALT_INV_Equal7~0_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(3),
	datae => \ps2keyboard|ALT_INV_scan_code\(2),
	dataf => \ALT_INV_Equal5~1_combout\,
	combout => \SW_val~0_combout\);

-- Location: LABCELL_X64_Y4_N30
\SW_val[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~6_combout\ = ( !\SW_val~0_combout\ & ( (!\SW_val[0]~5_combout\ & (!\SW_val~4_combout\ & !\Equal7~1_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000110000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW_val[0]~5_combout\,
	datac => \ALT_INV_SW_val~4_combout\,
	datad => \ALT_INV_Equal7~1_combout\,
	dataf => \ALT_INV_SW_val~0_combout\,
	combout => \SW_val[0]~6_combout\);

-- Location: LABCELL_X64_Y4_N57
\SW_val[0]~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~10_combout\ = ( \SW_val[0]~8_combout\ & ( \SW_val[0]~6_combout\ & ( (\SW_val[0]~9_combout\ & (((\SW_val~1_combout\) # (\Equal16~0_combout\)) # (\Equal17~0_combout\))) ) ) ) # ( !\SW_val[0]~8_combout\ & ( \SW_val[0]~6_combout\ & ( 
-- \SW_val[0]~9_combout\ ) ) ) # ( \SW_val[0]~8_combout\ & ( !\SW_val[0]~6_combout\ & ( \SW_val[0]~9_combout\ ) ) ) # ( !\SW_val[0]~8_combout\ & ( !\SW_val[0]~6_combout\ & ( \SW_val[0]~9_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111111110000000001111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal17~0_combout\,
	datab => \ALT_INV_Equal16~0_combout\,
	datac => \ALT_INV_SW_val~1_combout\,
	datad => \ALT_INV_SW_val[0]~9_combout\,
	datae => \ALT_INV_SW_val[0]~8_combout\,
	dataf => \ALT_INV_SW_val[0]~6_combout\,
	combout => \SW_val[0]~10_combout\);

-- Location: FF_X62_Y3_N53
\SW_val[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~14_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \SW_val[0]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(2));

-- Location: LABCELL_X64_Y4_N3
\Equal4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~1_combout\ = (!\ps2keyboard|scan_code\(1) & (\Equal4~0_combout\ & \ps2keyboard|scan_code\(0)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001010000000000000101000000000000010100000000000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(1),
	datac => \ALT_INV_Equal4~0_combout\,
	datad => \ps2keyboard|ALT_INV_scan_code\(0),
	combout => \Equal4~1_combout\);

-- Location: LABCELL_X64_Y4_N0
\SW_val~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~11_combout\ = ( \ps2keyboard|scan_code\(3) & ( (\ps2keyboard|scan_code\(4) & (\Equal5~1_combout\ & (!\ps2keyboard|scan_code\(1) $ (\ps2keyboard|scan_code\(5))))) ) ) # ( !\ps2keyboard|scan_code\(3) & ( (\ps2keyboard|scan_code\(5) & 
-- (\Equal5~1_combout\ & (!\ps2keyboard|scan_code\(1) $ (\ps2keyboard|scan_code\(4))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100001000000000010000100000000000010010000000000001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(1),
	datab => \ps2keyboard|ALT_INV_scan_code\(5),
	datac => \ps2keyboard|ALT_INV_scan_code\(4),
	datad => \ALT_INV_Equal5~1_combout\,
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \SW_val~11_combout\);

-- Location: LABCELL_X64_Y4_N48
\Equal5~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal5~2_combout\ = ( !\ps2keyboard|scan_code\(3) & ( (\Equal5~0_combout\ & !\ps2keyboard|scan_code\(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001000100010001000100010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal5~0_combout\,
	datab => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \Equal5~2_combout\);

-- Location: LABCELL_X66_Y6_N54
\Equal8~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal8~1_combout\ = ( \ps2keyboard|scan_code\(2) & ( (!\ps2keyboard|scan_code\(1) & \Equal8~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_scan_code\(1),
	datac => \ALT_INV_Equal8~0_combout\,
	dataf => \ps2keyboard|ALT_INV_scan_code\(2),
	combout => \Equal8~1_combout\);

-- Location: LABCELL_X64_Y4_N33
\Equal6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~0_combout\ = ( \ps2keyboard|scan_code\(3) & ( (\Equal5~0_combout\ & !\ps2keyboard|scan_code\(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal5~0_combout\,
	datac => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \Equal6~0_combout\);

-- Location: LABCELL_X64_Y4_N42
\SW_val~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~12_combout\ = ( \Equal8~1_combout\ & ( \Equal6~0_combout\ & ( (!\Equal4~1_combout\ & \Equal5~2_combout\) ) ) ) # ( !\Equal8~1_combout\ & ( \Equal6~0_combout\ & ( (!\Equal4~1_combout\ & \Equal5~2_combout\) ) ) ) # ( \Equal8~1_combout\ & ( 
-- !\Equal6~0_combout\ & ( (!\Equal4~1_combout\ & (((\Equal5~2_combout\) # (\SW_val~11_combout\)) # (\Equal16~0_combout\))) ) ) ) # ( !\Equal8~1_combout\ & ( !\Equal6~0_combout\ & ( (!\Equal4~1_combout\ & (((!\Equal16~0_combout\ & !\SW_val~11_combout\)) # 
-- (\Equal5~2_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010101010001010101010101000000000101010100000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal4~1_combout\,
	datab => \ALT_INV_Equal16~0_combout\,
	datac => \ALT_INV_SW_val~11_combout\,
	datad => \ALT_INV_Equal5~2_combout\,
	datae => \ALT_INV_Equal8~1_combout\,
	dataf => \ALT_INV_Equal6~0_combout\,
	combout => \SW_val~12_combout\);

-- Location: FF_X63_Y3_N26
\SW_val[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~12_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \SW_val[0]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(0));

-- Location: LABCELL_X64_Y4_N12
\SW_val~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~2_combout\ = ( !\ps2keyboard|scan_code\(1) & ( \ps2keyboard|scan_code\(5) & ( (\Equal4~0_combout\ & \ps2keyboard|scan_code\(0)) ) ) ) # ( \ps2keyboard|scan_code\(1) & ( !\ps2keyboard|scan_code\(5) & ( (\Equal5~0_combout\ & 
-- !\ps2keyboard|scan_code\(3)) ) ) ) # ( !\ps2keyboard|scan_code\(1) & ( !\ps2keyboard|scan_code\(5) & ( (!\Equal5~0_combout\ & (\Equal4~0_combout\ & (\ps2keyboard|scan_code\(0)))) # (\Equal5~0_combout\ & ((!\ps2keyboard|scan_code\(3)) # 
-- ((\Equal4~0_combout\ & \ps2keyboard|scan_code\(0))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101011100000011010101010000000000000011000000110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal5~0_combout\,
	datab => \ALT_INV_Equal4~0_combout\,
	datac => \ps2keyboard|ALT_INV_scan_code\(0),
	datad => \ps2keyboard|ALT_INV_scan_code\(3),
	datae => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ps2keyboard|ALT_INV_scan_code\(5),
	combout => \SW_val~2_combout\);

-- Location: LABCELL_X64_Y4_N18
\SW_val~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~3_combout\ = ( \Equal17~0_combout\ & ( !\SW_val~2_combout\ & ( \Equal6~0_combout\ ) ) ) # ( !\Equal17~0_combout\ & ( !\SW_val~2_combout\ & ( ((!\SW_val~1_combout\ & (!\SW_val~0_combout\ & !\Equal16~0_combout\))) # (\Equal6~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal6~0_combout\,
	datab => \ALT_INV_SW_val~1_combout\,
	datac => \ALT_INV_SW_val~0_combout\,
	datad => \ALT_INV_Equal16~0_combout\,
	datae => \ALT_INV_Equal17~0_combout\,
	dataf => \ALT_INV_SW_val~2_combout\,
	combout => \SW_val~3_combout\);

-- Location: FF_X62_Y3_N23
\SW_val[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \SW_val[0]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(1));

-- Location: FF_X62_Y3_N17
\SW_val[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val[0]~6_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \SW_val[0]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(3));

-- Location: LABCELL_X62_Y3_N21
\Div0|auto_generated|divider|divider|sel[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|sel\(2) = ( SW_val(3) ) # ( !SW_val(3) & ( (SW_val(2) & (SW_val(0) & SW_val(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101000000000000010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => ALT_INV_SW_val(3),
	combout => \Div0|auto_generated|divider|divider|sel\(2));

-- Location: LABCELL_X62_Y3_N51
\Div0|auto_generated|divider|divider|sel[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|sel[0]~0_combout\ = ( !SW_val(3) & ( (!SW_val(2) & ((!SW_val(1)) # (!SW_val(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101000000000111110100000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(2),
	dataf => ALT_INV_SW_val(3),
	combout => \Div0|auto_generated|divider|divider|sel[0]~0_combout\);

-- Location: LABCELL_X62_Y3_N48
\Add0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~2_combout\ = ( SW_val(2) & ( (!SW_val(0)) # (!SW_val(1)) ) ) # ( !SW_val(2) & ( (SW_val(0) & SW_val(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111111111110011001111111111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => ALT_INV_SW_val(2),
	combout => \Add0~2_combout\);

-- Location: LABCELL_X63_Y3_N30
\Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~9_sumout\ = SUM(( SW_val(0) ) + ( !VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~10\ = CARRY(( SW_val(0) ) + ( !VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~11\ = SHARE(VCC)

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
	sumout => \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~10\,
	shareout => \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~11\);

-- Location: LABCELL_X63_Y3_N33
\Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~5_sumout\ = SUM(( (!SW_val(0) & (((!\Add0~2_combout\ & !\Div0|auto_generated|divider|divider|sel\(2))) # (SW_val(1)))) # (SW_val(0) & (!SW_val(1))) ) + ( 
-- \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~11\ ) + ( \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~10\ ))
-- \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~6\ = CARRY(( (!SW_val(0) & (((!\Add0~2_combout\ & !\Div0|auto_generated|divider|divider|sel\(2))) # (SW_val(1)))) # (SW_val(0) & (!SW_val(1))) ) + ( 
-- \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~11\ ) + ( \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~10\ ))
-- \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~7\ = SHARE((!SW_val(0) & (!SW_val(1) & ((\Div0|auto_generated|divider|divider|sel\(2)) # (\Add0~2_combout\)))) # (SW_val(0) & (SW_val(1))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000110011001100100000000000000001110011001100110",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(1),
	datac => \ALT_INV_Add0~2_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	cin => \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~10\,
	sharein => \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~11\,
	sumout => \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~6\,
	shareout => \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~7\);

-- Location: LABCELL_X63_Y3_N36
\Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\ = SUM(( VCC ) + ( \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~7\ ) + ( \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~6\,
	sharein => \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~7\,
	sumout => \Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\);

-- Location: LABCELL_X62_Y3_N27
\Div0|auto_generated|divider|divider|StageOut[7]~87\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[7]~87_combout\ = ( \Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~5_sumout\ & ( (((!\Div0|auto_generated|divider|divider|sel[0]~0_combout\) # 
-- (!\Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\)) # (SW_val(0))) # (SW_val(1)) ) ) # ( !\Div0|auto_generated|divider|divider|add_sub_1_result_int[1]~5_sumout\ & ( (!\Div0|auto_generated|divider|divider|sel[0]~0_combout\) # 
-- ((\Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\ & ((SW_val(0)) # (SW_val(1))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110111111100001111011111111111111101111111111111110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_sel[0]~0_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[2]~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[1]~5_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[7]~87_combout\);

-- Location: LABCELL_X62_Y3_N18
\Div0|auto_generated|divider|divider|selnose[29]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|selnose\(29) = ( \Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|sel[0]~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel[0]~0_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[2]~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|selnose\(29));

-- Location: LABCELL_X62_Y3_N0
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

-- Location: LABCELL_X62_Y3_N3
\Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\ = SUM(( !SW_val(1) $ (!SW_val(0) $ (((!\Div0|auto_generated|divider|divider|selnose\(29) & !\Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~9_sumout\)))) ) + ( 
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\ ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\ ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\ = CARRY(( !SW_val(1) $ (!SW_val(0) $ (((!\Div0|auto_generated|divider|divider|selnose\(29) & !\Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~9_sumout\)))) ) + ( 
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\ ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\ ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\ = SHARE((!\Div0|auto_generated|divider|divider|selnose\(29) & (\Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~9_sumout\ & (!SW_val(1) $ (SW_val(0))))) # 
-- (\Div0|auto_generated|divider|divider|selnose\(29) & (!SW_val(1) $ ((SW_val(0))))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000010011001100100000000000000001001011001100110",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(29),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[0]~9_sumout\,
	cin => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\,
	sharein => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\,
	sumout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\,
	shareout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\);

-- Location: LABCELL_X62_Y3_N6
\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\ = SUM(( !SW_val(2) $ (!\Div0|auto_generated|divider|divider|StageOut[7]~87_combout\ $ (((!SW_val(1)) # (!SW_val(0))))) ) + ( 
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\ ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\ ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~6\ = CARRY(( !SW_val(2) $ (!\Div0|auto_generated|divider|divider|StageOut[7]~87_combout\ $ (((!SW_val(1)) # (!SW_val(0))))) ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\ 
-- ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\ ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~7\ = SHARE((\Div0|auto_generated|divider|divider|StageOut[7]~87_combout\ & (!SW_val(2) $ (((SW_val(1) & SW_val(0)))))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001110000100000000000000001110000100011110",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~87_combout\,
	cin => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\,
	sharein => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\,
	sumout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~6\,
	shareout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~7\);

-- Location: LABCELL_X62_Y3_N9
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

-- Location: LABCELL_X62_Y3_N24
\Add0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~3_combout\ = ( SW_val(3) & ( (!SW_val(1)) # ((!SW_val(0)) # (!SW_val(2))) ) ) # ( !SW_val(3) & ( (SW_val(1) & (SW_val(0) & SW_val(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000001000000010000000111111110111111101111111011111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(2),
	dataf => ALT_INV_SW_val(3),
	combout => \Add0~3_combout\);

-- Location: LABCELL_X63_Y3_N54
\Div0|auto_generated|divider|divider|StageOut[6]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(6) = ( \Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~9_sumout\ ) # ( !\Div0|auto_generated|divider|divider|add_sub_1_result_int[0]~9_sumout\ & ( 
-- (!\Div0|auto_generated|divider|divider|sel[0]~0_combout\) # (\Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011111111111100001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_sel[0]~0_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[2]~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[0]~9_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(6));

-- Location: LABCELL_X63_Y3_N45
\Add0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~4_combout\ = ( SW_val(0) & ( (SW_val(2) & SW_val(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(2),
	datad => ALT_INV_SW_val(1),
	dataf => ALT_INV_SW_val(0),
	combout => \Add0~4_combout\);

-- Location: LABCELL_X63_Y3_N0
\Add0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = ( SW_val(0) & ( !SW_val(1) ) ) # ( !SW_val(0) & ( SW_val(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(1),
	dataf => ALT_INV_SW_val(0),
	combout => \Add0~0_combout\);

-- Location: LABCELL_X62_Y3_N30
\Div0|auto_generated|divider|divider|op_22~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~17_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_22~18\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_22~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~18\);

-- Location: LABCELL_X62_Y3_N33
\Div0|auto_generated|divider|divider|op_22~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~13_sumout\ = SUM(( (((\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\) # (SW_val(3))) # (\Add0~4_combout\)) # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\) ) + ( 
-- !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_22~18\ ))
-- \Div0|auto_generated|divider|divider|op_22~14\ = CARRY(( (((\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\) # (SW_val(3))) # (\Add0~4_combout\)) # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\) ) + ( 
-- !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_22~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[0]~13_sumout\,
	datab => \ALT_INV_Add0~4_combout\,
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	dataf => \ALT_INV_Add0~0_combout\,
	cin => \Div0|auto_generated|divider|divider|op_22~18\,
	sumout => \Div0|auto_generated|divider|divider|op_22~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~14\);

-- Location: LABCELL_X62_Y3_N36
\Div0|auto_generated|divider|divider|op_22~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|sel\(2) & ((!\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\)) # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ((\Div0|auto_generated|divider|divider|StageOut\(6)))))) # (\Div0|auto_generated|divider|divider|sel\(2) 
-- & (((\Div0|auto_generated|divider|divider|StageOut\(6))))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_22~14\ ))
-- \Div0|auto_generated|divider|divider|op_22~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|sel\(2) & ((!\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & (\Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\)) 
-- # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ((\Div0|auto_generated|divider|divider|StageOut\(6)))))) # (\Div0|auto_generated|divider|divider|sel\(2) & (((\Div0|auto_generated|divider|divider|StageOut\(6))))) ) + ( 
-- !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_22~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000100001111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[1]~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(6),
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_22~14\,
	sumout => \Div0|auto_generated|divider|divider|op_22~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~10\);

-- Location: LABCELL_X62_Y3_N39
\Div0|auto_generated|divider|divider|op_22~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~5_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|sel\(2) & ((!\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\)) # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ((\Div0|auto_generated|divider|divider|StageOut[7]~87_combout\))))) # 
-- (\Div0|auto_generated|divider|divider|sel\(2) & (((\Div0|auto_generated|divider|divider|StageOut[7]~87_combout\)))) ) + ( !\Add0~3_combout\ ) + ( \Div0|auto_generated|divider|divider|op_22~10\ ))
-- \Div0|auto_generated|divider|divider|op_22~6\ = CARRY(( (!\Div0|auto_generated|divider|divider|sel\(2) & ((!\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & (\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\)) 
-- # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ((\Div0|auto_generated|divider|divider|StageOut[7]~87_combout\))))) # (\Div0|auto_generated|divider|divider|sel\(2) & 
-- (((\Div0|auto_generated|divider|divider|StageOut[7]~87_combout\)))) ) + ( !\Add0~3_combout\ ) + ( \Div0|auto_generated|divider|divider|op_22~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000100001111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[2]~5_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~87_combout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_22~10\,
	sumout => \Div0|auto_generated|divider|divider|op_22~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~6\);

-- Location: LABCELL_X62_Y3_N15
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_combout\ = ( SW_val(2) & ( (SW_val(1) & (SW_val(0) & SW_val(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(3),
	dataf => ALT_INV_SW_val(2),
	combout => \Add0~1_combout\);

-- Location: LABCELL_X62_Y3_N42
\Div0|auto_generated|divider|divider|op_22~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_22~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_22~6\,
	sumout => \Div0|auto_generated|divider|divider|op_22~1_sumout\);

-- Location: LABCELL_X62_Y3_N12
\Div0|auto_generated|divider|divider|StageOut[21]~88\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[21]~88_combout\ = ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_22~5_sumout\ & !\Add0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_22~5_sumout\,
	datad => \ALT_INV_Add0~1_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[21]~88_combout\);

-- Location: LABCELL_X61_Y3_N54
\Div0|auto_generated|divider|divider|selnose[87]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|selnose\(87) = ( \Div0|auto_generated|divider|divider|op_22~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( \Add0~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add0~1_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|selnose\(87));

-- Location: LABCELL_X62_Y3_N57
\Div0|auto_generated|divider|divider|StageOut[14]~89\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[14]~89_combout\ = ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\ & ( ((!\Div0|auto_generated|divider|divider|sel\(2) & 
-- !\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\)) # (\Div0|auto_generated|divider|divider|StageOut[7]~87_combout\) ) ) # ( !\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\ & ( 
-- (\Div0|auto_generated|divider|divider|StageOut[7]~87_combout\ & ((\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\) # (\Div0|auto_generated|divider|divider|sel\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000111111000000000011111111000000111111111100000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~87_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[2]~5_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[14]~89_combout\);

-- Location: LABCELL_X62_Y3_N54
\Div0|auto_generated|divider|divider|StageOut[13]~59\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[13]~59_combout\ = ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(6) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|sel\(2) & (\Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\)) # (\Div0|auto_generated|divider|divider|sel\(2) & 
-- ((\Div0|auto_generated|divider|divider|StageOut\(6)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000111111000011000011111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[1]~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(6),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[13]~59_combout\);

-- Location: LABCELL_X60_Y3_N15
\Div0|auto_generated|divider|divider|StageOut[12]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(12) = ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( 
-- (\Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\) # (\Div0|auto_generated|divider|divider|sel\(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111111111010101011111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[0]~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(12));

-- Location: LABCELL_X61_Y3_N24
\Div0|auto_generated|divider|divider|op_23~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~26_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_23~26_cout\);

-- Location: LABCELL_X61_Y3_N27
\Div0|auto_generated|divider|divider|op_23~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_23~26_cout\ ))
-- \Div0|auto_generated|divider|divider|op_23~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_23~26_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_23~26_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_23~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~22\);

-- Location: LABCELL_X61_Y3_N30
\Div0|auto_generated|divider|divider|op_23~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~17_sumout\ = SUM(( (!\Add0~1_combout\ & (\Div0|auto_generated|divider|divider|op_22~17_sumout\ & !\Div0|auto_generated|divider|divider|op_22~1_sumout\)) ) + ( !\Add0~0_combout\ ) + ( 
-- \Div0|auto_generated|divider|divider|op_23~22\ ))
-- \Div0|auto_generated|divider|divider|op_23~18\ = CARRY(( (!\Add0~1_combout\ & (\Div0|auto_generated|divider|divider|op_22~17_sumout\ & !\Div0|auto_generated|divider|divider|op_22~1_sumout\)) ) + ( !\Add0~0_combout\ ) + ( 
-- \Div0|auto_generated|divider|divider|op_23~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000110000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add0~1_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_22~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	dataf => \ALT_INV_Add0~0_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~22\,
	sumout => \Div0|auto_generated|divider|divider|op_23~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~18\);

-- Location: LABCELL_X61_Y3_N33
\Div0|auto_generated|divider|divider|op_23~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~13_sumout\ = SUM(( (!\Add0~1_combout\ & ((!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & (\Div0|auto_generated|divider|divider|op_22~13_sumout\)) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- ((\Div0|auto_generated|divider|divider|StageOut\(12)))))) # (\Add0~1_combout\ & (((\Div0|auto_generated|divider|divider|StageOut\(12))))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_23~18\ ))
-- \Div0|auto_generated|divider|divider|op_23~14\ = CARRY(( (!\Add0~1_combout\ & ((!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & (\Div0|auto_generated|divider|divider|op_22~13_sumout\)) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- ((\Div0|auto_generated|divider|divider|StageOut\(12)))))) # (\Add0~1_combout\ & (((\Div0|auto_generated|divider|divider|StageOut\(12))))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_23~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000100011100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~13_sumout\,
	datab => \ALT_INV_Add0~1_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(12),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~18\,
	sumout => \Div0|auto_generated|divider|divider|op_23~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~14\);

-- Location: LABCELL_X61_Y3_N36
\Div0|auto_generated|divider|divider|op_23~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|selnose\(87) & ((\Div0|auto_generated|divider|divider|op_22~9_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(87) & 
-- (\Div0|auto_generated|divider|divider|StageOut[13]~59_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_23~14\ ))
-- \Div0|auto_generated|divider|divider|op_23~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|selnose\(87) & ((\Div0|auto_generated|divider|divider|op_22~9_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(87) & 
-- (\Div0|auto_generated|divider|divider|StageOut[13]~59_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_23~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(87),
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[13]~59_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~9_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~14\,
	sumout => \Div0|auto_generated|divider|divider|op_23~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~10\);

-- Location: LABCELL_X61_Y3_N39
\Div0|auto_generated|divider|divider|op_23~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~5_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|selnose\(87) & ((\Div0|auto_generated|divider|divider|op_22~5_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(87) & 
-- (\Div0|auto_generated|divider|divider|StageOut[14]~89_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_23~10\ ))
-- \Div0|auto_generated|divider|divider|op_23~6\ = CARRY(( (!\Div0|auto_generated|divider|divider|selnose\(87) & ((\Div0|auto_generated|divider|divider|op_22~5_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(87) & 
-- (\Div0|auto_generated|divider|divider|StageOut[14]~89_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_23~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(87),
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[14]~89_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~5_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~10\,
	sumout => \Div0|auto_generated|divider|divider|op_23~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~6\);

-- Location: LABCELL_X61_Y3_N42
\Div0|auto_generated|divider|divider|op_23~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_23~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_23~6\,
	sumout => \Div0|auto_generated|divider|divider|op_23~1_sumout\);

-- Location: LABCELL_X61_Y3_N48
\Div0|auto_generated|divider|divider|StageOut[21]~90\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[21]~90_combout\ = ( \Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[14]~89_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( 
-- (\Add0~1_combout\ & \Div0|auto_generated|divider|divider|StageOut[14]~89_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add0~1_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[14]~89_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[21]~90_combout\);

-- Location: LABCELL_X61_Y3_N57
\Div0|auto_generated|divider|divider|StageOut[20]~60\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[20]~60_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[13]~59_combout\ & ( ((\Div0|auto_generated|divider|divider|op_22~9_sumout\) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\)) # 
-- (\Add0~1_combout\) ) ) # ( !\Div0|auto_generated|divider|divider|StageOut[13]~59_combout\ & ( (!\Add0~1_combout\ & (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & \Div0|auto_generated|divider|divider|op_22~9_sumout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011000000000000001100000000111111111111110011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add0~1_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[13]~59_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[20]~60_combout\);

-- Location: LABCELL_X60_Y3_N54
\Div0|auto_generated|divider|divider|StageOut[19]~63\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[19]~63_combout\ = ( \Div0|auto_generated|divider|divider|op_22~13_sumout\ & ( \Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(12) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_22~13_sumout\ & ( \Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(12) ) ) ) # ( \Div0|auto_generated|divider|divider|op_22~13_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( (!\Add0~1_combout\) # (\Div0|auto_generated|divider|divider|StageOut\(12)) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_22~13_sumout\ & ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ 
-- & ( (\Add0~1_combout\ & \Div0|auto_generated|divider|divider|StageOut\(12)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111111100001111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add0~1_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(12),
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_22~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[19]~63_combout\);

-- Location: LABCELL_X60_Y3_N6
\Div0|auto_generated|divider|divider|StageOut[18]~67\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[18]~67_combout\ = ( \Div0|auto_generated|divider|divider|op_22~17_sumout\ & ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( !\Add0~1_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010101010101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~1_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_22~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[18]~67_combout\);

-- Location: LABCELL_X63_Y3_N3
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_combout\ = ( SW_val(0) & ( SW_val(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(1),
	dataf => ALT_INV_SW_val(0),
	combout => \Add0~5_combout\);

-- Location: LABCELL_X61_Y3_N0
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

-- Location: LABCELL_X61_Y3_N3
\Div0|auto_generated|divider|divider|op_24~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_24~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_24~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_24~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_24~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_24~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~26\);

-- Location: LABCELL_X61_Y3_N6
\Div0|auto_generated|divider|divider|op_24~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~21_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_23~21_sumout\) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_24~26\ ))
-- \Div0|auto_generated|divider|divider|op_24~22\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_23~21_sumout\) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_24~26\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110011000000000000000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_24~26\,
	sumout => \Div0|auto_generated|divider|divider|op_24~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~22\);

-- Location: LABCELL_X61_Y3_N9
\Div0|auto_generated|divider|divider|op_24~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[18]~67_combout\)) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~22\ ))
-- \Div0|auto_generated|divider|divider|op_24~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[18]~67_combout\)) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000001000111011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[18]~67_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~17_sumout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~22\,
	sumout => \Div0|auto_generated|divider|divider|op_24~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~18\);

-- Location: LABCELL_X61_Y3_N12
\Div0|auto_generated|divider|divider|op_24~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[19]~63_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~18\ ))
-- \Div0|auto_generated|divider|divider|op_24~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[19]~63_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[19]~63_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~13_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~18\,
	sumout => \Div0|auto_generated|divider|divider|op_24~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~14\);

-- Location: LABCELL_X61_Y3_N15
\Div0|auto_generated|divider|divider|op_24~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[20]~60_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~14\ ))
-- \Div0|auto_generated|divider|divider|op_24~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[20]~60_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000101010100000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[20]~60_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~9_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~14\,
	sumout => \Div0|auto_generated|divider|divider|op_24~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~10\);

-- Location: LABCELL_X61_Y3_N18
\Div0|auto_generated|divider|divider|op_24~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_23~5_sumout\)))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[21]~90_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[21]~88_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_24~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011010100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~88_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~5_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~90_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~10\,
	cout => \Div0|auto_generated|divider|divider|op_24~6_cout\);

-- Location: LABCELL_X61_Y3_N21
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

-- Location: MLABCELL_X59_Y6_N0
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

-- Location: FF_X59_Y5_N34
\display_clock:loopcount[21]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~61_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[21]~DUPLICATE_q\);

-- Location: LABCELL_X60_Y3_N51
\Div0|auto_generated|divider|divider|StageOut[27]~58\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[27]~58_combout\ = ( \Div0|auto_generated|divider|divider|op_23~9_sumout\ & ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_23~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[27]~58_combout\);

-- Location: LABCELL_X60_Y3_N42
\Div0|auto_generated|divider|divider|StageOut[27]~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[27]~61_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[20]~60_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[20]~60_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[27]~61_combout\);

-- Location: LABCELL_X60_Y3_N33
\Div0|auto_generated|divider|divider|StageOut[26]~64\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[26]~64_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_23~13_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[19]~63_combout\ ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_23~13_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_23~13_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|StageOut[19]~63_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111111111111111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[19]~63_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[26]~64_combout\);

-- Location: LABCELL_X60_Y3_N18
\Div0|auto_generated|divider|divider|StageOut[25]~68\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[25]~68_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_23~17_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[18]~67_combout\ ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_23~17_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_23~17_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|StageOut[18]~67_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111111111111111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[18]~67_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~17_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[25]~68_combout\);

-- Location: LABCELL_X60_Y3_N0
\Div0|auto_generated|divider|divider|StageOut[24]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(24) = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_23~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(24));

-- Location: LABCELL_X61_Y5_N0
\Div0|auto_generated|divider|divider|op_25~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_25~30_cout\);

-- Location: LABCELL_X61_Y5_N3
\Div0|auto_generated|divider|divider|op_25~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_25~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_25~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_25~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_25~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_25~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~26\);

-- Location: LABCELL_X61_Y5_N6
\Div0|auto_generated|divider|divider|op_25~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~21_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_24~25_sumout\) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_25~26\ ))
-- \Div0|auto_generated|divider|divider|op_25~22\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_24~25_sumout\) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_25~26\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100000000000000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_25~26\,
	sumout => \Div0|auto_generated|divider|divider|op_25~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~22\);

-- Location: LABCELL_X61_Y5_N9
\Div0|auto_generated|divider|divider|op_25~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(24))) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_25~22\ ))
-- \Div0|auto_generated|divider|divider|op_25~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(24))) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_25~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(24),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~21_sumout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_25~22\,
	sumout => \Div0|auto_generated|divider|divider|op_25~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~18\);

-- Location: LABCELL_X61_Y5_N12
\Div0|auto_generated|divider|divider|op_25~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[25]~68_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_25~18\ ))
-- \Div0|auto_generated|divider|divider|op_25~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[25]~68_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_25~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[25]~68_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~17_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_25~18\,
	sumout => \Div0|auto_generated|divider|divider|op_25~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~14\);

-- Location: LABCELL_X61_Y5_N15
\Div0|auto_generated|divider|divider|op_25~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[26]~64_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_25~14\ ))
-- \Div0|auto_generated|divider|divider|op_25~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[26]~64_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_25~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[26]~64_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~13_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_25~14\,
	sumout => \Div0|auto_generated|divider|divider|op_25~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~10\);

-- Location: LABCELL_X61_Y5_N18
\Div0|auto_generated|divider|divider|op_25~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_24~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[27]~61_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[27]~58_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_25~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~58_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_24~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~61_combout\,
	cin => \Div0|auto_generated|divider|divider|op_25~10\,
	cout => \Div0|auto_generated|divider|divider|op_25~6_cout\);

-- Location: LABCELL_X61_Y5_N21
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

-- Location: LABCELL_X62_Y5_N27
\Div0|auto_generated|divider|divider|StageOut[39]~66\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[39]~66_combout\ = ( \Div0|auto_generated|divider|divider|op_25~13_sumout\ & ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[39]~66_combout\);

-- Location: LABCELL_X61_Y3_N51
\Div0|auto_generated|divider|divider|StageOut[33]~62\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[33]~62_combout\ = ( \Div0|auto_generated|divider|divider|op_24~13_sumout\ & ( !\Div0|auto_generated|divider|divider|op_24~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[33]~62_combout\);

-- Location: LABCELL_X61_Y5_N57
\Div0|auto_generated|divider|divider|StageOut[33]~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[33]~65_combout\ = (\Div0|auto_generated|divider|divider|StageOut[26]~64_combout\ & \Div0|auto_generated|divider|divider|op_24~1_sumout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[26]~64_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[33]~65_combout\);

-- Location: LABCELL_X60_Y3_N27
\Div0|auto_generated|divider|divider|StageOut[32]~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[32]~69_combout\ = ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_24~17_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[25]~68_combout\ ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_24~17_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_24~17_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|StageOut[25]~68_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111111111111111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[25]~68_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~17_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[32]~69_combout\);

-- Location: LABCELL_X60_Y3_N3
\Div0|auto_generated|divider|divider|StageOut[31]~72\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[31]~72_combout\ = ( \Div0|auto_generated|divider|divider|StageOut\(24) & ( (\Div0|auto_generated|divider|divider|op_24~1_sumout\) # (\Div0|auto_generated|divider|divider|op_24~21_sumout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|StageOut\(24) & ( (\Div0|auto_generated|divider|divider|op_24~21_sumout\ & !\Div0|auto_generated|divider|divider|op_24~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100000000010101010000000001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(24),
	combout => \Div0|auto_generated|divider|divider|StageOut[31]~72_combout\);

-- Location: LABCELL_X60_Y5_N30
\Div0|auto_generated|divider|divider|StageOut[30]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(30) = ( \Div0|auto_generated|divider|divider|op_24~25_sumout\ & ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_24~25_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_24~1_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_24~25_sumout\ & ( !\Div0|auto_generated|divider|divider|op_24~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_24~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(30));

-- Location: LABCELL_X61_Y5_N30
\Div0|auto_generated|divider|divider|op_26~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_26~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_26~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_26~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_26~22\);

-- Location: LABCELL_X61_Y5_N33
\Div0|auto_generated|divider|divider|op_26~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_26~25_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_25~25_sumout\) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_26~22\ ))
-- \Div0|auto_generated|divider|divider|op_26~26\ = CARRY(( (\Div0|auto_generated|divider|divider|op_25~25_sumout\) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_26~22\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000011001100110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(1),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_26~22\,
	sumout => \Div0|auto_generated|divider|divider|op_26~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_26~26\);

-- Location: LABCELL_X61_Y5_N36
\Div0|auto_generated|divider|divider|op_26~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_26~17_sumout\ = SUM(( !\Add0~2_combout\ ) + ( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~21_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut\(30))) ) + ( \Div0|auto_generated|divider|divider|op_26~26\ ))
-- \Div0|auto_generated|divider|divider|op_26~18\ = CARRY(( !\Add0~2_combout\ ) + ( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(30))) ) + ( \Div0|auto_generated|divider|divider|op_26~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(30),
	datad => \ALT_INV_Add0~2_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_26~26\,
	sumout => \Div0|auto_generated|divider|divider|op_26~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_26~18\);

-- Location: LABCELL_X61_Y5_N39
\Div0|auto_generated|divider|divider|op_26~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_26~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[31]~72_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_26~18\ ))
-- \Div0|auto_generated|divider|divider|op_26~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[31]~72_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_26~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[31]~72_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~17_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_26~18\,
	sumout => \Div0|auto_generated|divider|divider|op_26~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_26~14\);

-- Location: LABCELL_X61_Y5_N42
\Div0|auto_generated|divider|divider|op_26~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_26~9_sumout\ = SUM(( !\Add0~1_combout\ ) + ( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~13_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[32]~69_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_26~14\ ))
-- \Div0|auto_generated|divider|divider|op_26~10\ = CARRY(( !\Add0~1_combout\ ) + ( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[32]~69_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_26~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[32]~69_combout\,
	datad => \ALT_INV_Add0~1_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_26~14\,
	sumout => \Div0|auto_generated|divider|divider|op_26~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_26~10\);

-- Location: LABCELL_X61_Y5_N45
\Div0|auto_generated|divider|divider|op_26~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_26~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_25~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[33]~65_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[33]~62_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_26~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~62_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_25~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~65_combout\,
	cin => \Div0|auto_generated|divider|divider|op_26~10\,
	cout => \Div0|auto_generated|divider|divider|op_26~6_cout\);

-- Location: LABCELL_X61_Y5_N48
\Div0|auto_generated|divider|divider|op_26~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_26~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_26~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_26~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_26~1_sumout\);

-- Location: LABCELL_X62_Y5_N57
\Div0|auto_generated|divider|divider|StageOut[39]~70\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[39]~70_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[32]~69_combout\ & ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[32]~69_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[39]~70_combout\);

-- Location: LABCELL_X61_Y5_N54
\Div0|auto_generated|divider|divider|StageOut[45]~71\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[45]~71_combout\ = ( !\Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_26~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_26~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[45]~71_combout\);

-- Location: LABCELL_X60_Y5_N57
\Div0|auto_generated|divider|divider|StageOut[38]~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[38]~73_combout\ = ( \Div0|auto_generated|divider|divider|op_25~17_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[31]~72_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_25~17_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[31]~72_combout\ & \Div0|auto_generated|divider|divider|op_25~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010111111111010101011111111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[31]~72_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~17_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[38]~73_combout\);

-- Location: LABCELL_X61_Y5_N27
\Div0|auto_generated|divider|divider|StageOut[44]~76\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[44]~76_combout\ = ( \Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~21_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut\(30))) ) ) # ( !\Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_26~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100011101000111010001110100011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(30),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_25~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_26~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[44]~76_combout\);

-- Location: LABCELL_X60_Y5_N6
\Div0|auto_generated|divider|divider|StageOut[43]~95\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[43]~95_combout\ = ( !\Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_26~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_26~25_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[43]~95_combout\);

-- Location: LABCELL_X61_Y5_N24
\Div0|auto_generated|divider|divider|StageOut[43]~96\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[43]~96_combout\ = ( \Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_25~1_sumout\) # (\Div0|auto_generated|divider|divider|op_25~25_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_25~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[43]~96_combout\);

-- Location: LABCELL_X62_Y5_N0
\Div0|auto_generated|divider|divider|op_27~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_27~9_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_27~10\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_27~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_27~10\);

-- Location: LABCELL_X62_Y5_N3
\Div0|auto_generated|divider|divider|op_27~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_27~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_26~21_sumout\ & !\Div0|auto_generated|divider|divider|op_26~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_27~10\ ))
-- \Div0|auto_generated|divider|divider|op_27~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_26~21_sumout\ & !\Div0|auto_generated|divider|divider|op_26~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_27~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_26~21_sumout\,
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_27~10\,
	sumout => \Div0|auto_generated|divider|divider|op_27~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_27~22\);

-- Location: LABCELL_X62_Y5_N6
\Div0|auto_generated|divider|divider|op_27~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_27~25_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[43]~96_combout\) # (\Div0|auto_generated|divider|divider|StageOut[43]~95_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_27~22\ ))
-- \Div0|auto_generated|divider|divider|op_27~26\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[43]~96_combout\) # (\Div0|auto_generated|divider|divider|StageOut[43]~95_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_27~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~95_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~96_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_27~22\,
	sumout => \Div0|auto_generated|divider|divider|op_27~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_27~26\);

-- Location: LABCELL_X62_Y5_N9
\Div0|auto_generated|divider|divider|op_27~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_27~17_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[44]~76_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_27~26\ ))
-- \Div0|auto_generated|divider|divider|op_27~18\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[44]~76_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_27~26\ ))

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
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~76_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_27~26\,
	sumout => \Div0|auto_generated|divider|divider|op_27~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_27~18\);

-- Location: LABCELL_X62_Y5_N12
\Div0|auto_generated|divider|divider|op_27~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_27~13_sumout\ = SUM(( ((\Div0|auto_generated|divider|divider|op_26~1_sumout\ & \Div0|auto_generated|divider|divider|StageOut[38]~73_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[45]~71_combout\) ) + ( 
-- !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_27~18\ ))
-- \Div0|auto_generated|divider|divider|op_27~14\ = CARRY(( ((\Div0|auto_generated|divider|divider|op_26~1_sumout\ & \Div0|auto_generated|divider|divider|StageOut[38]~73_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[45]~71_combout\) ) + ( 
-- !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_27~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~71_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[38]~73_combout\,
	dataf => \ALT_INV_Add0~1_combout\,
	cin => \Div0|auto_generated|divider|divider|op_27~18\,
	sumout => \Div0|auto_generated|divider|divider|op_27~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_27~14\);

-- Location: LABCELL_X62_Y5_N15
\Div0|auto_generated|divider|divider|op_27~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_27~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_26~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_26~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_26~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[39]~70_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[39]~66_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_27~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~66_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_26~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~70_combout\,
	cin => \Div0|auto_generated|divider|divider|op_27~14\,
	cout => \Div0|auto_generated|divider|divider|op_27~6_cout\);

-- Location: LABCELL_X62_Y5_N18
\Div0|auto_generated|divider|divider|op_27~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_27~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_27~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_27~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_27~1_sumout\);

-- Location: LABCELL_X57_Y5_N48
\LessThan0~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~20_combout\ = ( \Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (!\display_clock:loopcount[21]~DUPLICATE_q\ & (!\display_clock:loopcount[20]~q\ & 
-- (!\display_clock:loopcount[19]~q\ $ (!\Div0|auto_generated|divider|divider|op_27~1_sumout\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( 
-- (!\display_clock:loopcount[21]~DUPLICATE_q\ & (\display_clock:loopcount[20]~q\ & (!\display_clock:loopcount[19]~q\ $ (!\Div0|auto_generated|divider|divider|op_27~1_sumout\)))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (\display_clock:loopcount[21]~DUPLICATE_q\ & (!\display_clock:loopcount[20]~q\ & (!\display_clock:loopcount[19]~q\ $ (!\Div0|auto_generated|divider|divider|op_27~1_sumout\)))) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (\display_clock:loopcount[21]~DUPLICATE_q\ & (\display_clock:loopcount[20]~q\ & (!\display_clock:loopcount[19]~q\ $ 
-- (!\Div0|auto_generated|divider|divider|op_27~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000100000100000100000000000010000010000010000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[21]~DUPLICATE_q\,
	datab => \ALT_INV_display_clock:loopcount[19]~q\,
	datac => \ALT_INV_display_clock:loopcount[20]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \LessThan0~20_combout\);

-- Location: FF_X59_Y5_N25
\display_clock:loopcount[18]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~73_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[18]~DUPLICATE_q\);

-- Location: LABCELL_X60_Y5_N48
\Div0|auto_generated|divider|divider|StageOut[45]~74\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[45]~74_combout\ = ( \Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[38]~73_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[38]~73_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[45]~74_combout\);

-- Location: LABCELL_X62_Y5_N54
\Div0|auto_generated|divider|divider|StageOut[51]~75\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[51]~75_combout\ = ( !\Div0|auto_generated|divider|divider|op_27~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_27~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_27~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[51]~75_combout\);

-- Location: LABCELL_X60_Y5_N15
\Div0|auto_generated|divider|divider|StageOut[43]~84\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[43]~84_combout\ = ( \Div0|auto_generated|divider|divider|op_26~25_sumout\ & ( ((!\Div0|auto_generated|divider|divider|op_26~1_sumout\) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\)) # 
-- (\Div0|auto_generated|divider|divider|op_25~25_sumout\) ) ) # ( !\Div0|auto_generated|divider|divider|op_26~25_sumout\ & ( (\Div0|auto_generated|divider|divider|op_26~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~1_sumout\) # 
-- (\Div0|auto_generated|divider|divider|op_25~25_sumout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100001111000001010000111111110101111111111111010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_25~25_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_26~25_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[43]~84_combout\);

-- Location: LABCELL_X60_Y5_N36
\Div0|auto_generated|divider|divider|StageOut[42]~79\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[42]~79_combout\ = ( !\Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_26~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_26~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[42]~79_combout\);

-- Location: LABCELL_X62_Y5_N30
\Div0|auto_generated|divider|divider|op_28~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_28~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_28~30_cout\);

-- Location: LABCELL_X62_Y5_N33
\Div0|auto_generated|divider|divider|op_28~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_28~13_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_28~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_28~14\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_28~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_28~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_28~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_28~14\);

-- Location: LABCELL_X62_Y5_N36
\Div0|auto_generated|divider|divider|op_28~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_28~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_27~1_sumout\ & \Div0|auto_generated|divider|divider|op_27~9_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_28~14\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_28~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_27~1_sumout\ & \Div0|auto_generated|divider|divider|op_27~9_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_28~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_27~9_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_28~14\,
	sumout => \Div0|auto_generated|divider|divider|op_28~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_28~10\);

-- Location: LABCELL_X62_Y5_N39
\Div0|auto_generated|divider|divider|op_28~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_28~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_27~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_27~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_27~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[42]~79_combout\)) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_28~10\ ))
-- \Div0|auto_generated|divider|divider|op_28~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_27~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_27~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_27~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[42]~79_combout\)) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_28~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[42]~79_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_27~21_sumout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_28~10\,
	sumout => \Div0|auto_generated|divider|divider|op_28~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_28~22\);

-- Location: LABCELL_X62_Y5_N42
\Div0|auto_generated|divider|divider|op_28~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_28~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_27~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_27~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_27~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[43]~84_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_28~22\ ))
-- \Div0|auto_generated|divider|divider|op_28~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_27~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_27~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_27~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[43]~84_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_28~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~84_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_27~25_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_28~22\,
	sumout => \Div0|auto_generated|divider|divider|op_28~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_28~26\);

-- Location: LABCELL_X62_Y5_N45
\Div0|auto_generated|divider|divider|op_28~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_28~17_sumout\ = SUM(( ((\Div0|auto_generated|divider|divider|op_27~1_sumout\ & \Div0|auto_generated|divider|divider|StageOut[44]~76_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[51]~75_combout\) ) + ( 
-- (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_28~26\ ))
-- \Div0|auto_generated|divider|divider|op_28~18\ = CARRY(( ((\Div0|auto_generated|divider|divider|op_27~1_sumout\ & \Div0|auto_generated|divider|divider|StageOut[44]~76_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[51]~75_combout\) ) + ( 
-- (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_28~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~75_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~76_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_28~26\,
	sumout => \Div0|auto_generated|divider|divider|op_28~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_28~18\);

-- Location: LABCELL_X62_Y5_N48
\Div0|auto_generated|divider|divider|op_28~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_28~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_27~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_27~13_sumout\)))) # (\Div0|auto_generated|divider|divider|op_27~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[45]~74_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[45]~71_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_28~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011010100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~71_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_27~13_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[45]~74_combout\,
	cin => \Div0|auto_generated|divider|divider|op_28~18\,
	cout => \Div0|auto_generated|divider|divider|op_28~6_cout\);

-- Location: LABCELL_X62_Y5_N51
\Div0|auto_generated|divider|divider|op_28~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_28~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_28~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_28~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_28~1_sumout\);

-- Location: LABCELL_X60_Y5_N51
\LessThan0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~21_combout\ = ( \Div0|auto_generated|divider|divider|op_28~1_sumout\ & ( !\display_clock:loopcount[18]~DUPLICATE_q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_28~1_sumout\ & ( \display_clock:loopcount[18]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[18]~DUPLICATE_q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	combout => \LessThan0~21_combout\);

-- Location: LABCELL_X63_Y5_N54
\Div0|auto_generated|divider|divider|StageOut[49]~80\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[49]~80_combout\ = ( \Div0|auto_generated|divider|divider|op_27~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[42]~79_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_27~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_27~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_27~21_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[42]~79_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[49]~80_combout\);

-- Location: LABCELL_X60_Y5_N18
\Div0|auto_generated|divider|divider|StageOut[48]~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[48]~31_combout\ = ( \Div0|auto_generated|divider|divider|op_27~9_sumout\ & ( !\Div0|auto_generated|divider|divider|op_27~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_27~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[48]~31_combout\);

-- Location: LABCELL_X63_Y5_N30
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

-- Location: LABCELL_X63_Y5_N33
\Div0|auto_generated|divider|divider|op_3~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~17_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_3~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_3~18\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_3~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_3~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_3~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~18\);

-- Location: LABCELL_X63_Y5_N36
\Div0|auto_generated|divider|divider|op_3~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~13_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_28~13_sumout\) # (\Div0|auto_generated|divider|divider|op_28~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_3~18\ ))
-- \Div0|auto_generated|divider|divider|op_3~14\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_28~13_sumout\) # (\Div0|auto_generated|divider|divider|op_28~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_3~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100000000000000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_28~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_3~18\,
	sumout => \Div0|auto_generated|divider|divider|op_3~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~14\);

-- Location: LABCELL_X63_Y5_N39
\Div0|auto_generated|divider|divider|op_3~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~9_sumout\ = SUM(( !SW_val(2) $ (\Add0~5_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_28~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_28~9_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_28~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[48]~31_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_3~14\ ))
-- \Div0|auto_generated|divider|divider|op_3~10\ = CARRY(( !SW_val(2) $ (\Add0~5_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_28~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_28~9_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_28~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[48]~31_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_3~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001100110000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[48]~31_combout\,
	datad => \ALT_INV_Add0~5_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_28~9_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_3~14\,
	sumout => \Div0|auto_generated|divider|divider|op_3~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~10\);

-- Location: LABCELL_X63_Y5_N42
\Div0|auto_generated|divider|divider|op_3~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_28~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_28~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_28~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[49]~80_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~10\ ))
-- \Div0|auto_generated|divider|divider|op_3~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_28~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_28~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_28~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[49]~80_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[49]~80_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_28~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_3~10\,
	sumout => \Div0|auto_generated|divider|divider|op_3~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~26\);

-- Location: LABCELL_X62_Y5_N24
\Div0|auto_generated|divider|divider|StageOut[51]~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[51]~77_combout\ = ( \Div0|auto_generated|divider|divider|op_27~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[44]~76_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~76_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[51]~77_combout\);

-- Location: LABCELL_X60_Y5_N42
\Div0|auto_generated|divider|divider|StageOut[50]~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[50]~85_combout\ = ( \Div0|auto_generated|divider|divider|op_27~25_sumout\ & ( \Div0|auto_generated|divider|divider|op_27~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[43]~84_combout\ ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_27~25_sumout\ & ( \Div0|auto_generated|divider|divider|op_27~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[43]~84_combout\ ) ) ) # ( \Div0|auto_generated|divider|divider|op_27~25_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_27~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~84_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_27~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[50]~85_combout\);

-- Location: LABCELL_X63_Y5_N45
\Div0|auto_generated|divider|divider|op_3~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_28~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_28~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_28~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[50]~85_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~26\ ))
-- \Div0|auto_generated|divider|divider|op_3~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_28~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_28~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_28~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[50]~85_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[50]~85_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_28~25_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_3~26\,
	sumout => \Div0|auto_generated|divider|divider|op_3~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~22\);

-- Location: LABCELL_X63_Y5_N48
\Div0|auto_generated|divider|divider|op_3~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_28~1_sumout\ & (\Div0|auto_generated|divider|divider|op_28~17_sumout\)) # (\Div0|auto_generated|divider|divider|op_28~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[51]~77_combout\) # (\Div0|auto_generated|divider|divider|StageOut[51]~75_combout\)))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_3~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101001101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_28~17_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~75_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[51]~77_combout\,
	cin => \Div0|auto_generated|divider|divider|op_3~22\,
	cout => \Div0|auto_generated|divider|divider|op_3~6_cout\);

-- Location: LABCELL_X63_Y5_N51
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

-- Location: LABCELL_X64_Y5_N30
\Div0|auto_generated|divider|divider|StageOut[63]~78\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[63]~78_combout\ = ( !\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_3~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[63]~78_combout\);

-- Location: LABCELL_X63_Y5_N57
\Div0|auto_generated|divider|divider|StageOut[57]~83\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[57]~83_combout\ = ( !\Div0|auto_generated|divider|divider|op_28~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_28~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_28~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[57]~83_combout\);

-- Location: LABCELL_X60_Y5_N39
\Div0|auto_generated|divider|divider|StageOut[57]~86\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[57]~86_combout\ = ( \Div0|auto_generated|divider|divider|op_28~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[50]~85_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[50]~85_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[57]~86_combout\);

-- Location: LABCELL_X64_Y5_N39
\Div0|auto_generated|divider|divider|StageOut[56]~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[56]~81_combout\ = ( \Div0|auto_generated|divider|divider|op_28~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[49]~80_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_28~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_28~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[49]~80_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_28~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[56]~81_combout\);

-- Location: LABCELL_X63_Y5_N27
\Div0|auto_generated|divider|divider|StageOut[55]~32\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[55]~32_combout\ = ( \Div0|auto_generated|divider|divider|op_28~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[48]~31_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_28~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_28~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_28~9_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[48]~31_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[55]~32_combout\);

-- Location: LABCELL_X66_Y5_N33
\Div0|auto_generated|divider|divider|StageOut[54]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(54) = ( \Div0|auto_generated|divider|divider|op_28~13_sumout\ & ( \Div0|auto_generated|divider|divider|op_28~1_sumout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_28~13_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_28~1_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_28~13_sumout\ & ( !\Div0|auto_generated|divider|divider|op_28~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_28~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(54));

-- Location: LABCELL_X63_Y5_N0
\Div0|auto_generated|divider|divider|op_4~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_4~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_4~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~22\);

-- Location: LABCELL_X63_Y5_N3
\Div0|auto_generated|divider|divider|op_4~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~17_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_3~17_sumout\) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_4~22\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_4~18\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_3~17_sumout\) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_4~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100000000000000000000000000001010101001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~17_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_4~22\,
	sumout => \Div0|auto_generated|divider|divider|op_4~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~18\);

-- Location: LABCELL_X63_Y5_N6
\Div0|auto_generated|divider|divider|op_4~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(54))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_4~18\ ))
-- \Div0|auto_generated|divider|divider|op_4~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(54))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_4~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(54),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~13_sumout\,
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_4~18\,
	sumout => \Div0|auto_generated|divider|divider|op_4~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~14\);

-- Location: LABCELL_X63_Y5_N9
\Div0|auto_generated|divider|divider|op_4~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[55]~32_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_4~14\ ))
-- \Div0|auto_generated|divider|divider|op_4~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[55]~32_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_4~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[55]~32_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~9_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_4~14\,
	sumout => \Div0|auto_generated|divider|divider|op_4~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~10\);

-- Location: LABCELL_X63_Y5_N12
\Div0|auto_generated|divider|divider|op_4~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[56]~81_combout\)) ) + ( !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_4~10\ ))
-- \Div0|auto_generated|divider|divider|op_4~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[56]~81_combout\)) ) + ( !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_4~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~81_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~25_sumout\,
	dataf => \ALT_INV_Add0~1_combout\,
	cin => \Div0|auto_generated|divider|divider|op_4~10\,
	sumout => \Div0|auto_generated|divider|divider|op_4~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~26\);

-- Location: LABCELL_X63_Y5_N15
\Div0|auto_generated|divider|divider|op_4~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_3~21_sumout\)))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[57]~86_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[57]~83_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_4~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~83_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_3~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[57]~86_combout\,
	cin => \Div0|auto_generated|divider|divider|op_4~26\,
	cout => \Div0|auto_generated|divider|divider|op_4~6_cout\);

-- Location: LABCELL_X63_Y5_N18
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

-- Location: LABCELL_X64_Y5_N54
\Div0|auto_generated|divider|divider|StageOut[63]~82\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[63]~82_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[56]~81_combout\ & ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~81_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[63]~82_combout\);

-- Location: LABCELL_X63_Y5_N24
\Div0|auto_generated|divider|divider|StageOut[62]~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[62]~33_combout\ = ( \Div0|auto_generated|divider|divider|op_3~9_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[55]~32_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_3~9_sumout\ & ( (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & \Div0|auto_generated|divider|divider|StageOut[55]~32_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[55]~32_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~9_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[62]~33_combout\);

-- Location: LABCELL_X64_Y5_N57
\Div0|auto_generated|divider|divider|StageOut[68]~36\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[68]~36_combout\ = ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & (\Div0|auto_generated|divider|divider|op_3~13_sumout\)) # 
-- (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|StageOut\(54)))) ) ) # ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100100111001001110010011100100111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_3~13_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(54),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[68]~36_combout\);

-- Location: LABCELL_X64_Y5_N24
\Div0|auto_generated|divider|divider|StageOut[60]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(60) = ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_3~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_3~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(60));

-- Location: LABCELL_X64_Y5_N0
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

-- Location: LABCELL_X64_Y5_N3
\Div0|auto_generated|divider|divider|op_5~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_5~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_5~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_5~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_5~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_5~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~26\);

-- Location: LABCELL_X64_Y5_N6
\Div0|auto_generated|divider|divider|op_5~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & \Div0|auto_generated|divider|divider|op_4~21_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_5~26\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_5~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & \Div0|auto_generated|divider|divider|op_4~21_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_5~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000000000011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~21_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_5~26\,
	sumout => \Div0|auto_generated|divider|divider|op_5~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~22\);

-- Location: LABCELL_X64_Y5_N9
\Div0|auto_generated|divider|divider|op_5~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(60))) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_5~22\ ))
-- \Div0|auto_generated|divider|divider|op_5~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(60))) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_5~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(60),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~17_sumout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_5~22\,
	sumout => \Div0|auto_generated|divider|divider|op_5~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~18\);

-- Location: LABCELL_X64_Y5_N12
\Div0|auto_generated|divider|divider|op_5~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[68]~36_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & \Add0~5_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_5~18\ ))
-- \Div0|auto_generated|divider|divider|op_5~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[68]~36_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & \Add0~5_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_5~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101101000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[68]~36_combout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_5~18\,
	sumout => \Div0|auto_generated|divider|divider|op_5~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~14\);

-- Location: LABCELL_X64_Y5_N15
\Div0|auto_generated|divider|divider|op_5~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[62]~33_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_5~14\ ))
-- \Div0|auto_generated|divider|divider|op_5~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[62]~33_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_5~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000101010100000000000000000000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[62]~33_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~9_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_5~14\,
	sumout => \Div0|auto_generated|divider|divider|op_5~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~10\);

-- Location: LABCELL_X64_Y5_N18
\Div0|auto_generated|divider|divider|op_5~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_4~25_sumout\)))) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[63]~82_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[63]~78_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_5~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~78_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_4~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[63]~82_combout\,
	cin => \Div0|auto_generated|divider|divider|op_5~10\,
	cout => \Div0|auto_generated|divider|divider|op_5~6_cout\);

-- Location: LABCELL_X64_Y5_N21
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

-- Location: LABCELL_X57_Y5_N30
\LessThan0~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~23_combout\ = ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( !\display_clock:loopcount[16]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \display_clock:loopcount[16]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[16]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \LessThan0~23_combout\);

-- Location: LABCELL_X60_Y5_N12
\LessThan0~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~22_combout\ = ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( !\display_clock:loopcount[17]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( \display_clock:loopcount[17]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[17]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	combout => \LessThan0~22_combout\);

-- Location: LABCELL_X60_Y5_N24
\LessThan0~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~24_combout\ = ( \LessThan0~23_combout\ & ( \LessThan0~22_combout\ & ( (\LessThan0~20_combout\ & (\LessThan0~21_combout\ & (!\display_clock:loopcount[15]~q\ $ (!\Div0|auto_generated|divider|divider|op_5~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000100000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~20_combout\,
	datab => \ALT_INV_display_clock:loopcount[15]~q\,
	datac => \ALT_INV_LessThan0~21_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datae => \ALT_INV_LessThan0~23_combout\,
	dataf => \ALT_INV_LessThan0~22_combout\,
	combout => \LessThan0~24_combout\);

-- Location: LABCELL_X64_Y5_N45
\Div0|auto_generated|divider|divider|StageOut[75]~35\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[75]~35_combout\ = ( \Div0|auto_generated|divider|divider|op_5~13_sumout\ & ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[75]~35_combout\);

-- Location: LABCELL_X64_Y5_N33
\Div0|auto_generated|divider|divider|StageOut[67]~39\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[67]~39_combout\ = ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(60) ) ) # ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_4~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(60),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_4~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[67]~39_combout\);

-- Location: LABCELL_X66_Y5_N0
\Div0|auto_generated|divider|divider|StageOut[66]~43\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[66]~43_combout\ = ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_4~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[66]~43_combout\);

-- Location: MLABCELL_X65_Y5_N0
\Div0|auto_generated|divider|divider|op_6~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_6~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_6~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~26\);

-- Location: MLABCELL_X65_Y5_N3
\Div0|auto_generated|divider|divider|op_6~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_5~25_sumout\) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( \Div0|auto_generated|divider|divider|op_6~26\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_6~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_5~25_sumout\) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( \Div0|auto_generated|divider|divider|op_6~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001111000011110000000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datab => ALT_INV_SW_val(1),
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_6~26\,
	sumout => \Div0|auto_generated|divider|divider|op_6~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~22\);

-- Location: MLABCELL_X65_Y5_N6
\Div0|auto_generated|divider|divider|op_6~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[66]~43_combout\)) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_6~22\ ))
-- \Div0|auto_generated|divider|divider|op_6~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[66]~43_combout\)) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_6~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[66]~43_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~21_sumout\,
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_6~22\,
	sumout => \Div0|auto_generated|divider|divider|op_6~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~18\);

-- Location: MLABCELL_X65_Y5_N9
\Div0|auto_generated|divider|divider|op_6~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[67]~39_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_6~18\ ))
-- \Div0|auto_generated|divider|divider|op_6~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[67]~39_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_6~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[67]~39_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~17_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_6~18\,
	sumout => \Div0|auto_generated|divider|divider|op_6~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~14\);

-- Location: MLABCELL_X65_Y5_N12
\Div0|auto_generated|divider|divider|op_6~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[68]~36_combout\)) ) + ( !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_6~14\ ))
-- \Div0|auto_generated|divider|divider|op_6~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[68]~36_combout\)) ) + ( !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_6~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[68]~36_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~13_sumout\,
	dataf => \ALT_INV_Add0~1_combout\,
	cin => \Div0|auto_generated|divider|divider|op_6~14\,
	sumout => \Div0|auto_generated|divider|divider|op_6~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~10\);

-- Location: LABCELL_X64_Y5_N36
\Div0|auto_generated|divider|divider|StageOut[69]~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[69]~30_combout\ = ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_4~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[69]~30_combout\);

-- Location: LABCELL_X64_Y5_N48
\Div0|auto_generated|divider|divider|StageOut[69]~34\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[69]~34_combout\ = ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[62]~33_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[62]~33_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[69]~34_combout\);

-- Location: MLABCELL_X65_Y5_N15
\Div0|auto_generated|divider|divider|op_6~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_5~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[69]~34_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[69]~30_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_6~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~30_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_5~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[69]~34_combout\,
	cin => \Div0|auto_generated|divider|divider|op_6~10\,
	cout => \Div0|auto_generated|divider|divider|op_6~6_cout\);

-- Location: MLABCELL_X65_Y5_N18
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

-- Location: MLABCELL_X65_Y5_N51
\Div0|auto_generated|divider|divider|StageOut[75]~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[75]~37_combout\ = (\Div0|auto_generated|divider|divider|StageOut[68]~36_combout\ & \Div0|auto_generated|divider|divider|op_5~1_sumout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[68]~36_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[75]~37_combout\);

-- Location: LABCELL_X64_Y5_N51
\Div0|auto_generated|divider|divider|StageOut[74]~40\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[74]~40_combout\ = ( \Div0|auto_generated|divider|divider|op_5~17_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[67]~39_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_5~17_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[67]~39_combout\ & \Div0|auto_generated|divider|divider|op_5~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010111111111010101011111111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[67]~39_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~17_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[74]~40_combout\);

-- Location: MLABCELL_X65_Y5_N54
\Div0|auto_generated|divider|divider|StageOut[80]~44\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[80]~44_combout\ = ( \Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~21_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[66]~43_combout\)) ) ) # ( !\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_6~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111010101010000111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[66]~43_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_6~17_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_5~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[80]~44_combout\);

-- Location: LABCELL_X64_Y5_N42
\Div0|auto_generated|divider|divider|StageOut[72]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(72) = (\Div0|auto_generated|divider|divider|op_5~1_sumout\) # (\Div0|auto_generated|divider|divider|op_5~25_sumout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111100001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_5~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(72));

-- Location: MLABCELL_X65_Y5_N24
\Div0|auto_generated|divider|divider|op_7~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_7~30_cout\);

-- Location: MLABCELL_X65_Y5_N27
\Div0|auto_generated|divider|divider|op_7~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_7~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_7~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_7~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_7~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_7~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~22\);

-- Location: MLABCELL_X65_Y5_N30
\Div0|auto_generated|divider|divider|op_7~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & \Div0|auto_generated|divider|divider|op_6~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_7~22\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_7~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & \Div0|auto_generated|divider|divider|op_6~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_7~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~25_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_7~22\,
	sumout => \Div0|auto_generated|divider|divider|op_7~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~26\);

-- Location: MLABCELL_X65_Y5_N33
\Div0|auto_generated|divider|divider|op_7~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(72))) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_7~26\ ))
-- \Div0|auto_generated|divider|divider|op_7~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(72))) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_7~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(72),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~21_sumout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_7~26\,
	sumout => \Div0|auto_generated|divider|divider|op_7~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~18\);

-- Location: MLABCELL_X65_Y5_N36
\Div0|auto_generated|divider|divider|op_7~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[80]~44_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & \Add0~5_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_7~18\ ))
-- \Div0|auto_generated|divider|divider|op_7~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[80]~44_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & \Add0~5_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_7~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011110000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[80]~44_combout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_7~18\,
	sumout => \Div0|auto_generated|divider|divider|op_7~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~14\);

-- Location: MLABCELL_X65_Y5_N39
\Div0|auto_generated|divider|divider|op_7~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[74]~40_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_7~14\ ))
-- \Div0|auto_generated|divider|divider|op_7~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[74]~40_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_7~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[74]~40_combout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~13_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_7~14\,
	sumout => \Div0|auto_generated|divider|divider|op_7~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~10\);

-- Location: MLABCELL_X65_Y5_N42
\Div0|auto_generated|divider|divider|op_7~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_6~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[75]~37_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[75]~35_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_7~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011010100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~35_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_6~9_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[75]~37_combout\,
	cin => \Div0|auto_generated|divider|divider|op_7~10\,
	cout => \Div0|auto_generated|divider|divider|op_7~6_cout\);

-- Location: MLABCELL_X65_Y5_N45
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

-- Location: MLABCELL_X65_Y5_N48
\Div0|auto_generated|divider|divider|StageOut[81]~38\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[81]~38_combout\ = ( \Div0|auto_generated|divider|divider|op_6~13_sumout\ & ( !\Div0|auto_generated|divider|divider|op_6~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[81]~38_combout\);

-- Location: LABCELL_X64_Y5_N27
\Div0|auto_generated|divider|divider|StageOut[81]~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[81]~41_combout\ = ( \Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[74]~40_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[74]~40_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[81]~41_combout\);

-- Location: LABCELL_X64_Y6_N45
\Div0|auto_generated|divider|divider|StageOut[79]~47\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[79]~47_combout\ = ( \Div0|auto_generated|divider|divider|op_6~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(72) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_6~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(72) ) ) ) # ( \Div0|auto_generated|divider|divider|op_6~21_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_6~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(72),
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_6~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[79]~47_combout\);

-- Location: LABCELL_X66_Y5_N27
\Div0|auto_generated|divider|divider|StageOut[78]~54\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[78]~54_combout\ = ( !\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_6~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[78]~54_combout\);

-- Location: LABCELL_X64_Y7_N36
\Div0|auto_generated|divider|divider|op_8~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_8~30_cout\);

-- Location: LABCELL_X64_Y7_N39
\Div0|auto_generated|divider|divider|op_8~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~9_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_8~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_8~10\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_8~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_8~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_8~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~10\);

-- Location: LABCELL_X64_Y7_N42
\Div0|auto_generated|divider|divider|op_8~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_7~21_sumout\) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_8~10\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_8~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_7~21_sumout\) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_8~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~21_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_8~10\,
	sumout => \Div0|auto_generated|divider|divider|op_8~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~22\);

-- Location: LABCELL_X64_Y7_N45
\Div0|auto_generated|divider|divider|op_8~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_7~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[78]~54_combout\)) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_8~22\ ))
-- \Div0|auto_generated|divider|divider|op_8~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_7~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[78]~54_combout\)) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_8~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[78]~54_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~25_sumout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_8~22\,
	sumout => \Div0|auto_generated|divider|divider|op_8~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~26\);

-- Location: LABCELL_X64_Y7_N48
\Div0|auto_generated|divider|divider|op_8~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_7~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[79]~47_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_8~26\ ))
-- \Div0|auto_generated|divider|divider|op_8~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_7~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[79]~47_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_8~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[79]~47_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~17_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_8~26\,
	sumout => \Div0|auto_generated|divider|divider|op_8~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~18\);

-- Location: LABCELL_X64_Y7_N51
\Div0|auto_generated|divider|divider|op_8~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_7~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[80]~44_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_8~18\ ))
-- \Div0|auto_generated|divider|divider|op_8~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_7~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[80]~44_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_8~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000101010100000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[80]~44_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~13_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_8~18\,
	sumout => \Div0|auto_generated|divider|divider|op_8~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~14\);

-- Location: LABCELL_X64_Y7_N54
\Div0|auto_generated|divider|divider|op_8~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_7~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[81]~41_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[81]~38_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_8~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[81]~38_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[81]~41_combout\,
	cin => \Div0|auto_generated|divider|divider|op_8~14\,
	cout => \Div0|auto_generated|divider|divider|op_8~6_cout\);

-- Location: LABCELL_X64_Y7_N57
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

-- Location: LABCELL_X66_Y5_N54
\Div0|auto_generated|divider|divider|StageOut[85]~55\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[85]~55_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[78]~54_combout\ & ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|StageOut[78]~54_combout\ & 
-- ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_7~25_sumout\ ) ) ) # ( !\Div0|auto_generated|divider|divider|StageOut[78]~54_combout\ & ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_7~25_sumout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~25_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[78]~54_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[85]~55_combout\);

-- Location: MLABCELL_X65_Y7_N0
\Div0|auto_generated|divider|divider|StageOut[84]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(84) = ( \Div0|auto_generated|divider|divider|op_7~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_7~21_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_7~1_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_7~21_sumout\ & ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_7~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(84));

-- Location: LABCELL_X64_Y7_N0
\Div0|auto_generated|divider|divider|op_9~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~13_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_9~14\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_9~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~14\);

-- Location: LABCELL_X64_Y7_N3
\Div0|auto_generated|divider|divider|op_9~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~9_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_8~1_sumout\) # (\Div0|auto_generated|divider|divider|op_8~9_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_9~14\ ))
-- \Div0|auto_generated|divider|divider|op_9~10\ = CARRY(( (\Div0|auto_generated|divider|divider|op_8~1_sumout\) # (\Div0|auto_generated|divider|divider|op_8~9_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_9~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_8~9_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_9~14\,
	sumout => \Div0|auto_generated|divider|divider|op_9~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~10\);

-- Location: LABCELL_X64_Y7_N6
\Div0|auto_generated|divider|divider|op_9~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_8~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(84))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_9~10\ ))
-- \Div0|auto_generated|divider|divider|op_9~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_8~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(84))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_9~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(84),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~21_sumout\,
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_9~10\,
	sumout => \Div0|auto_generated|divider|divider|op_9~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~22\);

-- Location: LABCELL_X64_Y7_N9
\Div0|auto_generated|divider|divider|op_9~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_8~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[85]~55_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_9~22\ ))
-- \Div0|auto_generated|divider|divider|op_9~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_8~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[85]~55_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_9~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~55_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~25_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_9~22\,
	sumout => \Div0|auto_generated|divider|divider|op_9~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~26\);

-- Location: LABCELL_X64_Y7_N33
\Div0|auto_generated|divider|divider|StageOut[87]~42\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[87]~42_combout\ = (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & \Div0|auto_generated|divider|divider|op_7~13_sumout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[87]~42_combout\);

-- Location: MLABCELL_X65_Y5_N57
\Div0|auto_generated|divider|divider|StageOut[87]~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[87]~45_combout\ = ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[80]~44_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[80]~44_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[87]~45_combout\);

-- Location: LABCELL_X64_Y6_N36
\Div0|auto_generated|divider|divider|StageOut[86]~48\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[86]~48_combout\ = ( \Div0|auto_generated|divider|divider|op_7~17_sumout\ & ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[79]~47_combout\ ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_7~17_sumout\ & ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[79]~47_combout\ ) ) ) # ( \Div0|auto_generated|divider|divider|op_7~17_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_7~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[79]~47_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_7~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[86]~48_combout\);

-- Location: LABCELL_X64_Y7_N12
\Div0|auto_generated|divider|divider|op_9~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_8~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[86]~48_combout\)) ) + ( !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_9~26\ ))
-- \Div0|auto_generated|divider|divider|op_9~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_8~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[86]~48_combout\)) ) + ( !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_9~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~48_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~17_sumout\,
	dataf => \ALT_INV_Add0~1_combout\,
	cin => \Div0|auto_generated|divider|divider|op_9~26\,
	sumout => \Div0|auto_generated|divider|divider|op_9~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~18\);

-- Location: LABCELL_X64_Y7_N15
\Div0|auto_generated|divider|divider|op_9~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_8~13_sumout\)))) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[87]~45_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[87]~42_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_9~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~42_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~45_combout\,
	cin => \Div0|auto_generated|divider|divider|op_9~18\,
	cout => \Div0|auto_generated|divider|divider|op_9~6_cout\);

-- Location: LABCELL_X64_Y7_N18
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

-- Location: LABCELL_X63_Y7_N27
\Div0|auto_generated|divider|divider|StageOut[99]~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[99]~53_combout\ = ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_9~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[99]~53_combout\);

-- Location: LABCELL_X64_Y7_N30
\Div0|auto_generated|divider|divider|StageOut[92]~56\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[92]~56_combout\ = ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[85]~55_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_8~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~55_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[92]~56_combout\);

-- Location: LABCELL_X64_Y7_N24
\Div0|auto_generated|divider|divider|StageOut[98]~51\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[98]~51_combout\ = ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_8~21_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut\(84))) ) ) # ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111010101010000111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(84),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_9~21_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[98]~51_combout\);

-- Location: LABCELL_X64_Y7_N27
\Div0|auto_generated|divider|divider|StageOut[97]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[97]~5_combout\ = ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_9~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[97]~5_combout\);

-- Location: LABCELL_X63_Y7_N57
\Div0|auto_generated|divider|divider|StageOut[97]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[97]~6_combout\ = ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_8~1_sumout\) # (\Div0|auto_generated|divider|divider|op_8~9_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_8~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[97]~6_combout\);

-- Location: LABCELL_X63_Y7_N0
\Div0|auto_generated|divider|divider|op_10~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~17_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_10~18\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_10~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~18\);

-- Location: LABCELL_X63_Y7_N3
\Div0|auto_generated|divider|divider|op_10~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \Div0|auto_generated|divider|divider|op_9~13_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_10~18\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_10~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \Div0|auto_generated|divider|divider|op_9~13_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_10~18\ ))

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
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_9~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_10~18\,
	sumout => \Div0|auto_generated|divider|divider|op_10~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~14\);

-- Location: LABCELL_X63_Y7_N6
\Div0|auto_generated|divider|divider|op_10~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~9_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[97]~6_combout\) # (\Div0|auto_generated|divider|divider|StageOut[97]~5_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_10~14\ ))
-- \Div0|auto_generated|divider|divider|op_10~10\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[97]~6_combout\) # (\Div0|auto_generated|divider|divider|StageOut[97]~5_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_10~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~5_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~6_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_10~14\,
	sumout => \Div0|auto_generated|divider|divider|op_10~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~10\);

-- Location: LABCELL_X63_Y7_N9
\Div0|auto_generated|divider|divider|op_10~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~25_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[98]~51_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_10~10\ ))
-- \Div0|auto_generated|divider|divider|op_10~26\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[98]~51_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (SW_val(2) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_10~10\ ))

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
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~51_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_10~10\,
	sumout => \Div0|auto_generated|divider|divider|op_10~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~26\);

-- Location: LABCELL_X63_Y7_N12
\Div0|auto_generated|divider|divider|op_10~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~21_sumout\ = SUM(( ((\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \Div0|auto_generated|divider|divider|StageOut[92]~56_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[99]~53_combout\) ) + ( 
-- !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_10~26\ ))
-- \Div0|auto_generated|divider|divider|op_10~22\ = CARRY(( ((\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \Div0|auto_generated|divider|divider|StageOut[92]~56_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[99]~53_combout\) ) + ( 
-- !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_10~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~53_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~56_combout\,
	dataf => \ALT_INV_Add0~1_combout\,
	cin => \Div0|auto_generated|divider|divider|op_10~26\,
	sumout => \Div0|auto_generated|divider|divider|op_10~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~22\);

-- Location: LABCELL_X63_Y7_N24
\Div0|auto_generated|divider|divider|StageOut[93]~46\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[93]~46_combout\ = ( \Div0|auto_generated|divider|divider|op_8~17_sumout\ & ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~17_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[93]~46_combout\);

-- Location: LABCELL_X64_Y6_N57
\Div0|auto_generated|divider|divider|StageOut[93]~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[93]~49_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[86]~48_combout\ & ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~48_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[93]~49_combout\);

-- Location: LABCELL_X63_Y7_N15
\Div0|auto_generated|divider|divider|op_10~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_9~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_9~17_sumout\)))) # (\Div0|auto_generated|divider|divider|op_9~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[93]~49_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[93]~46_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_10~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~46_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_9~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~49_combout\,
	cin => \Div0|auto_generated|divider|divider|op_10~22\,
	cout => \Div0|auto_generated|divider|divider|op_10~6_cout\);

-- Location: LABCELL_X63_Y7_N18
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

-- Location: MLABCELL_X65_Y7_N54
\Div0|auto_generated|divider|divider|StageOut[99]~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[99]~57_combout\ = ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[92]~56_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~56_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[99]~57_combout\);

-- Location: LABCELL_X63_Y7_N54
\Div0|auto_generated|divider|divider|StageOut[104]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[104]~7_combout\ = ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[97]~6_combout\) # (\Div0|auto_generated|divider|divider|StageOut[97]~5_combout\) ) ) 
-- # ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_10~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_10~9_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~5_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~6_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[104]~7_combout\);

-- Location: MLABCELL_X65_Y7_N9
\Div0|auto_generated|divider|divider|StageOut[96]~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[96]~10_combout\ = ( \Div0|auto_generated|divider|divider|op_9~13_sumout\ & ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_9~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[96]~10_combout\);

-- Location: LABCELL_X63_Y7_N30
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

-- Location: LABCELL_X63_Y7_N33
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

-- Location: LABCELL_X63_Y7_N36
\Div0|auto_generated|divider|divider|op_11~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & \Div0|auto_generated|divider|divider|op_10~17_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_11~22\ ))
-- \Div0|auto_generated|divider|divider|op_11~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & \Div0|auto_generated|divider|divider|op_10~17_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_11~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~17_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_11~22\,
	sumout => \Div0|auto_generated|divider|divider|op_11~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~18\);

-- Location: LABCELL_X63_Y7_N39
\Div0|auto_generated|divider|divider|op_11~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[96]~10_combout\)) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_11~18\ ))
-- \Div0|auto_generated|divider|divider|op_11~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[96]~10_combout\)) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_11~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datab => ALT_INV_SW_val(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[96]~10_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~13_sumout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_11~18\,
	sumout => \Div0|auto_generated|divider|divider|op_11~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~14\);

-- Location: LABCELL_X63_Y7_N42
\Div0|auto_generated|divider|divider|op_11~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[104]~7_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & \Add0~5_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_11~14\ ))
-- \Div0|auto_generated|divider|divider|op_11~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[104]~7_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & \Add0~5_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_11~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011110000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~7_combout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_11~14\,
	sumout => \Div0|auto_generated|divider|divider|op_11~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~10\);

-- Location: LABCELL_X63_Y7_N45
\Div0|auto_generated|divider|divider|op_11~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[98]~51_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_11~10\ ))
-- \Div0|auto_generated|divider|divider|op_11~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[98]~51_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_11~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~51_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~25_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_11~10\,
	sumout => \Div0|auto_generated|divider|divider|op_11~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~26\);

-- Location: LABCELL_X63_Y7_N48
\Div0|auto_generated|divider|divider|op_11~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_10~21_sumout\)))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[99]~57_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[99]~53_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_11~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011010100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~53_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_10~21_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[99]~57_combout\,
	cin => \Div0|auto_generated|divider|divider|op_11~26\,
	cout => \Div0|auto_generated|divider|divider|op_11~6_cout\);

-- Location: LABCELL_X63_Y7_N51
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

-- Location: LABCELL_X62_Y7_N15
\Div0|auto_generated|divider|divider|StageOut[105]~50\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[105]~50_combout\ = ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_10~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[105]~50_combout\);

-- Location: MLABCELL_X65_Y7_N12
\Div0|auto_generated|divider|divider|StageOut[105]~52\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[105]~52_combout\ = ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[98]~51_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~51_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[105]~52_combout\);

-- Location: LABCELL_X62_Y7_N57
\Div0|auto_generated|divider|divider|StageOut[103]~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[103]~11_combout\ = ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[96]~10_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_10~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[96]~10_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[103]~11_combout\);

-- Location: LABCELL_X62_Y7_N27
\Div0|auto_generated|divider|divider|StageOut[102]~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[102]~14_combout\ = ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_10~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_10~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[102]~14_combout\);

-- Location: LABCELL_X62_Y7_N30
\Div0|auto_generated|divider|divider|op_12~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_12~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_12~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~26\);

-- Location: LABCELL_X62_Y7_N33
\Div0|auto_generated|divider|divider|op_12~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~21_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_11~21_sumout\) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_12~26\ ))
-- \Div0|auto_generated|divider|divider|op_12~22\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_11~21_sumout\) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_12~26\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100000000000000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_11~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_12~26\,
	sumout => \Div0|auto_generated|divider|divider|op_12~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~22\);

-- Location: LABCELL_X62_Y7_N36
\Div0|auto_generated|divider|divider|op_12~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[102]~14_combout\)) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~22\ ))
-- \Div0|auto_generated|divider|divider|op_12~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[102]~14_combout\)) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[102]~14_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~17_sumout\,
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~22\,
	sumout => \Div0|auto_generated|divider|divider|op_12~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~18\);

-- Location: LABCELL_X62_Y7_N39
\Div0|auto_generated|divider|divider|op_12~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[103]~11_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_12~18\ ))
-- \Div0|auto_generated|divider|divider|op_12~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[103]~11_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_12~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[103]~11_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~13_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~18\,
	sumout => \Div0|auto_generated|divider|divider|op_12~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~14\);

-- Location: LABCELL_X62_Y7_N42
\Div0|auto_generated|divider|divider|op_12~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[104]~7_combout\)) ) + ( !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~14\ ))
-- \Div0|auto_generated|divider|divider|op_12~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[104]~7_combout\)) ) + ( !\Add0~1_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~7_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~9_sumout\,
	dataf => \ALT_INV_Add0~1_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~14\,
	sumout => \Div0|auto_generated|divider|divider|op_12~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~10\);

-- Location: LABCELL_X62_Y7_N45
\Div0|auto_generated|divider|divider|op_12~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_11~25_sumout\)))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[105]~52_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[105]~50_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_12~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~50_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~52_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~10\,
	cout => \Div0|auto_generated|divider|divider|op_12~6_cout\);

-- Location: LABCELL_X62_Y7_N48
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

-- Location: FF_X59_Y6_N26
\display_clock:loopcount[8]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~53_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[8]~DUPLICATE_q\);

-- Location: LABCELL_X64_Y6_N48
\LessThan0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~17_combout\ = ( \display_clock:loopcount[12]~q\ & ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (!\display_clock:loopcount[14]~q\ & !\Div0|auto_generated|divider|divider|op_6~1_sumout\) ) ) ) # ( !\display_clock:loopcount[12]~q\ & ( 
-- \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (!\display_clock:loopcount[14]~q\ & ((!\Div0|auto_generated|divider|divider|op_6~1_sumout\) # ((!\display_clock:loopcount[13]~q\ & !\Div0|auto_generated|divider|divider|op_8~1_sumout\)))) # 
-- (\display_clock:loopcount[14]~q\ & (!\display_clock:loopcount[13]~q\ & (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & !\Div0|auto_generated|divider|divider|op_8~1_sumout\))) ) ) ) # ( \display_clock:loopcount[12]~q\ & ( 
-- !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (!\display_clock:loopcount[14]~q\ & ((!\display_clock:loopcount[13]~q\) # (!\Div0|auto_generated|divider|divider|op_6~1_sumout\))) # (\display_clock:loopcount[14]~q\ & 
-- (!\display_clock:loopcount[13]~q\ & !\Div0|auto_generated|divider|divider|op_6~1_sumout\)) ) ) ) # ( !\display_clock:loopcount[12]~q\ & ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (!\display_clock:loopcount[14]~q\ & 
-- ((!\display_clock:loopcount[13]~q\) # ((!\Div0|auto_generated|divider|divider|op_6~1_sumout\) # (!\Div0|auto_generated|divider|divider|op_8~1_sumout\)))) # (\display_clock:loopcount[14]~q\ & (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & 
-- ((!\display_clock:loopcount[13]~q\) # (!\Div0|auto_generated|divider|divider|op_8~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101011101000111010001110100011101000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[14]~q\,
	datab => \ALT_INV_display_clock:loopcount[13]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[12]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \LessThan0~17_combout\);

-- Location: FF_X59_Y5_N4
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[11]~DUPLICATE_q\);

-- Location: LABCELL_X64_Y6_N18
\LessThan0~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~11_combout\ = ( \display_clock:loopcount[12]~q\ & ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (!\display_clock:loopcount[13]~q\ & (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & (!\display_clock:loopcount[14]~q\ $ 
-- (!\Div0|auto_generated|divider|divider|op_6~1_sumout\)))) ) ) ) # ( !\display_clock:loopcount[12]~q\ & ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (!\display_clock:loopcount[13]~q\ & (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & 
-- (!\display_clock:loopcount[14]~q\ $ (!\Div0|auto_generated|divider|divider|op_6~1_sumout\)))) ) ) ) # ( \display_clock:loopcount[12]~q\ & ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (\display_clock:loopcount[13]~q\ & 
-- (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & (!\display_clock:loopcount[14]~q\ $ (!\Div0|auto_generated|divider|divider|op_6~1_sumout\)))) ) ) ) # ( !\display_clock:loopcount[12]~q\ & ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( 
-- (\display_clock:loopcount[13]~q\ & (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & (!\display_clock:loopcount[14]~q\ $ (!\Div0|auto_generated|divider|divider|op_6~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010010000100100000000000000000010010000100100000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[14]~q\,
	datab => \ALT_INV_display_clock:loopcount[13]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[12]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \LessThan0~11_combout\);

-- Location: LABCELL_X63_Y6_N57
\LessThan0~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~18_combout\ = ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \LessThan0~11_combout\ & ( (!\LessThan0~17_combout\ & ((\display_clock:loopcount[11]~DUPLICATE_q\) # (\Div0|auto_generated|divider|divider|op_9~1_sumout\))) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \LessThan0~11_combout\ & ( (!\LessThan0~17_combout\ & ((!\display_clock:loopcount[10]~q\ & (\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \display_clock:loopcount[11]~DUPLICATE_q\)) # 
-- (\display_clock:loopcount[10]~q\ & ((\display_clock:loopcount[11]~DUPLICATE_q\) # (\Div0|auto_generated|divider|divider|op_9~1_sumout\))))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( !\LessThan0~11_combout\ & ( 
-- !\LessThan0~17_combout\ ) ) ) # ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( !\LessThan0~11_combout\ & ( !\LessThan0~17_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110000000100010011000000110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[10]~q\,
	datab => \ALT_INV_LessThan0~17_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	datad => \ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	dataf => \ALT_INV_LessThan0~11_combout\,
	combout => \LessThan0~18_combout\);

-- Location: LABCELL_X64_Y6_N9
\LessThan0~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~12_combout\ = ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( !\display_clock:loopcount[11]~DUPLICATE_q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \display_clock:loopcount[11]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010110101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[11]~DUPLICATE_q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \LessThan0~12_combout\);

-- Location: LABCELL_X63_Y6_N24
\LessThan0~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~16_combout\ = ( \LessThan0~12_combout\ & ( \LessThan0~11_combout\ & ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ $ (!\display_clock:loopcount[10]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101101001011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datac => \ALT_INV_display_clock:loopcount[10]~q\,
	datae => \ALT_INV_LessThan0~12_combout\,
	dataf => \ALT_INV_LessThan0~11_combout\,
	combout => \LessThan0~16_combout\);

-- Location: LABCELL_X63_Y6_N39
\LessThan0~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~19_combout\ = ( \LessThan0~18_combout\ & ( \LessThan0~16_combout\ & ( (!\display_clock:loopcount[9]~q\ & (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\display_clock:loopcount[8]~DUPLICATE_q\) # 
-- (\Div0|auto_generated|divider|divider|op_12~1_sumout\)))) # (\display_clock:loopcount[9]~q\ & (((\Div0|auto_generated|divider|divider|op_11~1_sumout\) # (\display_clock:loopcount[8]~DUPLICATE_q\)) # (\Div0|auto_generated|divider|divider|op_12~1_sumout\))) 
-- ) ) ) # ( \LessThan0~18_combout\ & ( !\LessThan0~16_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000001010101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[9]~q\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	datac => \ALT_INV_display_clock:loopcount[8]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datae => \ALT_INV_LessThan0~18_combout\,
	dataf => \ALT_INV_LessThan0~16_combout\,
	combout => \LessThan0~19_combout\);

-- Location: LABCELL_X60_Y5_N54
\LessThan0~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~26_combout\ = ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( (\LessThan0~21_combout\ & (!\display_clock:loopcount[17]~q\ & \LessThan0~20_combout\)) ) ) # ( !\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( 
-- (\LessThan0~21_combout\ & (\display_clock:loopcount[17]~q\ & \LessThan0~20_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000001100000000001100000000000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_LessThan0~21_combout\,
	datac => \ALT_INV_display_clock:loopcount[17]~q\,
	datad => \ALT_INV_LessThan0~20_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	combout => \LessThan0~26_combout\);

-- Location: LABCELL_X57_Y5_N12
\LessThan0~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~27_combout\ = ( \Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (!\display_clock:loopcount[21]~DUPLICATE_q\ & (!\display_clock:loopcount[19]~q\ & 
-- (!\display_clock:loopcount[20]~q\ & !\Div0|auto_generated|divider|divider|op_27~1_sumout\))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( 
-- (!\display_clock:loopcount[21]~DUPLICATE_q\ & ((!\display_clock:loopcount[20]~q\) # ((!\display_clock:loopcount[19]~q\ & !\Div0|auto_generated|divider|divider|op_27~1_sumout\)))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (!\display_clock:loopcount[21]~DUPLICATE_q\) # ((!\display_clock:loopcount[19]~q\ & (!\display_clock:loopcount[20]~q\ & !\Div0|auto_generated|divider|divider|op_27~1_sumout\))) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_26~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (!\display_clock:loopcount[21]~DUPLICATE_q\) # ((!\display_clock:loopcount[20]~q\) # ((!\display_clock:loopcount[19]~q\ & 
-- !\Div0|auto_generated|divider|divider|op_27~1_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111011111010111010101010101010101000101000001000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[21]~DUPLICATE_q\,
	datab => \ALT_INV_display_clock:loopcount[19]~q\,
	datac => \ALT_INV_display_clock:loopcount[20]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_27~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_26~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \LessThan0~27_combout\);

-- Location: LABCELL_X60_Y5_N0
\LessThan0~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~28_combout\ = ( \LessThan0~20_combout\ & ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( (!\LessThan0~27_combout\ & ((\Div0|auto_generated|divider|divider|op_28~1_sumout\) # (\display_clock:loopcount[18]~DUPLICATE_q\))) ) ) ) # ( 
-- !\LessThan0~20_combout\ & ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( !\LessThan0~27_combout\ ) ) ) # ( \LessThan0~20_combout\ & ( !\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( (!\LessThan0~27_combout\ & 
-- ((!\display_clock:loopcount[17]~q\ & (\display_clock:loopcount[18]~DUPLICATE_q\ & \Div0|auto_generated|divider|divider|op_28~1_sumout\)) # (\display_clock:loopcount[17]~q\ & ((\Div0|auto_generated|divider|divider|op_28~1_sumout\) # 
-- (\display_clock:loopcount[18]~DUPLICATE_q\))))) ) ) ) # ( !\LessThan0~20_combout\ & ( !\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( !\LessThan0~27_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000000100000111000011110000111100000011000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[17]~q\,
	datab => \ALT_INV_display_clock:loopcount[18]~DUPLICATE_q\,
	datac => \ALT_INV_LessThan0~27_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_28~1_sumout\,
	datae => \ALT_INV_LessThan0~20_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	combout => \LessThan0~28_combout\);

-- Location: LABCELL_X57_Y5_N6
\LessThan0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~29_combout\ = ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \LessThan0~28_combout\ ) ) ) # ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( (\LessThan0~28_combout\ & (((!\LessThan0~26_combout\) # (\display_clock:loopcount[16]~q\)) # (\display_clock:loopcount[15]~q\))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( (\LessThan0~28_combout\ & ((!\LessThan0~26_combout\) # (\display_clock:loopcount[16]~q\))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( (\LessThan0~28_combout\ & ((!\LessThan0~26_combout\) # ((\display_clock:loopcount[15]~q\ & \display_clock:loopcount[16]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001101000000001100111100000000110111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[15]~q\,
	datab => \ALT_INV_LessThan0~26_combout\,
	datac => \ALT_INV_display_clock:loopcount[16]~q\,
	datad => \ALT_INV_LessThan0~28_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \LessThan0~29_combout\);

-- Location: MLABCELL_X59_Y5_N42
\Add1~105\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~105_sumout\ = SUM(( \display_clock:loopcount[24]~q\ ) + ( GND ) + ( \Add1~114\ ))
-- \Add1~106\ = CARRY(( \display_clock:loopcount[24]~q\ ) + ( GND ) + ( \Add1~114\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[24]~q\,
	cin => \Add1~114\,
	sumout => \Add1~105_sumout\,
	cout => \Add1~106\);

-- Location: MLABCELL_X59_Y5_N45
\Add1~101\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~101_sumout\ = SUM(( \display_clock:loopcount[25]~q\ ) + ( GND ) + ( \Add1~106\ ))
-- \Add1~102\ = CARRY(( \display_clock:loopcount[25]~q\ ) + ( GND ) + ( \Add1~106\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[25]~q\,
	cin => \Add1~106\,
	sumout => \Add1~101_sumout\,
	cout => \Add1~102\);

-- Location: FF_X59_Y6_N56
\display_clock:loopcount[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~101_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[25]~q\);

-- Location: LABCELL_X63_Y3_N57
\LessThan0~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~31_combout\ = ( \display_clock:loopcount[25]~q\ & ( (!\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & !\Div0|auto_generated|divider|divider|sel\(2)) ) ) # ( !\display_clock:loopcount[25]~q\ & ( 
-- (\Div0|auto_generated|divider|divider|sel\(2)) # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111111111010101011111111110101010000000001010101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	dataf => \ALT_INV_display_clock:loopcount[25]~q\,
	combout => \LessThan0~31_combout\);

-- Location: LABCELL_X63_Y3_N27
\LessThan0~32\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~32_combout\ = !\display_clock:loopcount[24]~q\ $ (!\Div0|auto_generated|divider|divider|selnose\(87))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101101001011010010110100101101001011010010110100101101001011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[24]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(87),
	combout => \LessThan0~32_combout\);

-- Location: LABCELL_X60_Y3_N12
\LessThan0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~33_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( !\display_clock:loopcount[23]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \display_clock:loopcount[23]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001111001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[23]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \LessThan0~33_combout\);

-- Location: MLABCELL_X59_Y5_N48
\Add1~97\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~97_sumout\ = SUM(( \display_clock:loopcount[26]~q\ ) + ( GND ) + ( \Add1~102\ ))
-- \Add1~98\ = CARRY(( \display_clock:loopcount[26]~q\ ) + ( GND ) + ( \Add1~102\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[26]~q\,
	cin => \Add1~102\,
	sumout => \Add1~97_sumout\,
	cout => \Add1~98\);

-- Location: FF_X59_Y5_N49
\display_clock:loopcount[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~97_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[26]~q\);

-- Location: MLABCELL_X59_Y5_N51
\Add1~93\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~93_sumout\ = SUM(( \display_clock:loopcount[27]~q\ ) + ( GND ) + ( \Add1~98\ ))
-- \Add1~94\ = CARRY(( \display_clock:loopcount[27]~q\ ) + ( GND ) + ( \Add1~98\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[27]~q\,
	cin => \Add1~98\,
	sumout => \Add1~93_sumout\,
	cout => \Add1~94\);

-- Location: FF_X59_Y5_N53
\display_clock:loopcount[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~93_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[27]~q\);

-- Location: MLABCELL_X59_Y5_N54
\Add1~89\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~89_sumout\ = SUM(( \display_clock:loopcount[28]~q\ ) + ( GND ) + ( \Add1~94\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[28]~q\,
	cin => \Add1~94\,
	sumout => \Add1~89_sumout\);

-- Location: FF_X59_Y6_N38
\display_clock:loopcount[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~89_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[28]~q\);

-- Location: FF_X59_Y5_N52
\display_clock:loopcount[27]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~93_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[27]~DUPLICATE_q\);

-- Location: LABCELL_X63_Y3_N6
\LessThan0~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~30_combout\ = ( !\display_clock:loopcount[27]~DUPLICATE_q\ & ( \Add0~0_combout\ & ( (!\display_clock:loopcount[28]~q\ & (!\display_clock:loopcount[26]~q\ $ (((!\Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\ & 
-- \Div0|auto_generated|divider|divider|sel[0]~0_combout\))))) ) ) ) # ( \display_clock:loopcount[27]~DUPLICATE_q\ & ( !\Add0~0_combout\ & ( (!\display_clock:loopcount[28]~q\ & (\Div0|auto_generated|divider|divider|sel[0]~0_combout\ & 
-- (!\Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\ $ (!\display_clock:loopcount[26]~q\)))) ) ) ) # ( !\display_clock:loopcount[27]~DUPLICATE_q\ & ( !\Add0~0_combout\ & ( (!\display_clock:loopcount[28]~q\ & 
-- (!\Div0|auto_generated|divider|divider|sel[0]~0_combout\ & !\display_clock:loopcount[26]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000000001000000100011000100000010000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[2]~1_sumout\,
	datab => \ALT_INV_display_clock:loopcount[28]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_sel[0]~0_combout\,
	datad => \ALT_INV_display_clock:loopcount[26]~q\,
	datae => \ALT_INV_display_clock:loopcount[27]~DUPLICATE_q\,
	dataf => \ALT_INV_Add0~0_combout\,
	combout => \LessThan0~30_combout\);

-- Location: LABCELL_X63_Y3_N48
\LessThan0~34\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~34_combout\ = ( \LessThan0~33_combout\ & ( \LessThan0~30_combout\ & ( (\LessThan0~31_combout\ & (\LessThan0~32_combout\ & (!\display_clock:loopcount[22]~q\ $ (!\Div0|auto_generated|divider|divider|op_24~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000100000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[22]~q\,
	datab => \ALT_INV_LessThan0~31_combout\,
	datac => \ALT_INV_LessThan0~32_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datae => \ALT_INV_LessThan0~33_combout\,
	dataf => \ALT_INV_LessThan0~30_combout\,
	combout => \LessThan0~34_combout\);

-- Location: MLABCELL_X65_Y7_N33
\Div0|auto_generated|divider|divider|StageOut[111]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[111]~4_combout\ = ( !\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_11~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_11~9_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[111]~4_combout\);

-- Location: MLABCELL_X65_Y7_N24
\Div0|auto_generated|divider|divider|StageOut[111]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[111]~8_combout\ = ( \Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[104]~7_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~7_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[111]~8_combout\);

-- Location: LABCELL_X62_Y7_N18
\Div0|auto_generated|divider|divider|StageOut[110]~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[110]~12_combout\ = ( \Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[103]~11_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_11~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[103]~11_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[110]~12_combout\);

-- Location: LABCELL_X62_Y7_N54
\Div0|auto_generated|divider|divider|StageOut[116]~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[116]~15_combout\ = ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~17_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[102]~14_combout\)) ) ) # ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100110101001101010011010100110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[102]~14_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_11~17_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_12~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[116]~15_combout\);

-- Location: MLABCELL_X65_Y7_N36
\Div0|auto_generated|divider|divider|StageOut[108]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(108) = ( \Div0|auto_generated|divider|divider|op_11~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_11~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111111111111111111100001111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~21_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(108));

-- Location: LABCELL_X61_Y7_N0
\Div0|auto_generated|divider|divider|op_14~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~30_cout\ = CARRY(( VCC ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_14~30_cout\);

-- Location: LABCELL_X61_Y7_N3
\Div0|auto_generated|divider|divider|op_14~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_14~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_14~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_14~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_14~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_14~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~26\);

-- Location: LABCELL_X61_Y7_N6
\Div0|auto_generated|divider|divider|op_14~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~21_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & \Div0|auto_generated|divider|divider|op_12~25_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_14~26\ ))
-- \Div0|auto_generated|divider|divider|op_14~22\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & \Div0|auto_generated|divider|divider|op_12~25_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_14~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110011001100000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_14~26\,
	sumout => \Div0|auto_generated|divider|divider|op_14~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~22\);

-- Location: LABCELL_X61_Y7_N9
\Div0|auto_generated|divider|divider|op_14~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_12~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_12~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(108))) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_14~22\ ))
-- \Div0|auto_generated|divider|divider|op_14~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_12~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_12~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(108))) ) + ( !SW_val(2) $ (\Add0~5_combout\) ) + ( \Div0|auto_generated|divider|divider|op_14~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(108),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_12~21_sumout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_14~22\,
	sumout => \Div0|auto_generated|divider|divider|op_14~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~18\);

-- Location: LABCELL_X61_Y7_N12
\Div0|auto_generated|divider|divider|op_14~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[116]~15_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & \Add0~5_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_14~18\ ))
-- \Div0|auto_generated|divider|divider|op_14~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[116]~15_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & \Add0~5_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_14~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011110000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[116]~15_combout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_14~18\,
	sumout => \Div0|auto_generated|divider|divider|op_14~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~14\);

-- Location: LABCELL_X61_Y7_N15
\Div0|auto_generated|divider|divider|op_14~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_12~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_12~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[110]~12_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_14~14\ ))
-- \Div0|auto_generated|divider|divider|op_14~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_12~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_12~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[110]~12_combout\)) ) + ( (!SW_val(3)) # (!\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_14~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[110]~12_combout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_12~13_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_14~14\,
	sumout => \Div0|auto_generated|divider|divider|op_14~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~10\);

-- Location: LABCELL_X61_Y7_N18
\Div0|auto_generated|divider|divider|op_14~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~6_cout\ = CARRY(( VCC ) + ( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & (\Div0|auto_generated|divider|divider|op_12~9_sumout\)) # (\Div0|auto_generated|divider|divider|op_12~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[111]~8_combout\) # (\Div0|auto_generated|divider|divider|StageOut[111]~4_combout\)))) ) + ( \Div0|auto_generated|divider|divider|op_14~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101011001010000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_12~9_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[111]~4_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[111]~8_combout\,
	cin => \Div0|auto_generated|divider|divider|op_14~10\,
	cout => \Div0|auto_generated|divider|divider|op_14~6_cout\);

-- Location: LABCELL_X61_Y7_N21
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

-- Location: LABCELL_X62_Y7_N9
\Div0|auto_generated|divider|divider|StageOut[114]~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[114]~19_combout\ = ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[114]~19_combout\);

-- Location: LABCELL_X61_Y7_N30
\Div0|auto_generated|divider|divider|op_15~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_15~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_15~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~22\);

-- Location: LABCELL_X61_Y7_N33
\Div0|auto_generated|divider|divider|op_15~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~25_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_14~25_sumout\) # (\Div0|auto_generated|divider|divider|op_14~1_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_15~22\ ))
-- \Div0|auto_generated|divider|divider|op_15~26\ = CARRY(( (\Div0|auto_generated|divider|divider|op_14~25_sumout\) # (\Div0|auto_generated|divider|divider|op_14~1_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( \Div0|auto_generated|divider|divider|op_15~22\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000011001100110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_15~22\,
	sumout => \Div0|auto_generated|divider|divider|op_15~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~26\);

-- Location: LABCELL_X61_Y7_N36
\Div0|auto_generated|divider|divider|op_15~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~17_sumout\ = SUM(( !\Add0~2_combout\ ) + ( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_14~21_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[114]~19_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_15~26\ ))
-- \Div0|auto_generated|divider|divider|op_15~18\ = CARRY(( !\Add0~2_combout\ ) + ( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_14~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[114]~19_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_15~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[114]~19_combout\,
	datad => \ALT_INV_Add0~2_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_15~26\,
	sumout => \Div0|auto_generated|divider|divider|op_15~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~18\);

-- Location: LABCELL_X62_Y7_N24
\Div0|auto_generated|divider|divider|StageOut[117]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[117]~9_combout\ = ( \Div0|auto_generated|divider|divider|op_12~13_sumout\ & ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[117]~9_combout\);

-- Location: LABCELL_X62_Y7_N0
\Div0|auto_generated|divider|divider|StageOut[117]~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[117]~13_combout\ = ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[110]~12_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[110]~12_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[117]~13_combout\);

-- Location: LABCELL_X62_Y7_N12
\Div0|auto_generated|divider|divider|StageOut[115]~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[115]~17_combout\ = ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(108) ) ) # ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_12~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(108),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[115]~17_combout\);

-- Location: LABCELL_X61_Y7_N39
\Div0|auto_generated|divider|divider|op_15~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_14~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[115]~17_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_15~18\ ))
-- \Div0|auto_generated|divider|divider|op_15~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_14~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[115]~17_combout\)) ) + ( !SW_val(3) $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_15~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~17_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~17_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_15~18\,
	sumout => \Div0|auto_generated|divider|divider|op_15~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~14\);

-- Location: LABCELL_X61_Y7_N42
\Div0|auto_generated|divider|divider|op_15~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~9_sumout\ = SUM(( !\Add0~1_combout\ ) + ( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_14~13_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[116]~15_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_15~14\ ))
-- \Div0|auto_generated|divider|divider|op_15~10\ = CARRY(( !\Add0~1_combout\ ) + ( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_14~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[116]~15_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_15~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[116]~15_combout\,
	datad => \ALT_INV_Add0~1_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_15~14\,
	sumout => \Div0|auto_generated|divider|divider|op_15~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~10\);

-- Location: LABCELL_X61_Y7_N45
\Div0|auto_generated|divider|divider|op_15~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_14~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[117]~13_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[117]~9_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_15~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~9_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_14~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~13_combout\,
	cin => \Div0|auto_generated|divider|divider|op_15~10\,
	cout => \Div0|auto_generated|divider|divider|op_15~6_cout\);

-- Location: LABCELL_X61_Y7_N48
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

-- Location: LABCELL_X61_Y7_N24
\Div0|auto_generated|divider|divider|StageOut[128]~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[128]~20_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & (\Div0|auto_generated|divider|divider|op_14~21_sumout\)) # 
-- (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ((\Div0|auto_generated|divider|divider|StageOut[114]~19_combout\))) ) ) # ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_15~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100100111001001110010011100100111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_14~21_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[114]~19_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_15~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[128]~20_combout\);

-- Location: LABCELL_X61_Y7_N27
\Div0|auto_generated|divider|divider|StageOut[127]~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[127]~26_combout\ = ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_15~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[127]~26_combout\);

-- Location: LABCELL_X61_Y7_N54
\Div0|auto_generated|divider|divider|StageOut[127]~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[127]~27_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_14~1_sumout\) # (\Div0|auto_generated|divider|divider|op_14~25_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_14~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[127]~27_combout\);

-- Location: LABCELL_X60_Y7_N0
\Div0|auto_generated|divider|divider|op_16~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~9_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_16~10\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_16~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~10\);

-- Location: LABCELL_X60_Y7_N3
\Div0|auto_generated|divider|divider|op_16~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~21_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_15~1_sumout\ & \Div0|auto_generated|divider|divider|op_15~21_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_16~10\ ))
-- \Div0|auto_generated|divider|divider|op_16~22\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_15~1_sumout\ & \Div0|auto_generated|divider|divider|op_15~21_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_16~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000111100000000000000001010101001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_16~10\,
	sumout => \Div0|auto_generated|divider|divider|op_16~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~22\);

-- Location: LABCELL_X60_Y7_N6
\Div0|auto_generated|divider|divider|op_16~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~25_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[127]~27_combout\) # (\Div0|auto_generated|divider|divider|StageOut[127]~26_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_16~22\ ))
-- \Div0|auto_generated|divider|divider|op_16~26\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[127]~27_combout\) # (\Div0|auto_generated|divider|divider|StageOut[127]~26_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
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
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~26_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~27_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_16~22\,
	sumout => \Div0|auto_generated|divider|divider|op_16~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~26\);

-- Location: LABCELL_X60_Y7_N9
\Div0|auto_generated|divider|divider|op_16~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~17_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[128]~20_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_16~26\ ))
-- \Div0|auto_generated|divider|divider|op_16~18\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[128]~20_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_16~26\ ))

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
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[128]~20_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_16~26\,
	sumout => \Div0|auto_generated|divider|divider|op_16~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~18\);

-- Location: LABCELL_X62_Y7_N21
\Div0|auto_generated|divider|divider|StageOut[123]~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[123]~16_combout\ = ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[116]~15_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_14~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[116]~15_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[123]~16_combout\);

-- Location: LABCELL_X61_Y7_N57
\Div0|auto_generated|divider|divider|StageOut[129]~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[129]~18_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_14~17_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[115]~17_combout\)) ) ) # ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_15~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100110011010101010011001101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~17_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_14~17_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_15~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[129]~18_combout\);

-- Location: LABCELL_X60_Y7_N12
\Div0|auto_generated|divider|divider|op_16~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[129]~18_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_16~18\ ))
-- \Div0|auto_generated|divider|divider|op_16~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[129]~18_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_16~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[129]~18_combout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_16~18\,
	sumout => \Div0|auto_generated|divider|divider|op_16~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~14\);

-- Location: LABCELL_X60_Y7_N15
\Div0|auto_generated|divider|divider|op_16~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_15~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_15~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[123]~16_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_16~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[123]~16_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_15~9_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_16~14\,
	cout => \Div0|auto_generated|divider|divider|op_16~6_cout\);

-- Location: LABCELL_X60_Y7_N18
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

-- Location: LABCELL_X60_Y7_N24
\Div0|auto_generated|divider|divider|StageOut[135]~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[135]~21_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[128]~20_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_16~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_16~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[128]~20_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[135]~21_combout\);

-- Location: LABCELL_X60_Y7_N27
\Div0|auto_generated|divider|divider|StageOut[134]~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[134]~28_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[127]~26_combout\) # (\Div0|auto_generated|divider|divider|StageOut[127]~27_combout\) 
-- ) ) # ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_16~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111101010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~27_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~26_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[134]~28_combout\);

-- Location: MLABCELL_X59_Y7_N30
\Div0|auto_generated|divider|divider|StageOut[133]~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[133]~22_combout\ = ( \Div0|auto_generated|divider|divider|op_16~21_sumout\ & ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_16~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[133]~22_combout\);

-- Location: LABCELL_X60_Y7_N54
\Div0|auto_generated|divider|divider|StageOut[133]~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[133]~23_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_15~21_sumout\ & !\Div0|auto_generated|divider|divider|op_15~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_15~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[133]~23_combout\);

-- Location: LABCELL_X60_Y7_N30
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

-- Location: LABCELL_X60_Y7_N33
\Div0|auto_generated|divider|divider|op_17~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & \Div0|auto_generated|divider|divider|op_16~9_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( \Div0|auto_generated|divider|divider|op_17~26\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_17~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & \Div0|auto_generated|divider|divider|op_16~9_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( \Div0|auto_generated|divider|divider|op_17~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000011001100110011000000000000000000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_16~9_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_17~26\,
	sumout => \Div0|auto_generated|divider|divider|op_17~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~10\);

-- Location: LABCELL_X60_Y7_N36
\Div0|auto_generated|divider|divider|op_17~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[133]~23_combout\) # (\Div0|auto_generated|divider|divider|StageOut[133]~22_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_17~10\ ))
-- \Div0|auto_generated|divider|divider|op_17~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[133]~23_combout\) # (\Div0|auto_generated|divider|divider|StageOut[133]~22_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_17~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~22_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~23_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_17~10\,
	sumout => \Div0|auto_generated|divider|divider|op_17~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~18\);

-- Location: LABCELL_X60_Y7_N39
\Div0|auto_generated|divider|divider|op_17~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~21_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[134]~28_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_17~18\ ))
-- \Div0|auto_generated|divider|divider|op_17~22\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[134]~28_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_17~18\ ))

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
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~28_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_17~18\,
	sumout => \Div0|auto_generated|divider|divider|op_17~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~22\);

-- Location: LABCELL_X60_Y7_N42
\Div0|auto_generated|divider|divider|op_17~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~13_sumout\ = SUM(( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|StageOut[135]~21_combout\ ) + ( \Div0|auto_generated|divider|divider|op_17~22\ ))
-- \Div0|auto_generated|divider|divider|op_17~14\ = CARRY(( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|StageOut[135]~21_combout\ ) + ( \Div0|auto_generated|divider|divider|op_17~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000001111111111111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \ALT_INV_Add0~5_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[135]~21_combout\,
	cin => \Div0|auto_generated|divider|divider|op_17~22\,
	sumout => \Div0|auto_generated|divider|divider|op_17~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~14\);

-- Location: LABCELL_X60_Y7_N45
\Div0|auto_generated|divider|divider|op_17~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~6_cout\ = CARRY(( VCC ) + ( (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_16~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_16~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[129]~18_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_17~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[129]~18_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_17~14\,
	cout => \Div0|auto_generated|divider|divider|op_17~6_cout\);

-- Location: LABCELL_X60_Y7_N48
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

-- Location: LABCELL_X60_Y7_N57
\Div0|auto_generated|divider|divider|StageOut[141]~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[141]~29_combout\ = ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[134]~28_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_17~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_17~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~28_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[141]~29_combout\);

-- Location: LABCELL_X62_Y7_N3
\Div0|auto_generated|divider|divider|StageOut[140]~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[140]~24_combout\ = ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[133]~23_combout\) # (\Div0|auto_generated|divider|divider|StageOut[133]~22_combout\) 
-- ) ) # ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_17~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~22_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~23_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_17~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[140]~24_combout\);

-- Location: LABCELL_X62_Y6_N51
\Div0|auto_generated|divider|divider|StageOut[139]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[139]~0_combout\ = ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_17~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_17~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[139]~0_combout\);

-- Location: LABCELL_X62_Y6_N0
\Div0|auto_generated|divider|divider|StageOut[139]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[139]~1_combout\ = ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & \Div0|auto_generated|divider|divider|op_16~9_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_16~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[139]~1_combout\);

-- Location: LABCELL_X61_Y6_N30
\Div0|auto_generated|divider|divider|op_18~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_18~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_18~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_18~26\);

-- Location: LABCELL_X61_Y6_N33
\Div0|auto_generated|divider|divider|op_18~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~21_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_17~1_sumout\ & \Div0|auto_generated|divider|divider|op_17~25_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_18~26\ ))
-- \Div0|auto_generated|divider|divider|op_18~22\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_17~1_sumout\ & \Div0|auto_generated|divider|divider|op_17~25_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_18~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000111100000000000000001001100110011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(1),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_18~26\,
	sumout => \Div0|auto_generated|divider|divider|op_18~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_18~22\);

-- Location: LABCELL_X61_Y6_N36
\Div0|auto_generated|divider|divider|op_18~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~9_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[139]~1_combout\) # (\Div0|auto_generated|divider|divider|StageOut[139]~0_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_18~22\ ))
-- \Div0|auto_generated|divider|divider|op_18~10\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[139]~1_combout\) # (\Div0|auto_generated|divider|divider|StageOut[139]~0_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_18~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~0_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~1_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_18~22\,
	sumout => \Div0|auto_generated|divider|divider|op_18~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_18~10\);

-- Location: LABCELL_X61_Y6_N39
\Div0|auto_generated|divider|divider|op_18~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~17_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[140]~24_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_18~10\ ))
-- \Div0|auto_generated|divider|divider|op_18~18\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[140]~24_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_18~10\ ))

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
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[140]~24_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_18~10\,
	sumout => \Div0|auto_generated|divider|divider|op_18~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_18~18\);

-- Location: LABCELL_X61_Y6_N42
\Div0|auto_generated|divider|divider|op_18~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[141]~29_combout\ ) + ( (!SW_val(2)) # ((!SW_val(3)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_18~18\ ))
-- \Div0|auto_generated|divider|divider|op_18~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[141]~29_combout\ ) + ( (!SW_val(2)) # ((!SW_val(3)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_18~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[141]~29_combout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_18~18\,
	sumout => \Div0|auto_generated|divider|divider|op_18~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_18~14\);

-- Location: LABCELL_X61_Y6_N45
\Div0|auto_generated|divider|divider|op_18~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_17~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_17~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[135]~21_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_18~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[135]~21_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_17~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_18~14\,
	cout => \Div0|auto_generated|divider|divider|op_18~6_cout\);

-- Location: LABCELL_X61_Y6_N48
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

-- Location: LABCELL_X62_Y6_N57
\LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = ( \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( !\display_clock:loopcount[3]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( \display_clock:loopcount[3]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_display_clock:loopcount[3]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	combout => \LessThan0~2_combout\);

-- Location: LABCELL_X62_Y7_N6
\Div0|auto_generated|divider|divider|StageOut[147]~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[147]~25_combout\ = ( \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[140]~24_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_18~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[140]~24_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_18~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[147]~25_combout\);

-- Location: LABCELL_X61_Y6_N54
\Div0|auto_generated|divider|divider|StageOut[146]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[146]~2_combout\ = ( \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[139]~1_combout\) # (\Div0|auto_generated|divider|divider|StageOut[139]~0_combout\) ) 
-- ) # ( !\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_18~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111101010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~0_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_18~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~1_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[146]~2_combout\);

-- Location: LABCELL_X61_Y6_N24
\Div0|auto_generated|divider|divider|StageOut[145]~91\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[145]~91_combout\ = ( !\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_18~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_18~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[145]~91_combout\);

-- Location: LABCELL_X62_Y6_N21
\Div0|auto_generated|divider|divider|StageOut[145]~92\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[145]~92_combout\ = ( \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_17~25_sumout\ & !\Div0|auto_generated|divider|divider|op_17~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_17~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[145]~92_combout\);

-- Location: LABCELL_X61_Y6_N0
\Div0|auto_generated|divider|divider|op_19~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_19~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_19~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~26\);

-- Location: LABCELL_X61_Y6_N3
\Div0|auto_generated|divider|divider|op_19~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_18~25_sumout\ & !\Div0|auto_generated|divider|divider|op_18~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_19~26\ ))
-- \Div0|auto_generated|divider|divider|op_19~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_18~25_sumout\ & !\Div0|auto_generated|divider|divider|op_18~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_19~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_18~25_sumout\,
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_19~26\,
	sumout => \Div0|auto_generated|divider|divider|op_19~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~22\);

-- Location: LABCELL_X61_Y6_N6
\Div0|auto_generated|divider|divider|op_19~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[145]~92_combout\) # (\Div0|auto_generated|divider|divider|StageOut[145]~91_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_19~22\ ))
-- \Div0|auto_generated|divider|divider|op_19~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[145]~92_combout\) # (\Div0|auto_generated|divider|divider|StageOut[145]~91_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_19~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[145]~91_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[145]~92_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_19~22\,
	sumout => \Div0|auto_generated|divider|divider|op_19~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~18\);

-- Location: LABCELL_X61_Y6_N9
\Div0|auto_generated|divider|divider|op_19~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[146]~2_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_19~18\ ))
-- \Div0|auto_generated|divider|divider|op_19~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[146]~2_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_19~18\ ))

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
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[146]~2_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_19~18\,
	sumout => \Div0|auto_generated|divider|divider|op_19~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~10\);

-- Location: LABCELL_X61_Y6_N12
\Div0|auto_generated|divider|divider|op_19~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[147]~25_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_19~10\ ))
-- \Div0|auto_generated|divider|divider|op_19~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[147]~25_combout\ ) + ( (!SW_val(3)) # ((!SW_val(2)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_19~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datac => ALT_INV_SW_val(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[147]~25_combout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_19~10\,
	sumout => \Div0|auto_generated|divider|divider|op_19~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~14\);

-- Location: LABCELL_X61_Y6_N15
\Div0|auto_generated|divider|divider|op_19~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_18~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_18~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[141]~29_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_19~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[141]~29_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_18~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_19~14\,
	cout => \Div0|auto_generated|divider|divider|op_19~6_cout\);

-- Location: LABCELL_X61_Y6_N18
\Div0|auto_generated|divider|divider|op_19~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_19~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_19~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_19~1_sumout\);

-- Location: FF_X59_Y6_N22
\display_clock:loopcount[7]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~1_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[7]~DUPLICATE_q\);

-- Location: LABCELL_X62_Y6_N42
\LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (!\display_clock:loopcount[5]~q\ & (!\display_clock:loopcount[7]~DUPLICATE_q\ & (!\display_clock:loopcount[6]~q\ $ 
-- (!\Div0|auto_generated|divider|divider|op_15~1_sumout\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (!\display_clock:loopcount[5]~q\ & 
-- (\display_clock:loopcount[7]~DUPLICATE_q\ & (!\display_clock:loopcount[6]~q\ $ (!\Div0|auto_generated|divider|divider|op_15~1_sumout\)))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (\display_clock:loopcount[5]~q\ & (!\display_clock:loopcount[7]~DUPLICATE_q\ & (!\display_clock:loopcount[6]~q\ $ (!\Div0|auto_generated|divider|divider|op_15~1_sumout\)))) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (\display_clock:loopcount[5]~q\ & (\display_clock:loopcount[7]~DUPLICATE_q\ & (!\display_clock:loopcount[6]~q\ $ 
-- (!\Div0|auto_generated|divider|divider|op_15~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100010000000001000100000000000010001000000000100010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[5]~q\,
	datab => \ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\,
	datac => \ALT_INV_display_clock:loopcount[6]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \LessThan0~0_combout\);

-- Location: FF_X59_Y6_N13
\display_clock:loopcount[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~13_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[4]~DUPLICATE_q\);

-- Location: LABCELL_X62_Y6_N48
\LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( !\display_clock:loopcount[4]~DUPLICATE_q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( \display_clock:loopcount[4]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001111001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[4]~DUPLICATE_q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \LessThan0~1_combout\);

-- Location: LABCELL_X62_Y6_N15
\LessThan0~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~7_combout\ = ( \LessThan0~1_combout\ & ( (\LessThan0~2_combout\ & (!\Div0|auto_generated|divider|divider|op_19~1_sumout\ & (\LessThan0~0_combout\ & !\display_clock:loopcount[2]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000000000000010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~2_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	datac => \ALT_INV_LessThan0~0_combout\,
	datad => \ALT_INV_display_clock:loopcount[2]~q\,
	dataf => \ALT_INV_LessThan0~1_combout\,
	combout => \LessThan0~7_combout\);

-- Location: LABCELL_X63_Y6_N51
\LessThan0~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~14_combout\ = ( \Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( !\display_clock:loopcount[9]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( \display_clock:loopcount[9]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010110101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[9]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	combout => \LessThan0~14_combout\);

-- Location: LABCELL_X64_Y6_N30
\LessThan0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~13_combout\ = ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \display_clock:loopcount[10]~q\ ) ) # ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( !\display_clock:loopcount[10]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	dataf => \ALT_INV_display_clock:loopcount[10]~q\,
	combout => \LessThan0~13_combout\);

-- Location: LABCELL_X63_Y6_N30
\LessThan0~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~15_combout\ = ( \LessThan0~12_combout\ & ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (\LessThan0~14_combout\ & (!\display_clock:loopcount[8]~DUPLICATE_q\ & (\LessThan0~13_combout\ & \LessThan0~11_combout\))) ) ) ) # ( 
-- \LessThan0~12_combout\ & ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (\LessThan0~14_combout\ & (\display_clock:loopcount[8]~DUPLICATE_q\ & (\LessThan0~13_combout\ & \LessThan0~11_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000100000000000000000000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~14_combout\,
	datab => \ALT_INV_display_clock:loopcount[8]~DUPLICATE_q\,
	datac => \ALT_INV_LessThan0~13_combout\,
	datad => \ALT_INV_LessThan0~11_combout\,
	datae => \ALT_INV_LessThan0~12_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \LessThan0~15_combout\);

-- Location: LABCELL_X62_Y6_N3
\LessThan0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~4_combout\ = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( !\display_clock:loopcount[2]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \display_clock:loopcount[2]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010110101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[2]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \LessThan0~4_combout\);

-- Location: LABCELL_X61_Y6_N27
\Div0|auto_generated|divider|divider|StageOut[153]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[153]~3_combout\ = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[146]~2_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_19~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_19~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[146]~2_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[153]~3_combout\);

-- Location: LABCELL_X60_Y6_N57
\Div0|auto_generated|divider|divider|StageOut[152]~93\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[152]~93_combout\ = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[145]~91_combout\) # (\Div0|auto_generated|divider|divider|StageOut[145]~92_combout\) 
-- ) ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_19~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[145]~92_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[145]~91_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[152]~93_combout\);

-- Location: LABCELL_X62_Y6_N12
\Div0|auto_generated|divider|divider|StageOut[151]~97\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[151]~97_combout\ = ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_19~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[151]~97_combout\);

-- Location: LABCELL_X61_Y6_N57
\Div0|auto_generated|divider|divider|StageOut[151]~98\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[151]~98_combout\ = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_18~25_sumout\ & !\Div0|auto_generated|divider|divider|op_18~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_18~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[151]~98_combout\);

-- Location: LABCELL_X60_Y6_N0
\Div0|auto_generated|divider|divider|op_20~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_20~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_20~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~26\);

-- Location: LABCELL_X60_Y6_N3
\Div0|auto_generated|divider|divider|op_20~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_19~1_sumout\ & \Div0|auto_generated|divider|divider|op_19~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_20~26\ ))
-- \Div0|auto_generated|divider|divider|op_20~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_19~1_sumout\ & \Div0|auto_generated|divider|divider|op_19~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_20~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~25_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_20~26\,
	sumout => \Div0|auto_generated|divider|divider|op_20~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~22\);

-- Location: LABCELL_X60_Y6_N6
\Div0|auto_generated|divider|divider|op_20~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[151]~98_combout\) # (\Div0|auto_generated|divider|divider|StageOut[151]~97_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_20~22\ ))
-- \Div0|auto_generated|divider|divider|op_20~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[151]~98_combout\) # (\Div0|auto_generated|divider|divider|StageOut[151]~97_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_20~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[151]~97_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[151]~98_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_20~22\,
	sumout => \Div0|auto_generated|divider|divider|op_20~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~18\);

-- Location: LABCELL_X60_Y6_N9
\Div0|auto_generated|divider|divider|op_20~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[152]~93_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_20~18\ ))
-- \Div0|auto_generated|divider|divider|op_20~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[152]~93_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_20~18\ ))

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
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[152]~93_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_20~18\,
	sumout => \Div0|auto_generated|divider|divider|op_20~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~14\);

-- Location: LABCELL_X60_Y6_N12
\Div0|auto_generated|divider|divider|op_20~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[153]~3_combout\ ) + ( (!SW_val(2)) # ((!SW_val(3)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_20~14\ ))
-- \Div0|auto_generated|divider|divider|op_20~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[153]~3_combout\ ) + ( (!SW_val(2)) # ((!SW_val(3)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_20~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[153]~3_combout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_20~14\,
	sumout => \Div0|auto_generated|divider|divider|op_20~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~10\);

-- Location: LABCELL_X60_Y6_N15
\Div0|auto_generated|divider|divider|op_20~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_19~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_19~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[147]~25_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_20~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[147]~25_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_20~10\,
	cout => \Div0|auto_generated|divider|divider|op_20~6_cout\);

-- Location: LABCELL_X60_Y6_N18
\Div0|auto_generated|divider|divider|op_20~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~1_sumout\ = SUM(( VCC ) + ( GND ) + ( \Div0|auto_generated|divider|divider|op_20~6_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_20~6_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_20~1_sumout\);

-- Location: MLABCELL_X59_Y6_N36
\LessThan0~39\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~39_combout\ = ( \LessThan0~4_combout\ & ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (!\display_clock:loopcount[1]~q\ & (\LessThan0~0_combout\ & (\LessThan0~2_combout\ & \LessThan0~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[1]~q\,
	datab => \ALT_INV_LessThan0~0_combout\,
	datac => \ALT_INV_LessThan0~2_combout\,
	datad => \ALT_INV_LessThan0~1_combout\,
	datae => \ALT_INV_LessThan0~4_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \LessThan0~39_combout\);

-- Location: LABCELL_X62_Y6_N36
\LessThan0~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~8_combout\ = ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (!\display_clock:loopcount[7]~DUPLICATE_q\ & (!\display_clock:loopcount[6]~q\ & 
-- !\Div0|auto_generated|divider|divider|op_15~1_sumout\)) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (!\display_clock:loopcount[7]~DUPLICATE_q\) # 
-- ((!\display_clock:loopcount[6]~q\ & !\Div0|auto_generated|divider|divider|op_15~1_sumout\)) ) ) ) # ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( 
-- (!\display_clock:loopcount[7]~DUPLICATE_q\ & ((!\display_clock:loopcount[5]~q\ & ((!\display_clock:loopcount[6]~q\) # (!\Div0|auto_generated|divider|divider|op_15~1_sumout\))) # (\display_clock:loopcount[5]~q\ & (!\display_clock:loopcount[6]~q\ & 
-- !\Div0|auto_generated|divider|divider|op_15~1_sumout\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (!\display_clock:loopcount[7]~DUPLICATE_q\) # 
-- ((!\display_clock:loopcount[5]~q\ & ((!\display_clock:loopcount[6]~q\) # (!\Div0|auto_generated|divider|divider|op_15~1_sumout\))) # (\display_clock:loopcount[5]~q\ & (!\display_clock:loopcount[6]~q\ & 
-- !\Div0|auto_generated|divider|divider|op_15~1_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111011101100110010001000000011111100110011001100000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[5]~q\,
	datab => \ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\,
	datac => \ALT_INV_display_clock:loopcount[6]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \LessThan0~8_combout\);

-- Location: LABCELL_X62_Y6_N30
\LessThan0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~9_combout\ = ( !\LessThan0~8_combout\ & ( \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( ((!\LessThan0~0_combout\) # (\Div0|auto_generated|divider|divider|op_17~1_sumout\)) # (\display_clock:loopcount[4]~DUPLICATE_q\) ) ) ) # ( 
-- !\LessThan0~8_combout\ & ( !\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (!\LessThan0~0_combout\) # ((!\display_clock:loopcount[3]~q\ & (\display_clock:loopcount[4]~DUPLICATE_q\ & \Div0|auto_generated|divider|divider|op_17~1_sumout\)) # 
-- (\display_clock:loopcount[3]~q\ & ((\Div0|auto_generated|divider|divider|op_17~1_sumout\) # (\display_clock:loopcount[4]~DUPLICATE_q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100010111000000000000000011111111001111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[3]~q\,
	datab => \ALT_INV_display_clock:loopcount[4]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	datad => \ALT_INV_LessThan0~0_combout\,
	datae => \ALT_INV_LessThan0~8_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	combout => \LessThan0~9_combout\);

-- Location: MLABCELL_X59_Y6_N30
\LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( !\display_clock:loopcount[1]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \display_clock:loopcount[1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[1]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \LessThan0~3_combout\);

-- Location: MLABCELL_X59_Y6_N54
\LessThan0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~5_combout\ = ( \LessThan0~4_combout\ & ( \LessThan0~3_combout\ & ( (!\display_clock:loopcount[0]~q\ & (\LessThan0~0_combout\ & (\LessThan0~2_combout\ & \LessThan0~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[0]~q\,
	datab => \ALT_INV_LessThan0~0_combout\,
	datac => \ALT_INV_LessThan0~2_combout\,
	datad => \ALT_INV_LessThan0~1_combout\,
	datae => \ALT_INV_LessThan0~4_combout\,
	dataf => \ALT_INV_LessThan0~3_combout\,
	combout => \LessThan0~5_combout\);

-- Location: LABCELL_X60_Y6_N27
\Div0|auto_generated|divider|divider|StageOut[159]~94\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[159]~94_combout\ = ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[152]~93_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_20~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_20~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[152]~93_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[159]~94_combout\);

-- Location: LABCELL_X60_Y6_N54
\Div0|auto_generated|divider|divider|StageOut[158]~99\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[158]~99_combout\ = ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[151]~98_combout\) # (\Div0|auto_generated|divider|divider|StageOut[151]~97_combout\) 
-- ) ) # ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_20~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_20~17_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[151]~97_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[151]~98_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[158]~99_combout\);

-- Location: LABCELL_X60_Y6_N24
\Div0|auto_generated|divider|divider|StageOut[157]~100\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[157]~100_combout\ = ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_20~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[157]~100_combout\);

-- Location: MLABCELL_X59_Y6_N33
\Div0|auto_generated|divider|divider|StageOut[157]~101\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[157]~101_combout\ = ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_19~25_sumout\ & !\Div0|auto_generated|divider|divider|op_19~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101000000000101010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_19~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[157]~101_combout\);

-- Location: LABCELL_X60_Y6_N30
\Div0|auto_generated|divider|divider|op_21~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~26_cout\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_21~26_cout\);

-- Location: LABCELL_X60_Y6_N33
\Div0|auto_generated|divider|divider|op_21~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~22_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & \Div0|auto_generated|divider|divider|op_20~25_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_21~26_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~25_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_21~26_cout\,
	cout => \Div0|auto_generated|divider|divider|op_21~22_cout\);

-- Location: LABCELL_X60_Y6_N36
\Div0|auto_generated|divider|divider|op_21~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~18_cout\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[157]~101_combout\) # (\Div0|auto_generated|divider|divider|StageOut[157]~100_combout\) ) + ( !SW_val(2) $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_21~22_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[157]~100_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[157]~101_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_21~22_cout\,
	cout => \Div0|auto_generated|divider|divider|op_21~18_cout\);

-- Location: LABCELL_X60_Y6_N39
\Div0|auto_generated|divider|divider|op_21~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~14_cout\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[158]~99_combout\ ) + ( !SW_val(3) $ (((SW_val(2) & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_21~18_cout\ ))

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
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[158]~99_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_21~18_cout\,
	cout => \Div0|auto_generated|divider|divider|op_21~14_cout\);

-- Location: LABCELL_X60_Y6_N42
\Div0|auto_generated|divider|divider|op_21~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~10_cout\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[159]~94_combout\ ) + ( (!SW_val(2)) # ((!SW_val(3)) # (!\Add0~5_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_21~14_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[159]~94_combout\,
	dataf => \ALT_INV_Add0~5_combout\,
	cin => \Div0|auto_generated|divider|divider|op_21~14_cout\,
	cout => \Div0|auto_generated|divider|divider|op_21~10_cout\);

-- Location: LABCELL_X60_Y6_N45
\Div0|auto_generated|divider|divider|op_21~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[153]~3_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_21~10_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[153]~3_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~9_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_21~10_cout\,
	cout => \Div0|auto_generated|divider|divider|op_21~6_cout\);

-- Location: LABCELL_X60_Y6_N48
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

-- Location: MLABCELL_X59_Y6_N42
\LessThan0~40\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~40_combout\ = ( \LessThan0~5_combout\ & ( \Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( (\LessThan0~15_combout\ & (((!\LessThan0~9_combout\) # (\LessThan0~39_combout\)) # (\LessThan0~7_combout\))) ) ) ) # ( !\LessThan0~5_combout\ & ( 
-- \Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( (\LessThan0~15_combout\ & (((!\LessThan0~9_combout\) # (\LessThan0~39_combout\)) # (\LessThan0~7_combout\))) ) ) ) # ( \LessThan0~5_combout\ & ( !\Div0|auto_generated|divider|divider|op_21~1_sumout\ 
-- & ( \LessThan0~15_combout\ ) ) ) # ( !\LessThan0~5_combout\ & ( !\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( (\LessThan0~15_combout\ & (((!\LessThan0~9_combout\) # (\LessThan0~39_combout\)) # (\LessThan0~7_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100010011001100110011001100110011000100110011001100010011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~7_combout\,
	datab => \ALT_INV_LessThan0~15_combout\,
	datac => \ALT_INV_LessThan0~39_combout\,
	datad => \ALT_INV_LessThan0~9_combout\,
	datae => \ALT_INV_LessThan0~5_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	combout => \LessThan0~40_combout\);

-- Location: MLABCELL_X59_Y6_N48
\LessThan0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~41_combout\ = ( \LessThan0~34_combout\ & ( \LessThan0~40_combout\ & ( (!\LessThan0~24_combout\ & (\LessThan0~38_combout\ & \LessThan0~29_combout\)) ) ) ) # ( !\LessThan0~34_combout\ & ( \LessThan0~40_combout\ & ( \LessThan0~38_combout\ ) ) ) # 
-- ( \LessThan0~34_combout\ & ( !\LessThan0~40_combout\ & ( (\LessThan0~38_combout\ & (\LessThan0~29_combout\ & ((!\LessThan0~24_combout\) # (\LessThan0~19_combout\)))) ) ) ) # ( !\LessThan0~34_combout\ & ( !\LessThan0~40_combout\ & ( \LessThan0~38_combout\ 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011000000000010001100110011001100110000000000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~24_combout\,
	datab => \ALT_INV_LessThan0~38_combout\,
	datac => \ALT_INV_LessThan0~19_combout\,
	datad => \ALT_INV_LessThan0~29_combout\,
	datae => \ALT_INV_LessThan0~34_combout\,
	dataf => \ALT_INV_LessThan0~40_combout\,
	combout => \LessThan0~41_combout\);

-- Location: FF_X59_Y6_N2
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[0]~q\);

-- Location: MLABCELL_X59_Y6_N3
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

-- Location: FF_X59_Y6_N5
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[1]~q\);

-- Location: MLABCELL_X59_Y6_N6
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( \display_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~30\ = CARRY(( \display_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[2]~q\,
	cin => \Add1~26\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: FF_X59_Y6_N7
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[2]~q\);

-- Location: MLABCELL_X59_Y6_N9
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

-- Location: FF_X59_Y6_N11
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[3]~q\);

-- Location: MLABCELL_X59_Y6_N12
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

-- Location: FF_X59_Y6_N14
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[4]~q\);

-- Location: MLABCELL_X59_Y6_N15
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

-- Location: FF_X59_Y6_N16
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[5]~q\);

-- Location: MLABCELL_X59_Y6_N18
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( \display_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~6\ = CARRY(( \display_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[6]~q\,
	cin => \Add1~10\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: FF_X59_Y6_N19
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[6]~q\);

-- Location: MLABCELL_X59_Y6_N21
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

-- Location: FF_X59_Y6_N23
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[7]~q\);

-- Location: MLABCELL_X59_Y6_N24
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

-- Location: FF_X59_Y6_N25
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[8]~q\);

-- Location: MLABCELL_X59_Y6_N27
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

-- Location: FF_X59_Y6_N29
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[9]~q\);

-- Location: MLABCELL_X59_Y5_N0
\Add1~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~49_sumout\ = SUM(( \display_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add1~58\ ))
-- \Add1~50\ = CARRY(( \display_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add1~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[10]~q\,
	cin => \Add1~58\,
	sumout => \Add1~49_sumout\,
	cout => \Add1~50\);

-- Location: FF_X60_Y6_N50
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
	sclr => \LessThan0~41_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[10]~q\);

-- Location: MLABCELL_X59_Y5_N3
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

-- Location: FF_X59_Y5_N5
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[11]~q\);

-- Location: MLABCELL_X59_Y5_N6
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

-- Location: FF_X59_Y5_N7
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[12]~q\);

-- Location: MLABCELL_X59_Y5_N9
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( \display_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add1~42\ ))
-- \Add1~38\ = CARRY(( \display_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add1~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[13]~q\,
	cin => \Add1~42\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: FF_X59_Y5_N11
\display_clock:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~37_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[13]~q\);

-- Location: MLABCELL_X59_Y5_N12
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( \display_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~34\ = CARRY(( \display_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[14]~q\,
	cin => \Add1~38\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: FF_X59_Y5_N13
\display_clock:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[14]~q\);

-- Location: MLABCELL_X59_Y5_N15
\Add1~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~81_sumout\ = SUM(( \display_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~82\ = CARRY(( \display_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[15]~q\,
	cin => \Add1~34\,
	sumout => \Add1~81_sumout\,
	cout => \Add1~82\);

-- Location: FF_X59_Y5_N16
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[15]~q\);

-- Location: MLABCELL_X59_Y5_N18
\Add1~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~85_sumout\ = SUM(( \display_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add1~82\ ))
-- \Add1~86\ = CARRY(( \display_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add1~82\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[16]~q\,
	cin => \Add1~82\,
	sumout => \Add1~85_sumout\,
	cout => \Add1~86\);

-- Location: FF_X59_Y6_N32
\display_clock:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~85_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[16]~q\);

-- Location: MLABCELL_X59_Y5_N21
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

-- Location: FF_X59_Y5_N22
\display_clock:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~77_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[17]~q\);

-- Location: MLABCELL_X59_Y5_N24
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

-- Location: FF_X59_Y5_N26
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[18]~q\);

-- Location: MLABCELL_X59_Y5_N27
\Add1~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~69_sumout\ = SUM(( \display_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add1~74\ ))
-- \Add1~70\ = CARRY(( \display_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add1~74\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[19]~q\,
	cin => \Add1~74\,
	sumout => \Add1~69_sumout\,
	cout => \Add1~70\);

-- Location: FF_X59_Y5_N28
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[19]~q\);

-- Location: MLABCELL_X59_Y5_N30
\Add1~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~65_sumout\ = SUM(( \display_clock:loopcount[20]~q\ ) + ( GND ) + ( \Add1~70\ ))
-- \Add1~66\ = CARRY(( \display_clock:loopcount[20]~q\ ) + ( GND ) + ( \Add1~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[20]~q\,
	cin => \Add1~70\,
	sumout => \Add1~65_sumout\,
	cout => \Add1~66\);

-- Location: FF_X59_Y5_N31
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[20]~q\);

-- Location: MLABCELL_X59_Y5_N33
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

-- Location: FF_X59_Y5_N35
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[21]~q\);

-- Location: MLABCELL_X59_Y5_N36
\Add1~109\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~109_sumout\ = SUM(( \display_clock:loopcount[22]~q\ ) + ( GND ) + ( \Add1~62\ ))
-- \Add1~110\ = CARRY(( \display_clock:loopcount[22]~q\ ) + ( GND ) + ( \Add1~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[22]~q\,
	cin => \Add1~62\,
	sumout => \Add1~109_sumout\,
	cout => \Add1~110\);

-- Location: FF_X59_Y5_N37
\display_clock:loopcount[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~109_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[22]~q\);

-- Location: MLABCELL_X59_Y5_N39
\Add1~113\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~113_sumout\ = SUM(( \display_clock:loopcount[23]~q\ ) + ( GND ) + ( \Add1~110\ ))
-- \Add1~114\ = CARRY(( \display_clock:loopcount[23]~q\ ) + ( GND ) + ( \Add1~110\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[23]~q\,
	cin => \Add1~110\,
	sumout => \Add1~113_sumout\,
	cout => \Add1~114\);

-- Location: FF_X59_Y6_N50
\display_clock:loopcount[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~113_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[23]~q\);

-- Location: FF_X59_Y5_N43
\display_clock:loopcount[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~105_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[24]~q\);

-- Location: LABCELL_X63_Y3_N24
\LessThan0~35\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~35_combout\ = ( \Add0~1_combout\ & ( (!\display_clock:loopcount[24]~q\ & (\LessThan0~31_combout\ & \LessThan0~30_combout\)) ) ) # ( !\Add0~1_combout\ & ( (\LessThan0~31_combout\ & (\LessThan0~30_combout\ & (!\display_clock:loopcount[24]~q\ $ 
-- (!\Div0|auto_generated|divider|divider|op_22~1_sumout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000010000000010000001000000010000000100000001000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[24]~q\,
	datab => \ALT_INV_LessThan0~31_combout\,
	datac => \ALT_INV_LessThan0~30_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	dataf => \ALT_INV_Add0~1_combout\,
	combout => \LessThan0~35_combout\);

-- Location: LABCELL_X63_Y3_N42
\Div0|auto_generated|divider|divider|selnose[58]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|selnose\(58) = (!\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & !\Div0|auto_generated|divider|divider|sel\(2))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	combout => \Div0|auto_generated|divider|divider|selnose\(58));

-- Location: LABCELL_X63_Y3_N12
\LessThan0~36\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~36_combout\ = ( !\display_clock:loopcount[27]~DUPLICATE_q\ & ( \Add0~0_combout\ & ( (!\Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\ & (!\display_clock:loopcount[28]~q\ & 
-- (\Div0|auto_generated|divider|divider|sel[0]~0_combout\ & !\display_clock:loopcount[26]~q\))) ) ) ) # ( \display_clock:loopcount[27]~DUPLICATE_q\ & ( !\Add0~0_combout\ & ( (!\Div0|auto_generated|divider|divider|add_sub_1_result_int[2]~1_sumout\ & 
-- (!\display_clock:loopcount[28]~q\ & (\Div0|auto_generated|divider|divider|sel[0]~0_combout\ & !\display_clock:loopcount[26]~q\))) ) ) ) # ( !\display_clock:loopcount[27]~DUPLICATE_q\ & ( !\Add0~0_combout\ & ( (!\display_clock:loopcount[28]~q\ & 
-- \Div0|auto_generated|divider|divider|sel[0]~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000010000000000000001000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_1_result_int[2]~1_sumout\,
	datab => \ALT_INV_display_clock:loopcount[28]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_sel[0]~0_combout\,
	datad => \ALT_INV_display_clock:loopcount[26]~q\,
	datae => \ALT_INV_display_clock:loopcount[27]~DUPLICATE_q\,
	dataf => \ALT_INV_Add0~0_combout\,
	combout => \LessThan0~36_combout\);

-- Location: LABCELL_X63_Y3_N18
\LessThan0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~37_combout\ = ( \LessThan0~30_combout\ & ( \display_clock:loopcount[24]~q\ & ( (!\LessThan0~36_combout\ & ((!\Div0|auto_generated|divider|divider|selnose\(58)) # (\display_clock:loopcount[25]~q\))) ) ) ) # ( !\LessThan0~30_combout\ & ( 
-- \display_clock:loopcount[24]~q\ & ( !\LessThan0~36_combout\ ) ) ) # ( \LessThan0~30_combout\ & ( !\display_clock:loopcount[24]~q\ & ( (!\LessThan0~36_combout\ & ((!\Div0|auto_generated|divider|divider|selnose\(87) & (\display_clock:loopcount[25]~q\ & 
-- !\Div0|auto_generated|divider|divider|selnose\(58))) # (\Div0|auto_generated|divider|divider|selnose\(87) & ((!\Div0|auto_generated|divider|divider|selnose\(58)) # (\display_clock:loopcount[25]~q\))))) ) ) ) # ( !\LessThan0~30_combout\ & ( 
-- !\display_clock:loopcount[24]~q\ & ( !\LessThan0~36_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000011100010000000011111111000000001111001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(87),
	datab => \ALT_INV_display_clock:loopcount[25]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(58),
	datad => \ALT_INV_LessThan0~36_combout\,
	datae => \ALT_INV_LessThan0~30_combout\,
	dataf => \ALT_INV_display_clock:loopcount[24]~q\,
	combout => \LessThan0~37_combout\);

-- Location: LABCELL_X60_Y3_N36
\LessThan0~38\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~38_combout\ = ( \display_clock:loopcount[23]~q\ & ( \LessThan0~37_combout\ & ( ((!\LessThan0~35_combout\) # ((\Div0|auto_generated|divider|divider|op_23~1_sumout\) # (\display_clock:loopcount[22]~q\))) # 
-- (\Div0|auto_generated|divider|divider|op_24~1_sumout\) ) ) ) # ( !\display_clock:loopcount[23]~q\ & ( \LessThan0~37_combout\ & ( (!\LessThan0~35_combout\) # ((\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\display_clock:loopcount[22]~q\) # 
-- (\Div0|auto_generated|divider|divider|op_24~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011001100110111111101111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datab => \ALT_INV_LessThan0~35_combout\,
	datac => \ALT_INV_display_clock:loopcount[22]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[23]~q\,
	dataf => \ALT_INV_LessThan0~37_combout\,
	combout => \LessThan0~38_combout\);

-- Location: FF_X59_Y6_N4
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
	sclr => \LessThan0~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[1]~DUPLICATE_q\);

-- Location: LABCELL_X62_Y6_N18
\LessThan0~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~6_combout\ = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( (!\display_clock:loopcount[2]~q\ & (\LessThan0~0_combout\ & (\LessThan0~1_combout\ & \LessThan0~2_combout\))) ) ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ 
-- & ( (\display_clock:loopcount[2]~q\ & (\LessThan0~0_combout\ & (\LessThan0~1_combout\ & \LessThan0~2_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000100000000000000100000000000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[2]~q\,
	datab => \ALT_INV_LessThan0~0_combout\,
	datac => \ALT_INV_LessThan0~1_combout\,
	datad => \ALT_INV_LessThan0~2_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \LessThan0~6_combout\);

-- Location: LABCELL_X62_Y6_N54
\LessThan0~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~10_combout\ = ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (!\LessThan0~7_combout\ & \LessThan0~9_combout\) ) ) # ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (!\LessThan0~7_combout\ & (\LessThan0~9_combout\ & 
-- ((!\LessThan0~6_combout\) # (\display_clock:loopcount[1]~DUPLICATE_q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011000100000000001100010000000000110011000000000011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[1]~DUPLICATE_q\,
	datab => \ALT_INV_LessThan0~7_combout\,
	datac => \ALT_INV_LessThan0~6_combout\,
	datad => \ALT_INV_LessThan0~9_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \LessThan0~10_combout\);

-- Location: LABCELL_X62_Y6_N6
\LessThan0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~25_combout\ = ( \LessThan0~10_combout\ & ( \Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( (\LessThan0~24_combout\ & !\LessThan0~19_combout\) ) ) ) # ( !\LessThan0~10_combout\ & ( \Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- ( (\LessThan0~24_combout\ & ((!\LessThan0~19_combout\) # (\LessThan0~15_combout\))) ) ) ) # ( \LessThan0~10_combout\ & ( !\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( (\LessThan0~24_combout\ & ((!\LessThan0~19_combout\) # 
-- ((\LessThan0~15_combout\ & \LessThan0~5_combout\)))) ) ) ) # ( !\LessThan0~10_combout\ & ( !\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( (\LessThan0~24_combout\ & ((!\LessThan0~19_combout\) # (\LessThan0~15_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000100110001001100000011000100110001001100010011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~15_combout\,
	datab => \ALT_INV_LessThan0~24_combout\,
	datac => \ALT_INV_LessThan0~19_combout\,
	datad => \ALT_INV_LessThan0~5_combout\,
	datae => \ALT_INV_LessThan0~10_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	combout => \LessThan0~25_combout\);

-- Location: LABCELL_X62_Y6_N24
\slow_clock~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \slow_clock~0_combout\ = ( \slow_clock~q\ & ( \LessThan0~25_combout\ & ( (!\LessThan0~38_combout\) # ((!\KEY[0]~input_o\) # (\LessThan0~34_combout\)) ) ) ) # ( !\slow_clock~q\ & ( \LessThan0~25_combout\ & ( (\LessThan0~38_combout\ & (\KEY[0]~input_o\ & 
-- !\LessThan0~34_combout\)) ) ) ) # ( \slow_clock~q\ & ( !\LessThan0~25_combout\ & ( (!\LessThan0~38_combout\) # ((!\KEY[0]~input_o\) # ((!\LessThan0~29_combout\ & \LessThan0~34_combout\))) ) ) ) # ( !\slow_clock~q\ & ( !\LessThan0~25_combout\ & ( 
-- (\LessThan0~38_combout\ & (\KEY[0]~input_o\ & ((!\LessThan0~34_combout\) # (\LessThan0~29_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100000001111011101111111000010001000000001110111011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~38_combout\,
	datab => \ALT_INV_KEY[0]~input_o\,
	datac => \ALT_INV_LessThan0~29_combout\,
	datad => \ALT_INV_LessThan0~34_combout\,
	datae => \ALT_INV_slow_clock~q\,
	dataf => \ALT_INV_LessThan0~25_combout\,
	combout => \slow_clock~0_combout\);

-- Location: FF_X62_Y6_N26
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

-- Location: FF_X63_Y2_N29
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

-- Location: LABCELL_X63_Y2_N24
\Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = ( !\TICKER.shift2~q\ & ( (!\slow_clock~q\) # ((\TICKER.init1~q\ & ((!\TICKER.init2~q\) # (\go~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101011111011101010101111101100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_slow_clock~q\,
	datab => \ALT_INV_go~q\,
	datac => \ALT_INV_TICKER.init2~q\,
	datad => \ALT_INV_TICKER.init1~q\,
	dataf => \ALT_INV_TICKER.shift2~q\,
	combout => \Selector3~0_combout\);

-- Location: FF_X63_Y2_N26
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

-- Location: LABCELL_X63_Y2_N27
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = ( \TICKER.init1~q\ & ( (!\slow_clock~q\ & \TICKER.init2~q\) ) ) # ( !\TICKER.init1~q\ & ( !\slow_clock~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101000000000101010100000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_slow_clock~q\,
	datad => \ALT_INV_TICKER.init2~q\,
	dataf => \ALT_INV_TICKER.init1~q\,
	combout => \Selector4~0_combout\);

-- Location: FF_X63_Y2_N28
\TICKER.init2~DUPLICATE\ : dffeas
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
	q => \TICKER.init2~DUPLICATE_q\);

-- Location: LABCELL_X63_Y2_N15
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = ( \slow_clock~q\ & ( \TICKER.init2~DUPLICATE_q\ & ( \go~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_go~q\,
	datae => \ALT_INV_slow_clock~q\,
	dataf => \ALT_INV_TICKER.init2~DUPLICATE_q\,
	combout => \Selector5~0_combout\);

-- Location: FF_X63_Y2_N17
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

-- Location: FF_X63_Y2_N2
\TICKER.shift2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \TICKER.shift1~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.shift2~q\);

-- Location: MLABCELL_X65_Y6_N24
\direction~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~0_combout\ = ( \direction~q\ & ( \ps2keyboard|scan_code\(0) & ( (((!\Equal2~0_combout\) # (!\KEYIN.exam_code1~q\)) # (\Equal1~1_combout\)) # (\Equal0~1_combout\) ) ) ) # ( \direction~q\ & ( !\ps2keyboard|scan_code\(0) & ( ((!\Equal2~0_combout\) 
-- # (!\KEYIN.exam_code1~q\)) # (\Equal1~1_combout\) ) ) ) # ( !\direction~q\ & ( !\ps2keyboard|scan_code\(0) & ( (\Equal0~1_combout\ & (!\Equal1~1_combout\ & (!\Equal2~0_combout\ & \KEYIN.exam_code1~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000000111111111111001100000000000000001111111111110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~1_combout\,
	datab => \ALT_INV_Equal1~1_combout\,
	datac => \ALT_INV_Equal2~0_combout\,
	datad => \ALT_INV_KEYIN.exam_code1~q\,
	datae => \ALT_INV_direction~q\,
	dataf => \ps2keyboard|ALT_INV_scan_code\(0),
	combout => \direction~0_combout\);

-- Location: FF_X65_Y6_N25
direction : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \direction~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \direction~q\);

-- Location: MLABCELL_X72_Y2_N39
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

-- Location: FF_X72_Y2_N40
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

-- Location: MLABCELL_X72_Y2_N51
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

-- Location: FF_X72_Y2_N52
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

-- Location: MLABCELL_X72_Y2_N18
\align[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[12]~feeder_combout\ = align(11)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(11),
	combout => \align[12]~feeder_combout\);

-- Location: FF_X72_Y2_N19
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

-- Location: MLABCELL_X72_Y2_N45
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

-- Location: FF_X72_Y2_N56
\align[14]~DUPLICATE\ : dffeas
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
	q => \align[14]~DUPLICATE_q\);

-- Location: FF_X72_Y2_N47
\align[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[13]~feeder_combout\,
	asdata => \align[14]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(13));

-- Location: MLABCELL_X72_Y2_N54
\align[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[14]~feeder_combout\ = align(13)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(13),
	combout => \align[14]~feeder_combout\);

-- Location: FF_X72_Y2_N55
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

-- Location: MLABCELL_X72_Y2_N57
\align~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \align~0_combout\ = ( align(0) & ( (!\shift_dir~q\ & !align(14)) ) ) # ( !align(0) & ( (!align(14)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111101010101111111110101010110101010000000001010101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_align(14),
	dataf => ALT_INV_align(0),
	combout => \align~0_combout\);

-- Location: FF_X72_Y2_N58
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

-- Location: MLABCELL_X72_Y2_N3
\align[15]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[15]~_wirecell_combout\ = ( !align(15) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_align(15),
	combout => \align[15]~_wirecell_combout\);

-- Location: FF_X72_Y2_N5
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

-- Location: MLABCELL_X72_Y2_N0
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

-- Location: FF_X72_Y2_N25
\align[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[2]~feeder_combout\,
	asdata => \align[3]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(2));

-- Location: FF_X72_Y2_N1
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

-- Location: MLABCELL_X72_Y2_N24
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

-- Location: FF_X72_Y2_N26
\align[2]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[2]~feeder_combout\,
	asdata => \align[3]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \align[2]~DUPLICATE_q\);

-- Location: MLABCELL_X72_Y2_N9
\align[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[3]~feeder_combout\ = \align[2]~DUPLICATE_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_align[2]~DUPLICATE_q\,
	combout => \align[3]~feeder_combout\);

-- Location: FF_X72_Y2_N11
\align[3]~DUPLICATE\ : dffeas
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
	q => \align[3]~DUPLICATE_q\);

-- Location: MLABCELL_X72_Y2_N15
\align[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[4]~feeder_combout\ = \align[3]~DUPLICATE_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_align[3]~DUPLICATE_q\,
	combout => \align[4]~feeder_combout\);

-- Location: FF_X72_Y2_N17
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

-- Location: MLABCELL_X72_Y2_N12
\align[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[5]~feeder_combout\ = align(4)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(4),
	combout => \align[5]~feeder_combout\);

-- Location: FF_X72_Y2_N14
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

-- Location: MLABCELL_X72_Y2_N27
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

-- Location: FF_X72_Y2_N29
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

-- Location: MLABCELL_X72_Y2_N21
\align[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[7]~feeder_combout\ = align(6)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(6),
	combout => \align[7]~feeder_combout\);

-- Location: FF_X72_Y2_N23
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

-- Location: MLABCELL_X72_Y2_N48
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

-- Location: FF_X72_Y2_N50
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

-- Location: MLABCELL_X72_Y2_N33
\align[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[9]~feeder_combout\ = align(8)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(8),
	combout => \align[9]~feeder_combout\);

-- Location: FF_X72_Y2_N35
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

-- Location: FF_X72_Y2_N10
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

-- Location: MLABCELL_X72_Y2_N6
\shift_dir~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~2_combout\ = ( !align(4) & ( (!\align[2]~DUPLICATE_q\ & (!align(3) & !align(6))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_align[2]~DUPLICATE_q\,
	datac => ALT_INV_align(3),
	datad => ALT_INV_align(6),
	dataf => ALT_INV_align(4),
	combout => \shift_dir~2_combout\);

-- Location: MLABCELL_X72_Y2_N42
\shift_dir~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~1_combout\ = ( !align(5) & ( (!\align[14]~DUPLICATE_q\ & (!align(0) & (!align(15) & !align(13)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_align[14]~DUPLICATE_q\,
	datab => ALT_INV_align(0),
	datac => ALT_INV_align(15),
	datad => ALT_INV_align(13),
	dataf => ALT_INV_align(5),
	combout => \shift_dir~1_combout\);

-- Location: MLABCELL_X72_Y2_N36
\shift_dir~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~3_combout\ = ( \shift_dir~1_combout\ & ( (!align(9) & (\shift_dir~2_combout\ & (!align(1) & !align(10)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000100000000000000010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(9),
	datab => \ALT_INV_shift_dir~2_combout\,
	datac => ALT_INV_align(1),
	datad => ALT_INV_align(10),
	dataf => \ALT_INV_shift_dir~1_combout\,
	combout => \shift_dir~3_combout\);

-- Location: MLABCELL_X72_Y2_N30
\shift_dir~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~0_combout\ = ( !align(12) & ( (!align(8) & (!align(7) & !align(11))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(8),
	datac => ALT_INV_align(7),
	datad => ALT_INV_align(11),
	dataf => ALT_INV_align(12),
	combout => \shift_dir~0_combout\);

-- Location: LABCELL_X68_Y2_N6
\shift_dir~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~4_combout\ = ( \shift_dir~q\ & ( \shift_dir~0_combout\ & ( (!\TICKER.shift2~q\) # ((!\shift_dir~3_combout\) # (\direction~q\)) ) ) ) # ( !\shift_dir~q\ & ( \shift_dir~0_combout\ & ( (\TICKER.shift2~q\ & (\direction~q\ & \shift_dir~3_combout\)) 
-- ) ) ) # ( \shift_dir~q\ & ( !\shift_dir~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000001000000011111101111111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_direction~q\,
	datac => \ALT_INV_shift_dir~3_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_shift_dir~0_combout\,
	combout => \shift_dir~4_combout\);

-- Location: FF_X68_Y2_N8
shift_dir : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \shift_dir~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \shift_dir~q\);

-- Location: FF_X66_Y2_N11
\disp_buf[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~26_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(20));

-- Location: FF_X66_Y2_N55
\disp_buf[60]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~11_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[60]~DUPLICATE_q\);

-- Location: FF_X64_Y2_N35
\disp_buf[48]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(48));

-- Location: LABCELL_X64_Y2_N27
\disp_buf~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~2_combout\ = ( disp_buf(40) & ( (\shift_dir~q\ & disp_buf(48)) ) ) # ( !disp_buf(40) & ( (!\shift_dir~q\) # (disp_buf(48)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011111111111100001111111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(48),
	dataf => ALT_INV_disp_buf(40),
	combout => \disp_buf~2_combout\);

-- Location: FF_X64_Y2_N28
\disp_buf[44]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(44));

-- Location: LABCELL_X64_Y2_N33
\disp_buf~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~4_combout\ = ( disp_buf(44) & ( (!\shift_dir~q\) # (disp_buf(52)) ) ) # ( !disp_buf(44) & ( (\shift_dir~q\ & disp_buf(52)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001111001111110011111100111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(44),
	combout => \disp_buf~4_combout\);

-- Location: FF_X64_Y2_N34
\disp_buf[48]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[48]~DUPLICATE_q\);

-- Location: LABCELL_X68_Y2_N36
\disp_buf~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~7_combout\ = ( disp_buf(56) & ( (\disp_buf[48]~DUPLICATE_q\) # (\shift_dir~q\) ) ) # ( !disp_buf(56) & ( (!\shift_dir~q\ & \disp_buf[48]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000011000000110000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(56),
	combout => \disp_buf~7_combout\);

-- Location: FF_X68_Y2_N38
\disp_buf[52]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~7_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(52));

-- Location: LABCELL_X68_Y2_N21
\disp_buf~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~9_combout\ = ( disp_buf(52) & ( (!\shift_dir~q\) # (\disp_buf[60]~DUPLICATE_q\) ) ) # ( !disp_buf(52) & ( (\disp_buf[60]~DUPLICATE_q\ & \shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010111110101111101011111010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(52),
	combout => \disp_buf~9_combout\);

-- Location: FF_X68_Y2_N22
\disp_buf[56]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~9_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(56));

-- Location: FF_X66_Y2_N43
\disp_buf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[60]~_wirecell_combout\,
	asdata => disp_buf(4),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(0));

-- Location: LABCELL_X66_Y2_N54
\disp_buf~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~11_combout\ = ( disp_buf(0) & ( (!\shift_dir~q\ & disp_buf(56)) ) ) # ( !disp_buf(0) & ( (disp_buf(56)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111100111111001111110011111100001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(56),
	dataf => ALT_INV_disp_buf(0),
	combout => \disp_buf~11_combout\);

-- Location: FF_X66_Y2_N56
\disp_buf[60]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~11_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(60));

-- Location: LABCELL_X66_Y2_N42
\disp_buf[60]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[60]~_wirecell_combout\ = ( !disp_buf(60) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(60),
	combout => \disp_buf[60]~_wirecell_combout\);

-- Location: FF_X66_Y2_N44
\disp_buf[0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[60]~_wirecell_combout\,
	asdata => disp_buf(4),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[0]~DUPLICATE_q\);

-- Location: LABCELL_X66_Y2_N45
\disp_buf[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[4]~feeder_combout\ = \disp_buf[0]~DUPLICATE_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_disp_buf[0]~DUPLICATE_q\,
	combout => \disp_buf[4]~feeder_combout\);

-- Location: FF_X66_Y2_N46
\disp_buf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[4]~feeder_combout\,
	asdata => disp_buf(8),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(4));

-- Location: LABCELL_X66_Y2_N48
\disp_buf[8]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[8]~feeder_combout\ = disp_buf(4)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(4),
	combout => \disp_buf[8]~feeder_combout\);

-- Location: FF_X66_Y2_N49
\disp_buf[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[8]~feeder_combout\,
	asdata => disp_buf(12),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(8));

-- Location: LABCELL_X66_Y2_N51
\disp_buf[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[12]~feeder_combout\ = disp_buf(8)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(8),
	combout => \disp_buf[12]~feeder_combout\);

-- Location: LABCELL_X66_Y2_N6
\disp_buf[16]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[16]~_wirecell_combout\ = !disp_buf(16)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(16),
	combout => \disp_buf[16]~_wirecell_combout\);

-- Location: FF_X66_Y2_N52
\disp_buf[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[12]~feeder_combout\,
	asdata => \disp_buf[16]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(12));

-- Location: LABCELL_X66_Y2_N57
\disp_buf~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~27_combout\ = (!\shift_dir~q\ & ((!disp_buf(12)))) # (\shift_dir~q\ & (disp_buf(20)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111100000011110011110000001111001111000000111100111100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(20),
	datad => ALT_INV_disp_buf(12),
	combout => \disp_buf~27_combout\);

-- Location: FF_X66_Y2_N59
\disp_buf[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~27_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(16));

-- Location: LABCELL_X66_Y2_N9
\disp_buf~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~26_combout\ = ( disp_buf(24) & ( (\shift_dir~q\) # (disp_buf(16)) ) ) # ( !disp_buf(24) & ( (disp_buf(16) & !\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000001100000011000000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(16),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(24),
	combout => \disp_buf~26_combout\);

-- Location: FF_X66_Y2_N10
\disp_buf[20]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~26_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[20]~DUPLICATE_q\);

-- Location: LABCELL_X66_Y2_N12
\disp_buf~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~21_combout\ = ( \disp_buf[20]~DUPLICATE_q\ & ( (!\shift_dir~q\) # (disp_buf(28)) ) ) # ( !\disp_buf[20]~DUPLICATE_q\ & ( (\shift_dir~q\ & disp_buf(28)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111001100111111111100110011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(28),
	dataf => \ALT_INV_disp_buf[20]~DUPLICATE_q\,
	combout => \disp_buf~21_combout\);

-- Location: FF_X66_Y2_N13
\disp_buf[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~21_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(24));

-- Location: MLABCELL_X65_Y2_N21
\disp_buf~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~16_combout\ = ( disp_buf(24) & ( (!\shift_dir~q\) # (!disp_buf(32)) ) ) # ( !disp_buf(24) & ( (\shift_dir~q\ & !disp_buf(32)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001000100010001000100010011101110111011101110111011101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => ALT_INV_disp_buf(32),
	dataf => ALT_INV_disp_buf(24),
	combout => \disp_buf~16_combout\);

-- Location: FF_X65_Y2_N22
\disp_buf[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~16_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(28));

-- Location: MLABCELL_X65_Y2_N39
\disp_buf[28]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[28]~_wirecell_combout\ = ( !disp_buf(28) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(28),
	combout => \disp_buf[28]~_wirecell_combout\);

-- Location: FF_X65_Y2_N41
\disp_buf[32]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[28]~_wirecell_combout\,
	asdata => disp_buf(36),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(32));

-- Location: MLABCELL_X65_Y2_N18
\disp_buf[36]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[36]~feeder_combout\ = disp_buf(32)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(32),
	combout => \disp_buf[36]~feeder_combout\);

-- Location: FF_X65_Y2_N20
\disp_buf[36]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[36]~feeder_combout\,
	asdata => disp_buf(40),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(36));

-- Location: MLABCELL_X65_Y2_N36
\disp_buf[40]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[40]~feeder_combout\ = disp_buf(36)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(36),
	combout => \disp_buf[40]~feeder_combout\);

-- Location: LABCELL_X64_Y2_N6
\disp_buf[44]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[44]~_wirecell_combout\ = !disp_buf(44)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(44),
	combout => \disp_buf[44]~_wirecell_combout\);

-- Location: FF_X65_Y2_N37
\disp_buf[40]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[40]~feeder_combout\,
	asdata => \disp_buf[44]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(40));

-- Location: FF_X65_Y2_N50
\disp_buf[21]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[17]~_wirecell_combout\,
	asdata => \disp_buf[25]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[21]~DUPLICATE_q\);

-- Location: FF_X65_Y2_N8
\disp_buf[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~28_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(17));

-- Location: MLABCELL_X65_Y2_N57
\disp_buf[41]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[41]~_wirecell_combout\ = ( !disp_buf(41) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(41),
	combout => \disp_buf[41]~_wirecell_combout\);

-- Location: FF_X65_Y2_N58
\disp_buf[45]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[41]~_wirecell_combout\,
	asdata => \disp_buf[49]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[45]~DUPLICATE_q\);

-- Location: LABCELL_X64_Y2_N18
\disp_buf~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~3_combout\ = ( !disp_buf(53) & ( \disp_buf[45]~DUPLICATE_q\ & ( \shift_dir~q\ ) ) ) # ( disp_buf(53) & ( !\disp_buf[45]~DUPLICATE_q\ & ( !\shift_dir~q\ ) ) ) # ( !disp_buf(53) & ( !\disp_buf[45]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111110011001100110000110011001100110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datae => ALT_INV_disp_buf(53),
	dataf => \ALT_INV_disp_buf[45]~DUPLICATE_q\,
	combout => \disp_buf~3_combout\);

-- Location: FF_X64_Y2_N20
\disp_buf[49]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(49));

-- Location: MLABCELL_X65_Y2_N54
\disp_buf[49]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[49]~_wirecell_combout\ = ( !disp_buf(49) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(49),
	combout => \disp_buf[49]~_wirecell_combout\);

-- Location: FF_X65_Y2_N56
\disp_buf[53]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[49]~_wirecell_combout\,
	asdata => \disp_buf[57]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(53));

-- Location: LABCELL_X68_Y2_N0
\disp_buf~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~8_combout\ = ( \shift_dir~q\ & ( !disp_buf(61) ) ) # ( !\shift_dir~q\ & ( !disp_buf(53) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(53),
	datac => ALT_INV_disp_buf(61),
	dataf => \ALT_INV_shift_dir~q\,
	combout => \disp_buf~8_combout\);

-- Location: FF_X68_Y2_N1
\disp_buf[57]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~8_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(57));

-- Location: MLABCELL_X65_Y2_N3
\disp_buf[57]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[57]~_wirecell_combout\ = !disp_buf(57)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(57),
	combout => \disp_buf[57]~_wirecell_combout\);

-- Location: FF_X65_Y2_N5
\disp_buf[61]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[57]~_wirecell_combout\,
	asdata => disp_buf(1),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(61));

-- Location: MLABCELL_X65_Y2_N12
\disp_buf[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[1]~feeder_combout\ = disp_buf(61)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(61),
	combout => \disp_buf[1]~feeder_combout\);

-- Location: FF_X65_Y2_N14
\disp_buf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[1]~feeder_combout\,
	asdata => disp_buf(5),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(1));

-- Location: MLABCELL_X65_Y2_N15
\disp_buf[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[5]~feeder_combout\ = disp_buf(1)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(1),
	combout => \disp_buf[5]~feeder_combout\);

-- Location: MLABCELL_X65_Y2_N0
\disp_buf[9]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[9]~_wirecell_combout\ = !disp_buf(9)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(9),
	combout => \disp_buf[9]~_wirecell_combout\);

-- Location: FF_X65_Y2_N17
\disp_buf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[5]~feeder_combout\,
	asdata => \disp_buf[9]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(5));

-- Location: MLABCELL_X65_Y2_N24
\disp_buf~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~18_combout\ = ( disp_buf(13) & ( (!disp_buf(5)) # (\shift_dir~q\) ) ) # ( !disp_buf(13) & ( (!disp_buf(5) & !\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000110000001100000011001111110011111100111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(5),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(13),
	combout => \disp_buf~18_combout\);

-- Location: FF_X65_Y2_N25
\disp_buf[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~18_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(9));

-- Location: MLABCELL_X65_Y2_N9
\disp_buf~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~23_combout\ = ( disp_buf(9) & ( (!\shift_dir~q\) # (disp_buf(17)) ) ) # ( !disp_buf(9) & ( (\shift_dir~q\ & disp_buf(17)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010110101111101011111010111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(17),
	dataf => ALT_INV_disp_buf(9),
	combout => \disp_buf~23_combout\);

-- Location: FF_X65_Y2_N10
\disp_buf[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~23_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(13));

-- Location: MLABCELL_X65_Y2_N6
\disp_buf~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~28_combout\ = ( disp_buf(13) & ( (!\shift_dir~q\) # (!\disp_buf[21]~DUPLICATE_q\) ) ) # ( !disp_buf(13) & ( (\shift_dir~q\ & !\disp_buf[21]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000010100000101000011111010111110101111101011111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => \ALT_INV_disp_buf[21]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(13),
	combout => \disp_buf~28_combout\);

-- Location: FF_X65_Y2_N7
\disp_buf[17]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~28_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[17]~DUPLICATE_q\);

-- Location: MLABCELL_X65_Y2_N48
\disp_buf[17]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[17]~_wirecell_combout\ = ( !\disp_buf[17]~DUPLICATE_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_disp_buf[17]~DUPLICATE_q\,
	combout => \disp_buf[17]~_wirecell_combout\);

-- Location: FF_X65_Y2_N49
\disp_buf[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[17]~_wirecell_combout\,
	asdata => \disp_buf[25]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(21));

-- Location: MLABCELL_X65_Y2_N51
\disp_buf~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~20_combout\ = ( disp_buf(29) & ( (!\shift_dir~q\ & !disp_buf(21)) ) ) # ( !disp_buf(29) & ( (!disp_buf(21)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111101010101111111110101010110101010000000001010101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(21),
	dataf => ALT_INV_disp_buf(29),
	combout => \disp_buf~20_combout\);

-- Location: FF_X65_Y2_N52
\disp_buf[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~20_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(25));

-- Location: MLABCELL_X65_Y2_N33
\disp_buf[25]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[25]~_wirecell_combout\ = ( !disp_buf(25) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(25),
	combout => \disp_buf[25]~_wirecell_combout\);

-- Location: FF_X65_Y2_N35
\disp_buf[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[25]~_wirecell_combout\,
	asdata => disp_buf(33),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(29));

-- Location: MLABCELL_X65_Y2_N30
\disp_buf[33]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[33]~feeder_combout\ = disp_buf(29)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(29),
	combout => \disp_buf[33]~feeder_combout\);

-- Location: MLABCELL_X65_Y2_N27
\disp_buf[37]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[37]~_wirecell_combout\ = ( !disp_buf(37) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(37),
	combout => \disp_buf[37]~_wirecell_combout\);

-- Location: FF_X65_Y2_N32
\disp_buf[33]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[33]~feeder_combout\,
	asdata => \disp_buf[37]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(33));

-- Location: MLABCELL_X65_Y2_N42
\disp_buf~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~14_combout\ = ( disp_buf(41) & ( (!disp_buf(33)) # (\shift_dir~q\) ) ) # ( !disp_buf(41) & ( (!\shift_dir~q\ & !disp_buf(33)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010001000100010001000100011011101110111011101110111011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => ALT_INV_disp_buf(33),
	dataf => ALT_INV_disp_buf(41),
	combout => \disp_buf~14_combout\);

-- Location: FF_X65_Y2_N44
\disp_buf[37]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~14_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(37));

-- Location: FF_X65_Y2_N59
\disp_buf[45]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[41]~_wirecell_combout\,
	asdata => \disp_buf[49]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(45));

-- Location: MLABCELL_X65_Y2_N45
\disp_buf~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~1_combout\ = ( disp_buf(45) & ( (!\shift_dir~q\ & disp_buf(37)) ) ) # ( !disp_buf(45) & ( (disp_buf(37)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101011111010111110101111100001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(37),
	dataf => ALT_INV_disp_buf(45),
	combout => \disp_buf~1_combout\);

-- Location: FF_X65_Y2_N46
\disp_buf[41]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(41));

-- Location: LABCELL_X64_Y2_N54
\disp_buf[46]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[46]~feeder_combout\ = disp_buf(42)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(42),
	combout => \disp_buf[46]~feeder_combout\);

-- Location: FF_X64_Y2_N56
\disp_buf[46]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[46]~feeder_combout\,
	asdata => \disp_buf[50]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(46));

-- Location: LABCELL_X64_Y2_N15
\disp_buf~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~5_combout\ = ( disp_buf(54) & ( (!disp_buf(46) & !\shift_dir~q\) ) ) # ( !disp_buf(54) & ( (!disp_buf(46)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111110101111101011111010111110100000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(46),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(54),
	combout => \disp_buf~5_combout\);

-- Location: FF_X64_Y2_N16
\disp_buf[50]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~5_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(50));

-- Location: LABCELL_X64_Y2_N57
\disp_buf[50]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[50]~_wirecell_combout\ = ( !disp_buf(50) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(50),
	combout => \disp_buf[50]~_wirecell_combout\);

-- Location: LABCELL_X68_Y2_N33
\disp_buf[58]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[58]~_wirecell_combout\ = ( !disp_buf(58) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(58),
	combout => \disp_buf[58]~_wirecell_combout\);

-- Location: FF_X64_Y2_N59
\disp_buf[54]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[50]~_wirecell_combout\,
	asdata => \disp_buf[58]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(54));

-- Location: LABCELL_X68_Y2_N3
\disp_buf~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~10_combout\ = ( disp_buf(62) & ( (!disp_buf(54)) # (\shift_dir~q\) ) ) # ( !disp_buf(62) & ( (!disp_buf(54) & !\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000101000001010000010101111101011111010111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(54),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(62),
	combout => \disp_buf~10_combout\);

-- Location: FF_X68_Y2_N4
\disp_buf[58]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~10_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(58));

-- Location: LABCELL_X68_Y2_N54
\disp_buf~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~13_combout\ = ( disp_buf(58) & ( (!\shift_dir~q\) # (!disp_buf(2)) ) ) # ( !disp_buf(58) & ( (\shift_dir~q\ & !disp_buf(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000001100000011000011111100111111001111110011111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(2),
	dataf => ALT_INV_disp_buf(58),
	combout => \disp_buf~13_combout\);

-- Location: FF_X68_Y2_N55
\disp_buf[62]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~13_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(62));

-- Location: LABCELL_X68_Y2_N24
\disp_buf[62]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[62]~_wirecell_combout\ = ( !disp_buf(62) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(62),
	combout => \disp_buf[62]~_wirecell_combout\);

-- Location: FF_X68_Y2_N26
\disp_buf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[62]~_wirecell_combout\,
	asdata => disp_buf(6),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(2));

-- Location: LABCELL_X68_Y2_N57
\disp_buf[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[6]~feeder_combout\ = disp_buf(2)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(2),
	combout => \disp_buf[6]~feeder_combout\);

-- Location: FF_X68_Y2_N59
\disp_buf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[6]~feeder_combout\,
	asdata => \disp_buf[10]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(6));

-- Location: LABCELL_X68_Y2_N42
\disp_buf~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~19_combout\ = ( disp_buf(6) & ( (\shift_dir~q\ & !disp_buf(14)) ) ) # ( !disp_buf(6) & ( (!\shift_dir~q\) # (!disp_buf(14)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110011111100111111001111110000110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(14),
	dataf => ALT_INV_disp_buf(6),
	combout => \disp_buf~19_combout\);

-- Location: FF_X68_Y2_N44
\disp_buf[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~19_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(10));

-- Location: LABCELL_X68_Y2_N27
\disp_buf[10]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[10]~_wirecell_combout\ = !disp_buf(10)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(10),
	combout => \disp_buf[10]~_wirecell_combout\);

-- Location: FF_X68_Y2_N29
\disp_buf[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[10]~_wirecell_combout\,
	asdata => disp_buf(18),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(14));

-- Location: LABCELL_X68_Y2_N45
\disp_buf[18]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[18]~feeder_combout\ = disp_buf(14)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(14),
	combout => \disp_buf[18]~feeder_combout\);

-- Location: FF_X68_Y2_N47
\disp_buf[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[18]~feeder_combout\,
	asdata => disp_buf(22),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(18));

-- Location: LABCELL_X68_Y2_N12
\disp_buf[22]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[22]~feeder_combout\ = disp_buf(18)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(18),
	combout => \disp_buf[22]~feeder_combout\);

-- Location: LABCELL_X63_Y2_N45
\disp_buf[26]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[26]~_wirecell_combout\ = ( !disp_buf(26) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(26),
	combout => \disp_buf[26]~_wirecell_combout\);

-- Location: FF_X68_Y2_N13
\disp_buf[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[22]~feeder_combout\,
	asdata => \disp_buf[26]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(22));

-- Location: LABCELL_X63_Y2_N42
\disp_buf~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~22_combout\ = (!\shift_dir~q\ & (!disp_buf(22))) # (\shift_dir~q\ & ((disp_buf(30))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000110110001101100011011000110110001101100011011000110110001101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => ALT_INV_disp_buf(22),
	datac => ALT_INV_disp_buf(30),
	combout => \disp_buf~22_combout\);

-- Location: FF_X63_Y2_N44
\disp_buf[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~22_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(26));

-- Location: FF_X63_Y2_N31
\disp_buf[34]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[30]~_wirecell_combout\,
	asdata => \disp_buf[38]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[34]~DUPLICATE_q\);

-- Location: LABCELL_X63_Y2_N21
\disp_buf~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~17_combout\ = ( \disp_buf[34]~DUPLICATE_q\ & ( (!\shift_dir~q\ & disp_buf(26)) ) ) # ( !\disp_buf[34]~DUPLICATE_q\ & ( (disp_buf(26)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101011111010111110101111100001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(26),
	dataf => \ALT_INV_disp_buf[34]~DUPLICATE_q\,
	combout => \disp_buf~17_combout\);

-- Location: FF_X63_Y2_N23
\disp_buf[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~17_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(30));

-- Location: LABCELL_X63_Y2_N30
\disp_buf[30]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[30]~_wirecell_combout\ = !disp_buf(30)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(30),
	combout => \disp_buf[30]~_wirecell_combout\);

-- Location: FF_X63_Y2_N32
\disp_buf[34]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[30]~_wirecell_combout\,
	asdata => \disp_buf[38]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(34));

-- Location: LABCELL_X63_Y2_N18
\disp_buf~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~15_combout\ = ( disp_buf(42) & ( (!\shift_dir~q\ & !disp_buf(34)) ) ) # ( !disp_buf(42) & ( (!disp_buf(34)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101110111011101110111011101110110001000100010001000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => ALT_INV_disp_buf(34),
	dataf => ALT_INV_disp_buf(42),
	combout => \disp_buf~15_combout\);

-- Location: FF_X63_Y2_N19
\disp_buf[38]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~15_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(38));

-- Location: LABCELL_X63_Y2_N39
\disp_buf[38]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[38]~_wirecell_combout\ = ( !disp_buf(38) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(38),
	combout => \disp_buf[38]~_wirecell_combout\);

-- Location: FF_X63_Y2_N41
\disp_buf[42]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[38]~_wirecell_combout\,
	asdata => disp_buf(46),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(42));

-- Location: FF_X64_Y2_N31
\disp_buf[43]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(43));

-- Location: LABCELL_X64_Y2_N0
\disp_buf[43]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[43]~_wirecell_combout\ = ( !disp_buf(43) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(43),
	combout => \disp_buf[43]~_wirecell_combout\);

-- Location: LABCELL_X66_Y2_N0
\disp_buf[51]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[51]~feeder_combout\ = disp_buf(47)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(47),
	combout => \disp_buf[51]~feeder_combout\);

-- Location: LABCELL_X66_Y2_N27
\disp_buf[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[7]~feeder_combout\ = disp_buf(3)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	combout => \disp_buf[7]~feeder_combout\);

-- Location: LABCELL_X66_Y2_N18
\disp_buf[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[11]~feeder_combout\ = disp_buf(7)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(7),
	combout => \disp_buf[11]~feeder_combout\);

-- Location: FF_X66_Y2_N20
\disp_buf[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[11]~feeder_combout\,
	asdata => \disp_buf[15]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(11));

-- Location: LABCELL_X66_Y2_N33
\disp_buf[31]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[31]~feeder_combout\ = disp_buf(27)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(27),
	combout => \disp_buf[31]~feeder_combout\);

-- Location: LABCELL_X64_Y2_N12
\disp_buf[35]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[35]~feeder_combout\ = disp_buf(31)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(31),
	combout => \disp_buf[35]~feeder_combout\);

-- Location: FF_X64_Y2_N14
\disp_buf[35]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[35]~feeder_combout\,
	asdata => \disp_buf[39]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(35));

-- Location: LABCELL_X64_Y2_N3
\disp_buf[39]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[39]~feeder_combout\ = disp_buf(35)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(35),
	combout => \disp_buf[39]~feeder_combout\);

-- Location: FF_X64_Y2_N5
\disp_buf[39]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[39]~feeder_combout\,
	asdata => \disp_buf[43]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[39]~DUPLICATE_q\);

-- Location: FF_X64_Y2_N13
\disp_buf[35]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[35]~feeder_combout\,
	asdata => \disp_buf[39]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[35]~DUPLICATE_q\);

-- Location: FF_X66_Y2_N34
\disp_buf[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[31]~feeder_combout\,
	asdata => \disp_buf[35]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(31));

-- Location: FF_X66_Y2_N41
\disp_buf[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[23]~_wirecell_combout\,
	asdata => disp_buf(31),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(27));

-- Location: LABCELL_X66_Y2_N30
\disp_buf~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~25_combout\ = ( disp_buf(19) & ( (!disp_buf(27) & \shift_dir~q\) ) ) # ( !disp_buf(19) & ( (!disp_buf(27)) # (!\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110011111100111111001111110000001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(27),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(19),
	combout => \disp_buf~25_combout\);

-- Location: FF_X66_Y2_N31
\disp_buf[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~25_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(23));

-- Location: LABCELL_X66_Y2_N39
\disp_buf[23]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[23]~_wirecell_combout\ = ( !disp_buf(23) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(23),
	combout => \disp_buf[23]~_wirecell_combout\);

-- Location: FF_X66_Y2_N23
\disp_buf[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[15]~_wirecell_combout\,
	asdata => \disp_buf[23]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(19));

-- Location: LABCELL_X66_Y2_N36
\disp_buf~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~24_combout\ = ( disp_buf(19) & ( (!\shift_dir~q\ & !disp_buf(11)) ) ) # ( !disp_buf(19) & ( (!disp_buf(11)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111001111110011111100111111001111000000110000001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(11),
	dataf => ALT_INV_disp_buf(19),
	combout => \disp_buf~24_combout\);

-- Location: FF_X66_Y2_N37
\disp_buf[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~24_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(15));

-- Location: LABCELL_X66_Y2_N21
\disp_buf[15]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[15]~_wirecell_combout\ = ( !disp_buf(15) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(15),
	combout => \disp_buf[15]~_wirecell_combout\);

-- Location: FF_X66_Y2_N19
\disp_buf[11]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[11]~feeder_combout\,
	asdata => \disp_buf[15]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[11]~DUPLICATE_q\);

-- Location: FF_X66_Y2_N29
\disp_buf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[7]~feeder_combout\,
	asdata => \disp_buf[11]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(7));

-- Location: FF_X66_Y2_N26
\disp_buf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[63]~_wirecell_combout\,
	asdata => disp_buf(7),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(3));

-- Location: LABCELL_X66_Y2_N15
\disp_buf~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~12_combout\ = ( disp_buf(59) & ( (!disp_buf(3) & \shift_dir~q\) ) ) # ( !disp_buf(59) & ( (!disp_buf(3)) # (!\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111011101110111011101110111000100010001000100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \disp_buf~12_combout\);

-- Location: FF_X66_Y2_N16
\disp_buf[63]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~12_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(63));

-- Location: LABCELL_X66_Y2_N24
\disp_buf[63]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[63]~_wirecell_combout\ = ( !disp_buf(63) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(63),
	combout => \disp_buf[63]~_wirecell_combout\);

-- Location: FF_X66_Y2_N5
\disp_buf[59]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[55]~_wirecell_combout\,
	asdata => \disp_buf[63]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(59));

-- Location: LABCELL_X68_Y2_N39
\disp_buf~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~6_combout\ = (!\shift_dir~q\ & (!disp_buf(51))) # (\shift_dir~q\ & ((!disp_buf(59))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011100010111000101110001011100010111000101110001011100010111000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(59),
	combout => \disp_buf~6_combout\);

-- Location: FF_X68_Y2_N40
\disp_buf[55]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~6_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(55));

-- Location: LABCELL_X66_Y2_N3
\disp_buf[55]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[55]~_wirecell_combout\ = !disp_buf(55)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	combout => \disp_buf[55]~_wirecell_combout\);

-- Location: FF_X66_Y2_N1
\disp_buf[51]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[51]~feeder_combout\,
	asdata => \disp_buf[55]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(51));

-- Location: FF_X64_Y2_N2
\disp_buf[47]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[43]~_wirecell_combout\,
	asdata => disp_buf(51),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(47));

-- Location: FF_X64_Y2_N4
\disp_buf[39]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[39]~feeder_combout\,
	asdata => \disp_buf[43]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(39));

-- Location: LABCELL_X64_Y2_N30
\disp_buf~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~0_combout\ = ( disp_buf(39) & ( (\shift_dir~q\ & !disp_buf(47)) ) ) # ( !disp_buf(39) & ( (!\shift_dir~q\) # (!disp_buf(47)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110011111100111111001111110000110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(47),
	dataf => ALT_INV_disp_buf(39),
	combout => \disp_buf~0_combout\);

-- Location: FF_X64_Y2_N32
\disp_buf[43]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[43]~DUPLICATE_q\);

-- Location: LABCELL_X63_Y2_N36
\display0|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~0_combout\ = ( \disp_buf[43]~DUPLICATE_q\ & ( (!disp_buf(40) & ((disp_buf(42)) # (disp_buf(41)))) # (disp_buf(40) & ((!disp_buf(41)) # (!disp_buf(42)))) ) ) # ( !\disp_buf[43]~DUPLICATE_q\ & ( (!disp_buf(40) & (disp_buf(41) & 
-- !disp_buf(42))) # (disp_buf(40) & (!disp_buf(41) $ (disp_buf(42)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110000101100001011000010110000101111110011111100111111001111110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(40),
	datab => ALT_INV_disp_buf(41),
	datac => ALT_INV_disp_buf(42),
	dataf => \ALT_INV_disp_buf[43]~DUPLICATE_q\,
	combout => \display0|aout[0]~0_combout\);

-- Location: LABCELL_X63_Y2_N33
\display0|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[1]~1_combout\ = (!disp_buf(40) & (((disp_buf(41))) # (disp_buf(42)))) # (disp_buf(40) & (((!disp_buf(41)) # (disp_buf(43)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111101001111111011110100111111101111010011111110111101001111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(40),
	datab => ALT_INV_disp_buf(42),
	datac => ALT_INV_disp_buf(41),
	datad => ALT_INV_disp_buf(43),
	combout => \display0|aout[1]~1_combout\);

-- Location: LABCELL_X63_Y2_N51
\display0|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~2_combout\ = ( disp_buf(41) & ( disp_buf(40) & ( (!disp_buf(42) & \disp_buf[43]~DUPLICATE_q\) ) ) ) # ( !disp_buf(41) & ( disp_buf(40) & ( (disp_buf(42) & !\disp_buf[43]~DUPLICATE_q\) ) ) ) # ( disp_buf(41) & ( !disp_buf(40) & ( 
-- !disp_buf(42) $ (!\disp_buf[43]~DUPLICATE_q\) ) ) ) # ( !disp_buf(41) & ( !disp_buf(40) & ( (\disp_buf[43]~DUPLICATE_q\) # (disp_buf(42)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111111111010101011010101001010101000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(42),
	datad => \ALT_INV_disp_buf[43]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(41),
	dataf => ALT_INV_disp_buf(40),
	combout => \display0|aout[2]~2_combout\);

-- Location: LABCELL_X63_Y2_N54
\display0|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~3_combout\ = ( disp_buf(41) & ( \disp_buf[43]~DUPLICATE_q\ & ( (disp_buf(42)) # (disp_buf(40)) ) ) ) # ( !disp_buf(41) & ( \disp_buf[43]~DUPLICATE_q\ & ( (!disp_buf(40) & disp_buf(42)) ) ) ) # ( disp_buf(41) & ( 
-- !\disp_buf[43]~DUPLICATE_q\ & ( (disp_buf(42)) # (disp_buf(40)) ) ) ) # ( !disp_buf(41) & ( !\disp_buf[43]~DUPLICATE_q\ & ( !disp_buf(40) $ (!disp_buf(42)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101101001011010010111110101111100001010000010100101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(40),
	datac => ALT_INV_disp_buf(42),
	datae => ALT_INV_disp_buf(41),
	dataf => \ALT_INV_disp_buf[43]~DUPLICATE_q\,
	combout => \display0|aout[3]~3_combout\);

-- Location: LABCELL_X63_Y2_N3
\display0|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~4_combout\ = ( disp_buf(41) & ( disp_buf(40) & ( !disp_buf(42) $ (\disp_buf[43]~DUPLICATE_q\) ) ) ) # ( !disp_buf(41) & ( disp_buf(40) & ( (disp_buf(42) & \disp_buf[43]~DUPLICATE_q\) ) ) ) # ( disp_buf(41) & ( !disp_buf(40) & ( 
-- (!disp_buf(42) & \disp_buf[43]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001010101000000000010101011010101001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(42),
	datad => \ALT_INV_disp_buf[43]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(41),
	dataf => ALT_INV_disp_buf(40),
	combout => \display0|aout[4]~4_combout\);

-- Location: LABCELL_X63_Y2_N6
\display0|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~5_combout\ = ( disp_buf(40) & ( (!disp_buf(41) & (\disp_buf[43]~DUPLICATE_q\)) # (disp_buf(41) & (!\disp_buf[43]~DUPLICATE_q\ & disp_buf(42))) ) ) # ( !disp_buf(40) & ( (disp_buf(41) & \disp_buf[43]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001100001100001111000000110000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(41),
	datac => \ALT_INV_disp_buf[43]~DUPLICATE_q\,
	datad => ALT_INV_disp_buf(42),
	dataf => ALT_INV_disp_buf(40),
	combout => \display0|aout[5]~5_combout\);

-- Location: LABCELL_X63_Y2_N9
\display0|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~6_combout\ = ( \disp_buf[43]~DUPLICATE_q\ & ( (!disp_buf(41) & ((disp_buf(42)))) # (disp_buf(41) & (!disp_buf(40) & !disp_buf(42))) ) ) # ( !\disp_buf[43]~DUPLICATE_q\ & ( (!disp_buf(40) & (disp_buf(41) & disp_buf(42))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000010000000100000001000101100001011000010110000101100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(40),
	datab => ALT_INV_disp_buf(41),
	datac => ALT_INV_disp_buf(42),
	dataf => \ALT_INV_disp_buf[43]~DUPLICATE_q\,
	combout => \display0|aout[6]~6_combout\);

-- Location: LABCELL_X64_Y2_N9
\display1|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~0_combout\ = ( \disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(46) & ((!disp_buf(44)))) # (disp_buf(46) & (!disp_buf(47))) ) ) # ( !\disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(47) & ((!disp_buf(46)) # (disp_buf(44)))) # (disp_buf(47) & 
-- (!disp_buf(44) $ (!disp_buf(46)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011101101100110101110110110011011001100101010101100110010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(47),
	datab => ALT_INV_disp_buf(44),
	datad => ALT_INV_disp_buf(46),
	dataf => \ALT_INV_disp_buf[45]~DUPLICATE_q\,
	combout => \display1|aout[0]~0_combout\);

-- Location: LABCELL_X64_Y2_N48
\display1|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~1_combout\ = ( \disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(44)) # (disp_buf(46)) ) ) # ( !\disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(47)) # (disp_buf(44)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100110011111111110011001111001111110011111100111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(44),
	datac => ALT_INV_disp_buf(46),
	datad => ALT_INV_disp_buf(47),
	dataf => \ALT_INV_disp_buf[45]~DUPLICATE_q\,
	combout => \display1|aout[1]~1_combout\);

-- Location: LABCELL_X64_Y2_N51
\display1|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~2_combout\ = ( \disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(47) & ((disp_buf(44)))) # (disp_buf(47) & (disp_buf(46))) ) ) # ( !\disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(46) & ((!disp_buf(47)))) # (disp_buf(46) & (disp_buf(44) & 
-- disp_buf(47))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101000010001101010100001000100110011010101010011001101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(46),
	datab => ALT_INV_disp_buf(44),
	datad => ALT_INV_disp_buf(47),
	dataf => \ALT_INV_disp_buf[45]~DUPLICATE_q\,
	combout => \display1|aout[2]~2_combout\);

-- Location: LABCELL_X64_Y2_N42
\display1|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[3]~3_combout\ = ( \disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(44) & (disp_buf(47) & !disp_buf(46))) # (disp_buf(44) & ((disp_buf(46)))) ) ) # ( !\disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(44)) # (disp_buf(46)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111111001111110011111100111101000011010000110100001101000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(47),
	datab => ALT_INV_disp_buf(44),
	datac => ALT_INV_disp_buf(46),
	dataf => \ALT_INV_disp_buf[45]~DUPLICATE_q\,
	combout => \display1|aout[3]~3_combout\);

-- Location: LABCELL_X64_Y2_N39
\display1|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~4_combout\ = ( \disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(47) & (!disp_buf(44) & disp_buf(46))) ) ) # ( !\disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(47) & (!disp_buf(44) $ (!disp_buf(46)))) # (disp_buf(47) & (!disp_buf(44) & !disp_buf(46))) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110011010001000011001101000100000000000100010000000000010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(47),
	datab => ALT_INV_disp_buf(44),
	datad => ALT_INV_disp_buf(46),
	dataf => \ALT_INV_disp_buf[45]~DUPLICATE_q\,
	combout => \display1|aout[4]~4_combout\);

-- Location: LABCELL_X64_Y2_N45
\display1|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~5_combout\ = ( \disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(47) & !disp_buf(44)) ) ) # ( !\disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(47) & (disp_buf(44))) # (disp_buf(47) & (!disp_buf(44) & disp_buf(46))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001001100110001000100110011010001000100010001000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(47),
	datab => ALT_INV_disp_buf(44),
	datad => ALT_INV_disp_buf(46),
	dataf => \ALT_INV_disp_buf[45]~DUPLICATE_q\,
	combout => \display1|aout[5]~5_combout\);

-- Location: LABCELL_X64_Y2_N36
\display1|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~6_combout\ = ( \disp_buf[45]~DUPLICATE_q\ & ( (!disp_buf(47) & disp_buf(46)) ) ) # ( !\disp_buf[45]~DUPLICATE_q\ & ( (disp_buf(44) & (!disp_buf(47) $ (disp_buf(46)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000000011001100000000001100000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(44),
	datac => ALT_INV_disp_buf(47),
	datad => ALT_INV_disp_buf(46),
	dataf => \ALT_INV_disp_buf[45]~DUPLICATE_q\,
	combout => \display1|aout[6]~6_combout\);

-- Location: FF_X64_Y2_N19
\disp_buf[49]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[49]~DUPLICATE_q\);

-- Location: LABCELL_X70_Y2_N48
\display2|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~0_combout\ = ( \disp_buf[49]~DUPLICATE_q\ & ( (!disp_buf(51) & ((\disp_buf[48]~DUPLICATE_q\) # (disp_buf(50)))) # (disp_buf(51) & (!disp_buf(50) $ (\disp_buf[48]~DUPLICATE_q\))) ) ) # ( !\disp_buf[49]~DUPLICATE_q\ & ( (!disp_buf(50) & 
-- (!disp_buf(51))) # (disp_buf(50) & ((!\disp_buf[48]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011101110001000101110111000100001100110101110110110011010111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datab => ALT_INV_disp_buf(50),
	datad => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	combout => \display2|aout[0]~0_combout\);

-- Location: LABCELL_X70_Y2_N21
\display2|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~1_combout\ = ( \disp_buf[49]~DUPLICATE_q\ & ( (!disp_buf(51)) # (\disp_buf[48]~DUPLICATE_q\) ) ) # ( !\disp_buf[49]~DUPLICATE_q\ & ( (!disp_buf(50)) # (!\disp_buf[48]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111110000111111111111000010101010111111111010101011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datac => ALT_INV_disp_buf(50),
	datad => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	combout => \display2|aout[1]~1_combout\);

-- Location: LABCELL_X70_Y2_N51
\display2|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~2_combout\ = ( \disp_buf[49]~DUPLICATE_q\ & ( (!disp_buf(51) & (disp_buf(50))) # (disp_buf(51) & (!disp_buf(50) & \disp_buf[48]~DUPLICATE_q\)) ) ) # ( !\disp_buf[49]~DUPLICATE_q\ & ( (!disp_buf(51) & ((\disp_buf[48]~DUPLICATE_q\))) # 
-- (disp_buf(51) & (!disp_buf(50))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010011101110010001001110111000100010011001100010001001100110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datab => ALT_INV_disp_buf(50),
	datad => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	combout => \display2|aout[2]~2_combout\);

-- Location: LABCELL_X70_Y2_N24
\display2|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~3_combout\ = (!\disp_buf[48]~DUPLICATE_q\ & (((disp_buf(51) & disp_buf(50))) # (\disp_buf[49]~DUPLICATE_q\))) # (\disp_buf[48]~DUPLICATE_q\ & (((!disp_buf(50)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001111111001100000111111100110000011111110011000001111111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datab => ALT_INV_disp_buf(50),
	datac => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	datad => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	combout => \display2|aout[3]~3_combout\);

-- Location: LABCELL_X70_Y2_N27
\display2|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~4_combout\ = (!disp_buf(50) & (!disp_buf(51) & (!\disp_buf[48]~DUPLICATE_q\))) # (disp_buf(50) & (\disp_buf[49]~DUPLICATE_q\ & (!disp_buf(51) $ (!\disp_buf[48]~DUPLICATE_q\))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010010010100000001001001010000000100100101000000010010010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datab => ALT_INV_disp_buf(50),
	datac => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	datad => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	combout => \display2|aout[4]~4_combout\);

-- Location: LABCELL_X70_Y2_N54
\display2|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~5_combout\ = (!disp_buf(51) & ((!\disp_buf[49]~DUPLICATE_q\ $ (\disp_buf[48]~DUPLICATE_q\)))) # (disp_buf(51) & (!disp_buf(50) & (\disp_buf[49]~DUPLICATE_q\ & !\disp_buf[48]~DUPLICATE_q\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010010000001010101001000000101010100100000010101010010000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datab => ALT_INV_disp_buf(50),
	datac => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	datad => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	combout => \display2|aout[5]~5_combout\);

-- Location: LABCELL_X70_Y2_N57
\display2|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~6_combout\ = (!\disp_buf[49]~DUPLICATE_q\ & (!disp_buf(51) & (!disp_buf(50)))) # (\disp_buf[49]~DUPLICATE_q\ & (\disp_buf[48]~DUPLICATE_q\ & (!disp_buf(51) $ (!disp_buf(50)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100000000110100010000000011010001000000001101000100000000110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datab => ALT_INV_disp_buf(50),
	datac => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	datad => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	combout => \display2|aout[6]~6_combout\);

-- Location: LABCELL_X68_Y2_N30
\display3|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~0_combout\ = (!disp_buf(54) & ((!disp_buf(52) & ((disp_buf(55)) # (disp_buf(53)))) # (disp_buf(52) & (!disp_buf(53))))) # (disp_buf(54) & (!disp_buf(55) $ (((disp_buf(53)) # (disp_buf(52))))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110111010000111011011101000011101101110100001110110111010000111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(52),
	datab => ALT_INV_disp_buf(53),
	datac => ALT_INV_disp_buf(55),
	datad => ALT_INV_disp_buf(54),
	combout => \display3|aout[0]~0_combout\);

-- Location: LABCELL_X70_Y2_N3
\display3|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~1_combout\ = ( disp_buf(53) & ( (!disp_buf(52)) # (disp_buf(54)) ) ) # ( !disp_buf(53) & ( (disp_buf(52)) # (disp_buf(55)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111111111111010101011111111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(54),
	datac => ALT_INV_disp_buf(55),
	datad => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(53),
	combout => \display3|aout[1]~1_combout\);

-- Location: LABCELL_X70_Y2_N9
\display3|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~2_combout\ = ( disp_buf(53) & ( (!disp_buf(55) & (disp_buf(54))) # (disp_buf(55) & ((disp_buf(52)))) ) ) # ( !disp_buf(53) & ( (!disp_buf(54) & (disp_buf(55))) # (disp_buf(54) & (!disp_buf(55) & disp_buf(52))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101001011010000010100101101001010000010111110101000001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(54),
	datac => ALT_INV_disp_buf(55),
	datad => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(53),
	combout => \display3|aout[2]~2_combout\);

-- Location: LABCELL_X70_Y2_N0
\display3|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~3_combout\ = ( disp_buf(53) & ( (!disp_buf(54) & (!disp_buf(55) & !disp_buf(52))) # (disp_buf(54) & ((disp_buf(52)))) ) ) # ( !disp_buf(53) & ( (!disp_buf(52)) # (disp_buf(54)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111101010101111111110101010110001000010101011000100001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(54),
	datab => ALT_INV_disp_buf(55),
	datad => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(53),
	combout => \display3|aout[3]~3_combout\);

-- Location: LABCELL_X70_Y2_N18
\display3|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~4_combout\ = ( disp_buf(53) & ( (disp_buf(55) & (disp_buf(54) & !disp_buf(52))) ) ) # ( !disp_buf(53) & ( (!disp_buf(55) & (!disp_buf(54) & !disp_buf(52))) # (disp_buf(55) & (!disp_buf(54) $ (!disp_buf(52)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001100110000110000110011000000000011000000000000001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(55),
	datac => ALT_INV_disp_buf(54),
	datad => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(53),
	combout => \display3|aout[4]~4_combout\);

-- Location: LABCELL_X70_Y2_N15
\display3|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~5_combout\ = ( disp_buf(53) & ( (disp_buf(55) & !disp_buf(52)) ) ) # ( !disp_buf(53) & ( (!disp_buf(55) & (disp_buf(54) & !disp_buf(52))) # (disp_buf(55) & ((disp_buf(52)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100001101000011010000110100001100110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(54),
	datab => ALT_INV_disp_buf(55),
	datac => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(53),
	combout => \display3|aout[5]~5_combout\);

-- Location: LABCELL_X70_Y2_N12
\display3|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~6_combout\ = ( disp_buf(53) & ( (disp_buf(54) & disp_buf(55)) ) ) # ( !disp_buf(53) & ( (disp_buf(52) & (!disp_buf(54) $ (!disp_buf(55)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001100110000000000110011000010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(54),
	datab => ALT_INV_disp_buf(55),
	datad => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(53),
	combout => \display3|aout[6]~6_combout\);

-- Location: FF_X68_Y2_N5
\disp_buf[58]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~10_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[58]~DUPLICATE_q\);

-- Location: LABCELL_X67_Y2_N24
\display4|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[0]~0_combout\ = ( \disp_buf[58]~DUPLICATE_q\ & ( disp_buf(56) & ( disp_buf(57) ) ) ) # ( !\disp_buf[58]~DUPLICATE_q\ & ( disp_buf(56) & ( !disp_buf(59) ) ) ) # ( \disp_buf[58]~DUPLICATE_q\ & ( !disp_buf(56) & ( (!disp_buf(59)) # 
-- (!disp_buf(57)) ) ) ) # ( !\disp_buf[58]~DUPLICATE_q\ & ( !disp_buf(56) & ( !disp_buf(59) $ (disp_buf(57)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110000110011111111111100110011001100110011000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(59),
	datad => ALT_INV_disp_buf(57),
	datae => \ALT_INV_disp_buf[58]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(56),
	combout => \display4|aout[0]~0_combout\);

-- Location: LABCELL_X68_Y2_N18
\display4|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[1]~1_combout\ = ( disp_buf(58) & ( (!disp_buf(57) & (!disp_buf(56))) # (disp_buf(57) & ((!disp_buf(59)) # (disp_buf(56)))) ) ) # ( !disp_buf(58) & ( (!disp_buf(57)) # ((!disp_buf(59)) # (disp_buf(56))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111001111111111111100111111110011110000111111001111000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(57),
	datac => ALT_INV_disp_buf(56),
	datad => ALT_INV_disp_buf(59),
	dataf => ALT_INV_disp_buf(58),
	combout => \display4|aout[1]~1_combout\);

-- Location: LABCELL_X67_Y2_N57
\display4|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[2]~2_combout\ = ( !\disp_buf[58]~DUPLICATE_q\ & ( disp_buf(59) & ( (!disp_buf(57)) # (disp_buf(56)) ) ) ) # ( \disp_buf[58]~DUPLICATE_q\ & ( !disp_buf(59) & ( (disp_buf(56)) # (disp_buf(57)) ) ) ) # ( !\disp_buf[58]~DUPLICATE_q\ & ( 
-- !disp_buf(59) & ( (!disp_buf(57) & disp_buf(56)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100001111110011111111001111110011110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(57),
	datac => ALT_INV_disp_buf(56),
	datae => \ALT_INV_disp_buf[58]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \display4|aout[2]~2_combout\);

-- Location: LABCELL_X67_Y2_N12
\display4|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[3]~3_combout\ = ( !\disp_buf[58]~DUPLICATE_q\ & ( disp_buf(56) ) ) # ( \disp_buf[58]~DUPLICATE_q\ & ( !disp_buf(56) & ( (disp_buf(57)) # (disp_buf(59)) ) ) ) # ( !\disp_buf[58]~DUPLICATE_q\ & ( !disp_buf(56) & ( disp_buf(57) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111001100111111111111111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(59),
	datad => ALT_INV_disp_buf(57),
	datae => \ALT_INV_disp_buf[58]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(56),
	combout => \display4|aout[3]~3_combout\);

-- Location: LABCELL_X68_Y2_N48
\display4|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[4]~4_combout\ = ( disp_buf(58) & ( (disp_buf(57) & (!disp_buf(56) $ (!disp_buf(59)))) ) ) # ( !disp_buf(58) & ( (!disp_buf(56) & !disp_buf(59)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000000000011001100000000001100110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(57),
	datac => ALT_INV_disp_buf(56),
	datad => ALT_INV_disp_buf(59),
	dataf => ALT_INV_disp_buf(58),
	combout => \display4|aout[4]~4_combout\);

-- Location: LABCELL_X67_Y2_N9
\display4|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[5]~5_combout\ = ( !\disp_buf[58]~DUPLICATE_q\ & ( disp_buf(59) & ( (disp_buf(57) & !disp_buf(56)) ) ) ) # ( \disp_buf[58]~DUPLICATE_q\ & ( !disp_buf(59) & ( !disp_buf(57) $ (disp_buf(56)) ) ) ) # ( !\disp_buf[58]~DUPLICATE_q\ & ( 
-- !disp_buf(59) & ( !disp_buf(57) $ (disp_buf(56)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001111000011110000111100001100110000001100000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(57),
	datac => ALT_INV_disp_buf(56),
	datae => \ALT_INV_disp_buf[58]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \display4|aout[5]~5_combout\);

-- Location: LABCELL_X68_Y2_N51
\display4|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[6]~6_combout\ = ( disp_buf(58) & ( (disp_buf(56) & (disp_buf(57) & !disp_buf(59))) ) ) # ( !disp_buf(58) & ( (!disp_buf(57) & ((!disp_buf(59)))) # (disp_buf(57) & (disp_buf(56) & disp_buf(59))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000101111100000000010100000101000000000000010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(56),
	datac => ALT_INV_disp_buf(57),
	datad => ALT_INV_disp_buf(59),
	dataf => ALT_INV_disp_buf(58),
	combout => \display4|aout[6]~6_combout\);

-- Location: LABCELL_X70_Y2_N30
\display5|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[0]~0_combout\ = ( \disp_buf[60]~DUPLICATE_q\ & ( (!disp_buf(62) & (disp_buf(63))) # (disp_buf(62) & ((!disp_buf(61)))) ) ) # ( !\disp_buf[60]~DUPLICATE_q\ & ( (!disp_buf(62) & (!disp_buf(63) $ (disp_buf(61)))) # (disp_buf(62) & 
-- ((disp_buf(61)) # (disp_buf(63)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001011110010111100101111001011101110010011100100111001001110010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datab => ALT_INV_disp_buf(63),
	datac => ALT_INV_disp_buf(61),
	dataf => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	combout => \display5|aout[0]~0_combout\);

-- Location: LABCELL_X70_Y2_N33
\display5|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[1]~1_combout\ = ( \disp_buf[60]~DUPLICATE_q\ & ( (!disp_buf(62)) # (!disp_buf(61)) ) ) # ( !\disp_buf[60]~DUPLICATE_q\ & ( (disp_buf(61)) # (disp_buf(63)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111111111111101010101111111110101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datac => ALT_INV_disp_buf(63),
	datad => ALT_INV_disp_buf(61),
	dataf => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	combout => \display5|aout[1]~1_combout\);

-- Location: LABCELL_X70_Y2_N36
\display5|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[2]~2_combout\ = ( \disp_buf[60]~DUPLICATE_q\ & ( (!disp_buf(62) & ((!disp_buf(63)) # (disp_buf(61)))) # (disp_buf(62) & (disp_buf(63))) ) ) # ( !\disp_buf[60]~DUPLICATE_q\ & ( (!disp_buf(62) & (!disp_buf(63) & disp_buf(61))) # (disp_buf(62) 
-- & (disp_buf(63) & !disp_buf(61))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000110001000000100011000100010011001101110111001100110111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datab => ALT_INV_disp_buf(63),
	datad => ALT_INV_disp_buf(61),
	dataf => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	combout => \display5|aout[2]~2_combout\);

-- Location: LABCELL_X70_Y2_N39
\display5|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[3]~3_combout\ = ( \disp_buf[60]~DUPLICATE_q\ & ( !disp_buf(62) ) ) # ( !\disp_buf[60]~DUPLICATE_q\ & ( (!disp_buf(61)) # ((disp_buf(62) & !disp_buf(63))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111101000100111111110100010010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datab => ALT_INV_disp_buf(63),
	datad => ALT_INV_disp_buf(61),
	dataf => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	combout => \display5|aout[3]~3_combout\);

-- Location: LABCELL_X70_Y2_N42
\display5|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[4]~4_combout\ = ( \disp_buf[60]~DUPLICATE_q\ & ( (disp_buf(62) & (disp_buf(63) & !disp_buf(61))) ) ) # ( !\disp_buf[60]~DUPLICATE_q\ & ( (!disp_buf(62) & (disp_buf(63))) # (disp_buf(62) & (!disp_buf(63) & !disp_buf(61))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110011000100010011001100010001000010001000000000001000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datab => ALT_INV_disp_buf(63),
	datad => ALT_INV_disp_buf(61),
	dataf => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	combout => \display5|aout[4]~4_combout\);

-- Location: LABCELL_X70_Y2_N45
\display5|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[5]~5_combout\ = ( \disp_buf[60]~DUPLICATE_q\ & ( (!disp_buf(63)) # (disp_buf(61)) ) ) # ( !\disp_buf[60]~DUPLICATE_q\ & ( (!disp_buf(63) & ((disp_buf(61)) # (disp_buf(62)))) # (disp_buf(63) & ((!disp_buf(61)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111111110000010111111111000011110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datac => ALT_INV_disp_buf(63),
	datad => ALT_INV_disp_buf(61),
	dataf => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	combout => \display5|aout[5]~5_combout\);

-- Location: LABCELL_X70_Y2_N6
\display5|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[6]~6_combout\ = ( disp_buf(62) & ( (!disp_buf(63)) # ((!\disp_buf[60]~DUPLICATE_q\) # (disp_buf(61))) ) ) # ( !disp_buf(62) & ( (!disp_buf(63) & ((!\disp_buf[60]~DUPLICATE_q\) # (disp_buf(61)))) # (disp_buf(63) & ((!disp_buf(61)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111001111001100111100111100110011111100111111111111110011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(63),
	datac => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	datad => ALT_INV_disp_buf(61),
	dataf => ALT_INV_disp_buf(62),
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


