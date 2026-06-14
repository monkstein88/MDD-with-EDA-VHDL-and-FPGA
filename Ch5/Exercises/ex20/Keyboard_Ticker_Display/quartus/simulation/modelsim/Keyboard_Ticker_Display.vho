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

-- DATE "08/14/2022 23:27:27"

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
	HEX0 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX1 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX2 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX3 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX4 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX5 : BUFFER std_logic_vector(6 DOWNTO 0);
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
SIGNAL \ps2keyboard|clk_debounce|init_state~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift[0]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~2_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~3_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|is_LOW~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output~combout\ : std_logic;
SIGNAL \ps2_dat~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~0_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[4]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|index~0_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|done~0_combout\ : std_logic;
SIGNAL \ps2keyboard|done~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|done~q\ : std_logic;
SIGNAL \ps2keyboard|ready~feeder_combout\ : std_logic;
SIGNAL \SV.chk2~q\ : std_logic;
SIGNAL \SV.ack1~q\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \SV.rdy2~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \SV.rdy1~q\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \ack~q\ : std_logic;
SIGNAL \ps2keyboard|ready~q\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \SV.chk1~q\ : std_logic;
SIGNAL \code_fifo[0][4]~q\ : std_logic;
SIGNAL \ps2keyboard|Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~1_combout\ : std_logic;
SIGNAL \code_fifo[0][7]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[6]~2_combout\ : std_logic;
SIGNAL \code_fifo[0][6]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[2]~6_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[2]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][2]~q\ : std_logic;
SIGNAL \Equal14~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[5]~3_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[5]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][5]~q\ : std_logic;
SIGNAL \ps2keyboard|Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[0]~5_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[0]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][0]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[1]~7_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[1]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][1]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[3]~4_combout\ : std_logic;
SIGNAL \code_fifo[0][3]~q\ : std_logic;
SIGNAL \code_fifo[0][4]~DUPLICATE_q\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \Equal12~0_combout\ : std_logic;
SIGNAL \text_sel~0_combout\ : std_logic;
SIGNAL \Equal16~0_combout\ : std_logic;
SIGNAL \text_sel~1_combout\ : std_logic;
SIGNAL \code_fifo[1][0]~q\ : std_logic;
SIGNAL \code_fifo[2][0]~q\ : std_logic;
SIGNAL \code_fifo[1][1]~q\ : std_logic;
SIGNAL \code_fifo[2][1]~q\ : std_logic;
SIGNAL \Equal6~1_combout\ : std_logic;
SIGNAL \code_fifo[1][6]~q\ : std_logic;
SIGNAL \code_fifo[2][6]~q\ : std_logic;
SIGNAL \code_fifo[1][7]~q\ : std_logic;
SIGNAL \code_fifo[2][7]~q\ : std_logic;
SIGNAL \code_fifo[1][4]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[1][4]~q\ : std_logic;
SIGNAL \code_fifo[2][4]~q\ : std_logic;
SIGNAL \code_fifo[1][5]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[1][5]~q\ : std_logic;
SIGNAL \code_fifo[2][5]~q\ : std_logic;
SIGNAL \code_fifo[1][2]~q\ : std_logic;
SIGNAL \code_fifo[2][2]~q\ : std_logic;
SIGNAL \code_fifo[1][3]~q\ : std_logic;
SIGNAL \code_fifo[2][3]~q\ : std_logic;
SIGNAL \Equal6~0_combout\ : std_logic;
SIGNAL \Equal5~0_combout\ : std_logic;
SIGNAL \Receive_and_Shift~0_combout\ : std_logic;
SIGNAL \code_fifo[1][0]~DUPLICATE_q\ : std_logic;
SIGNAL \Equal7~0_combout\ : std_logic;
SIGNAL \Receive_and_Shift~1_combout\ : std_logic;
SIGNAL \text_sel[1]~6_combout\ : std_logic;
SIGNAL \text_sel[1]~5_combout\ : std_logic;
SIGNAL \text_sel[1]~4_combout\ : std_logic;
SIGNAL \text_sel[1]~7_combout\ : std_logic;
SIGNAL \Equal14~1_combout\ : std_logic;
SIGNAL \Equal11~0_combout\ : std_logic;
SIGNAL \text_sel[1]~2_combout\ : std_logic;
SIGNAL \text_sel[1]~3_combout\ : std_logic;
SIGNAL \direction~0_combout\ : std_logic;
SIGNAL \text_sel[1]~8_combout\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \direction~2_combout\ : std_logic;
SIGNAL \go~0_combout\ : std_logic;
SIGNAL \direction~1_combout\ : std_logic;
SIGNAL \go~1_combout\ : std_logic;
SIGNAL \go~q\ : std_logic;
SIGNAL \Equal24~0_combout\ : std_logic;
SIGNAL \SW_val~8_combout\ : std_logic;
SIGNAL \Equal15~0_combout\ : std_logic;
SIGNAL \Equal14~2_combout\ : std_logic;
SIGNAL \Equal13~0_combout\ : std_logic;
SIGNAL \SW_val~2_combout\ : std_logic;
SIGNAL \Equal16~1_combout\ : std_logic;
SIGNAL \SW_val[0]~11_combout\ : std_logic;
SIGNAL \Equal22~0_combout\ : std_logic;
SIGNAL \SW_val~12_combout\ : std_logic;
SIGNAL \Equal18~0_combout\ : std_logic;
SIGNAL \SW_val[0]~4_combout\ : std_logic;
SIGNAL \Equal20~0_combout\ : std_logic;
SIGNAL \SW_val[0]~5_combout\ : std_logic;
SIGNAL \Equal27~0_combout\ : std_logic;
SIGNAL \SW_val[0]~6_combout\ : std_logic;
SIGNAL \text_sel[1]~10_combout\ : std_logic;
SIGNAL \Equal25~0_combout\ : std_logic;
SIGNAL \Equal21~0_combout\ : std_logic;
SIGNAL \SW_val~1_combout\ : std_logic;
SIGNAL \Equal28~0_combout\ : std_logic;
SIGNAL \SW_val[0]~7_combout\ : std_logic;
SIGNAL \SW_val~9_combout\ : std_logic;
SIGNAL \SW_val~10_combout\ : std_logic;
SIGNAL \SW_val~0_combout\ : std_logic;
SIGNAL \SW_val~3_combout\ : std_logic;
SIGNAL \SW_val[1]~DUPLICATE_q\ : std_logic;
SIGNAL \SW_val[2]~DUPLICATE_q\ : std_logic;
SIGNAL \SW_val[0]~DUPLICATE_q\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_2~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_2~6\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_2~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_2~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_2~9_sumout\ : std_logic;
SIGNAL \Add0~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~6\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~7\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \Receive_and_Shift~2_combout\ : std_logic;
SIGNAL \ESC_key_on~0_combout\ : std_logic;
SIGNAL \ESC_key_on~q\ : std_logic;
SIGNAL \display_clock~0_combout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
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
SIGNAL \Div0|auto_generated|divider|divider|StageOut[20]~63_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~9_sumout\ : std_logic;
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
SIGNAL \Div0|auto_generated|divider|divider|op_21~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[27]~60_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[21]~58_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_20~5_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[21]~59_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_21~1_sumout\ : std_logic;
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
SIGNAL \Div0|auto_generated|divider|divider|op_22~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[39]~73_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[32]~75_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[31]~70_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[33]~65_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_22~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[33]~68_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_23~1_sumout\ : std_logic;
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
SIGNAL \LessThan0~26_combout\ : std_logic;
SIGNAL \display_clock:loopcount[17]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~19_combout\ : std_logic;
SIGNAL \LessThan0~27_combout\ : std_logic;
SIGNAL \LessThan0~20_combout\ : std_logic;
SIGNAL \LessThan0~25_combout\ : std_logic;
SIGNAL \LessThan0~28_combout\ : std_logic;
SIGNAL \Add1~94\ : std_logic;
SIGNAL \Add1~89_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[24]~q\ : std_logic;
SIGNAL \LessThan0~30_combout\ : std_logic;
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
SIGNAL \display_clock:loopcount[10]~DUPLICATE_q\ : std_logic;
SIGNAL \display_clock:loopcount[13]~DUPLICATE_q\ : std_logic;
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
SIGNAL \Div0|auto_generated|divider|divider|op_3~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[57]~34_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[57]~37_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_3~13_sumout\ : std_logic;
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
SIGNAL \Div0|auto_generated|divider|divider|op_4~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[63]~38_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_4~9_sumout\ : std_logic;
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
SIGNAL \LessThan0~16_combout\ : std_logic;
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
SIGNAL \LessThan0~10_combout\ : std_logic;
SIGNAL \LessThan0~17_combout\ : std_logic;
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
SIGNAL \LessThan0~11_combout\ : std_logic;
SIGNAL \LessThan0~15_combout\ : std_logic;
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
SIGNAL \LessThan0~18_combout\ : std_logic;
SIGNAL \LessThan0~13_combout\ : std_logic;
SIGNAL \LessThan0~12_combout\ : std_logic;
SIGNAL \LessThan0~14_combout\ : std_logic;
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
SIGNAL \Div0|auto_generated|divider|divider|StageOut[93]~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_9~9_sumout\ : std_logic;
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
SIGNAL \Div0|auto_generated|divider|divider|StageOut[102]~28_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[105]~12_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[105]~16_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[103]~22_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_11~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[115]~24_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[115]~25_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~9_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~26\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~10\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~18\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[111]~20_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~13_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_12~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~22\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~14\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~6_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~1_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[123]~30_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_14~13_sumout\ : std_logic;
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
SIGNAL \display_clock:loopcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~7_combout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \LessThan0~8_combout\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \LessThan0~6_combout\ : std_logic;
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
SIGNAL \LessThan0~22_combout\ : std_logic;
SIGNAL \LessThan0~21_combout\ : std_logic;
SIGNAL \LessThan0~23_combout\ : std_logic;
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
SIGNAL \LessThan0~24_combout\ : std_logic;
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
SIGNAL \Add1~97_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[22]~q\ : std_logic;
SIGNAL \Add1~98\ : std_logic;
SIGNAL \Add1~93_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[23]~q\ : std_logic;
SIGNAL \LessThan0~29_combout\ : std_logic;
SIGNAL \slow_clock~0_combout\ : std_logic;
SIGNAL \slow_clock~q\ : std_logic;
SIGNAL \Selector6~0_combout\ : std_logic;
SIGNAL \Ticker_display~0_combout\ : std_logic;
SIGNAL \TICKER.init1~q\ : std_logic;
SIGNAL \Selector7~0_combout\ : std_logic;
SIGNAL \TICKER.init2~q\ : std_logic;
SIGNAL \Selector8~0_combout\ : std_logic;
SIGNAL \TICKER.shift1~q\ : std_logic;
SIGNAL \TICKER.shift2~q\ : std_logic;
SIGNAL \align[6]~feeder_combout\ : std_logic;
SIGNAL \align[7]~feeder_combout\ : std_logic;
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
SIGNAL \align[2]~DUPLICATE_q\ : std_logic;
SIGNAL \align[3]~feeder_combout\ : std_logic;
SIGNAL \align[4]~feeder_combout\ : std_logic;
SIGNAL \align[5]~feeder_combout\ : std_logic;
SIGNAL \Equal33~1_combout\ : std_logic;
SIGNAL \Equal33~2_combout\ : std_logic;
SIGNAL \Equal33~0_combout\ : std_logic;
SIGNAL \direction~4_combout\ : std_logic;
SIGNAL \Equal3~0_combout\ : std_logic;
SIGNAL \Equal3~1_combout\ : std_logic;
SIGNAL \direction~3_combout\ : std_logic;
SIGNAL \direction~5_combout\ : std_logic;
SIGNAL \direction~q\ : std_logic;
SIGNAL \shift_dir~0_combout\ : std_logic;
SIGNAL \shift_dir~q\ : std_logic;
SIGNAL \text_sel~9_combout\ : std_logic;
SIGNAL \TICKER.init2~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[63]~5_combout\ : std_logic;
SIGNAL \disp_buf[57]~DUPLICATE_q\ : std_logic;
SIGNAL \Selector36~0_combout\ : std_logic;
SIGNAL \Selector40~0_combout\ : std_logic;
SIGNAL \disp_buf[33]~24_combout\ : std_logic;
SIGNAL \Selector44~0_combout\ : std_logic;
SIGNAL \Selector48~0_combout\ : std_logic;
SIGNAL \Selector52~0_combout\ : std_logic;
SIGNAL \Selector56~0_combout\ : std_logic;
SIGNAL \Selector60~0_combout\ : std_logic;
SIGNAL \disp_buf[13]~31_combout\ : std_logic;
SIGNAL \Selector64~0_combout\ : std_logic;
SIGNAL \Selector68~0_combout\ : std_logic;
SIGNAL \disp_buf[5]~25_combout\ : std_logic;
SIGNAL \Selector72~0_combout\ : std_logic;
SIGNAL \Selector12~0_combout\ : std_logic;
SIGNAL \Selector16~0_combout\ : std_logic;
SIGNAL \disp_buf[49]~DUPLICATE_q\ : std_logic;
SIGNAL \Selector20~0_combout\ : std_logic;
SIGNAL \Selector24~0_combout\ : std_logic;
SIGNAL \Selector28~0_combout\ : std_logic;
SIGNAL \Selector32~0_combout\ : std_logic;
SIGNAL \disp_buf[41]~9_combout\ : std_logic;
SIGNAL \Selector26~0_combout\ : std_logic;
SIGNAL \Selector22~0_combout\ : std_logic;
SIGNAL \disp_buf[51]~11_combout\ : std_logic;
SIGNAL \Selector18~0_combout\ : std_logic;
SIGNAL \Selector14~0_combout\ : std_logic;
SIGNAL \Selector10~0_combout\ : std_logic;
SIGNAL \Selector70~0_combout\ : std_logic;
SIGNAL \Selector66~0_combout\ : std_logic;
SIGNAL \disp_buf[7]~DUPLICATE_q\ : std_logic;
SIGNAL \Selector62~0_combout\ : std_logic;
SIGNAL \disp_buf[11]~27_combout\ : std_logic;
SIGNAL \Selector58~0_combout\ : std_logic;
SIGNAL \Selector54~0_combout\ : std_logic;
SIGNAL \Selector50~0_combout\ : std_logic;
SIGNAL \disp_buf[23]~34_combout\ : std_logic;
SIGNAL \Selector46~0_combout\ : std_logic;
SIGNAL \Selector42~0_combout\ : std_logic;
SIGNAL \Selector38~0_combout\ : std_logic;
SIGNAL \disp_buf[35]~23_combout\ : std_logic;
SIGNAL \Selector34~0_combout\ : std_logic;
SIGNAL \disp_buf[39]~20_combout\ : std_logic;
SIGNAL \Selector30~0_combout\ : std_logic;
SIGNAL \displ_text~0_combout\ : std_logic;
SIGNAL \disp_buf[28]~1_combout\ : std_logic;
SIGNAL \Selector37~0_combout\ : std_logic;
SIGNAL \disp_buf[36]~21_combout\ : std_logic;
SIGNAL \Selector41~0_combout\ : std_logic;
SIGNAL \Selector45~0_combout\ : std_logic;
SIGNAL \disp_buf[28]~3_combout\ : std_logic;
SIGNAL \disp_buf[28]~_emulated_q\ : std_logic;
SIGNAL \disp_buf[28]~2_combout\ : std_logic;
SIGNAL \Selector49~0_combout\ : std_logic;
SIGNAL \disp_buf[24]~36_combout\ : std_logic;
SIGNAL \Selector53~0_combout\ : std_logic;
SIGNAL \Selector57~0_combout\ : std_logic;
SIGNAL \disp_buf[16]~38_combout\ : std_logic;
SIGNAL \Selector61~0_combout\ : std_logic;
SIGNAL \disp_buf[12]~32_combout\ : std_logic;
SIGNAL \Selector65~0_combout\ : std_logic;
SIGNAL \disp_buf[8]~28_combout\ : std_logic;
SIGNAL \Selector69~0_combout\ : std_logic;
SIGNAL \disp_buf[4]~26_combout\ : std_logic;
SIGNAL \Selector73~0_combout\ : std_logic;
SIGNAL \Selector13~0_combout\ : std_logic;
SIGNAL \disp_buf[60]~18_combout\ : std_logic;
SIGNAL \Selector17~0_combout\ : std_logic;
SIGNAL \Selector21~0_combout\ : std_logic;
SIGNAL \disp_buf[52]~14_combout\ : std_logic;
SIGNAL \Selector25~0_combout\ : std_logic;
SIGNAL \Selector29~0_combout\ : std_logic;
SIGNAL \Selector33~0_combout\ : std_logic;
SIGNAL \Selector35~0_combout\ : std_logic;
SIGNAL \disp_buf[38]~22_combout\ : std_logic;
SIGNAL \Selector39~0_combout\ : std_logic;
SIGNAL \Selector43~0_combout\ : std_logic;
SIGNAL \Selector47~0_combout\ : std_logic;
SIGNAL \disp_buf[26]~30_combout\ : std_logic;
SIGNAL \Selector51~0_combout\ : std_logic;
SIGNAL \disp_buf[22]~37_combout\ : std_logic;
SIGNAL \Selector55~0_combout\ : std_logic;
SIGNAL \disp_buf[18]~39_combout\ : std_logic;
SIGNAL \Selector59~0_combout\ : std_logic;
SIGNAL \disp_buf[14]~33_combout\ : std_logic;
SIGNAL \disp_buf[6]~DUPLICATE_q\ : std_logic;
SIGNAL \Selector63~0_combout\ : std_logic;
SIGNAL \Selector67~0_combout\ : std_logic;
SIGNAL \Selector71~0_combout\ : std_logic;
SIGNAL \Selector11~0_combout\ : std_logic;
SIGNAL \disp_buf[62]~19_combout\ : std_logic;
SIGNAL \Selector15~0_combout\ : std_logic;
SIGNAL \Selector19~0_combout\ : std_logic;
SIGNAL \Selector23~0_combout\ : std_logic;
SIGNAL \Selector27~0_combout\ : std_logic;
SIGNAL \Selector31~0_combout\ : std_logic;
SIGNAL \disp_buf[42]~10_combout\ : std_logic;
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
SIGNAL \ps2keyboard|rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \Div0|auto_generated|divider|divider|selnose\ : std_logic_vector(649 DOWNTO 0);
SIGNAL disp_buf : std_logic_vector(63 DOWNTO 0);
SIGNAL align : std_logic_vector(15 DOWNTO 0);
SIGNAL \ps2keyboard|scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL text_sel : std_logic_vector(1 DOWNTO 0);
SIGNAL \Div0|auto_generated|divider|divider|StageOut\ : std_logic_vector(149 DOWNTO 0);
SIGNAL SW_val : std_logic_vector(3 DOWNTO 0);
SIGNAL \Div0|auto_generated|divider|divider|sel\ : std_logic_vector(129 DOWNTO 0);
SIGNAL \ps2keyboard|clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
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
SIGNAL ALT_INV_disp_buf : std_logic_vector(63 DOWNTO 0);
SIGNAL ALT_INV_align : std_logic_vector(15 DOWNTO 0);
SIGNAL \ALT_INV_SW_val[2]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_SW_val[1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_TICKER.init2~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[57]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[49]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[17]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[10]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[13]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[6]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[7]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_align[2]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_ps2_clk~input_o\ : std_logic;
SIGNAL \ALT_INV_ps2_dat~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_disp_buf[28]~1_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~86_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~85_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[140]~84_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~83_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~82_combout\ : std_logic;
SIGNAL \ALT_INV_SV.ack1~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_done~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~81_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[141]~80_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~79_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~78_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~77_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~4_combout\ : std_logic;
SIGNAL \ALT_INV_displ_text~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector45~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[1]~7_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[2]~6_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.rdy2~q\ : std_logic;
SIGNAL \ALT_INV_ack~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_done~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver~0_combout\ : std_logic;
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
SIGNAL \ps2keyboard|ALT_INV_rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_SV.rdy1~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_ready~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[0]~q\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~11_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~9_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~8_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~6_combout\ : std_logic;
SIGNAL \ALT_INV_Equal27~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~5_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val[0]~4_combout\ : std_logic;
SIGNAL \ALT_INV_Equal16~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal20~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal28~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal24~0_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel[1]~10_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal14~2_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal22~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal13~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal21~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal25~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW_val~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal18~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal15~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.chk1~q\ : std_logic;
SIGNAL \ALT_INV_go~0_combout\ : std_logic;
SIGNAL \ALT_INV_display_clock~0_combout\ : std_logic;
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
SIGNAL \ALT_INV_Receive_and_Shift~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~0_combout\ : std_logic;
SIGNAL \ALT_INV_direction~4_combout\ : std_logic;
SIGNAL \ALT_INV_direction~3_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~1_combout\ : std_logic;
SIGNAL \ALT_INV_direction~2_combout\ : std_logic;
SIGNAL \ALT_INV_direction~1_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel[1]~7_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel[1]~6_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel[1]~5_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel[1]~4_combout\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal7~0_combout\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift~0_combout\ : std_logic;
SIGNAL \ALT_INV_direction~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.chk2~q\ : std_logic;
SIGNAL \ALT_INV_Equal6~1_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][0]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][1]~q\ : std_logic;
SIGNAL \ALT_INV_Equal6~0_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][2]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][3]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][4]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][5]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][6]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][7]~q\ : std_logic;
SIGNAL \ALT_INV_Equal5~0_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][1]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][2]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][3]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][5]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][6]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][7]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][0]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][4]~q\ : std_logic;
SIGNAL \ALT_INV_Equal11~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal14~1_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel[1]~3_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel[1]~2_combout\ : std_logic;
SIGNAL \ALT_INV_text_sel~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal14~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal12~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][1]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][2]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][0]~q\ : std_logic;
SIGNAL \ALT_INV_Equal16~0_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][3]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][5]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][6]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][7]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][4]~q\ : std_logic;
SIGNAL \ALT_INV_go~q\ : std_logic;
SIGNAL \ALT_INV_slow_clock~q\ : std_logic;
SIGNAL \ALT_INV_Ticker_display~0_combout\ : std_logic;
SIGNAL \ALT_INV_ESC_key_on~q\ : std_logic;
SIGNAL \ALT_INV_direction~q\ : std_logic;
SIGNAL ALT_INV_text_sel : std_logic_vector(1 DOWNTO 0);
SIGNAL \ALT_INV_TICKER.init2~q\ : std_logic;
SIGNAL \ALT_INV_TICKER.init1~q\ : std_logic;
SIGNAL \ALT_INV_Equal33~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal33~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal33~0_combout\ : std_logic;
SIGNAL \ALT_INV_shift_dir~q\ : std_logic;
SIGNAL \ALT_INV_TICKER.shift2~q\ : std_logic;
SIGNAL \display5|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display4|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display3|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display2|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display1|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display0|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \ALT_INV_Selector32~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector31~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector22~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector21~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector13~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector11~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector34~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector37~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector35~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector38~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector40~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector68~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector69~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector62~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector65~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector47~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector60~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector61~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector59~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector50~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector49~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector51~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector57~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector55~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_17~17_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_16~21_sumout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\ : std_logic;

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
ALT_INV_align(11) <= NOT align(11);
ALT_INV_align(12) <= NOT align(12);
ALT_INV_align(13) <= NOT align(13);
ALT_INV_align(14) <= NOT align(14);
ALT_INV_align(7) <= NOT align(7);
ALT_INV_align(0) <= NOT align(0);
ALT_INV_align(3) <= NOT align(3);
ALT_INV_align(4) <= NOT align(4);
ALT_INV_align(5) <= NOT align(5);
ALT_INV_align(1) <= NOT align(1);
ALT_INV_align(6) <= NOT align(6);
ALT_INV_align(8) <= NOT align(8);
ALT_INV_align(9) <= NOT align(9);
ALT_INV_align(10) <= NOT align(10);
ALT_INV_disp_buf(59) <= NOT disp_buf(59);
ALT_INV_disp_buf(54) <= NOT disp_buf(54);
ALT_INV_disp_buf(47) <= NOT disp_buf(47);
ALT_INV_disp_buf(45) <= NOT disp_buf(45);
\ALT_INV_SW_val[2]~DUPLICATE_q\ <= NOT \SW_val[2]~DUPLICATE_q\;
\ALT_INV_SW_val[0]~DUPLICATE_q\ <= NOT \SW_val[0]~DUPLICATE_q\;
\ALT_INV_SW_val[1]~DUPLICATE_q\ <= NOT \SW_val[1]~DUPLICATE_q\;
\ALT_INV_code_fifo[1][0]~DUPLICATE_q\ <= NOT \code_fifo[1][0]~DUPLICATE_q\;
\ALT_INV_code_fifo[0][4]~DUPLICATE_q\ <= NOT \code_fifo[0][4]~DUPLICATE_q\;
\ALT_INV_TICKER.init2~DUPLICATE_q\ <= NOT \TICKER.init2~DUPLICATE_q\;
\ALT_INV_disp_buf[57]~DUPLICATE_q\ <= NOT \disp_buf[57]~DUPLICATE_q\;
\ALT_INV_disp_buf[49]~DUPLICATE_q\ <= NOT \disp_buf[49]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[17]~DUPLICATE_q\ <= NOT \display_clock:loopcount[17]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[10]~DUPLICATE_q\ <= NOT \display_clock:loopcount[10]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[13]~DUPLICATE_q\ <= NOT \display_clock:loopcount[13]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\ <= NOT \display_clock:loopcount[7]~DUPLICATE_q\;
\ALT_INV_disp_buf[6]~DUPLICATE_q\ <= NOT \disp_buf[6]~DUPLICATE_q\;
\ALT_INV_disp_buf[7]~DUPLICATE_q\ <= NOT \disp_buf[7]~DUPLICATE_q\;
\ALT_INV_align[2]~DUPLICATE_q\ <= NOT \align[2]~DUPLICATE_q\;
\ALT_INV_ps2_clk~input_o\ <= NOT \ps2_clk~input_o\;
\ALT_INV_ps2_dat~input_o\ <= NOT \ps2_dat~input_o\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_disp_buf[28]~1_combout\ <= NOT \disp_buf[28]~1_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~86_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[139]~86_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~85_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[139]~85_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[140]~84_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[140]~84_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~83_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[133]~83_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~82_combout\ <= NOT \Div0|auto_generated|divider|divider|StageOut[133]~82_combout\;
ALT_INV_disp_buf(20) <= NOT disp_buf(20);
\ALT_INV_SV.ack1~q\ <= NOT \SV.ack1~q\;
\ps2keyboard|ALT_INV_done~0_combout\ <= NOT \ps2keyboard|done~0_combout\;
\ps2keyboard|ALT_INV_Equal1~1_combout\ <= NOT \ps2keyboard|Equal1~1_combout\;
\ps2keyboard|ALT_INV_Equal0~1_combout\ <= NOT \ps2keyboard|Equal0~1_combout\;
\ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\ <= NOT \ps2keyboard|clk_debounce|is_LOW~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_shift\(4) <= NOT \ps2keyboard|clk_debounce|shift\(4);
\ps2keyboard|clk_debounce|ALT_INV_shift\(3) <= NOT \ps2keyboard|clk_debounce|shift\(3);
\ps2keyboard|clk_debounce|ALT_INV_shift\(2) <= NOT \ps2keyboard|clk_debounce|shift\(2);
\ps2keyboard|clk_debounce|ALT_INV_shift\(1) <= NOT \ps2keyboard|clk_debounce|shift\(1);
\ps2keyboard|clk_debounce|ALT_INV_shift\(0) <= NOT \ps2keyboard|clk_debounce|shift\(0);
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
\ALT_INV_Selector45~0_combout\ <= NOT \Selector45~0_combout\;
ALT_INV_disp_buf(24) <= NOT disp_buf(24);
ALT_INV_disp_buf(21) <= NOT disp_buf(21);
\ps2keyboard|ALT_INV_rxbuf[1]~7_combout\ <= NOT \ps2keyboard|rxbuf[1]~7_combout\;
\ps2keyboard|ALT_INV_rxbuf[2]~6_combout\ <= NOT \ps2keyboard|rxbuf[2]~6_combout\;
\ps2keyboard|ALT_INV_Equal1~0_combout\ <= NOT \ps2keyboard|Equal1~0_combout\;
\ps2keyboard|ALT_INV_Equal0~0_combout\ <= NOT \ps2keyboard|Equal0~0_combout\;
\ALT_INV_SV.rdy2~q\ <= NOT \SV.rdy2~q\;
\ALT_INV_ack~q\ <= NOT \ack~q\;
\ps2keyboard|ALT_INV_done~q\ <= NOT \ps2keyboard|done~q\;
\ps2keyboard|clk_debounce|ALT_INV_init_state~q\ <= NOT \ps2keyboard|clk_debounce|init_state~q\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ <= NOT \ps2keyboard|clk_debounce|output_deb~q\;
\ps2keyboard|ALT_INV_rxbuf[4]~0_combout\ <= NOT \ps2keyboard|rxbuf[4]~0_combout\;
\ps2keyboard|ALT_INV_receiver~0_combout\ <= NOT \ps2keyboard|receiver~0_combout\;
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
\ps2keyboard|ALT_INV_rxbuf\(1) <= NOT \ps2keyboard|rxbuf\(1);
\ps2keyboard|ALT_INV_rxbuf\(2) <= NOT \ps2keyboard|rxbuf\(2);
\ps2keyboard|ALT_INV_rxbuf\(0) <= NOT \ps2keyboard|rxbuf\(0);
\ps2keyboard|ALT_INV_rxbuf\(3) <= NOT \ps2keyboard|rxbuf\(3);
\ps2keyboard|ALT_INV_rxbuf\(5) <= NOT \ps2keyboard|rxbuf\(5);
\ps2keyboard|ALT_INV_rxbuf\(6) <= NOT \ps2keyboard|rxbuf\(6);
\ps2keyboard|ALT_INV_rxbuf\(7) <= NOT \ps2keyboard|rxbuf\(7);
\ALT_INV_SV.rdy1~q\ <= NOT \SV.rdy1~q\;
\ps2keyboard|ALT_INV_ready~q\ <= NOT \ps2keyboard|ready~q\;
\ps2keyboard|ALT_INV_receiver:index[1]~q\ <= NOT \ps2keyboard|receiver:index[1]~q\;
\ps2keyboard|ALT_INV_receiver:index[2]~q\ <= NOT \ps2keyboard|receiver:index[2]~q\;
\ps2keyboard|ALT_INV_receiver:index[3]~q\ <= NOT \ps2keyboard|receiver:index[3]~q\;
\ps2keyboard|ALT_INV_receiver:index[4]~q\ <= NOT \ps2keyboard|receiver:index[4]~q\;
\ps2keyboard|ALT_INV_receiver:index[0]~q\ <= NOT \ps2keyboard|receiver:index[0]~q\;
\ps2keyboard|ALT_INV_rxbuf\(4) <= NOT \ps2keyboard|rxbuf\(4);
\ALT_INV_SW_val[0]~11_combout\ <= NOT \SW_val[0]~11_combout\;
\ALT_INV_SW_val~9_combout\ <= NOT \SW_val~9_combout\;
\ALT_INV_SW_val~8_combout\ <= NOT \SW_val~8_combout\;
\ALT_INV_SW_val[0]~6_combout\ <= NOT \SW_val[0]~6_combout\;
\ALT_INV_Equal27~0_combout\ <= NOT \Equal27~0_combout\;
\ALT_INV_SW_val[0]~5_combout\ <= NOT \SW_val[0]~5_combout\;
\ALT_INV_SW_val[0]~4_combout\ <= NOT \SW_val[0]~4_combout\;
\ALT_INV_Equal16~1_combout\ <= NOT \Equal16~1_combout\;
\ALT_INV_Equal20~0_combout\ <= NOT \Equal20~0_combout\;
\ALT_INV_Equal28~0_combout\ <= NOT \Equal28~0_combout\;
\ALT_INV_Equal24~0_combout\ <= NOT \Equal24~0_combout\;
\ALT_INV_text_sel[1]~10_combout\ <= NOT \text_sel[1]~10_combout\;
\ALT_INV_SW_val~2_combout\ <= NOT \SW_val~2_combout\;
\ALT_INV_Equal14~2_combout\ <= NOT \Equal14~2_combout\;
\ALT_INV_SW_val~1_combout\ <= NOT \SW_val~1_combout\;
\ALT_INV_Equal22~0_combout\ <= NOT \Equal22~0_combout\;
\ALT_INV_Equal13~0_combout\ <= NOT \Equal13~0_combout\;
\ALT_INV_Equal21~0_combout\ <= NOT \Equal21~0_combout\;
\ALT_INV_Equal25~0_combout\ <= NOT \Equal25~0_combout\;
\ALT_INV_SW_val~0_combout\ <= NOT \SW_val~0_combout\;
\ALT_INV_Equal18~0_combout\ <= NOT \Equal18~0_combout\;
\ALT_INV_Equal15~0_combout\ <= NOT \Equal15~0_combout\;
ALT_INV_disp_buf(27) <= NOT disp_buf(27);
ALT_INV_disp_buf(10) <= NOT disp_buf(10);
ALT_INV_disp_buf(8) <= NOT disp_buf(8);
ALT_INV_disp_buf(9) <= NOT disp_buf(9);
ALT_INV_disp_buf(11) <= NOT disp_buf(11);
ALT_INV_disp_buf(30) <= NOT disp_buf(30);
ALT_INV_disp_buf(29) <= NOT disp_buf(29);
\ALT_INV_SV.chk1~q\ <= NOT \SV.chk1~q\;
\ALT_INV_go~0_combout\ <= NOT \go~0_combout\;
\ALT_INV_display_clock~0_combout\ <= NOT \display_clock~0_combout\;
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
\ALT_INV_Receive_and_Shift~2_combout\ <= NOT \Receive_and_Shift~2_combout\;
\ALT_INV_Equal3~1_combout\ <= NOT \Equal3~1_combout\;
\ALT_INV_Equal3~0_combout\ <= NOT \Equal3~0_combout\;
\ALT_INV_direction~4_combout\ <= NOT \direction~4_combout\;
\ALT_INV_direction~3_combout\ <= NOT \direction~3_combout\;
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ALT_INV_Equal2~1_combout\ <= NOT \Equal2~1_combout\;
\ALT_INV_direction~2_combout\ <= NOT \direction~2_combout\;
\ALT_INV_direction~1_combout\ <= NOT \direction~1_combout\;
ALT_INV_disp_buf(4) <= NOT disp_buf(4);
ALT_INV_disp_buf(5) <= NOT disp_buf(5);
ALT_INV_disp_buf(34) <= NOT disp_buf(34);
ALT_INV_disp_buf(32) <= NOT disp_buf(32);
ALT_INV_disp_buf(33) <= NOT disp_buf(33);
\ALT_INV_text_sel[1]~7_combout\ <= NOT \text_sel[1]~7_combout\;
\ALT_INV_text_sel[1]~6_combout\ <= NOT \text_sel[1]~6_combout\;
\ALT_INV_text_sel[1]~5_combout\ <= NOT \text_sel[1]~5_combout\;
\ALT_INV_text_sel[1]~4_combout\ <= NOT \text_sel[1]~4_combout\;
\ALT_INV_Receive_and_Shift~1_combout\ <= NOT \Receive_and_Shift~1_combout\;
\ALT_INV_Equal7~0_combout\ <= NOT \Equal7~0_combout\;
\ALT_INV_Receive_and_Shift~0_combout\ <= NOT \Receive_and_Shift~0_combout\;
\ALT_INV_direction~0_combout\ <= NOT \direction~0_combout\;
\ALT_INV_SV.chk2~q\ <= NOT \SV.chk2~q\;
\ALT_INV_Equal6~1_combout\ <= NOT \Equal6~1_combout\;
\ALT_INV_code_fifo[2][0]~q\ <= NOT \code_fifo[2][0]~q\;
\ALT_INV_code_fifo[2][1]~q\ <= NOT \code_fifo[2][1]~q\;
\ALT_INV_Equal6~0_combout\ <= NOT \Equal6~0_combout\;
\ALT_INV_code_fifo[2][2]~q\ <= NOT \code_fifo[2][2]~q\;
\ALT_INV_code_fifo[2][3]~q\ <= NOT \code_fifo[2][3]~q\;
\ALT_INV_code_fifo[2][4]~q\ <= NOT \code_fifo[2][4]~q\;
\ALT_INV_code_fifo[2][5]~q\ <= NOT \code_fifo[2][5]~q\;
\ALT_INV_code_fifo[2][6]~q\ <= NOT \code_fifo[2][6]~q\;
\ALT_INV_code_fifo[2][7]~q\ <= NOT \code_fifo[2][7]~q\;
\ALT_INV_Equal5~0_combout\ <= NOT \Equal5~0_combout\;
\ALT_INV_code_fifo[1][1]~q\ <= NOT \code_fifo[1][1]~q\;
\ALT_INV_code_fifo[1][2]~q\ <= NOT \code_fifo[1][2]~q\;
\ALT_INV_code_fifo[1][3]~q\ <= NOT \code_fifo[1][3]~q\;
\ALT_INV_code_fifo[1][5]~q\ <= NOT \code_fifo[1][5]~q\;
\ALT_INV_code_fifo[1][6]~q\ <= NOT \code_fifo[1][6]~q\;
\ALT_INV_code_fifo[1][7]~q\ <= NOT \code_fifo[1][7]~q\;
\ALT_INV_code_fifo[1][0]~q\ <= NOT \code_fifo[1][0]~q\;
\ALT_INV_code_fifo[1][4]~q\ <= NOT \code_fifo[1][4]~q\;
\ALT_INV_Equal11~0_combout\ <= NOT \Equal11~0_combout\;
\ALT_INV_Equal14~1_combout\ <= NOT \Equal14~1_combout\;
\ALT_INV_text_sel[1]~3_combout\ <= NOT \text_sel[1]~3_combout\;
\ALT_INV_text_sel[1]~2_combout\ <= NOT \text_sel[1]~2_combout\;
\ALT_INV_text_sel~0_combout\ <= NOT \text_sel~0_combout\;
\ALT_INV_Equal14~0_combout\ <= NOT \Equal14~0_combout\;
\ALT_INV_Equal12~0_combout\ <= NOT \Equal12~0_combout\;
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\ALT_INV_code_fifo[0][1]~q\ <= NOT \code_fifo[0][1]~q\;
\ALT_INV_code_fifo[0][2]~q\ <= NOT \code_fifo[0][2]~q\;
\ALT_INV_code_fifo[0][0]~q\ <= NOT \code_fifo[0][0]~q\;
\ALT_INV_Equal16~0_combout\ <= NOT \Equal16~0_combout\;
\ALT_INV_code_fifo[0][3]~q\ <= NOT \code_fifo[0][3]~q\;
\ALT_INV_code_fifo[0][5]~q\ <= NOT \code_fifo[0][5]~q\;
\ALT_INV_code_fifo[0][6]~q\ <= NOT \code_fifo[0][6]~q\;
\ALT_INV_code_fifo[0][7]~q\ <= NOT \code_fifo[0][7]~q\;
\ALT_INV_code_fifo[0][4]~q\ <= NOT \code_fifo[0][4]~q\;
\ALT_INV_go~q\ <= NOT \go~q\;
\ALT_INV_slow_clock~q\ <= NOT \slow_clock~q\;
\ALT_INV_Ticker_display~0_combout\ <= NOT \Ticker_display~0_combout\;
\ALT_INV_ESC_key_on~q\ <= NOT \ESC_key_on~q\;
ALT_INV_disp_buf(35) <= NOT disp_buf(35);
\ALT_INV_direction~q\ <= NOT \direction~q\;
ALT_INV_disp_buf(38) <= NOT disp_buf(38);
ALT_INV_disp_buf(36) <= NOT disp_buf(36);
ALT_INV_disp_buf(37) <= NOT disp_buf(37);
ALT_INV_text_sel(1) <= NOT text_sel(1);
ALT_INV_text_sel(0) <= NOT text_sel(0);
\ALT_INV_TICKER.init2~q\ <= NOT \TICKER.init2~q\;
\ALT_INV_TICKER.init1~q\ <= NOT \TICKER.init1~q\;
\ALT_INV_Equal33~2_combout\ <= NOT \Equal33~2_combout\;
\ALT_INV_Equal33~1_combout\ <= NOT \Equal33~1_combout\;
ALT_INV_align(15) <= NOT align(15);
\ALT_INV_Equal33~0_combout\ <= NOT \Equal33~0_combout\;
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
\ALT_INV_Selector32~0_combout\ <= NOT \Selector32~0_combout\;
\ALT_INV_Selector31~0_combout\ <= NOT \Selector31~0_combout\;
\ALT_INV_Selector22~0_combout\ <= NOT \Selector22~0_combout\;
\ALT_INV_Selector21~0_combout\ <= NOT \Selector21~0_combout\;
\ALT_INV_Selector13~0_combout\ <= NOT \Selector13~0_combout\;
\ALT_INV_Selector11~0_combout\ <= NOT \Selector11~0_combout\;
\ALT_INV_Selector34~0_combout\ <= NOT \Selector34~0_combout\;
\ALT_INV_Selector37~0_combout\ <= NOT \Selector37~0_combout\;
\ALT_INV_Selector35~0_combout\ <= NOT \Selector35~0_combout\;
\ALT_INV_Selector38~0_combout\ <= NOT \Selector38~0_combout\;
\ALT_INV_Selector40~0_combout\ <= NOT \Selector40~0_combout\;
\ALT_INV_Selector68~0_combout\ <= NOT \Selector68~0_combout\;
\ALT_INV_Selector69~0_combout\ <= NOT \Selector69~0_combout\;
\ALT_INV_Selector62~0_combout\ <= NOT \Selector62~0_combout\;
\ALT_INV_Selector65~0_combout\ <= NOT \Selector65~0_combout\;
\ALT_INV_Selector47~0_combout\ <= NOT \Selector47~0_combout\;
\ALT_INV_Selector60~0_combout\ <= NOT \Selector60~0_combout\;
\ALT_INV_Selector61~0_combout\ <= NOT \Selector61~0_combout\;
\ALT_INV_Selector59~0_combout\ <= NOT \Selector59~0_combout\;
\ALT_INV_Selector50~0_combout\ <= NOT \Selector50~0_combout\;
\ALT_INV_Selector49~0_combout\ <= NOT \Selector49~0_combout\;
\ALT_INV_Selector51~0_combout\ <= NOT \Selector51~0_combout\;
\ALT_INV_Selector57~0_combout\ <= NOT \Selector57~0_combout\;
\ALT_INV_Selector55~0_combout\ <= NOT \Selector55~0_combout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~25_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_17~17_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_17~17_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_16~21_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_16~21_sumout\;
\Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\ <= NOT \Div0|auto_generated|divider|divider|op_15~25_sumout\;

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

-- Location: MLABCELL_X65_Y7_N6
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

-- Location: FF_X65_Y7_N8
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

-- Location: MLABCELL_X65_Y7_N3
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

-- Location: FF_X65_Y7_N5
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

-- Location: MLABCELL_X65_Y7_N42
\ps2keyboard|clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~0_combout\ = (!\ps2keyboard|clk_debounce|init_state~q\ & (\ps2_clk~input_o\)) # (\ps2keyboard|clk_debounce|init_state~q\ & ((\ps2keyboard|clk_debounce|shift\(0))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100011101000111010001110100011101000111010001110100011101000111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_clk~input_o\,
	datab => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	combout => \ps2keyboard|clk_debounce|shift~0_combout\);

-- Location: FF_X66_Y7_N8
\ps2keyboard|clk_debounce|shift[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|clk_debounce|shift~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(1));

-- Location: MLABCELL_X65_Y7_N51
\ps2keyboard|clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~1_combout\ = ( \ps2keyboard|clk_debounce|shift\(1) & ( \ps2keyboard|clk_debounce|init_state~q\ ) ) # ( \ps2keyboard|clk_debounce|shift\(1) & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) ) # ( 
-- !\ps2keyboard|clk_debounce|shift\(1) & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_ps2_clk~input_o\,
	datae => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~1_combout\);

-- Location: FF_X65_Y7_N53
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

-- Location: MLABCELL_X65_Y7_N12
\ps2keyboard|clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~2_combout\ = ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(2) ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2_clk~input_o\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~2_combout\);

-- Location: FF_X65_Y7_N14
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

-- Location: MLABCELL_X65_Y7_N33
\ps2keyboard|clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~3_combout\ = ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(3) ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datac => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~3_combout\);

-- Location: FF_X65_Y7_N35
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

-- Location: MLABCELL_X65_Y7_N9
\ps2keyboard|clk_debounce|is_LOW~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|is_LOW~0_combout\ = ( !\ps2keyboard|clk_debounce|shift\(2) & ( (!\ps2keyboard|clk_debounce|shift\(0) & (!\ps2keyboard|clk_debounce|shift\(4) & (!\ps2keyboard|clk_debounce|shift\(3) & !\ps2keyboard|clk_debounce|shift\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	combout => \ps2keyboard|clk_debounce|is_LOW~0_combout\);

-- Location: MLABCELL_X65_Y7_N30
\ps2keyboard|clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~0_combout\ = ( \ps2keyboard|clk_debounce|shift\(2) & ( (\ps2keyboard|clk_debounce|shift\(4) & (\ps2keyboard|clk_debounce|shift\(3) & (\ps2keyboard|clk_debounce|shift\(0) & \ps2keyboard|clk_debounce|shift\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	combout => \ps2keyboard|clk_debounce|output_deb~0_combout\);

-- Location: MLABCELL_X65_Y7_N45
\ps2keyboard|clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~1_combout\ = ( \ps2keyboard|clk_debounce|output_deb~0_combout\ & ( (!\ps2keyboard|clk_debounce|init_state~q\ & (\ps2_clk~input_o\)) # (\ps2keyboard|clk_debounce|init_state~q\ & 
-- ((!\ps2keyboard|clk_debounce|is_LOW~0_combout\))) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~0_combout\ & ( (!\ps2keyboard|clk_debounce|init_state~q\ & (\ps2_clk~input_o\)) # (\ps2keyboard|clk_debounce|init_state~q\ & 
-- (((!\ps2keyboard|clk_debounce|is_LOW~0_combout\ & \ps2keyboard|clk_debounce|output_deb~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001110100010001000111010001110100011101000111010001110100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_clk~input_o\,
	datab => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\,
	datad => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\,
	combout => \ps2keyboard|clk_debounce|output_deb~1_combout\);

-- Location: FF_X65_Y7_N47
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

-- Location: MLABCELL_X65_Y7_N39
\ps2keyboard|clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output~combout\ = LCELL(( \ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|init_state~q\ ) ) # ( \ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) 
-- ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_ps2_clk~input_o\,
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

-- Location: LABCELL_X66_Y7_N48
\ps2keyboard|receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[3]~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[4]~q\) # (((\ps2keyboard|receiver:index[2]~q\) # (\ps2keyboard|receiver:index[1]~q\)) # 
-- (\ps2keyboard|receiver:index[0]~q\)) ) ) ) # ( \ps2keyboard|receiver:index[3]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[4]~q\) # (((\ps2keyboard|receiver:index[2]~q\) # (\ps2keyboard|receiver:index[1]~q\)) # 
-- (\ps2keyboard|receiver:index[0]~q\)) ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[4]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & 
-- !\ps2keyboard|receiver:index[2]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000101111111111111100000000000000001011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[3]~0_combout\);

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

-- Location: FF_X66_Y7_N5
\ps2keyboard|receiver:index[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[3]~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[3]~q\);

-- Location: LABCELL_X66_Y7_N45
\ps2keyboard|receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[2]~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[1]~q\ & ( \ps2keyboard|receiver:index[2]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[1]~q\ & ( 
-- (\ps2keyboard|receiver:index[2]~q\ & ((!\ps2keyboard|receiver:index[4]~q\) # ((!\ps2_dat~input_o\) # (\ps2keyboard|receiver:index[0]~q\)))) ) ) ) # ( \ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[1]~q\ & ( 
-- !\ps2keyboard|receiver:index[2]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[1]~q\ & ( ((!\ps2keyboard|receiver:index[4]~q\ & 
-- (!\ps2_dat~input_o\ & !\ps2keyboard|receiver:index[0]~q\))) # (\ps2keyboard|receiver:index[2]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000111100001111010110100000111100001110000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|receiver:index[2]~0_combout\);

-- Location: FF_X66_Y7_N59
\ps2keyboard|receiver:index[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[2]~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[2]~q\);

-- Location: LABCELL_X66_Y7_N0
\ps2keyboard|receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[0]~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[4]~q\ $ (!\ps2keyboard|receiver:index[0]~q\) ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( \ps2_dat~input_o\ & ( 
-- (\ps2keyboard|receiver:index[0]~q\ & ((!\ps2keyboard|receiver:index[4]~q\) # ((!\ps2keyboard|receiver:index[1]~q\) # (!\ps2keyboard|receiver:index[2]~q\)))) ) ) ) # ( \ps2keyboard|receiver:index[3]~q\ & ( !\ps2_dat~input_o\ & ( 
-- !\ps2keyboard|receiver:index[4]~q\ $ (!\ps2keyboard|receiver:index[0]~q\) ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[4]~q\ & (((!\ps2keyboard|receiver:index[1]~q\ & 
-- !\ps2keyboard|receiver:index[2]~q\)) # (\ps2keyboard|receiver:index[0]~q\))) # (\ps2keyboard|receiver:index[4]~q\ & (\ps2keyboard|receiver:index[0]~q\ & ((!\ps2keyboard|receiver:index[1]~q\) # (!\ps2keyboard|receiver:index[2]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100110010011001100110011000110011001100100110011001100110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[0]~0_combout\);

-- Location: FF_X65_Y7_N23
\ps2keyboard|receiver:index[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[0]~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[0]~q\);

-- Location: LABCELL_X66_Y7_N54
\ps2keyboard|receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[4]~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[4]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[4]~q\ & 
-- (((!\ps2keyboard|receiver:index[1]~q\) # (!\ps2keyboard|receiver:index[2]~q\)) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[3]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[4]~q\ ) ) ) # ( 
-- !\ps2keyboard|receiver:index[3]~q\ & ( !\ps2_dat~input_o\ & ( ((!\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & !\ps2keyboard|receiver:index[2]~q\))) # (\ps2keyboard|receiver:index[4]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101010101010101010101010100010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[4]~0_combout\);

-- Location: FF_X66_Y7_N35
\ps2keyboard|receiver:index[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[4]~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[4]~q\);

-- Location: LABCELL_X66_Y7_N36
\ps2keyboard|receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[1]~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[1]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( 
-- !\ps2keyboard|receiver:index[3]~q\ & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[4]~q\) # ((!\ps2keyboard|receiver:index[2]~q\) # (\ps2keyboard|receiver:index[0]~q\)))) ) ) ) # ( 
-- \ps2keyboard|receiver:index[3]~q\ & ( !\ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[1]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard|receiver:index[3]~q\ & ( !\ps2_dat~input_o\ & ( 
-- ((!\ps2keyboard|receiver:index[4]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & !\ps2keyboard|receiver:index[2]~q\))) # (\ps2keyboard|receiver:index[1]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000111100001111010010110100101100001111000010110100101101001011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[1]~0_combout\);

-- Location: FF_X66_Y7_N53
\ps2keyboard|receiver:index[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[1]~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[1]~q\);

-- Location: LABCELL_X66_Y7_N12
\ps2keyboard|receiver~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver~0_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[3]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|receiver~0_combout\);

-- Location: LABCELL_X66_Y7_N30
\ps2keyboard|rxbuf[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[4]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver~0_combout\ & ( \ps2keyboard|rxbuf\(4) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver~0_combout\ & ( 
-- (!\ps2keyboard|receiver:index[1]~q\ & (((\ps2keyboard|rxbuf\(4))))) # (\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[0]~q\ & ((\ps2keyboard|rxbuf\(4)))) # (\ps2keyboard|receiver:index[0]~q\ & (\ps2_dat~input_o\)))) ) ) ) # ( 
-- \ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver~0_combout\ & ( \ps2keyboard|rxbuf\(4) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver~0_combout\ & ( \ps2keyboard|rxbuf\(4) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000110110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(4),
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver~0_combout\,
	combout => \ps2keyboard|rxbuf[4]~0_combout\);

-- Location: LABCELL_X64_Y7_N42
\ps2keyboard|rxbuf[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[4]~feeder_combout\ = ( \ps2keyboard|rxbuf[4]~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf[4]~0_combout\,
	combout => \ps2keyboard|rxbuf[4]~feeder_combout\);

-- Location: FF_X64_Y7_N44
\ps2keyboard|rxbuf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|rxbuf[4]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(4));

-- Location: LABCELL_X66_Y7_N9
\ps2keyboard|index~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|index~0_combout\ = ( !\ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[4]~q\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (\ps2_dat~input_o\ & (\ps2keyboard|receiver:index[2]~q\ & \ps2keyboard|receiver:index[1]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000100000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|index~0_combout\);

-- Location: FF_X65_Y7_N41
\ps2keyboard|scan_code[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(4),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(4));

-- Location: LABCELL_X66_Y7_N21
\ps2keyboard|Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~1_combout\ = ( \ps2keyboard|receiver:index[1]~q\ & ( (\ps2keyboard|receiver:index[4]~q\ & (\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[3]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000101000000000000010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|Equal1~1_combout\);

-- Location: LABCELL_X66_Y7_N18
\ps2keyboard|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~1_combout\ = ( !\ps2keyboard|receiver:index[1]~q\ & ( (!\ps2keyboard|receiver:index[4]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & !\ps2keyboard|receiver:index[0]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|Equal0~1_combout\);

-- Location: LABCELL_X66_Y7_N15
\ps2keyboard|done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|done~0_combout\ = ( !\ps2keyboard|Equal0~1_combout\ & ( ((!\ps2keyboard|receiver:index[0]~q\ & (\ps2_dat~input_o\ & \ps2keyboard|Equal1~1_combout\))) # (\ps2keyboard|done~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101011101010101010101110100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_done~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_Equal1~1_combout\,
	dataf => \ps2keyboard|ALT_INV_Equal0~1_combout\,
	combout => \ps2keyboard|done~0_combout\);

-- Location: LABCELL_X64_Y7_N18
\ps2keyboard|done~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|done~feeder_combout\ = ( \ps2keyboard|done~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_done~0_combout\,
	combout => \ps2keyboard|done~feeder_combout\);

-- Location: FF_X64_Y7_N20
\ps2keyboard|done\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|done~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|done~q\);

-- Location: LABCELL_X63_Y7_N30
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

-- Location: FF_X63_Y7_N46
\SV.chk2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.chk1~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.chk2~q\);

-- Location: FF_X63_Y7_N37
\SV.ack1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.chk2~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.ack1~q\);

-- Location: LABCELL_X63_Y7_N48
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = ( \ps2keyboard|ready~q\ & ( (\SV.ack1~q\) # (\SV.rdy2~q\) ) ) # ( !\ps2keyboard|ready~q\ & ( \SV.ack1~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SV.rdy2~q\,
	datad => \ALT_INV_SV.ack1~q\,
	dataf => \ps2keyboard|ALT_INV_ready~q\,
	combout => \Selector4~0_combout\);

-- Location: FF_X62_Y7_N58
\SV.rdy2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Selector4~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.rdy2~q\);

-- Location: LABCELL_X63_Y7_N24
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = ( \SV.rdy2~q\ & ( \ps2keyboard|ready~q\ ) ) # ( !\SV.rdy2~q\ & ( (\SV.rdy1~q\) # (\ps2keyboard|ready~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001111111111001100111111111100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_ready~q\,
	datad => \ALT_INV_SV.rdy1~q\,
	dataf => \ALT_INV_SV.rdy2~q\,
	combout => \Selector0~0_combout\);

-- Location: FF_X63_Y7_N25
\SV.rdy1\ : dffeas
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
	q => \SV.rdy1~q\);

-- Location: LABCELL_X63_Y7_N36
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = ( \SV.chk2~q\ & ( \SV.rdy1~q\ & ( (\ack~q\ & ((!\SV.rdy2~q\) # (\ps2keyboard|ready~q\))) ) ) ) # ( !\SV.chk2~q\ & ( \SV.rdy1~q\ & ( (!\ack~q\ & (!\SV.chk1~q\ & ((!\SV.rdy2~q\)))) # (\ack~q\ & (((!\SV.rdy2~q\) # 
-- (\ps2keyboard|ready~q\)))) ) ) ) # ( \SV.chk2~q\ & ( !\SV.rdy1~q\ & ( (\ps2keyboard|ready~q\ & \ack~q\) ) ) ) # ( !\SV.chk2~q\ & ( !\SV.rdy1~q\ & ( (\ps2keyboard|ready~q\ & \ack~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001110101111000000110000111100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.chk1~q\,
	datab => \ps2keyboard|ALT_INV_ready~q\,
	datac => \ALT_INV_ack~q\,
	datad => \ALT_INV_SV.rdy2~q\,
	datae => \ALT_INV_SV.chk2~q\,
	dataf => \ALT_INV_SV.rdy1~q\,
	combout => \Selector5~0_combout\);

-- Location: FF_X63_Y7_N41
ack : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Selector5~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ack~q\);

-- Location: FF_X63_Y7_N32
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

-- Location: LABCELL_X63_Y7_N27
\Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = ( !\SV.rdy1~q\ & ( \ps2keyboard|ready~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_ready~q\,
	dataf => \ALT_INV_SV.rdy1~q\,
	combout => \Selector1~0_combout\);

-- Location: FF_X63_Y7_N29
\SV.chk1\ : dffeas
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
	q => \SV.chk1~q\);

-- Location: FF_X61_Y7_N5
\code_fifo[0][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(4),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][4]~q\);

-- Location: LABCELL_X62_Y7_N39
\ps2keyboard|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~0_combout\ = (!\ps2keyboard|receiver:index[1]~q\ & !\ps2keyboard|receiver:index[0]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|Equal0~0_combout\);

-- Location: LABCELL_X62_Y7_N21
\ps2keyboard|rxbuf[7]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~1_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(7) ) ) # ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(7) & ( (!\ps2keyboard|receiver~0_combout\) # ((!\ps2keyboard|Equal0~0_combout\) # (\ps2keyboard|receiver:index[2]~q\)) ) ) 
-- ) # ( \ps2_dat~input_o\ & ( !\ps2keyboard|rxbuf\(7) & ( (\ps2keyboard|receiver~0_combout\ & (\ps2keyboard|Equal0~0_combout\ & !\ps2keyboard|receiver:index[2]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001010000000011111010111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datac => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datad => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(7),
	combout => \ps2keyboard|rxbuf[7]~1_combout\);

-- Location: FF_X65_Y7_N29
\ps2keyboard|rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[7]~1_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(7));

-- Location: FF_X65_Y7_N37
\ps2keyboard|scan_code[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(7),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(7));

-- Location: FF_X61_Y7_N22
\code_fifo[0][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(7),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][7]~q\);

-- Location: LABCELL_X66_Y7_N27
\ps2keyboard|rxbuf[6]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[6]~2_combout\ = ( \ps2keyboard|rxbuf\(6) & ( \ps2keyboard|receiver:index[1]~q\ ) ) # ( \ps2keyboard|rxbuf\(6) & ( !\ps2keyboard|receiver:index[1]~q\ & ( (!\ps2keyboard|receiver:index[0]~q\) # (((!\ps2keyboard|receiver~0_combout\) # 
-- (\ps2_dat~input_o\)) # (\ps2keyboard|receiver:index[2]~q\)) ) ) ) # ( !\ps2keyboard|rxbuf\(6) & ( !\ps2keyboard|receiver:index[1]~q\ & ( (\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|receiver~0_combout\ & 
-- \ps2_dat~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100111110111111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_rxbuf\(6),
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|rxbuf[6]~2_combout\);

-- Location: FF_X65_Y7_N26
\ps2keyboard|rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[6]~2_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(6));

-- Location: FF_X66_Y7_N25
\ps2keyboard|scan_code[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(6),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(6));

-- Location: FF_X61_Y7_N52
\code_fifo[0][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(6),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][6]~q\);

-- Location: LABCELL_X62_Y7_N12
\ps2keyboard|rxbuf[2]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[2]~6_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[2]~q\ & ( ((\ps2keyboard|receiver~0_combout\ & (!\ps2keyboard|receiver:index[1]~q\ & \ps2keyboard|receiver:index[0]~q\))) # (\ps2keyboard|rxbuf\(2)) ) ) ) # ( 
-- !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[2]~q\ & ( (\ps2keyboard|rxbuf\(2) & ((!\ps2keyboard|receiver~0_combout\) # ((!\ps2keyboard|receiver:index[0]~q\) # (\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( \ps2_dat~input_o\ & ( 
-- !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(2) ) ) ) # ( !\ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111110110000010011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(2),
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|rxbuf[2]~6_combout\);

-- Location: LABCELL_X62_Y7_N24
\ps2keyboard|rxbuf[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[2]~feeder_combout\ = ( \ps2keyboard|rxbuf[2]~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf[2]~6_combout\,
	combout => \ps2keyboard|rxbuf[2]~feeder_combout\);

-- Location: FF_X62_Y7_N26
\ps2keyboard|rxbuf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|rxbuf[2]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(2));

-- Location: FF_X64_Y7_N52
\ps2keyboard|scan_code[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(2),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(2));

-- Location: FF_X61_Y7_N50
\code_fifo[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(2),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][2]~q\);

-- Location: LABCELL_X61_Y7_N27
\Equal14~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal14~0_combout\ = ( \code_fifo[0][2]~q\ & ( (\code_fifo[0][4]~q\ & (!\code_fifo[0][7]~q\ & !\code_fifo[0][6]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000000010000000100000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][4]~q\,
	datab => \ALT_INV_code_fifo[0][7]~q\,
	datac => \ALT_INV_code_fifo[0][6]~q\,
	dataf => \ALT_INV_code_fifo[0][2]~q\,
	combout => \Equal14~0_combout\);

-- Location: LABCELL_X62_Y7_N48
\ps2keyboard|rxbuf[5]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[5]~3_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( 
-- \ps2keyboard|receiver:index[0]~q\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( (!\ps2keyboard|receiver~0_combout\ & (((\ps2keyboard|rxbuf\(5))))) 
-- # (\ps2keyboard|receiver~0_combout\ & ((!\ps2keyboard|receiver:index[1]~q\ & ((\ps2keyboard|rxbuf\(5)))) # (\ps2keyboard|receiver:index[1]~q\ & (\ps2_dat~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110101001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_dat~input_o\,
	datab => \ps2keyboard|ALT_INV_rxbuf\(5),
	datac => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|rxbuf[5]~3_combout\);

-- Location: FF_X64_Y7_N17
\ps2keyboard|rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[5]~3_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(5));

-- Location: LABCELL_X64_Y7_N3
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

-- Location: FF_X64_Y7_N4
\ps2keyboard|scan_code[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[5]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(5));

-- Location: FF_X61_Y7_N43
\code_fifo[0][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(5),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][5]~q\);

-- Location: LABCELL_X62_Y7_N42
\ps2keyboard|Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~0_combout\ = ( \ps2keyboard|receiver:index[1]~q\ & ( \ps2keyboard|receiver:index[2]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|Equal1~0_combout\);

-- Location: LABCELL_X62_Y7_N45
\ps2keyboard|rxbuf[0]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[0]~5_combout\ = ( \ps2keyboard|rxbuf\(0) & ( (!\ps2keyboard|receiver:index[0]~q\) # ((!\ps2keyboard|Equal1~0_combout\) # ((!\ps2keyboard|receiver~0_combout\) # (\ps2_dat~input_o\))) ) ) # ( !\ps2keyboard|rxbuf\(0) & ( 
-- (\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|Equal1~0_combout\ & (\ps2_dat~input_o\ & \ps2keyboard|receiver~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000111111111111011111111111111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_receiver~0_combout\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(0),
	combout => \ps2keyboard|rxbuf[0]~5_combout\);

-- Location: FF_X65_Y7_N20
\ps2keyboard|rxbuf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[0]~5_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(0));

-- Location: LABCELL_X64_Y7_N33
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

-- Location: FF_X64_Y7_N35
\ps2keyboard|scan_code[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[0]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(0));

-- Location: FF_X61_Y7_N31
\code_fifo[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(0),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][0]~q\);

-- Location: LABCELL_X62_Y7_N6
\ps2keyboard|rxbuf[1]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[1]~7_combout\ = ( \ps2keyboard|rxbuf\(1) & ( \ps2_dat~input_o\ ) ) # ( !\ps2keyboard|rxbuf\(1) & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver~0_combout\ & (\ps2keyboard|Equal1~0_combout\ & !\ps2keyboard|receiver:index[0]~q\)) ) ) ) # 
-- ( \ps2keyboard|rxbuf\(1) & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver~0_combout\) # ((!\ps2keyboard|Equal1~0_combout\) # (\ps2keyboard|receiver:index[0]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111011111110111100010000000100001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datab => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard|ALT_INV_rxbuf\(1),
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[1]~7_combout\);

-- Location: MLABCELL_X65_Y7_N57
\ps2keyboard|rxbuf[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[1]~feeder_combout\ = ( \ps2keyboard|rxbuf[1]~7_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf[1]~7_combout\,
	combout => \ps2keyboard|rxbuf[1]~feeder_combout\);

-- Location: FF_X65_Y7_N59
\ps2keyboard|rxbuf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|rxbuf[1]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(1));

-- Location: FF_X64_Y7_N7
\ps2keyboard|scan_code[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(1),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(1));

-- Location: FF_X61_Y7_N14
\code_fifo[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(1),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][1]~q\);

-- Location: LABCELL_X62_Y7_N36
\ps2keyboard|rxbuf[3]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[3]~4_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( (!\ps2keyboard|receiver~0_combout\ & (((\ps2keyboard|rxbuf\(3))))) # (\ps2keyboard|receiver~0_combout\ & ((!\ps2keyboard|Equal0~0_combout\ & ((\ps2keyboard|rxbuf\(3)))) # 
-- (\ps2keyboard|Equal0~0_combout\ & (\ps2_dat~input_o\)))) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000001111011110000000111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datab => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(3),
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|rxbuf[3]~4_combout\);

-- Location: FF_X65_Y7_N56
\ps2keyboard|rxbuf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[3]~4_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(3));

-- Location: FF_X64_Y7_N37
\ps2keyboard|scan_code[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(3),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(3));

-- Location: FF_X61_Y7_N17
\code_fifo[0][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(3),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][3]~q\);

-- Location: FF_X61_Y7_N4
\code_fifo[0][4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(4),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][4]~DUPLICATE_q\);

-- Location: LABCELL_X61_Y7_N15
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = ( \code_fifo[0][6]~q\ & ( (\code_fifo[0][5]~q\ & (!\code_fifo[0][0]~q\ & (\code_fifo[0][4]~DUPLICATE_q\ & !\code_fifo[0][3]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000000000000010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][5]~q\,
	datab => \ALT_INV_code_fifo[0][0]~q\,
	datac => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	datad => \ALT_INV_code_fifo[0][3]~q\,
	dataf => \ALT_INV_code_fifo[0][6]~q\,
	combout => \Equal2~0_combout\);

-- Location: LABCELL_X60_Y7_N21
\Equal12~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal12~0_combout\ = ( !\code_fifo[0][7]~q\ & ( (\code_fifo[0][1]~q\ & (\Equal2~0_combout\ & \code_fifo[0][2]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_Equal2~0_combout\,
	datad => \ALT_INV_code_fifo[0][2]~q\,
	dataf => \ALT_INV_code_fifo[0][7]~q\,
	combout => \Equal12~0_combout\);

-- Location: LABCELL_X60_Y7_N12
\text_sel~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel~0_combout\ = ( \code_fifo[0][3]~q\ & ( !\Equal12~0_combout\ & ( (!\Equal14~0_combout\) # (((!\code_fifo[0][0]~q\) # (\code_fifo[0][1]~q\)) # (\code_fifo[0][5]~q\)) ) ) ) # ( !\code_fifo[0][3]~q\ & ( !\Equal12~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111110111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal14~0_combout\,
	datab => \ALT_INV_code_fifo[0][5]~q\,
	datac => \ALT_INV_code_fifo[0][0]~q\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	datae => \ALT_INV_code_fifo[0][3]~q\,
	dataf => \ALT_INV_Equal12~0_combout\,
	combout => \text_sel~0_combout\);

-- Location: LABCELL_X61_Y7_N33
\Equal16~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal16~0_combout\ = ( !\code_fifo[0][7]~q\ & ( (!\code_fifo[0][6]~q\ & (!\code_fifo[0][3]~q\ & \code_fifo[0][5]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010100000000000001010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][6]~q\,
	datac => \ALT_INV_code_fifo[0][3]~q\,
	datad => \ALT_INV_code_fifo[0][5]~q\,
	dataf => \ALT_INV_code_fifo[0][7]~q\,
	combout => \Equal16~0_combout\);

-- Location: LABCELL_X60_Y7_N24
\text_sel~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel~1_combout\ = ( \code_fifo[0][4]~q\ & ( \Equal16~0_combout\ & ( (\text_sel~0_combout\ & (((!\code_fifo[0][0]~q\) # (!\code_fifo[0][2]~q\)) # (\code_fifo[0][1]~q\))) ) ) ) # ( !\code_fifo[0][4]~q\ & ( \Equal16~0_combout\ & ( \text_sel~0_combout\ ) 
-- ) ) # ( \code_fifo[0][4]~q\ & ( !\Equal16~0_combout\ & ( \text_sel~0_combout\ ) ) ) # ( !\code_fifo[0][4]~q\ & ( !\Equal16~0_combout\ & ( \text_sel~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_text_sel~0_combout\,
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_code_fifo[0][0]~q\,
	datad => \ALT_INV_code_fifo[0][2]~q\,
	datae => \ALT_INV_code_fifo[0][4]~q\,
	dataf => \ALT_INV_Equal16~0_combout\,
	combout => \text_sel~1_combout\);

-- Location: FF_X65_Y11_N53
\code_fifo[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][0]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][0]~q\);

-- Location: FF_X65_Y11_N14
\code_fifo[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][0]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][0]~q\);

-- Location: FF_X66_Y10_N52
\code_fifo[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][1]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][1]~q\);

-- Location: FF_X63_Y11_N58
\code_fifo[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][1]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][1]~q\);

-- Location: MLABCELL_X65_Y11_N12
\Equal6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~1_combout\ = ( !\code_fifo[2][0]~q\ & ( !\code_fifo[2][1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_code_fifo[2][0]~q\,
	dataf => \ALT_INV_code_fifo[2][1]~q\,
	combout => \Equal6~1_combout\);

-- Location: FF_X60_Y7_N16
\code_fifo[1][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][6]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][6]~q\);

-- Location: FF_X66_Y10_N2
\code_fifo[2][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][6]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][6]~q\);

-- Location: FF_X66_Y10_N50
\code_fifo[1][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][7]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][7]~q\);

-- Location: FF_X66_Y10_N55
\code_fifo[2][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][7]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][7]~q\);

-- Location: LABCELL_X57_Y7_N3
\code_fifo[1][4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[1][4]~feeder_combout\ = ( \code_fifo[0][4]~DUPLICATE_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	combout => \code_fifo[1][4]~feeder_combout\);

-- Location: FF_X57_Y7_N4
\code_fifo[1][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \code_fifo[1][4]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][4]~q\);

-- Location: FF_X65_Y11_N34
\code_fifo[2][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][4]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][4]~q\);

-- Location: LABCELL_X66_Y10_N24
\code_fifo[1][5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[1][5]~feeder_combout\ = ( \code_fifo[0][5]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_code_fifo[0][5]~q\,
	combout => \code_fifo[1][5]~feeder_combout\);

-- Location: FF_X66_Y10_N26
\code_fifo[1][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \code_fifo[1][5]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][5]~q\);

-- Location: FF_X66_Y10_N32
\code_fifo[2][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][5]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][5]~q\);

-- Location: FF_X61_Y7_N35
\code_fifo[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][2]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][2]~q\);

-- Location: FF_X66_Y10_N14
\code_fifo[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][2]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][2]~q\);

-- Location: FF_X61_Y7_N10
\code_fifo[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][3]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][3]~q\);

-- Location: FF_X66_Y10_N17
\code_fifo[2][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][3]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][3]~q\);

-- Location: LABCELL_X66_Y10_N12
\Equal6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal6~0_combout\ = ( !\code_fifo[2][2]~q\ & ( !\code_fifo[2][3]~q\ & ( (\code_fifo[2][6]~q\ & (\code_fifo[2][7]~q\ & (!\code_fifo[2][4]~q\ & \code_fifo[2][5]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[2][6]~q\,
	datab => \ALT_INV_code_fifo[2][7]~q\,
	datac => \ALT_INV_code_fifo[2][4]~q\,
	datad => \ALT_INV_code_fifo[2][5]~q\,
	datae => \ALT_INV_code_fifo[2][2]~q\,
	dataf => \ALT_INV_code_fifo[2][3]~q\,
	combout => \Equal6~0_combout\);

-- Location: LABCELL_X66_Y10_N51
\Equal5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal5~0_combout\ = ( !\code_fifo[1][1]~q\ & ( \code_fifo[1][5]~q\ & ( (\code_fifo[1][7]~q\ & (!\code_fifo[1][3]~q\ & (\code_fifo[1][6]~q\ & !\code_fifo[1][2]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][7]~q\,
	datab => \ALT_INV_code_fifo[1][3]~q\,
	datac => \ALT_INV_code_fifo[1][6]~q\,
	datad => \ALT_INV_code_fifo[1][2]~q\,
	datae => \ALT_INV_code_fifo[1][1]~q\,
	dataf => \ALT_INV_code_fifo[1][5]~q\,
	combout => \Equal5~0_combout\);

-- Location: MLABCELL_X65_Y11_N0
\Receive_and_Shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Receive_and_Shift~0_combout\ = ( \Equal5~0_combout\ & ( (!\code_fifo[1][0]~q\ & (\Equal6~1_combout\ & (\Equal6~0_combout\ & \code_fifo[1][4]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000100000000000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][0]~q\,
	datab => \ALT_INV_Equal6~1_combout\,
	datac => \ALT_INV_Equal6~0_combout\,
	datad => \ALT_INV_code_fifo[1][4]~q\,
	dataf => \ALT_INV_Equal5~0_combout\,
	combout => \Receive_and_Shift~0_combout\);

-- Location: FF_X65_Y11_N52
\code_fifo[1][0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][0]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][0]~DUPLICATE_q\);

-- Location: LABCELL_X60_Y7_N39
\Equal7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal7~0_combout\ = ( \code_fifo[0][7]~q\ & ( (!\code_fifo[0][1]~q\ & !\code_fifo[0][2]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_code_fifo[0][1]~q\,
	datad => \ALT_INV_code_fifo[0][2]~q\,
	dataf => \ALT_INV_code_fifo[0][7]~q\,
	combout => \Equal7~0_combout\);

-- Location: LABCELL_X62_Y7_N0
\Receive_and_Shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Receive_and_Shift~1_combout\ = ( !\code_fifo[1][4]~q\ & ( (!\code_fifo[1][0]~DUPLICATE_q\ & (\Equal5~0_combout\ & ((!\Equal2~0_combout\) # (!\Equal7~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101000000000001010100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][0]~DUPLICATE_q\,
	datab => \ALT_INV_Equal2~0_combout\,
	datac => \ALT_INV_Equal7~0_combout\,
	datad => \ALT_INV_Equal5~0_combout\,
	dataf => \ALT_INV_code_fifo[1][4]~q\,
	combout => \Receive_and_Shift~1_combout\);

-- Location: LABCELL_X61_Y7_N36
\text_sel[1]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~6_combout\ = ( \code_fifo[0][7]~q\ & ( (!\code_fifo[0][4]~q\ & (\code_fifo[0][6]~q\ & (!\code_fifo[0][0]~q\))) # (\code_fifo[0][4]~q\ & (((!\code_fifo[0][5]~q\)))) ) ) # ( !\code_fifo[0][7]~q\ & ( (!\code_fifo[0][5]~q\ & \code_fifo[0][4]~q\) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000001000100111100000100010011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][6]~q\,
	datab => \ALT_INV_code_fifo[0][0]~q\,
	datac => \ALT_INV_code_fifo[0][5]~q\,
	datad => \ALT_INV_code_fifo[0][4]~q\,
	dataf => \ALT_INV_code_fifo[0][7]~q\,
	combout => \text_sel[1]~6_combout\);

-- Location: LABCELL_X61_Y7_N39
\text_sel[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~5_combout\ = ( \code_fifo[0][3]~q\ & ( (\code_fifo[0][6]~q\ & (\code_fifo[0][0]~q\ & (!\code_fifo[0][1]~q\ & !\code_fifo[0][2]~q\))) ) ) # ( !\code_fifo[0][3]~q\ & ( (!\code_fifo[0][2]~q\ & ((!\code_fifo[0][6]~q\ & (!\code_fifo[0][0]~q\)) # 
-- (\code_fifo[0][6]~q\ & ((!\code_fifo[0][1]~q\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101100000000000110110000000000000010000000000000001000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][6]~q\,
	datab => \ALT_INV_code_fifo[0][0]~q\,
	datac => \ALT_INV_code_fifo[0][1]~q\,
	datad => \ALT_INV_code_fifo[0][2]~q\,
	dataf => \ALT_INV_code_fifo[0][3]~q\,
	combout => \text_sel[1]~5_combout\);

-- Location: LABCELL_X61_Y7_N12
\text_sel[1]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~4_combout\ = ( \code_fifo[0][3]~q\ & ( (!\code_fifo[0][5]~q\ & \code_fifo[0][7]~q\) ) ) # ( !\code_fifo[0][3]~q\ & ( (!\code_fifo[0][5]~q\ & ((!\code_fifo[0][1]~q\) # (\code_fifo[0][7]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101000001010101010100000101000001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][5]~q\,
	datac => \ALT_INV_code_fifo[0][7]~q\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	dataf => \ALT_INV_code_fifo[0][3]~q\,
	combout => \text_sel[1]~4_combout\);

-- Location: LABCELL_X62_Y7_N30
\text_sel[1]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~7_combout\ = ( \text_sel[1]~4_combout\ & ( \Equal7~0_combout\ & ( \Equal2~0_combout\ ) ) ) # ( !\text_sel[1]~4_combout\ & ( \Equal7~0_combout\ & ( ((\text_sel[1]~6_combout\ & \text_sel[1]~5_combout\)) # (\Equal2~0_combout\) ) ) ) # ( 
-- !\text_sel[1]~4_combout\ & ( !\Equal7~0_combout\ & ( (\text_sel[1]~6_combout\ & \text_sel[1]~5_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000000000000000000110111001101110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_text_sel[1]~6_combout\,
	datab => \ALT_INV_Equal2~0_combout\,
	datac => \ALT_INV_text_sel[1]~5_combout\,
	datae => \ALT_INV_text_sel[1]~4_combout\,
	dataf => \ALT_INV_Equal7~0_combout\,
	combout => \text_sel[1]~7_combout\);

-- Location: LABCELL_X60_Y7_N54
\Equal14~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal14~1_combout\ = ( \code_fifo[0][4]~q\ & ( !\code_fifo[0][6]~q\ & ( (!\code_fifo[0][7]~q\ & (\code_fifo[0][2]~q\ & (!\code_fifo[0][0]~q\ & !\code_fifo[0][5]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][7]~q\,
	datab => \ALT_INV_code_fifo[0][2]~q\,
	datac => \ALT_INV_code_fifo[0][0]~q\,
	datad => \ALT_INV_code_fifo[0][5]~q\,
	datae => \ALT_INV_code_fifo[0][4]~q\,
	dataf => \ALT_INV_code_fifo[0][6]~q\,
	combout => \Equal14~1_combout\);

-- Location: LABCELL_X60_Y7_N51
\Equal11~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal11~0_combout\ = (!\code_fifo[0][3]~q\ & (!\code_fifo[0][1]~q\ & \Equal14~1_combout\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010001000000000001000100000000000100010000000000010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][3]~q\,
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datad => \ALT_INV_Equal14~1_combout\,
	combout => \Equal11~0_combout\);

-- Location: LABCELL_X61_Y7_N45
\text_sel[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~2_combout\ = ( !\code_fifo[0][0]~q\ & ( \code_fifo[0][1]~q\ & ( (!\code_fifo[0][2]~q\ & ((!\code_fifo[0][4]~DUPLICATE_q\ & (!\code_fifo[0][3]~q\ & \code_fifo[0][5]~q\)) # (\code_fifo[0][4]~DUPLICATE_q\ & (\code_fifo[0][3]~q\ & 
-- !\code_fifo[0][5]~q\)))) ) ) ) # ( \code_fifo[0][0]~q\ & ( !\code_fifo[0][1]~q\ & ( (\code_fifo[0][2]~q\ & (\code_fifo[0][4]~DUPLICATE_q\ & (!\code_fifo[0][3]~q\ $ (!\code_fifo[0][5]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000010001000000000010100000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][2]~q\,
	datab => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	datac => \ALT_INV_code_fifo[0][3]~q\,
	datad => \ALT_INV_code_fifo[0][5]~q\,
	datae => \ALT_INV_code_fifo[0][0]~q\,
	dataf => \ALT_INV_code_fifo[0][1]~q\,
	combout => \text_sel[1]~2_combout\);

-- Location: LABCELL_X61_Y7_N6
\text_sel[1]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~3_combout\ = ( \text_sel[1]~2_combout\ & ( \code_fifo[0][6]~q\ & ( (\code_fifo[0][2]~q\ & (!\code_fifo[0][7]~q\ & (\Equal2~0_combout\ & \code_fifo[0][1]~q\))) ) ) ) # ( !\text_sel[1]~2_combout\ & ( \code_fifo[0][6]~q\ & ( (\code_fifo[0][2]~q\ 
-- & (!\code_fifo[0][7]~q\ & (\Equal2~0_combout\ & \code_fifo[0][1]~q\))) ) ) ) # ( \text_sel[1]~2_combout\ & ( !\code_fifo[0][6]~q\ & ( !\code_fifo[0][7]~q\ ) ) ) # ( !\text_sel[1]~2_combout\ & ( !\code_fifo[0][6]~q\ & ( (\code_fifo[0][2]~q\ & 
-- (!\code_fifo[0][7]~q\ & (\Equal2~0_combout\ & \code_fifo[0][1]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100110011001100110000000000000001000000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][2]~q\,
	datab => \ALT_INV_code_fifo[0][7]~q\,
	datac => \ALT_INV_Equal2~0_combout\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	datae => \ALT_INV_text_sel[1]~2_combout\,
	dataf => \ALT_INV_code_fifo[0][6]~q\,
	combout => \text_sel[1]~3_combout\);

-- Location: MLABCELL_X65_Y11_N57
\direction~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~0_combout\ = ( \code_fifo[1][4]~q\ & ( \code_fifo[1][0]~q\ & ( \SV.chk2~q\ ) ) ) # ( !\code_fifo[1][4]~q\ & ( \code_fifo[1][0]~q\ & ( \SV.chk2~q\ ) ) ) # ( \code_fifo[1][4]~q\ & ( !\code_fifo[1][0]~q\ & ( (\SV.chk2~q\ & ((!\Equal5~0_combout\) # 
-- ((\Equal6~0_combout\ & \Equal6~1_combout\)))) ) ) ) # ( !\code_fifo[1][4]~q\ & ( !\code_fifo[1][0]~q\ & ( \SV.chk2~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111000100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal6~0_combout\,
	datab => \ALT_INV_Equal6~1_combout\,
	datac => \ALT_INV_Equal5~0_combout\,
	datad => \ALT_INV_SV.chk2~q\,
	datae => \ALT_INV_code_fifo[1][4]~q\,
	dataf => \ALT_INV_code_fifo[1][0]~q\,
	combout => \direction~0_combout\);

-- Location: LABCELL_X63_Y7_N0
\text_sel[1]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~8_combout\ = ( \text_sel[1]~3_combout\ & ( \direction~0_combout\ & ( (!\Receive_and_Shift~0_combout\ & (!\Receive_and_Shift~1_combout\ & (!\text_sel[1]~7_combout\ & !\Equal11~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Receive_and_Shift~0_combout\,
	datab => \ALT_INV_Receive_and_Shift~1_combout\,
	datac => \ALT_INV_text_sel[1]~7_combout\,
	datad => \ALT_INV_Equal11~0_combout\,
	datae => \ALT_INV_text_sel[1]~3_combout\,
	dataf => \ALT_INV_direction~0_combout\,
	combout => \text_sel[1]~8_combout\);

-- Location: FF_X60_Y7_N25
\text_sel[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \text_sel~1_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \text_sel[1]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => text_sel(0));

-- Location: LABCELL_X61_Y7_N57
\Equal2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = ( \code_fifo[0][5]~q\ & ( (\code_fifo[0][6]~q\ & (\code_fifo[0][4]~DUPLICATE_q\ & !\code_fifo[0][3]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010000000100000001000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][6]~q\,
	datab => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	datac => \ALT_INV_code_fifo[0][3]~q\,
	dataf => \ALT_INV_code_fifo[0][5]~q\,
	combout => \Equal2~1_combout\);

-- Location: LABCELL_X63_Y7_N9
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( \code_fifo[0][0]~q\ & ( (!\code_fifo[0][7]~q\ & (\code_fifo[0][2]~q\ & (\Equal2~1_combout\ & !\code_fifo[0][1]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000010000000000000001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][7]~q\,
	datab => \ALT_INV_code_fifo[0][2]~q\,
	datac => \ALT_INV_Equal2~1_combout\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	dataf => \ALT_INV_code_fifo[0][0]~q\,
	combout => \Equal1~0_combout\);

-- Location: LABCELL_X63_Y7_N33
\direction~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~2_combout\ = ( !\Receive_and_Shift~1_combout\ & ( (!\Receive_and_Shift~0_combout\ & \Equal12~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010100000101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Receive_and_Shift~0_combout\,
	datac => \ALT_INV_Equal12~0_combout\,
	dataf => \ALT_INV_Receive_and_Shift~1_combout\,
	combout => \direction~2_combout\);

-- Location: LABCELL_X63_Y7_N18
\go~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \go~0_combout\ = ( \Receive_and_Shift~1_combout\ & ( (\direction~0_combout\ & ((!\Equal11~0_combout\) # (\direction~2_combout\))) ) ) # ( !\Receive_and_Shift~1_combout\ & ( (\direction~2_combout\ & \direction~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000100110001001100010011000100110001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_direction~2_combout\,
	datab => \ALT_INV_direction~0_combout\,
	datac => \ALT_INV_Equal11~0_combout\,
	dataf => \ALT_INV_Receive_and_Shift~1_combout\,
	combout => \go~0_combout\);

-- Location: LABCELL_X63_Y7_N6
\direction~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~1_combout\ = ( \Receive_and_Shift~1_combout\ & ( (((!\Equal2~0_combout\) # (!\code_fifo[0][1]~q\)) # (\code_fifo[0][2]~q\)) # (\code_fifo[0][7]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111101111111111111110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][7]~q\,
	datab => \ALT_INV_code_fifo[0][2]~q\,
	datac => \ALT_INV_Equal2~0_combout\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	dataf => \ALT_INV_Receive_and_Shift~1_combout\,
	combout => \direction~1_combout\);

-- Location: LABCELL_X63_Y7_N54
\go~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \go~1_combout\ = ( \direction~1_combout\ & ( ((\Receive_and_Shift~1_combout\ & (\Equal1~0_combout\ & \go~0_combout\))) # (\go~q\) ) ) # ( !\direction~1_combout\ & ( (!\go~0_combout\ & (((\go~q\)))) # (\go~0_combout\ & (\Receive_and_Shift~1_combout\ & 
-- (\Equal1~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000111110001000000011111000100000001111111110000000111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Receive_and_Shift~1_combout\,
	datab => \ALT_INV_Equal1~0_combout\,
	datac => \ALT_INV_go~0_combout\,
	datad => \ALT_INV_go~q\,
	dataf => \ALT_INV_direction~1_combout\,
	combout => \go~1_combout\);

-- Location: FF_X63_Y7_N55
go : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \go~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \go~q\);

-- Location: MLABCELL_X59_Y7_N39
\Equal24~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal24~0_combout\ = ( !\code_fifo[0][2]~q\ & ( (\Equal16~0_combout\ & (!\code_fifo[0][0]~q\ & (\code_fifo[0][1]~q\ & \code_fifo[0][4]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal16~0_combout\,
	datab => \ALT_INV_code_fifo[0][0]~q\,
	datac => \ALT_INV_code_fifo[0][1]~q\,
	datad => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	dataf => \ALT_INV_code_fifo[0][2]~q\,
	combout => \Equal24~0_combout\);

-- Location: LABCELL_X60_Y7_N45
\SW_val~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~8_combout\ = ( !\code_fifo[0][0]~q\ & ( (\Equal14~0_combout\ & (\code_fifo[0][3]~q\ & (!\code_fifo[0][1]~q\ $ (\code_fifo[0][5]~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000001000000000100000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal14~0_combout\,
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_code_fifo[0][5]~q\,
	datad => \ALT_INV_code_fifo[0][3]~q\,
	dataf => \ALT_INV_code_fifo[0][0]~q\,
	combout => \SW_val~8_combout\);

-- Location: MLABCELL_X59_Y7_N27
\Equal15~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal15~0_combout\ = ( \code_fifo[0][3]~q\ & ( (\code_fifo[0][1]~q\ & \Equal14~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_Equal14~1_combout\,
	dataf => \ALT_INV_code_fifo[0][3]~q\,
	combout => \Equal15~0_combout\);

-- Location: MLABCELL_X59_Y7_N42
\Equal14~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal14~2_combout\ = ( \Equal14~1_combout\ & ( !\code_fifo[0][3]~q\ & ( \code_fifo[0][1]~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datae => \ALT_INV_Equal14~1_combout\,
	dataf => \ALT_INV_code_fifo[0][3]~q\,
	combout => \Equal14~2_combout\);

-- Location: LABCELL_X61_Y7_N24
\Equal13~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal13~0_combout\ = ( !\code_fifo[0][3]~q\ & ( (!\code_fifo[0][4]~q\ & (!\code_fifo[0][7]~q\ & (!\code_fifo[0][5]~q\ & \code_fifo[0][6]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010000000000000001000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][4]~q\,
	datab => \ALT_INV_code_fifo[0][7]~q\,
	datac => \ALT_INV_code_fifo[0][5]~q\,
	datad => \ALT_INV_code_fifo[0][6]~q\,
	dataf => \ALT_INV_code_fifo[0][3]~q\,
	combout => \Equal13~0_combout\);

-- Location: LABCELL_X61_Y7_N48
\SW_val~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~2_combout\ = ( \code_fifo[0][2]~q\ & ( \code_fifo[0][7]~q\ & ( (\Equal13~0_combout\ & (\code_fifo[0][0]~q\ & !\code_fifo[0][1]~q\)) ) ) ) # ( \code_fifo[0][2]~q\ & ( !\code_fifo[0][7]~q\ & ( (!\code_fifo[0][1]~q\ & (\Equal13~0_combout\ & 
-- (\code_fifo[0][0]~q\))) # (\code_fifo[0][1]~q\ & (((\Equal2~0_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000100010000111100000000000000000001000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal13~0_combout\,
	datab => \ALT_INV_code_fifo[0][0]~q\,
	datac => \ALT_INV_Equal2~0_combout\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	datae => \ALT_INV_code_fifo[0][2]~q\,
	dataf => \ALT_INV_code_fifo[0][7]~q\,
	combout => \SW_val~2_combout\);

-- Location: MLABCELL_X59_Y7_N24
\Equal16~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal16~1_combout\ = ( \Equal16~0_combout\ & ( (\code_fifo[0][2]~q\ & (\code_fifo[0][1]~q\ & (!\code_fifo[0][4]~DUPLICATE_q\ & !\code_fifo[0][0]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010000000000000001000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][2]~q\,
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	datad => \ALT_INV_code_fifo[0][0]~q\,
	dataf => \ALT_INV_Equal16~0_combout\,
	combout => \Equal16~1_combout\);

-- Location: MLABCELL_X59_Y7_N9
\SW_val[0]~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~11_combout\ = ( !\Equal16~1_combout\ & ( (!\Equal15~0_combout\ & (!\Equal14~2_combout\ & !\SW_val~2_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal15~0_combout\,
	datac => \ALT_INV_Equal14~2_combout\,
	datad => \ALT_INV_SW_val~2_combout\,
	dataf => \ALT_INV_Equal16~1_combout\,
	combout => \SW_val[0]~11_combout\);

-- Location: LABCELL_X60_Y7_N18
\Equal22~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal22~0_combout\ = ( \Equal13~0_combout\ & ( (\code_fifo[0][1]~q\ & (!\code_fifo[0][0]~q\ & \code_fifo[0][2]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000001100000000000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_code_fifo[0][0]~q\,
	datad => \ALT_INV_code_fifo[0][2]~q\,
	dataf => \ALT_INV_Equal13~0_combout\,
	combout => \Equal22~0_combout\);

-- Location: MLABCELL_X59_Y7_N6
\SW_val~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~12_combout\ = ( !\Equal22~0_combout\ & ( (!\Equal24~0_combout\ & (!\SW_val~8_combout\ & \SW_val[0]~11_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011000000000000001100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Equal24~0_combout\,
	datac => \ALT_INV_SW_val~8_combout\,
	datad => \ALT_INV_SW_val[0]~11_combout\,
	dataf => \ALT_INV_Equal22~0_combout\,
	combout => \SW_val~12_combout\);

-- Location: LABCELL_X61_Y7_N18
\Equal18~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal18~0_combout\ = ( !\code_fifo[0][6]~q\ & ( !\code_fifo[0][7]~q\ & ( (!\code_fifo[0][4]~q\ & (\code_fifo[0][3]~q\ & (\code_fifo[0][5]~q\ & \code_fifo[0][1]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][4]~q\,
	datab => \ALT_INV_code_fifo[0][3]~q\,
	datac => \ALT_INV_code_fifo[0][5]~q\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	datae => \ALT_INV_code_fifo[0][6]~q\,
	dataf => \ALT_INV_code_fifo[0][7]~q\,
	combout => \Equal18~0_combout\);

-- Location: MLABCELL_X59_Y7_N18
\SW_val[0]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~4_combout\ = ( \code_fifo[0][0]~q\ & ( \code_fifo[0][2]~q\ & ( (\Equal16~0_combout\ & (!\code_fifo[0][4]~DUPLICATE_q\ & !\code_fifo[0][1]~q\)) ) ) ) # ( !\code_fifo[0][0]~q\ & ( \code_fifo[0][2]~q\ & ( ((\Equal16~0_combout\ & 
-- (\code_fifo[0][4]~DUPLICATE_q\ & \code_fifo[0][1]~q\))) # (\Equal18~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001101110101000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal16~0_combout\,
	datab => \ALT_INV_Equal18~0_combout\,
	datac => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	datae => \ALT_INV_code_fifo[0][0]~q\,
	dataf => \ALT_INV_code_fifo[0][2]~q\,
	combout => \SW_val[0]~4_combout\);

-- Location: LABCELL_X60_Y7_N9
\Equal20~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal20~0_combout\ = ( \code_fifo[0][0]~q\ & ( (\Equal14~0_combout\ & (!\code_fifo[0][1]~q\ & (\code_fifo[0][5]~q\ & \code_fifo[0][3]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001000000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal14~0_combout\,
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_code_fifo[0][5]~q\,
	datad => \ALT_INV_code_fifo[0][3]~q\,
	dataf => \ALT_INV_code_fifo[0][0]~q\,
	combout => \Equal20~0_combout\);

-- Location: MLABCELL_X59_Y7_N48
\SW_val[0]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~5_combout\ = ( !\Equal20~0_combout\ & ( !\Equal16~1_combout\ & ( (!\SW_val[0]~4_combout\ & (!\Equal14~2_combout\ & (!\Equal15~0_combout\ & !\SW_val~2_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~4_combout\,
	datab => \ALT_INV_Equal14~2_combout\,
	datac => \ALT_INV_Equal15~0_combout\,
	datad => \ALT_INV_SW_val~2_combout\,
	datae => \ALT_INV_Equal20~0_combout\,
	dataf => \ALT_INV_Equal16~1_combout\,
	combout => \SW_val[0]~5_combout\);

-- Location: LABCELL_X61_Y7_N0
\Equal27~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal27~0_combout\ = ( !\code_fifo[0][4]~q\ & ( (!\code_fifo[0][0]~q\ & (\code_fifo[0][2]~q\ & !\code_fifo[0][1]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000000000000000000000000000001100000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[0][0]~q\,
	datac => \ALT_INV_code_fifo[0][2]~q\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	datae => \ALT_INV_code_fifo[0][4]~q\,
	combout => \Equal27~0_combout\);

-- Location: LABCELL_X60_Y7_N48
\SW_val[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~6_combout\ = ( \Equal16~0_combout\ & ( ((\code_fifo[0][3]~q\ & (!\code_fifo[0][1]~q\ & \Equal14~1_combout\))) # (\Equal27~0_combout\) ) ) # ( !\Equal16~0_combout\ & ( (\code_fifo[0][3]~q\ & (!\code_fifo[0][1]~q\ & \Equal14~1_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000100000000000100010000001111010011110000111101001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][3]~q\,
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_Equal27~0_combout\,
	datad => \ALT_INV_Equal14~1_combout\,
	dataf => \ALT_INV_Equal16~0_combout\,
	combout => \SW_val[0]~6_combout\);

-- Location: LABCELL_X63_Y7_N15
\text_sel[1]~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel[1]~10_combout\ = ( \direction~0_combout\ & ( (!\text_sel[1]~7_combout\ & (!\Receive_and_Shift~1_combout\ & (!\Equal11~0_combout\ & !\Receive_and_Shift~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010000000000000001000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_text_sel[1]~7_combout\,
	datab => \ALT_INV_Receive_and_Shift~1_combout\,
	datac => \ALT_INV_Equal11~0_combout\,
	datad => \ALT_INV_Receive_and_Shift~0_combout\,
	dataf => \ALT_INV_direction~0_combout\,
	combout => \text_sel[1]~10_combout\);

-- Location: MLABCELL_X59_Y7_N36
\Equal25~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal25~0_combout\ = ( \Equal16~0_combout\ & ( (\code_fifo[0][0]~q\ & (!\code_fifo[0][2]~q\ & !\code_fifo[0][4]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110000000000000011000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[0][0]~q\,
	datac => \ALT_INV_code_fifo[0][2]~q\,
	datad => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	dataf => \ALT_INV_Equal16~0_combout\,
	combout => \Equal25~0_combout\);

-- Location: LABCELL_X60_Y7_N0
\Equal21~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal21~0_combout\ = ( \code_fifo[0][1]~q\ & ( (\code_fifo[0][3]~q\ & (\code_fifo[0][5]~q\ & !\code_fifo[0][0]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010000000100000001000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][3]~q\,
	datab => \ALT_INV_code_fifo[0][5]~q\,
	datac => \ALT_INV_code_fifo[0][0]~q\,
	dataf => \ALT_INV_code_fifo[0][1]~q\,
	combout => \Equal21~0_combout\);

-- Location: LABCELL_X60_Y7_N42
\SW_val~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~1_combout\ = ( !\Equal22~0_combout\ & ( (!\Equal25~0_combout\ & ((!\Equal14~0_combout\) # (!\Equal21~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000010100000111100001010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal14~0_combout\,
	datac => \ALT_INV_Equal25~0_combout\,
	datad => \ALT_INV_Equal21~0_combout\,
	dataf => \ALT_INV_Equal22~0_combout\,
	combout => \SW_val~1_combout\);

-- Location: LABCELL_X63_Y7_N57
\Equal28~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal28~0_combout\ = ( \code_fifo[0][0]~q\ & ( (\Equal18~0_combout\ & !\code_fifo[0][2]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Equal18~0_combout\,
	datad => \ALT_INV_code_fifo[0][2]~q\,
	dataf => \ALT_INV_code_fifo[0][0]~q\,
	combout => \Equal28~0_combout\);

-- Location: MLABCELL_X59_Y7_N30
\SW_val[0]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val[0]~7_combout\ = ( \SW_val~1_combout\ & ( \Equal28~0_combout\ & ( \text_sel[1]~10_combout\ ) ) ) # ( !\SW_val~1_combout\ & ( \Equal28~0_combout\ & ( \text_sel[1]~10_combout\ ) ) ) # ( \SW_val~1_combout\ & ( !\Equal28~0_combout\ & ( 
-- (\text_sel[1]~10_combout\ & ((!\SW_val[0]~5_combout\) # ((\Equal24~0_combout\) # (\SW_val[0]~6_combout\)))) ) ) ) # ( !\SW_val~1_combout\ & ( !\Equal28~0_combout\ & ( \text_sel[1]~10_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000010110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~5_combout\,
	datab => \ALT_INV_SW_val[0]~6_combout\,
	datac => \ALT_INV_text_sel[1]~10_combout\,
	datad => \ALT_INV_Equal24~0_combout\,
	datae => \ALT_INV_SW_val~1_combout\,
	dataf => \ALT_INV_Equal28~0_combout\,
	combout => \SW_val[0]~7_combout\);

-- Location: FF_X63_Y9_N29
\SW_val[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~12_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SW_val[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(2));

-- Location: MLABCELL_X59_Y7_N3
\SW_val~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~9_combout\ = ( \code_fifo[0][4]~DUPLICATE_q\ & ( \Equal16~0_combout\ & ( (!\SW_val~8_combout\ & ((!\code_fifo[0][2]~q\) # ((!\code_fifo[0][1]~q\) # (\code_fifo[0][0]~q\)))) ) ) ) # ( !\code_fifo[0][4]~DUPLICATE_q\ & ( \Equal16~0_combout\ & ( 
-- (!\code_fifo[0][1]~q\ & ((!\code_fifo[0][2]~q\ & (!\code_fifo[0][0]~q\ & !\SW_val~8_combout\)) # (\code_fifo[0][2]~q\ & (\code_fifo[0][0]~q\ & \SW_val~8_combout\)))) # (\code_fifo[0][1]~q\ & (((!\SW_val~8_combout\)))) ) ) ) # ( 
-- \code_fifo[0][4]~DUPLICATE_q\ & ( !\Equal16~0_combout\ & ( !\SW_val~8_combout\ ) ) ) # ( !\code_fifo[0][4]~DUPLICATE_q\ & ( !\Equal16~0_combout\ & ( !\SW_val~8_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000010110011000001001110111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][2]~q\,
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_code_fifo[0][0]~q\,
	datad => \ALT_INV_SW_val~8_combout\,
	datae => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	dataf => \ALT_INV_Equal16~0_combout\,
	combout => \SW_val~9_combout\);

-- Location: MLABCELL_X59_Y7_N15
\SW_val~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~10_combout\ = (!\SW_val~2_combout\ & (((!\Equal15~0_combout\ & \SW_val~9_combout\)) # (\Equal14~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110010001100000011001000110000001100100011000000110010001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal15~0_combout\,
	datab => \ALT_INV_SW_val~2_combout\,
	datac => \ALT_INV_Equal14~2_combout\,
	datad => \ALT_INV_SW_val~9_combout\,
	combout => \SW_val~10_combout\);

-- Location: FF_X63_Y9_N56
\SW_val[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~10_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SW_val[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(0));

-- Location: FF_X64_Y10_N29
\SW_val[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val[0]~5_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SW_val[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(3));

-- Location: MLABCELL_X59_Y7_N54
\SW_val~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~0_combout\ = ( \code_fifo[0][0]~q\ & ( \code_fifo[0][2]~q\ & ( (\Equal16~0_combout\ & (!\code_fifo[0][4]~DUPLICATE_q\ & !\code_fifo[0][1]~q\)) ) ) ) # ( !\code_fifo[0][0]~q\ & ( \code_fifo[0][2]~q\ & ( \Equal18~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110101000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal16~0_combout\,
	datab => \ALT_INV_Equal18~0_combout\,
	datac => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	datae => \ALT_INV_code_fifo[0][0]~q\,
	dataf => \ALT_INV_code_fifo[0][2]~q\,
	combout => \SW_val~0_combout\);

-- Location: MLABCELL_X59_Y7_N12
\SW_val~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \SW_val~3_combout\ = ( !\Equal14~2_combout\ & ( (!\SW_val~2_combout\ & (((!\SW_val~0_combout\ & \SW_val~1_combout\)) # (\Equal15~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010011000100010001001100010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal15~0_combout\,
	datab => \ALT_INV_SW_val~2_combout\,
	datac => \ALT_INV_SW_val~0_combout\,
	datad => \ALT_INV_SW_val~1_combout\,
	dataf => \ALT_INV_Equal14~2_combout\,
	combout => \SW_val~3_combout\);

-- Location: FF_X64_Y10_N43
\SW_val[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~3_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SW_val[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SW_val[1]~DUPLICATE_q\);

-- Location: LABCELL_X63_Y9_N0
\Div0|auto_generated|divider|divider|sel[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|sel\(2) = ( \SW_val[1]~DUPLICATE_q\ & ( ((SW_val(2) & SW_val(0))) # (SW_val(3)) ) ) # ( !\SW_val[1]~DUPLICATE_q\ & ( SW_val(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000101111111110000010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(2),
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(3),
	dataf => \ALT_INV_SW_val[1]~DUPLICATE_q\,
	combout => \Div0|auto_generated|divider|divider|sel\(2));

-- Location: FF_X63_Y9_N28
\SW_val[2]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~12_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SW_val[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SW_val[2]~DUPLICATE_q\);

-- Location: FF_X64_Y10_N44
\SW_val[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~3_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SW_val[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SW_val(1));

-- Location: FF_X63_Y9_N55
\SW_val[0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SW_val~10_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SW_val[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SW_val[0]~DUPLICATE_q\);

-- Location: LABCELL_X64_Y10_N30
\Div0|auto_generated|divider|divider|op_2~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_2~9_sumout\ = SUM(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_2~10\ = CARRY(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_2~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_2~10\);

-- Location: LABCELL_X64_Y10_N33
\Div0|auto_generated|divider|divider|op_2~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_2~5_sumout\ = SUM(( (((\Div0|auto_generated|divider|divider|sel\(2)) # (\SW_val[2]~DUPLICATE_q\)) # (SW_val(1))) # (\SW_val[0]~DUPLICATE_q\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_2~10\ ))
-- \Div0|auto_generated|divider|divider|op_2~6\ = CARRY(( (((\Div0|auto_generated|divider|divider|sel\(2)) # (\SW_val[2]~DUPLICATE_q\)) # (SW_val(1))) # (\SW_val[0]~DUPLICATE_q\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_2~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000011001100110011000000000000000000111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datab => ALT_INV_SW_val(1),
	datac => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	cin => \Div0|auto_generated|divider|divider|op_2~10\,
	sumout => \Div0|auto_generated|divider|divider|op_2~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_2~6\);

-- Location: LABCELL_X64_Y10_N36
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

-- Location: LABCELL_X64_Y10_N45
\Div0|auto_generated|divider|divider|StageOut[7]~56\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ = ( \Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_2~5_sumout\ & ( (((\SW_val[0]~DUPLICATE_q\) # (\SW_val[2]~DUPLICATE_q\)) # (SW_val(1))) # 
-- (SW_val(3)) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_2~5_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_2~5_sumout\ & ( 
-- (((\SW_val[0]~DUPLICATE_q\) # (\SW_val[2]~DUPLICATE_q\)) # (SW_val(1))) # (SW_val(3)) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_2~5_sumout\ & ( (((SW_val(1) & \SW_val[0]~DUPLICATE_q\)) # 
-- (\SW_val[2]~DUPLICATE_q\)) # (SW_val(3)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101111111011111111111111111111111111111110111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => ALT_INV_SW_val(1),
	datac => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datad => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_2~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_2~5_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[7]~56_combout\);

-- Location: LABCELL_X63_Y9_N24
\Add0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~2_combout\ = ( \SW_val[1]~DUPLICATE_q\ & ( \SW_val[2]~DUPLICATE_q\ & ( !SW_val(0) ) ) ) # ( !\SW_val[1]~DUPLICATE_q\ & ( \SW_val[2]~DUPLICATE_q\ ) ) # ( \SW_val[1]~DUPLICATE_q\ & ( !\SW_val[2]~DUPLICATE_q\ & ( SW_val(0) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111111111111111111111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	datae => \ALT_INV_SW_val[1]~DUPLICATE_q\,
	dataf => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	combout => \Add0~2_combout\);

-- Location: LABCELL_X62_Y10_N36
\Div0|auto_generated|divider|divider|selnose[26]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|selnose\(26) = ( \Div0|auto_generated|divider|divider|op_2~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( (\Div0|auto_generated|divider|divider|sel\(2)) # (\Add0~2_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add0~2_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_2~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|selnose\(26));

-- Location: LABCELL_X61_Y10_N30
\Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\ = SUM(( SW_val(0) ) + ( !VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\ = CARRY(( SW_val(0) ) + ( !VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\ = SHARE(VCC)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(0),
	cin => GND,
	sharein => GND,
	sumout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\,
	shareout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\);

-- Location: LABCELL_X61_Y10_N33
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
	lut_mask => "0000000000000000010000010000000000000000000000001001011011000011",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_2~9_sumout\,
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(26),
	cin => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~14\,
	sharein => \Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~15\,
	sumout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\,
	shareout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\);

-- Location: LABCELL_X61_Y10_N36
\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\ = SUM(( !\SW_val[2]~DUPLICATE_q\ $ (!\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ $ (((!SW_val(0)) # (!\SW_val[1]~DUPLICATE_q\)))) ) + ( 
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\ ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\ ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~6\ = CARRY(( !\SW_val[2]~DUPLICATE_q\ $ (!\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ $ (((!SW_val(0)) # (!\SW_val[1]~DUPLICATE_q\)))) ) + ( 
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\ ) + ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\ ))
-- \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~7\ = SHARE((\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ & (!\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & \SW_val[1]~DUPLICATE_q\))))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001100100100000000000000001100100100110110",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \ALT_INV_SW_val[1]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~56_combout\,
	cin => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~10\,
	sharein => \Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~11\,
	sumout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~6\,
	shareout => \Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~7\);

-- Location: LABCELL_X61_Y10_N39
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

-- Location: LABCELL_X61_Y10_N27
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

-- Location: MLABCELL_X65_Y10_N0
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

-- Location: MLABCELL_X65_Y11_N6
\Receive_and_Shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Receive_and_Shift~2_combout\ = ( \code_fifo[1][4]~q\ & ( \Equal5~0_combout\ & ( (!\code_fifo[1][0]~q\ & ((!\Equal6~0_combout\) # (!\Equal6~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal6~0_combout\,
	datac => \ALT_INV_code_fifo[1][0]~q\,
	datad => \ALT_INV_Equal6~1_combout\,
	datae => \ALT_INV_code_fifo[1][4]~q\,
	dataf => \ALT_INV_Equal5~0_combout\,
	combout => \Receive_and_Shift~2_combout\);

-- Location: LABCELL_X63_Y7_N42
\ESC_key_on~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ESC_key_on~0_combout\ = ( \ESC_key_on~q\ & ( \SV.chk2~q\ & ( (!\Receive_and_Shift~2_combout\) # (!\Equal12~0_combout\) ) ) ) # ( !\ESC_key_on~q\ & ( \SV.chk2~q\ & ( (!\Receive_and_Shift~1_combout\ & (!\Receive_and_Shift~2_combout\ & 
-- (!\Receive_and_Shift~0_combout\ & \Equal12~0_combout\))) ) ) ) # ( \ESC_key_on~q\ & ( !\SV.chk2~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000100000001111111111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Receive_and_Shift~1_combout\,
	datab => \ALT_INV_Receive_and_Shift~2_combout\,
	datac => \ALT_INV_Receive_and_Shift~0_combout\,
	datad => \ALT_INV_Equal12~0_combout\,
	datae => \ALT_INV_ESC_key_on~q\,
	dataf => \ALT_INV_SV.chk2~q\,
	combout => \ESC_key_on~0_combout\);

-- Location: FF_X63_Y7_N44
ESC_key_on : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ESC_key_on~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ESC_key_on~q\);

-- Location: LABCELL_X63_Y7_N12
\display_clock~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display_clock~0_combout\ = ( \ESC_key_on~q\ & ( !\KEY[0]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_KEY[0]~input_o\,
	dataf => \ALT_INV_ESC_key_on~q\,
	combout => \display_clock~0_combout\);

-- Location: LABCELL_X64_Y10_N27
\Add0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = ( \SW_val[2]~DUPLICATE_q\ & ( (\SW_val[0]~DUPLICATE_q\ & (SW_val(1) & SW_val(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(1),
	datad => ALT_INV_SW_val(3),
	dataf => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	combout => \Add0~0_combout\);

-- Location: LABCELL_X62_Y9_N33
\Add0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~3_combout\ = ( SW_val(0) & ( \SW_val[2]~DUPLICATE_q\ & ( SW_val(1) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(1),
	datae => ALT_INV_SW_val(0),
	dataf => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	combout => \Add0~3_combout\);

-- Location: LABCELL_X62_Y10_N57
\Div0|auto_generated|divider|divider|StageOut[6]~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[6]~61_combout\ = ( !\Div0|auto_generated|divider|divider|op_2~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_2~9_sumout\ & (!\Div0|auto_generated|divider|divider|sel\(2) & !\Add0~2_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000001000000010000000100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_2~9_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datac => \ALT_INV_Add0~2_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_2~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[6]~61_combout\);

-- Location: LABCELL_X62_Y10_N39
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

-- Location: LABCELL_X61_Y10_N42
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

-- Location: LABCELL_X61_Y10_N45
\Div0|auto_generated|divider|divider|op_19~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~17_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_19~22_cout\ ))
-- \Div0|auto_generated|divider|divider|op_19~18\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_19~22_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_19~22_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_19~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~18\);

-- Location: LABCELL_X61_Y10_N48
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

-- Location: LABCELL_X61_Y10_N51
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

-- Location: LABCELL_X61_Y10_N54
\Div0|auto_generated|divider|divider|op_19~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_19~5_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|selnose\(52) & ((\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(52) & 
-- (\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_19~10\ ))
-- \Div0|auto_generated|divider|divider|op_19~6\ = CARRY(( (!\Div0|auto_generated|divider|divider|selnose\(52) & ((\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(52) & 
-- (\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_19~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~56_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(52),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[2]~5_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_19~10\,
	sumout => \Div0|auto_generated|divider|divider|op_19~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_19~6\);

-- Location: LABCELL_X61_Y10_N57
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

-- Location: LABCELL_X61_Y10_N24
\Div0|auto_generated|divider|divider|selnose[78]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|selnose\(78) = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \Add0~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Add0~0_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|selnose\(78));

-- Location: LABCELL_X62_Y10_N54
\Div0|auto_generated|divider|divider|StageOut[14]~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[14]~57_combout\ = ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[7]~56_combout\ ) ) # ( 
-- !\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|sel\(2) & (\Div0|auto_generated|divider|divider|add_sub_2_result_int[2]~5_sumout\)) # (\Div0|auto_generated|divider|divider|sel\(2) & 
-- ((\Div0|auto_generated|divider|divider|StageOut[7]~56_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000111111000011000011111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[2]~5_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[7]~56_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[14]~57_combout\);

-- Location: LABCELL_X62_Y10_N0
\Div0|auto_generated|divider|divider|StageOut[13]~62\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[13]~62_combout\ = ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[6]~61_combout\ ) ) # ( 
-- !\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|sel\(2) & ((\Div0|auto_generated|divider|divider|add_sub_2_result_int[1]~9_sumout\))) # (\Div0|auto_generated|divider|divider|sel\(2) & 
-- (\Div0|auto_generated|divider|divider|StageOut[6]~61_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001111110011000000111111001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[6]~61_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[1]~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[13]~62_combout\);

-- Location: LABCELL_X62_Y10_N42
\Div0|auto_generated|divider|divider|StageOut[12]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(12) = ( \Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|add_sub_2_result_int[3]~1_sumout\ & ( (\Div0|auto_generated|divider|divider|sel\(2)) 
-- # (\Div0|auto_generated|divider|divider|add_sub_2_result_int[0]~13_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[0]~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_add_sub_2_result_int[3]~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(12));

-- Location: LABCELL_X61_Y10_N0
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

-- Location: LABCELL_X61_Y10_N3
\Div0|auto_generated|divider|divider|op_20~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~17_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_20~26_cout\ ))
-- \Div0|auto_generated|divider|divider|op_20~18\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_20~26_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_20~26_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_20~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~18\);

-- Location: LABCELL_X61_Y10_N6
\Div0|auto_generated|divider|divider|op_20~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~21_sumout\ = SUM(( ((\Div0|auto_generated|divider|divider|op_19~17_sumout\) # (\Div0|auto_generated|divider|divider|op_19~1_sumout\)) # (\Add0~0_combout\) ) + ( !SW_val(0) $ (\SW_val[1]~DUPLICATE_q\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_20~18\ ))
-- \Div0|auto_generated|divider|divider|op_20~22\ = CARRY(( ((\Div0|auto_generated|divider|divider|op_19~17_sumout\) # (\Div0|auto_generated|divider|divider|op_19~1_sumout\)) # (\Add0~0_combout\) ) + ( !SW_val(0) $ (\SW_val[1]~DUPLICATE_q\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_20~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000111011111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~0_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~17_sumout\,
	dataf => \ALT_INV_SW_val[1]~DUPLICATE_q\,
	cin => \Div0|auto_generated|divider|divider|op_20~18\,
	sumout => \Div0|auto_generated|divider|divider|op_20~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~22\);

-- Location: LABCELL_X61_Y10_N9
\Div0|auto_generated|divider|divider|op_20~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~13_sumout\ = SUM(( (!\Add0~0_combout\ & ((!\Div0|auto_generated|divider|divider|op_19~1_sumout\ & (\Div0|auto_generated|divider|divider|op_19~13_sumout\)) # (\Div0|auto_generated|divider|divider|op_19~1_sumout\ & 
-- ((\Div0|auto_generated|divider|divider|StageOut\(12)))))) # (\Add0~0_combout\ & (((\Div0|auto_generated|divider|divider|StageOut\(12))))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_20~22\ ))
-- \Div0|auto_generated|divider|divider|op_20~14\ = CARRY(( (!\Add0~0_combout\ & ((!\Div0|auto_generated|divider|divider|op_19~1_sumout\ & (\Div0|auto_generated|divider|divider|op_19~13_sumout\)) # (\Div0|auto_generated|divider|divider|op_19~1_sumout\ & 
-- ((\Div0|auto_generated|divider|divider|StageOut\(12)))))) # (\Add0~0_combout\ & (((\Div0|auto_generated|divider|divider|StageOut\(12))))) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_20~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000100001111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~0_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_19~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(12),
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_20~22\,
	sumout => \Div0|auto_generated|divider|divider|op_20~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~14\);

-- Location: LABCELL_X61_Y10_N12
\Div0|auto_generated|divider|divider|op_20~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~9_sumout\ = SUM(( !SW_val(3) $ (\Add0~3_combout\) ) + ( (!\Div0|auto_generated|divider|divider|selnose\(78) & ((\Div0|auto_generated|divider|divider|op_19~9_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|selnose\(78) & (\Div0|auto_generated|divider|divider|StageOut[13]~62_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_20~14\ ))
-- \Div0|auto_generated|divider|divider|op_20~10\ = CARRY(( !SW_val(3) $ (\Add0~3_combout\) ) + ( (!\Div0|auto_generated|divider|divider|selnose\(78) & ((\Div0|auto_generated|divider|divider|op_19~9_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|selnose\(78) & (\Div0|auto_generated|divider|divider|StageOut[13]~62_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_20~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001100110000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(78),
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[13]~62_combout\,
	datad => \ALT_INV_Add0~3_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~9_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_20~14\,
	sumout => \Div0|auto_generated|divider|divider|op_20~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~10\);

-- Location: LABCELL_X61_Y10_N15
\Div0|auto_generated|divider|divider|op_20~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_20~5_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|selnose\(78) & ((\Div0|auto_generated|divider|divider|op_19~5_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(78) & 
-- (\Div0|auto_generated|divider|divider|StageOut[14]~57_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_20~10\ ))
-- \Div0|auto_generated|divider|divider|op_20~6\ = CARRY(( (!\Div0|auto_generated|divider|divider|selnose\(78) & ((\Div0|auto_generated|divider|divider|op_19~5_sumout\))) # (\Div0|auto_generated|divider|divider|selnose\(78) & 
-- (\Div0|auto_generated|divider|divider|StageOut[14]~57_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_20~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(78),
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[14]~57_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~5_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_20~10\,
	sumout => \Div0|auto_generated|divider|divider|op_20~5_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_20~6\);

-- Location: LABCELL_X61_Y10_N18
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

-- Location: LABCELL_X60_Y10_N33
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

-- Location: LABCELL_X62_Y10_N9
\Div0|auto_generated|divider|divider|StageOut[19]~66\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[19]~66_combout\ = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(12) ) ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( 
-- (!\Add0~0_combout\ & ((\Div0|auto_generated|divider|divider|op_19~13_sumout\))) # (\Add0~0_combout\ & (\Div0|auto_generated|divider|divider|StageOut\(12))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010110101111000001011010111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~0_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(12),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[19]~66_combout\);

-- Location: LABCELL_X62_Y10_N30
\Div0|auto_generated|divider|divider|StageOut[18]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(18) = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( (\Add0~0_combout\) # (\Div0|auto_generated|divider|divider|op_19~17_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101011111010111110101111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_19~17_sumout\,
	datac => \ALT_INV_Add0~0_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(18));

-- Location: LABCELL_X62_Y9_N18
\Add0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~4_combout\ = ( SW_val(0) & ( SW_val(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(1),
	datae => ALT_INV_SW_val(0),
	combout => \Add0~4_combout\);

-- Location: LABCELL_X60_Y10_N6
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

-- Location: LABCELL_X60_Y10_N9
\Div0|auto_generated|divider|divider|op_21~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~9_sumout\ = SUM(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_21~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_21~10\ = CARRY(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_21~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	cin => \Div0|auto_generated|divider|divider|op_21~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_21~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_21~10\);

-- Location: LABCELL_X60_Y10_N12
\Div0|auto_generated|divider|divider|op_21~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_20~17_sumout\) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_21~10\ ))
-- \Div0|auto_generated|divider|divider|op_21~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_20~17_sumout\) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_21~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datac => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~17_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_21~10\,
	sumout => \Div0|auto_generated|divider|divider|op_21~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_21~22\);

-- Location: LABCELL_X60_Y10_N15
\Div0|auto_generated|divider|divider|op_21~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(18))) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~22\ ))
-- \Div0|auto_generated|divider|divider|op_21~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(18))) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(18),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_21~22\,
	sumout => \Div0|auto_generated|divider|divider|op_21~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_21~26\);

-- Location: LABCELL_X60_Y10_N18
\Div0|auto_generated|divider|divider|op_21~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[19]~66_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~26\ ))
-- \Div0|auto_generated|divider|divider|op_21~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[19]~66_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[19]~66_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~13_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_21~26\,
	sumout => \Div0|auto_generated|divider|divider|op_21~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_21~18\);

-- Location: LABCELL_X60_Y10_N21
\Div0|auto_generated|divider|divider|op_21~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[20]~63_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~18\ ))
-- \Div0|auto_generated|divider|divider|op_21~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_20~9_sumout\))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[20]~63_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_21~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000101010100000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[20]~63_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~9_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_21~18\,
	sumout => \Div0|auto_generated|divider|divider|op_21~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_21~14\);

-- Location: LABCELL_X60_Y10_N30
\Div0|auto_generated|divider|divider|StageOut[27]~60\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[27]~60_combout\ = ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_20~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[27]~60_combout\);

-- Location: LABCELL_X60_Y10_N3
\Div0|auto_generated|divider|divider|StageOut[21]~58\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[21]~58_combout\ = ( \Div0|auto_generated|divider|divider|op_19~5_sumout\ & ( (!\Add0~0_combout\ & !\Div0|auto_generated|divider|divider|op_19~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Add0~0_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~5_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[21]~58_combout\);

-- Location: LABCELL_X62_Y10_N27
\Div0|auto_generated|divider|divider|StageOut[21]~59\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[21]~59_combout\ = ( \Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[14]~57_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_19~1_sumout\ & ( 
-- (\Add0~0_combout\ & \Div0|auto_generated|divider|divider|StageOut[14]~57_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~0_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[14]~57_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_19~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[21]~59_combout\);

-- Location: LABCELL_X60_Y10_N24
\Div0|auto_generated|divider|divider|op_21~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_21~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_20~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_20~5_sumout\)))) # (\Div0|auto_generated|divider|divider|op_20~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[21]~59_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[21]~58_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_21~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~58_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_20~5_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[21]~59_combout\,
	cin => \Div0|auto_generated|divider|divider|op_21~14\,
	cout => \Div0|auto_generated|divider|divider|op_21~6_cout\);

-- Location: LABCELL_X60_Y10_N27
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

-- Location: LABCELL_X60_Y10_N0
\Div0|auto_generated|divider|divider|StageOut[27]~64\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[27]~64_combout\ = ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[20]~63_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[20]~63_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[27]~64_combout\);

-- Location: LABCELL_X62_Y10_N12
\Div0|auto_generated|divider|divider|StageOut[26]~67\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[26]~67_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[19]~66_combout\ & ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|StageOut[19]~66_combout\ 
-- & ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_20~13_sumout\ ) ) ) # ( !\Div0|auto_generated|divider|divider|StageOut[19]~66_combout\ & ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_20~13_sumout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~13_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[19]~66_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[26]~67_combout\);

-- Location: LABCELL_X62_Y10_N51
\Div0|auto_generated|divider|divider|StageOut[25]~74\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[25]~74_combout\ = ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(18) ) ) # ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_20~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(18),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_20~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[25]~74_combout\);

-- Location: LABCELL_X62_Y10_N21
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

-- Location: LABCELL_X60_Y10_N36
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

-- Location: LABCELL_X60_Y10_N39
\Div0|auto_generated|divider|divider|op_22~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~13_sumout\ = SUM(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_22~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_22~14\ = CARRY(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_22~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	cin => \Div0|auto_generated|divider|divider|op_22~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_22~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~14\);

-- Location: LABCELL_X60_Y10_N42
\Div0|auto_generated|divider|divider|op_22~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~9_sumout\ = SUM(( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_21~9_sumout\) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_22~14\ ))
-- \Div0|auto_generated|divider|divider|op_22~10\ = CARRY(( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_21~9_sumout\) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_22~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100000000000000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datac => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~9_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_22~14\,
	sumout => \Div0|auto_generated|divider|divider|op_22~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~10\);

-- Location: LABCELL_X60_Y10_N45
\Div0|auto_generated|divider|divider|op_22~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~21_sumout\ = SUM(( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~21_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut\(24))) ) + ( \Div0|auto_generated|divider|divider|op_22~10\ ))
-- \Div0|auto_generated|divider|divider|op_22~22\ = CARRY(( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~21_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut\(24))) ) + ( \Div0|auto_generated|divider|divider|op_22~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001100110000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(24),
	datad => \ALT_INV_Add0~4_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_22~10\,
	sumout => \Div0|auto_generated|divider|divider|op_22~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~22\);

-- Location: LABCELL_X60_Y10_N48
\Div0|auto_generated|divider|divider|op_22~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~25_sumout\ = SUM(( !SW_val(3) $ (\Add0~3_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~25_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[25]~74_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_22~22\ ))
-- \Div0|auto_generated|divider|divider|op_22~26\ = CARRY(( !SW_val(3) $ (\Add0~3_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~25_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[25]~74_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_22~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001100110000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[25]~74_combout\,
	datad => \ALT_INV_Add0~3_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_22~22\,
	sumout => \Div0|auto_generated|divider|divider|op_22~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~26\);

-- Location: LABCELL_X60_Y10_N51
\Div0|auto_generated|divider|divider|op_22~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[26]~67_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_22~26\ ))
-- \Div0|auto_generated|divider|divider|op_22~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_21~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[26]~67_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_22~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[26]~67_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~17_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_22~26\,
	sumout => \Div0|auto_generated|divider|divider|op_22~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_22~18\);

-- Location: LABCELL_X60_Y10_N54
\Div0|auto_generated|divider|divider|op_22~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_22~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & (\Div0|auto_generated|divider|divider|op_21~13_sumout\)) # (\Div0|auto_generated|divider|divider|op_21~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[27]~64_combout\) # (\Div0|auto_generated|divider|divider|StageOut[27]~60_combout\)))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_22~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101001101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_21~13_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~60_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[27]~64_combout\,
	cin => \Div0|auto_generated|divider|divider|op_22~18\,
	cout => \Div0|auto_generated|divider|divider|op_22~6_cout\);

-- Location: LABCELL_X60_Y10_N57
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

-- Location: LABCELL_X61_Y8_N57
\Div0|auto_generated|divider|divider|StageOut[39]~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[39]~73_combout\ = ( \Div0|auto_generated|divider|divider|op_22~25_sumout\ & ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~25_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[39]~73_combout\);

-- Location: LABCELL_X62_Y10_N48
\Div0|auto_generated|divider|divider|StageOut[32]~75\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[32]~75_combout\ = ( \Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[25]~74_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_21~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[25]~74_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[32]~75_combout\);

-- Location: LABCELL_X62_Y10_N24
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

-- Location: LABCELL_X60_Y8_N27
\Div0|auto_generated|divider|divider|StageOut[30]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(30) = ( \Div0|auto_generated|divider|divider|op_21~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_21~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_21~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(30));

-- Location: LABCELL_X61_Y8_N0
\Div0|auto_generated|divider|divider|op_23~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~17_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_23~18\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_23~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~18\);

-- Location: LABCELL_X61_Y8_N3
\Div0|auto_generated|divider|divider|op_23~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~13_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_22~1_sumout\) # (\Div0|auto_generated|divider|divider|op_22~13_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_23~18\ ))
-- \Div0|auto_generated|divider|divider|op_23~14\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_22~1_sumout\) # (\Div0|auto_generated|divider|divider|op_22~13_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_23~18\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101000001010000000000000000000001100110000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~13_sumout\,
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datad => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_23~18\,
	sumout => \Div0|auto_generated|divider|divider|op_23~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~14\);

-- Location: LABCELL_X61_Y8_N6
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

-- Location: LABCELL_X61_Y8_N9
\Div0|auto_generated|divider|divider|op_23~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_22~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[31]~70_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_23~10\ ))
-- \Div0|auto_generated|divider|divider|op_23~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_22~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[31]~70_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_23~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[31]~70_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~21_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~10\,
	sumout => \Div0|auto_generated|divider|divider|op_23~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~26\);

-- Location: LABCELL_X61_Y8_N12
\Div0|auto_generated|divider|divider|op_23~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_22~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[32]~75_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_23~26\ ))
-- \Div0|auto_generated|divider|divider|op_23~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_22~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[32]~75_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_23~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[32]~75_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~25_sumout\,
	dataf => \ALT_INV_Add0~0_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~26\,
	sumout => \Div0|auto_generated|divider|divider|op_23~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_23~22\);

-- Location: LABCELL_X61_Y8_N27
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

-- Location: LABCELL_X62_Y10_N3
\Div0|auto_generated|divider|divider|StageOut[33]~68\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[33]~68_combout\ = ( \Div0|auto_generated|divider|divider|op_21~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[26]~67_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[26]~67_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[33]~68_combout\);

-- Location: LABCELL_X61_Y8_N15
\Div0|auto_generated|divider|divider|op_23~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_23~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_22~17_sumout\)))) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[33]~68_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[33]~65_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_23~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~65_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_22~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[33]~68_combout\,
	cin => \Div0|auto_generated|divider|divider|op_23~22\,
	cout => \Div0|auto_generated|divider|divider|op_23~6_cout\);

-- Location: LABCELL_X61_Y8_N18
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

-- Location: LABCELL_X61_Y8_N24
\Div0|auto_generated|divider|divider|StageOut[39]~76\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[39]~76_combout\ = ( \Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[32]~75_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[32]~75_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[39]~76_combout\);

-- Location: LABCELL_X62_Y10_N33
\Div0|auto_generated|divider|divider|StageOut[38]~71\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[38]~71_combout\ = ( \Div0|auto_generated|divider|divider|op_22~21_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_22~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[31]~70_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_22~21_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[31]~70_combout\ & \Div0|auto_generated|divider|divider|op_22~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[31]~70_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~21_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[38]~71_combout\);

-- Location: LABCELL_X61_Y8_N54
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

-- Location: LABCELL_X60_Y8_N48
\Div0|auto_generated|divider|divider|StageOut[36]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(36) = ( \Div0|auto_generated|divider|divider|op_22~1_sumout\ ) # ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_22~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_22~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(36));

-- Location: LABCELL_X61_Y8_N30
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

-- Location: LABCELL_X61_Y8_N33
\Div0|auto_generated|divider|divider|op_24~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_24~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_24~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_24~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_24~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_24~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~22\);

-- Location: LABCELL_X61_Y8_N36
\Div0|auto_generated|divider|divider|op_24~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & \Div0|auto_generated|divider|divider|op_23~17_sumout\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_24~22\ ))
-- \Div0|auto_generated|divider|divider|op_24~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & \Div0|auto_generated|divider|divider|op_23~17_sumout\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_24~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datac => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~17_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_24~22\,
	sumout => \Div0|auto_generated|divider|divider|op_24~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~18\);

-- Location: LABCELL_X61_Y8_N39
\Div0|auto_generated|divider|divider|op_24~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(36))) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~18\ ))
-- \Div0|auto_generated|divider|divider|op_24~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(36))) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(36),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~13_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~18\,
	sumout => \Div0|auto_generated|divider|divider|op_24~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~14\);

-- Location: LABCELL_X61_Y8_N42
\Div0|auto_generated|divider|divider|op_24~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[44]~32_combout\ ) + ( !SW_val(3) $ (((\SW_val[2]~DUPLICATE_q\ & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_24~14\ ))
-- \Div0|auto_generated|divider|divider|op_24~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[44]~32_combout\ ) + ( !SW_val(3) $ (((\SW_val[2]~DUPLICATE_q\ & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_24~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011110000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~32_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~14\,
	sumout => \Div0|auto_generated|divider|divider|op_24~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~10\);

-- Location: LABCELL_X61_Y8_N45
\Div0|auto_generated|divider|divider|op_24~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[38]~71_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~10\ ))
-- \Div0|auto_generated|divider|divider|op_24~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_23~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[38]~71_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_24~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[38]~71_combout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~25_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~10\,
	sumout => \Div0|auto_generated|divider|divider|op_24~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_24~26\);

-- Location: LABCELL_X61_Y8_N48
\Div0|auto_generated|divider|divider|op_24~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_24~6_cout\ = CARRY(( VCC ) + ( (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_23~21_sumout\)))) # (\Div0|auto_generated|divider|divider|op_23~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[39]~76_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[39]~73_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_24~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110010101100000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~73_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~21_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[39]~76_combout\,
	cin => \Div0|auto_generated|divider|divider|op_24~26\,
	cout => \Div0|auto_generated|divider|divider|op_24~6_cout\);

-- Location: LABCELL_X61_Y8_N51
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

-- Location: LABCELL_X60_Y8_N18
\Div0|auto_generated|divider|divider|StageOut[45]~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[45]~69_combout\ = ( \Div0|auto_generated|divider|divider|op_23~25_sumout\ & ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_23~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[45]~69_combout\);

-- Location: LABCELL_X62_Y10_N18
\Div0|auto_generated|divider|divider|StageOut[45]~72\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[45]~72_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[38]~71_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[38]~71_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[45]~72_combout\);

-- Location: LABCELL_X60_Y8_N15
\Div0|auto_generated|divider|divider|StageOut[43]~35\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[43]~35_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(36) ) ) # ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_23~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(36),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_23~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[43]~35_combout\);

-- Location: LABCELL_X60_Y8_N24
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

-- Location: LABCELL_X62_Y8_N0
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

-- Location: LABCELL_X62_Y8_N3
\Div0|auto_generated|divider|divider|op_25~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_24~21_sumout\) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_25~26\ ))
-- \Div0|auto_generated|divider|divider|op_25~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_24~21_sumout\) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_25~26\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~21_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_25~26\,
	sumout => \Div0|auto_generated|divider|divider|op_25~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~22\);

-- Location: LABCELL_X62_Y8_N6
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

-- Location: LABCELL_X62_Y8_N9
\Div0|auto_generated|divider|divider|op_25~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_25~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[43]~35_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_25~18\ ))
-- \Div0|auto_generated|divider|divider|op_25~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[43]~35_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_25~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~35_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~13_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_25~18\,
	sumout => \Div0|auto_generated|divider|divider|op_25~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_25~14\);

-- Location: LABCELL_X62_Y8_N12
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

-- Location: LABCELL_X62_Y8_N15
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

-- Location: LABCELL_X62_Y8_N18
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

-- Location: LABCELL_X60_Y8_N54
\LessThan0~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~26_combout\ = ( \display_clock:loopcount[20]~q\ & ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (!\display_clock:loopcount[21]~q\ & !\Div0|auto_generated|divider|divider|selnose\(78)) ) ) ) # ( !\display_clock:loopcount[20]~q\ & ( 
-- \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (!\display_clock:loopcount[21]~q\ & ((!\Div0|auto_generated|divider|divider|selnose\(78)) # ((!\display_clock:loopcount[19]~q\ & !\Div0|auto_generated|divider|divider|op_21~1_sumout\)))) # 
-- (\display_clock:loopcount[21]~q\ & (!\display_clock:loopcount[19]~q\ & (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & !\Div0|auto_generated|divider|divider|selnose\(78)))) ) ) ) # ( \display_clock:loopcount[20]~q\ & ( 
-- !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (!\display_clock:loopcount[21]~q\ & ((!\Div0|auto_generated|divider|divider|selnose\(78)) # ((!\display_clock:loopcount[19]~q\ & !\Div0|auto_generated|divider|divider|op_21~1_sumout\)))) # 
-- (\display_clock:loopcount[21]~q\ & (!\display_clock:loopcount[19]~q\ & (!\Div0|auto_generated|divider|divider|op_21~1_sumout\ & !\Div0|auto_generated|divider|divider|selnose\(78)))) ) ) ) # ( !\display_clock:loopcount[20]~q\ & ( 
-- !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (!\display_clock:loopcount[21]~q\) # (!\Div0|auto_generated|divider|divider|selnose\(78)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111110101010111010101000000011101010100000001010101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[21]~q\,
	datab => \ALT_INV_display_clock:loopcount[19]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(78),
	datae => \ALT_INV_display_clock:loopcount[20]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \LessThan0~26_combout\);

-- Location: FF_X65_Y9_N22
\display_clock:loopcount[17]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~77_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[17]~DUPLICATE_q\);

-- Location: LABCELL_X60_Y8_N0
\LessThan0~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~19_combout\ = ( !\display_clock:loopcount[20]~q\ & ( \Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (!\display_clock:loopcount[21]~q\ & (\Div0|auto_generated|divider|divider|selnose\(78) & (!\display_clock:loopcount[19]~q\ $ 
-- (!\Div0|auto_generated|divider|divider|op_21~1_sumout\)))) # (\display_clock:loopcount[21]~q\ & (!\Div0|auto_generated|divider|divider|selnose\(78) & (!\display_clock:loopcount[19]~q\ $ (!\Div0|auto_generated|divider|divider|op_21~1_sumout\)))) ) ) ) # ( 
-- \display_clock:loopcount[20]~q\ & ( !\Div0|auto_generated|divider|divider|op_20~1_sumout\ & ( (!\display_clock:loopcount[21]~q\ & (\Div0|auto_generated|divider|divider|selnose\(78) & (!\display_clock:loopcount[19]~q\ $ 
-- (!\Div0|auto_generated|divider|divider|op_21~1_sumout\)))) # (\display_clock:loopcount[21]~q\ & (!\Div0|auto_generated|divider|divider|selnose\(78) & (!\display_clock:loopcount[19]~q\ $ (!\Div0|auto_generated|divider|divider|op_21~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000101000010100000010100001010000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[21]~q\,
	datab => \ALT_INV_display_clock:loopcount[19]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_21~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(78),
	datae => \ALT_INV_display_clock:loopcount[20]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_20~1_sumout\,
	combout => \LessThan0~19_combout\);

-- Location: LABCELL_X60_Y8_N6
\LessThan0~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~27_combout\ = ( \display_clock:loopcount[18]~q\ & ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( !\LessThan0~26_combout\ ) ) ) # ( !\display_clock:loopcount[18]~q\ & ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( 
-- (!\LessThan0~26_combout\ & ((!\LessThan0~19_combout\) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\))) ) ) ) # ( \display_clock:loopcount[18]~q\ & ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( (!\LessThan0~26_combout\ & 
-- (((!\LessThan0~19_combout\) # (\Div0|auto_generated|divider|divider|op_22~1_sumout\)) # (\display_clock:loopcount[17]~DUPLICATE_q\))) ) ) ) # ( !\display_clock:loopcount[18]~q\ & ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( 
-- (!\LessThan0~26_combout\ & ((!\LessThan0~19_combout\) # ((\display_clock:loopcount[17]~DUPLICATE_q\ & \Div0|auto_generated|divider|divider|op_22~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100010101000101010101010100000101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~26_combout\,
	datab => \ALT_INV_display_clock:loopcount[17]~DUPLICATE_q\,
	datac => \ALT_INV_LessThan0~19_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[18]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \LessThan0~27_combout\);

-- Location: LABCELL_X60_Y8_N12
\LessThan0~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~20_combout\ = ( \Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( !\display_clock:loopcount[18]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_22~1_sumout\ & ( \display_clock:loopcount[18]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[18]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_22~1_sumout\,
	combout => \LessThan0~20_combout\);

-- Location: LABCELL_X60_Y8_N30
\LessThan0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~25_combout\ = ( \LessThan0~20_combout\ & ( (\LessThan0~19_combout\ & (!\Div0|auto_generated|divider|divider|op_23~1_sumout\ $ (!\display_clock:loopcount[17]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000011000011000000001100001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	datac => \ALT_INV_LessThan0~19_combout\,
	datad => \ALT_INV_display_clock:loopcount[17]~DUPLICATE_q\,
	dataf => \ALT_INV_LessThan0~20_combout\,
	combout => \LessThan0~25_combout\);

-- Location: MLABCELL_X59_Y8_N6
\LessThan0~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~28_combout\ = ( \LessThan0~27_combout\ & ( \LessThan0~25_combout\ & ( (!\display_clock:loopcount[16]~q\ & (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\display_clock:loopcount[15]~q\) # 
-- (\Div0|auto_generated|divider|divider|op_25~1_sumout\)))) # (\display_clock:loopcount[16]~q\ & (((\Div0|auto_generated|divider|divider|op_24~1_sumout\) # (\display_clock:loopcount[15]~q\)) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\))) ) ) ) # 
-- ( \LessThan0~27_combout\ & ( !\LessThan0~25_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000011101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datab => \ALT_INV_display_clock:loopcount[15]~q\,
	datac => \ALT_INV_display_clock:loopcount[16]~q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	datae => \ALT_INV_LessThan0~27_combout\,
	dataf => \ALT_INV_LessThan0~25_combout\,
	combout => \LessThan0~28_combout\);

-- Location: LABCELL_X62_Y9_N39
\Div0|auto_generated|divider|divider|sel[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|sel\(0) = (!\Add0~2_combout\ & (!\Add0~1_combout\ & !\Div0|auto_generated|divider|divider|sel\(2)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000010100000000000001010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Add0~2_combout\,
	datac => \ALT_INV_Add0~1_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_sel\(2),
	combout => \Div0|auto_generated|divider|divider|sel\(0));

-- Location: MLABCELL_X65_Y9_N39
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

-- Location: MLABCELL_X65_Y9_N42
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

-- Location: FF_X65_Y9_N43
\display_clock:loopcount[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~89_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[24]~q\);

-- Location: LABCELL_X63_Y6_N42
\LessThan0~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~30_combout\ = ( \Div0|auto_generated|divider|divider|selnose\(26) & ( \display_clock:loopcount[22]~q\ & ( (\Div0|auto_generated|divider|divider|sel\(0) & !\display_clock:loopcount[24]~q\) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|selnose\(26) & ( \display_clock:loopcount[22]~q\ & ( (!\display_clock:loopcount[23]~q\ & ((!\display_clock:loopcount[24]~q\) # (\Div0|auto_generated|divider|divider|sel\(0)))) # (\display_clock:loopcount[23]~q\ & 
-- (\Div0|auto_generated|divider|divider|sel\(0) & !\display_clock:loopcount[24]~q\)) ) ) ) # ( \Div0|auto_generated|divider|divider|selnose\(26) & ( !\display_clock:loopcount[22]~q\ & ( (!\Div0|auto_generated|divider|divider|sel\(0) & 
-- (!\Div0|auto_generated|divider|divider|selnose\(52) & (!\display_clock:loopcount[23]~q\ & !\display_clock:loopcount[24]~q\))) # (\Div0|auto_generated|divider|divider|sel\(0) & ((!\display_clock:loopcount[24]~q\) # 
-- ((!\Div0|auto_generated|divider|divider|selnose\(52) & !\display_clock:loopcount[23]~q\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|selnose\(26) & ( !\display_clock:loopcount[22]~q\ & ( (!\Div0|auto_generated|divider|divider|sel\(0) & 
-- (!\display_clock:loopcount[24]~q\ & ((!\Div0|auto_generated|divider|divider|selnose\(52)) # (!\display_clock:loopcount[23]~q\)))) # (\Div0|auto_generated|divider|divider|sel\(0) & ((!\Div0|auto_generated|divider|divider|selnose\(52)) # 
-- ((!\display_clock:loopcount[23]~q\) # (!\display_clock:loopcount[24]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111100001110100011110000100011001111000011000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(52),
	datab => \ALT_INV_display_clock:loopcount[23]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_sel\(0),
	datad => \ALT_INV_display_clock:loopcount[24]~q\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(26),
	dataf => \ALT_INV_display_clock:loopcount[22]~q\,
	combout => \LessThan0~30_combout\);

-- Location: MLABCELL_X65_Y9_N45
\Add1~101\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~101_sumout\ = SUM(( \display_clock:loopcount[25]~q\ ) + ( GND ) + ( \Add1~90\ ))
-- \Add1~102\ = CARRY(( \display_clock:loopcount[25]~q\ ) + ( GND ) + ( \Add1~90\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[25]~q\,
	cin => \Add1~90\,
	sumout => \Add1~101_sumout\,
	cout => \Add1~102\);

-- Location: FF_X65_Y10_N56
\display_clock:loopcount[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~101_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[25]~q\);

-- Location: MLABCELL_X65_Y9_N48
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

-- Location: FF_X65_Y10_N44
\display_clock:loopcount[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~105_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[26]~q\);

-- Location: MLABCELL_X65_Y9_N51
\Add1~109\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~109_sumout\ = SUM(( \display_clock:loopcount[27]~q\ ) + ( GND ) + ( \Add1~106\ ))
-- \Add1~110\ = CARRY(( \display_clock:loopcount[27]~q\ ) + ( GND ) + ( \Add1~106\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[27]~q\,
	cin => \Add1~106\,
	sumout => \Add1~109_sumout\,
	cout => \Add1~110\);

-- Location: FF_X65_Y9_N52
\display_clock:loopcount[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~109_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[27]~q\);

-- Location: MLABCELL_X65_Y9_N54
\Add1~113\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~113_sumout\ = SUM(( \display_clock:loopcount[28]~q\ ) + ( GND ) + ( \Add1~110\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[28]~q\,
	cin => \Add1~110\,
	sumout => \Add1~113_sumout\);

-- Location: FF_X65_Y10_N40
\display_clock:loopcount[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~113_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[28]~q\);

-- Location: LABCELL_X61_Y9_N48
\LessThan0~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~31_combout\ = ( !\display_clock:loopcount[25]~q\ & ( !\display_clock:loopcount[26]~q\ & ( (!\display_clock:loopcount[28]~q\ & !\display_clock:loopcount[27]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[28]~q\,
	datac => \ALT_INV_display_clock:loopcount[27]~q\,
	datae => \ALT_INV_display_clock:loopcount[25]~q\,
	dataf => \ALT_INV_display_clock:loopcount[26]~q\,
	combout => \LessThan0~31_combout\);

-- Location: FF_X65_Y9_N1
\display_clock:loopcount[10]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~49_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[10]~DUPLICATE_q\);

-- Location: FF_X65_Y9_N10
\display_clock:loopcount[13]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~37_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[13]~DUPLICATE_q\);

-- Location: LABCELL_X62_Y8_N48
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

-- Location: LABCELL_X62_Y8_N51
\Div0|auto_generated|divider|divider|StageOut[51]~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[51]~33_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[44]~32_combout\ & ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[44]~32_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[51]~33_combout\);

-- Location: LABCELL_X60_Y8_N33
\Div0|auto_generated|divider|divider|StageOut[50]~36\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[50]~36_combout\ = ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[43]~35_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_24~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_24~13_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[43]~35_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[50]~36_combout\);

-- Location: LABCELL_X62_Y8_N54
\Div0|auto_generated|divider|divider|StageOut[56]~40\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\ = ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_24~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_24~17_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_24~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[42]~39_combout\)) ) ) # ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111010101010000111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[42]~39_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_25~17_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_24~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\);

-- Location: MLABCELL_X65_Y8_N36
\Div0|auto_generated|divider|divider|StageOut[48]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(48) = ( \Div0|auto_generated|divider|divider|op_24~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_24~1_sumout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_24~21_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_24~1_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_24~21_sumout\ & ( !\Div0|auto_generated|divider|divider|op_24~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_24~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_24~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(48));

-- Location: LABCELL_X62_Y8_N24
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

-- Location: LABCELL_X62_Y8_N27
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

-- Location: LABCELL_X62_Y8_N30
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

-- Location: LABCELL_X62_Y8_N33
\Div0|auto_generated|divider|divider|op_3~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(48))) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~22\ ))
-- \Div0|auto_generated|divider|divider|op_3~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(48))) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(48),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_3~22\,
	sumout => \Div0|auto_generated|divider|divider|op_3~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~18\);

-- Location: LABCELL_X62_Y8_N36
\Div0|auto_generated|divider|divider|op_3~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\ ) + ( !SW_val(3) $ (((\SW_val[2]~DUPLICATE_q\ & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_3~18\ ))
-- \Div0|auto_generated|divider|divider|op_3~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\ ) + ( !SW_val(3) $ (((\SW_val[2]~DUPLICATE_q\ & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_3~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011110000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~40_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_3~18\,
	sumout => \Div0|auto_generated|divider|divider|op_3~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~14\);

-- Location: LABCELL_X62_Y8_N39
\Div0|auto_generated|divider|divider|op_3~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_3~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[50]~36_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~14\ ))
-- \Div0|auto_generated|divider|divider|op_3~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_25~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_25~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[50]~36_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_3~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[50]~36_combout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_25~13_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_3~14\,
	sumout => \Div0|auto_generated|divider|divider|op_3~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_3~10\);

-- Location: LABCELL_X62_Y8_N42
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

-- Location: LABCELL_X62_Y8_N45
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

-- Location: LABCELL_X63_Y8_N9
\Div0|auto_generated|divider|divider|StageOut[57]~34\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[57]~34_combout\ = ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_25~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[57]~34_combout\);

-- Location: LABCELL_X60_Y8_N42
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

-- Location: MLABCELL_X65_Y8_N51
\Div0|auto_generated|divider|divider|StageOut[55]~43\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[55]~43_combout\ = ( \Div0|auto_generated|divider|divider|op_25~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(48) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_25~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(48) ) ) ) # ( \Div0|auto_generated|divider|divider|op_25~21_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_25~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(48),
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_25~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[55]~43_combout\);

-- Location: LABCELL_X63_Y9_N39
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

-- Location: LABCELL_X63_Y8_N12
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

-- Location: LABCELL_X63_Y8_N15
\Div0|auto_generated|divider|divider|op_4~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~21_sumout\ = SUM(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_4~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_4~22\ = CARRY(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_4~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	cin => \Div0|auto_generated|divider|divider|op_4~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_4~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~22\);

-- Location: LABCELL_X63_Y8_N18
\Div0|auto_generated|divider|divider|op_4~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~25_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_3~25_sumout\) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_4~22\ ))
-- \Div0|auto_generated|divider|divider|op_4~26\ = CARRY(( (\Div0|auto_generated|divider|divider|op_3~25_sumout\) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_4~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datac => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~25_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_4~22\,
	sumout => \Div0|auto_generated|divider|divider|op_4~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~26\);

-- Location: LABCELL_X63_Y8_N21
\Div0|auto_generated|divider|divider|op_4~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_4~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[54]~47_combout\)) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_4~26\ ))
-- \Div0|auto_generated|divider|divider|op_4~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_3~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[54]~47_combout\)) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_4~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[54]~47_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_4~26\,
	sumout => \Div0|auto_generated|divider|divider|op_4~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_4~18\);

-- Location: LABCELL_X63_Y8_N24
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

-- Location: LABCELL_X63_Y8_N27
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

-- Location: LABCELL_X63_Y8_N30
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

-- Location: LABCELL_X63_Y8_N33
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

-- Location: LABCELL_X63_Y8_N0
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

-- Location: LABCELL_X62_Y8_N57
\Div0|auto_generated|divider|divider|StageOut[63]~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[63]~41_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[56]~40_combout\ & ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[56]~40_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[63]~41_combout\);

-- Location: MLABCELL_X65_Y8_N0
\Div0|auto_generated|divider|divider|StageOut[62]~44\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[62]~44_combout\ = ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_3~17_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[55]~43_combout\ ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_3~17_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_3~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_3~17_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|StageOut[55]~43_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111111111111111110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[55]~43_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~17_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[62]~44_combout\);

-- Location: LABCELL_X63_Y9_N42
\Div0|auto_generated|divider|divider|StageOut[61]~48\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[61]~48_combout\ = ( \Div0|auto_generated|divider|divider|op_3~21_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[54]~47_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_3~21_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[54]~47_combout\ & \Div0|auto_generated|divider|divider|op_3~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[54]~47_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_3~21_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[61]~48_combout\);

-- Location: LABCELL_X63_Y9_N51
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

-- Location: LABCELL_X63_Y8_N36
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

-- Location: LABCELL_X63_Y8_N39
\Div0|auto_generated|divider|divider|op_5~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~9_sumout\ = SUM(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_5~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_5~10\ = CARRY(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_5~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	cin => \Div0|auto_generated|divider|divider|op_5~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_5~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~10\);

-- Location: LABCELL_X63_Y8_N42
\Div0|auto_generated|divider|divider|op_5~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~21_sumout\ = SUM(( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_4~21_sumout\) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_5~10\ ))
-- \Div0|auto_generated|divider|divider|op_5~22\ = CARRY(( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( (\Div0|auto_generated|divider|divider|op_4~21_sumout\) # (\Div0|auto_generated|divider|divider|op_4~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_5~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100000000000000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datac => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_5~10\,
	sumout => \Div0|auto_generated|divider|divider|op_5~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~22\);

-- Location: LABCELL_X63_Y8_N45
\Div0|auto_generated|divider|divider|op_5~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~25_sumout\ = SUM(( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~25_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut\(60))) ) + ( \Div0|auto_generated|divider|divider|op_5~22\ ))
-- \Div0|auto_generated|divider|divider|op_5~26\ = CARRY(( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_4~25_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_4~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut\(60))) ) + ( \Div0|auto_generated|divider|divider|op_5~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001100110000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(60),
	datad => \ALT_INV_Add0~4_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_5~22\,
	sumout => \Div0|auto_generated|divider|divider|op_5~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_5~26\);

-- Location: LABCELL_X63_Y8_N48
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

-- Location: LABCELL_X63_Y8_N51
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

-- Location: LABCELL_X63_Y8_N54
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

-- Location: LABCELL_X63_Y8_N57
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

-- Location: LABCELL_X62_Y9_N54
\LessThan0~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~16_combout\ = ( \display_clock:loopcount[14]~q\ & ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( (!\display_clock:loopcount[13]~DUPLICATE_q\ & (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- !\Div0|auto_generated|divider|divider|op_4~1_sumout\)) ) ) ) # ( !\display_clock:loopcount[14]~q\ & ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\) # 
-- ((!\display_clock:loopcount[13]~DUPLICATE_q\ & !\Div0|auto_generated|divider|divider|op_4~1_sumout\)) ) ) ) # ( \display_clock:loopcount[14]~q\ & ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( 
-- (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & ((!\display_clock:loopcount[13]~DUPLICATE_q\ & ((!\display_clock:loopcount[12]~q\) # (!\Div0|auto_generated|divider|divider|op_4~1_sumout\))) # (\display_clock:loopcount[13]~DUPLICATE_q\ & 
-- (!\display_clock:loopcount[12]~q\ & !\Div0|auto_generated|divider|divider|op_4~1_sumout\)))) ) ) ) # ( !\display_clock:loopcount[14]~q\ & ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_3~1_sumout\) # 
-- ((!\display_clock:loopcount[13]~DUPLICATE_q\ & ((!\display_clock:loopcount[12]~q\) # (!\Div0|auto_generated|divider|divider|op_4~1_sumout\))) # (\display_clock:loopcount[13]~DUPLICATE_q\ & (!\display_clock:loopcount[12]~q\ & 
-- !\Div0|auto_generated|divider|divider|op_4~1_sumout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111011111000111000001000000011111010111100001010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[13]~DUPLICATE_q\,
	datab => \ALT_INV_display_clock:loopcount[12]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[14]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	combout => \LessThan0~16_combout\);

-- Location: LABCELL_X63_Y8_N6
\Div0|auto_generated|divider|divider|StageOut[69]~42\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[69]~42_combout\ = ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_4~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[69]~42_combout\);

-- Location: MLABCELL_X65_Y8_N21
\Div0|auto_generated|divider|divider|StageOut[69]~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[69]~45_combout\ = ( \Div0|auto_generated|divider|divider|StageOut[62]~44_combout\ & ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[62]~44_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[69]~45_combout\);

-- Location: LABCELL_X63_Y9_N21
\Div0|auto_generated|divider|divider|StageOut[68]~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[68]~49_combout\ = ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~17_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[61]~48_combout\ ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~17_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_4~17_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|StageOut[61]~48_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111111111111111110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[61]~48_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~17_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[68]~49_combout\);

-- Location: LABCELL_X63_Y9_N30
\Div0|auto_generated|divider|divider|StageOut[67]~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[67]~53_combout\ = ( \Div0|auto_generated|divider|divider|op_4~25_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_4~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut\(60)) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_4~25_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut\(60) & \Div0|auto_generated|divider|divider|op_4~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(60),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~25_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[67]~53_combout\);

-- Location: MLABCELL_X65_Y8_N57
\Div0|auto_generated|divider|divider|StageOut[66]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(66) = ( \Div0|auto_generated|divider|divider|op_4~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_4~1_sumout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_4~21_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_4~1_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_4~21_sumout\ & ( !\Div0|auto_generated|divider|divider|op_4~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_4~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(66));

-- Location: LABCELL_X64_Y8_N30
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

-- Location: LABCELL_X64_Y8_N33
\Div0|auto_generated|divider|divider|op_6~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~13_sumout\ = SUM(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_6~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_6~14\ = CARRY(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_6~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	cin => \Div0|auto_generated|divider|divider|op_6~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_6~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~14\);

-- Location: LABCELL_X64_Y8_N36
\Div0|auto_generated|divider|divider|op_6~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~9_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_5~9_sumout\) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_6~14\ ))
-- \Div0|auto_generated|divider|divider|op_6~10\ = CARRY(( (\Div0|auto_generated|divider|divider|op_5~9_sumout\) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_6~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111000000000000000000000011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datac => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~9_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_6~14\,
	sumout => \Div0|auto_generated|divider|divider|op_6~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~10\);

-- Location: LABCELL_X64_Y8_N39
\Div0|auto_generated|divider|divider|op_6~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(66))) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_6~10\ ))
-- \Div0|auto_generated|divider|divider|op_6~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut\(66))) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( \Div0|auto_generated|divider|divider|op_6~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011010101000000000000000000000001111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(66),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_5~21_sumout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_6~10\,
	sumout => \Div0|auto_generated|divider|divider|op_6~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~22\);

-- Location: LABCELL_X64_Y8_N42
\Div0|auto_generated|divider|divider|op_6~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_6~25_sumout\ = SUM(( !SW_val(3) $ (\Add0~3_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~25_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[67]~53_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_6~22\ ))
-- \Div0|auto_generated|divider|divider|op_6~26\ = CARRY(( !SW_val(3) $ (\Add0~3_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_5~25_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_5~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[67]~53_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_6~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111000011000000000000000000001010101001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(3),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[67]~53_combout\,
	datad => \ALT_INV_Add0~3_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_6~22\,
	sumout => \Div0|auto_generated|divider|divider|op_6~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_6~26\);

-- Location: LABCELL_X64_Y8_N45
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

-- Location: LABCELL_X64_Y8_N48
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

-- Location: LABCELL_X64_Y8_N51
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

-- Location: LABCELL_X63_Y8_N3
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

-- Location: LABCELL_X63_Y9_N48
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

-- Location: LABCELL_X63_Y9_N9
\Div0|auto_generated|divider|divider|StageOut[74]~54\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[74]~54_combout\ = ( \Div0|auto_generated|divider|divider|op_5~25_sumout\ & ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[67]~53_combout\ ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_5~25_sumout\ & ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[67]~53_combout\ ) ) ) # ( \Div0|auto_generated|divider|divider|op_5~25_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_5~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[67]~53_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_5~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[74]~54_combout\);

-- Location: MLABCELL_X65_Y8_N24
\Div0|auto_generated|divider|divider|StageOut[73]~51\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[73]~51_combout\ = ( \Div0|auto_generated|divider|divider|op_5~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(66) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_5~21_sumout\ & ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut\(66) ) ) ) # ( \Div0|auto_generated|divider|divider|op_5~21_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_5~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(66),
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_5~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[73]~51_combout\);

-- Location: LABCELL_X63_Y9_N57
\Div0|auto_generated|divider|divider|StageOut[72]\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut\(72) = ( \Div0|auto_generated|divider|divider|op_5~9_sumout\ & ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_5~9_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_5~1_sumout\ ) ) # ( \Div0|auto_generated|divider|divider|op_5~9_sumout\ & ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_5~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut\(72));

-- Location: LABCELL_X64_Y8_N0
\Div0|auto_generated|divider|divider|op_7~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~17_sumout\ = SUM(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_7~18\ = CARRY(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_7~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~18\);

-- Location: LABCELL_X64_Y8_N3
\Div0|auto_generated|divider|divider|op_7~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_7~13_sumout\ = SUM(( !SW_val(1) $ (\SW_val[0]~DUPLICATE_q\) ) + ( (\Div0|auto_generated|divider|divider|op_6~13_sumout\) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_7~18\ ))
-- \Div0|auto_generated|divider|divider|op_7~14\ = CARRY(( !SW_val(1) $ (\SW_val[0]~DUPLICATE_q\) ) + ( (\Div0|auto_generated|divider|divider|op_6~13_sumout\) # (\Div0|auto_generated|divider|divider|op_6~1_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_7~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100000000000000000000000000001001100110011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_7~18\,
	sumout => \Div0|auto_generated|divider|divider|op_7~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_7~14\);

-- Location: LABCELL_X64_Y8_N6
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

-- Location: LABCELL_X64_Y8_N9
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

-- Location: LABCELL_X64_Y8_N12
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

-- Location: LABCELL_X64_Y8_N15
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

-- Location: LABCELL_X64_Y8_N18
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

-- Location: LABCELL_X62_Y9_N48
\LessThan0~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~10_combout\ = ( \display_clock:loopcount[14]~q\ & ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( (!\display_clock:loopcount[12]~q\ & (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & (!\display_clock:loopcount[13]~DUPLICATE_q\ 
-- $ (!\Div0|auto_generated|divider|divider|op_4~1_sumout\)))) ) ) ) # ( !\display_clock:loopcount[14]~q\ & ( \Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( (!\display_clock:loopcount[12]~q\ & (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & 
-- (!\display_clock:loopcount[13]~DUPLICATE_q\ $ (!\Div0|auto_generated|divider|divider|op_4~1_sumout\)))) ) ) ) # ( \display_clock:loopcount[14]~q\ & ( !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( (\display_clock:loopcount[12]~q\ & 
-- (!\Div0|auto_generated|divider|divider|op_3~1_sumout\ & (!\display_clock:loopcount[13]~DUPLICATE_q\ $ (!\Div0|auto_generated|divider|divider|op_4~1_sumout\)))) ) ) ) # ( !\display_clock:loopcount[14]~q\ & ( 
-- !\Div0|auto_generated|divider|divider|op_5~1_sumout\ & ( (\display_clock:loopcount[12]~q\ & (\Div0|auto_generated|divider|divider|op_3~1_sumout\ & (!\display_clock:loopcount[13]~DUPLICATE_q\ $ (!\Div0|auto_generated|divider|divider|op_4~1_sumout\)))) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000010000100000010000000000100000010000100000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[13]~DUPLICATE_q\,
	datab => \ALT_INV_display_clock:loopcount[12]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_3~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_4~1_sumout\,
	datae => \ALT_INV_display_clock:loopcount[14]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_5~1_sumout\,
	combout => \LessThan0~10_combout\);

-- Location: LABCELL_X62_Y9_N24
\LessThan0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~17_combout\ = ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \LessThan0~10_combout\ & ( (!\LessThan0~16_combout\ & ((\Div0|auto_generated|divider|divider|op_6~1_sumout\) # (\display_clock:loopcount[11]~q\))) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \LessThan0~10_combout\ & ( (!\LessThan0~16_combout\ & ((!\display_clock:loopcount[10]~DUPLICATE_q\ & (\display_clock:loopcount[11]~q\ & \Div0|auto_generated|divider|divider|op_6~1_sumout\)) # 
-- (\display_clock:loopcount[10]~DUPLICATE_q\ & ((\Div0|auto_generated|divider|divider|op_6~1_sumout\) # (\display_clock:loopcount[11]~q\))))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( !\LessThan0~10_combout\ & ( 
-- !\LessThan0~16_combout\ ) ) ) # ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( !\LessThan0~10_combout\ & ( !\LessThan0~16_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000000010000011100000011000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[10]~DUPLICATE_q\,
	datab => \ALT_INV_display_clock:loopcount[11]~q\,
	datac => \ALT_INV_LessThan0~16_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	dataf => \ALT_INV_LessThan0~10_combout\,
	combout => \LessThan0~17_combout\);

-- Location: LABCELL_X63_Y9_N45
\Div0|auto_generated|divider|divider|StageOut[81]~55\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[81]~55_combout\ = ( \Div0|auto_generated|divider|divider|op_6~25_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[74]~54_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_6~25_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[74]~54_combout\ & \Div0|auto_generated|divider|divider|op_6~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[74]~54_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~25_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[81]~55_combout\);

-- Location: LABCELL_X64_Y8_N24
\Div0|auto_generated|divider|divider|StageOut[87]~52\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[87]~52_combout\ = ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & (\Div0|auto_generated|divider|divider|op_6~21_sumout\)) # 
-- (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|StageOut[73]~51_combout\))) ) ) # ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_7~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100100111001001110010011100100111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_6~21_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[73]~51_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[87]~52_combout\);

-- Location: LABCELL_X64_Y8_N57
\Div0|auto_generated|divider|divider|StageOut[86]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ = ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_6~9_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_6~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut\(72))) ) ) # ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_7~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100010001110111010001000111011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut\(72),
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\);

-- Location: LABCELL_X64_Y8_N54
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

-- Location: LABCELL_X64_Y8_N27
\Div0|auto_generated|divider|divider|StageOut[85]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[85]~9_combout\ = ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_6~1_sumout\) # (\Div0|auto_generated|divider|divider|op_6~13_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_6~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[85]~9_combout\);

-- Location: LABCELL_X64_Y9_N0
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

-- Location: LABCELL_X64_Y9_N3
\Div0|auto_generated|divider|divider|op_8~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~17_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & \Div0|auto_generated|divider|divider|op_7~17_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_8~22\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_8~18\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & \Div0|auto_generated|divider|divider|op_7~17_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_8~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110111011101110100000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_7~17_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_8~22\,
	sumout => \Div0|auto_generated|divider|divider|op_8~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~18\);

-- Location: LABCELL_X64_Y9_N6
\Div0|auto_generated|divider|divider|op_8~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~13_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[85]~9_combout\) # (\Div0|auto_generated|divider|divider|StageOut[85]~8_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_8~18\ ))
-- \Div0|auto_generated|divider|divider|op_8~14\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[85]~9_combout\) # (\Div0|auto_generated|divider|divider|StageOut[85]~8_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_8~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~8_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~9_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_8~18\,
	sumout => \Div0|auto_generated|divider|divider|op_8~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~14\);

-- Location: LABCELL_X64_Y9_N9
\Div0|auto_generated|divider|divider|op_8~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_8~14\ ))
-- \Div0|auto_generated|divider|divider|op_8~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_8~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~5_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_8~14\,
	sumout => \Div0|auto_generated|divider|divider|op_8~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~10\);

-- Location: LABCELL_X64_Y9_N12
\Div0|auto_generated|divider|divider|op_8~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~25_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[87]~52_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_8~10\ ))
-- \Div0|auto_generated|divider|divider|op_8~26\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[87]~52_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_8~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~52_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_8~10\,
	sumout => \Div0|auto_generated|divider|divider|op_8~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_8~26\);

-- Location: LABCELL_X64_Y9_N15
\Div0|auto_generated|divider|divider|op_8~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_8~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_7~21_sumout\))) # (\Div0|auto_generated|divider|divider|op_7~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[81]~55_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_8~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[81]~55_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_7~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_8~26\,
	cout => \Div0|auto_generated|divider|divider|op_8~6_cout\);

-- Location: LABCELL_X64_Y9_N18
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

-- Location: LABCELL_X62_Y9_N45
\LessThan0~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~11_combout\ = ( \Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( !\display_clock:loopcount[11]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_6~1_sumout\ & ( \display_clock:loopcount[11]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[11]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_6~1_sumout\,
	combout => \LessThan0~11_combout\);

-- Location: LABCELL_X62_Y9_N36
\LessThan0~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~15_combout\ = ( \LessThan0~10_combout\ & ( (\LessThan0~11_combout\ & (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ $ (!\display_clock:loopcount[10]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000001111000000000000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datac => \ALT_INV_display_clock:loopcount[10]~DUPLICATE_q\,
	datad => \ALT_INV_LessThan0~11_combout\,
	dataf => \ALT_INV_LessThan0~10_combout\,
	combout => \LessThan0~15_combout\);

-- Location: LABCELL_X64_Y9_N54
\Div0|auto_generated|divider|divider|StageOut[93]~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[93]~81_combout\ = ( \Div0|auto_generated|divider|divider|op_8~9_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[86]~5_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_8~9_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ & \Div0|auto_generated|divider|divider|op_8~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001111110011111100111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~5_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~9_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[93]~81_combout\);

-- Location: LABCELL_X64_Y9_N27
\Div0|auto_generated|divider|divider|StageOut[92]~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\ = ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[85]~8_combout\) # (\Div0|auto_generated|divider|divider|StageOut[85]~9_combout\) ) ) # 
-- ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_8~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~9_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~13_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[85]~8_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\);

-- Location: LABCELL_X64_Y9_N24
\Div0|auto_generated|divider|divider|StageOut[91]~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[91]~13_combout\ = ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_8~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[91]~13_combout\);

-- Location: LABCELL_X64_Y9_N57
\Div0|auto_generated|divider|divider|StageOut[91]~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[91]~14_combout\ = ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_7~1_sumout\ & \Div0|auto_generated|divider|divider|op_7~17_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_7~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[91]~14_combout\);

-- Location: LABCELL_X64_Y9_N30
\Div0|auto_generated|divider|divider|op_9~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_9~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_9~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~26\);

-- Location: LABCELL_X64_Y9_N33
\Div0|auto_generated|divider|divider|op_9~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & \Div0|auto_generated|divider|divider|op_8~21_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_9~26\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_9~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & \Div0|auto_generated|divider|divider|op_8~21_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_9~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000011001100110011000000000000000000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => ALT_INV_SW_val(1),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_9~26\,
	sumout => \Div0|auto_generated|divider|divider|op_9~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~22\);

-- Location: LABCELL_X64_Y9_N36
\Div0|auto_generated|divider|divider|op_9~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[91]~14_combout\) # (\Div0|auto_generated|divider|divider|StageOut[91]~13_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & SW_val(1)))) ) + 
-- ( \Div0|auto_generated|divider|divider|op_9~22\ ))
-- \Div0|auto_generated|divider|divider|op_9~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[91]~14_combout\) # (\Div0|auto_generated|divider|divider|StageOut[91]~13_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_9~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[91]~13_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[91]~14_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_9~22\,
	sumout => \Div0|auto_generated|divider|divider|op_9~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~18\);

-- Location: LABCELL_X64_Y9_N39
\Div0|auto_generated|divider|divider|op_9~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_9~18\ ))
-- \Div0|auto_generated|divider|divider|op_9~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_9~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~10_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_9~18\,
	sumout => \Div0|auto_generated|divider|divider|op_9~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~14\);

-- Location: LABCELL_X64_Y9_N42
\Div0|auto_generated|divider|divider|op_9~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[93]~81_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_9~14\ ))
-- \Div0|auto_generated|divider|divider|op_9~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[93]~81_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_9~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~81_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_9~14\,
	sumout => \Div0|auto_generated|divider|divider|op_9~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_9~10\);

-- Location: LABCELL_X64_Y9_N45
\Div0|auto_generated|divider|divider|op_9~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_9~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_8~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[87]~52_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_9~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[87]~52_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_9~10\,
	cout => \Div0|auto_generated|divider|divider|op_9~6_cout\);

-- Location: LABCELL_X64_Y9_N48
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

-- Location: LABCELL_X62_Y9_N0
\LessThan0~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~18_combout\ = ( \LessThan0~15_combout\ & ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( (\LessThan0~17_combout\ & ((\display_clock:loopcount[9]~q\) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\))) ) ) ) # ( 
-- !\LessThan0~15_combout\ & ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \LessThan0~17_combout\ ) ) ) # ( \LessThan0~15_combout\ & ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( (\LessThan0~17_combout\ & 
-- ((!\display_clock:loopcount[8]~q\ & (\Div0|auto_generated|divider|divider|op_8~1_sumout\ & \display_clock:loopcount[9]~q\)) # (\display_clock:loopcount[8]~q\ & ((\display_clock:loopcount[9]~q\) # (\Div0|auto_generated|divider|divider|op_8~1_sumout\))))) ) 
-- ) ) # ( !\LessThan0~15_combout\ & ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \LessThan0~17_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101000000010001010101010101010101010000010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~17_combout\,
	datab => \ALT_INV_display_clock:loopcount[8]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	datad => \ALT_INV_display_clock:loopcount[9]~q\,
	datae => \ALT_INV_LessThan0~15_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \LessThan0~18_combout\);

-- Location: LABCELL_X62_Y9_N42
\LessThan0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~13_combout\ = ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( !\display_clock:loopcount[9]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \display_clock:loopcount[9]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001111001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[9]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \LessThan0~13_combout\);

-- Location: LABCELL_X62_Y9_N9
\LessThan0~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~12_combout\ = ( !\display_clock:loopcount[10]~DUPLICATE_q\ & ( \Div0|auto_generated|divider|divider|op_7~1_sumout\ ) ) # ( \display_clock:loopcount[10]~DUPLICATE_q\ & ( !\Div0|auto_generated|divider|divider|op_7~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_display_clock:loopcount[10]~DUPLICATE_q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_7~1_sumout\,
	combout => \LessThan0~12_combout\);

-- Location: LABCELL_X62_Y9_N12
\LessThan0~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~14_combout\ = ( \display_clock:loopcount[8]~q\ & ( \LessThan0~12_combout\ & ( (\LessThan0~10_combout\ & (\LessThan0~11_combout\ & (!\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \LessThan0~13_combout\))) ) ) ) # ( 
-- !\display_clock:loopcount[8]~q\ & ( \LessThan0~12_combout\ & ( (\LessThan0~10_combout\ & (\LessThan0~11_combout\ & (\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \LessThan0~13_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~10_combout\,
	datab => \ALT_INV_LessThan0~11_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	datad => \ALT_INV_LessThan0~13_combout\,
	datae => \ALT_INV_display_clock:loopcount[8]~q\,
	dataf => \ALT_INV_LessThan0~12_combout\,
	combout => \LessThan0~14_combout\);

-- Location: LABCELL_X64_Y11_N54
\Div0|auto_generated|divider|divider|StageOut[99]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[99]~7_combout\ = ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~13_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_9~13_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[99]~7_combout\);

-- Location: LABCELL_X64_Y11_N3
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

-- Location: LABCELL_X63_Y9_N12
\Div0|auto_generated|divider|divider|StageOut[97]~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[97]~17_combout\ = ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~21_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[97]~17_combout\);

-- Location: LABCELL_X63_Y9_N3
\Div0|auto_generated|divider|divider|StageOut[97]~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[97]~18_combout\ = ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_8~21_sumout\ & !\Div0|auto_generated|divider|divider|op_8~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_8~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[97]~18_combout\);

-- Location: LABCELL_X64_Y11_N30
\Div0|auto_generated|divider|divider|op_10~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_10~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_10~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~26\);

-- Location: LABCELL_X64_Y11_N33
\Div0|auto_generated|divider|divider|op_10~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \Div0|auto_generated|divider|divider|op_9~25_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( \Div0|auto_generated|divider|divider|op_10~26\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_10~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_9~1_sumout\ & \Div0|auto_generated|divider|divider|op_9~25_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( \Div0|auto_generated|divider|divider|op_10~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000011001100110011000000000000000000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_9~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_10~26\,
	sumout => \Div0|auto_generated|divider|divider|op_10~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~22\);

-- Location: LABCELL_X64_Y11_N36
\Div0|auto_generated|divider|divider|op_10~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[97]~18_combout\) # (\Div0|auto_generated|divider|divider|StageOut[97]~17_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & SW_val(1)))) ) 
-- + ( \Div0|auto_generated|divider|divider|op_10~22\ ))
-- \Div0|auto_generated|divider|divider|op_10~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[97]~18_combout\) # (\Div0|auto_generated|divider|divider|StageOut[97]~17_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_10~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~17_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~18_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_10~22\,
	sumout => \Div0|auto_generated|divider|divider|op_10~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~18\);

-- Location: LABCELL_X64_Y11_N39
\Div0|auto_generated|divider|divider|op_10~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[98]~15_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_10~18\ ))
-- \Div0|auto_generated|divider|divider|op_10~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[98]~15_combout\ ) + ( !SW_val(3) $ (((SW_val(0) & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_10~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(0),
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~15_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_10~18\,
	sumout => \Div0|auto_generated|divider|divider|op_10~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_10~14\);

-- Location: LABCELL_X64_Y11_N42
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

-- Location: LABCELL_X63_Y9_N33
\Div0|auto_generated|divider|divider|StageOut[93]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[93]~4_combout\ = ( !\Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_8~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_8~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[93]~4_combout\);

-- Location: LABCELL_X64_Y11_N57
\Div0|auto_generated|divider|divider|StageOut[93]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[93]~6_combout\ = ( \Div0|auto_generated|divider|divider|op_8~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[86]~5_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[86]~5_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_8~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[93]~6_combout\);

-- Location: LABCELL_X64_Y11_N45
\Div0|auto_generated|divider|divider|op_10~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_10~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_9~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_9~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_9~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[93]~6_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[93]~4_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_10~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~4_combout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_9~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[93]~6_combout\,
	cin => \Div0|auto_generated|divider|divider|op_10~10\,
	cout => \Div0|auto_generated|divider|divider|op_10~6_cout\);

-- Location: LABCELL_X64_Y11_N48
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

-- Location: LABCELL_X63_Y9_N36
\Div0|auto_generated|divider|divider|StageOut[99]~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[99]~11_combout\ = ( \Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[92]~10_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[92]~10_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[99]~11_combout\);

-- Location: LABCELL_X64_Y11_N0
\Div0|auto_generated|divider|divider|StageOut[104]~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\ = ( \Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[97]~18_combout\) # (\Div0|auto_generated|divider|divider|StageOut[97]~17_combout\) ) 
-- ) # ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_10~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~17_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[97]~18_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\);

-- Location: LABCELL_X63_Y11_N9
\Div0|auto_generated|divider|divider|StageOut[96]~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[96]~21_combout\ = ( !\Div0|auto_generated|divider|divider|op_9~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_9~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_9~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_9~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[96]~21_combout\);

-- Location: LABCELL_X64_Y11_N6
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

-- Location: LABCELL_X64_Y11_N9
\Div0|auto_generated|divider|divider|op_11~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~21_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_11~30_cout\ ))
-- \Div0|auto_generated|divider|divider|op_11~22\ = CARRY(( SW_val(0) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_11~30_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_SW_val(0),
	cin => \Div0|auto_generated|divider|divider|op_11~30_cout\,
	sumout => \Div0|auto_generated|divider|divider|op_11~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~22\);

-- Location: LABCELL_X64_Y11_N12
\Div0|auto_generated|divider|divider|op_11~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~25_sumout\ = SUM(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & \Div0|auto_generated|divider|divider|op_10~25_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_11~22\ ))
-- \Div0|auto_generated|divider|divider|op_11~26\ = CARRY(( !SW_val(0) $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & \Div0|auto_generated|divider|divider|op_10~25_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_11~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110101010100000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datac => ALT_INV_SW_val(0),
	datad => ALT_INV_SW_val(1),
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_11~22\,
	sumout => \Div0|auto_generated|divider|divider|op_11~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~26\);

-- Location: LABCELL_X64_Y11_N15
\Div0|auto_generated|divider|divider|op_11~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~17_sumout\ = SUM(( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~21_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[96]~21_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_11~26\ ))
-- \Div0|auto_generated|divider|divider|op_11~18\ = CARRY(( !\SW_val[2]~DUPLICATE_q\ $ (\Add0~4_combout\) ) + ( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~21_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[96]~21_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_11~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110100101000000000000000000001100110000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[96]~21_combout\,
	datad => \ALT_INV_Add0~4_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~21_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_11~26\,
	sumout => \Div0|auto_generated|divider|divider|op_11~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~18\);

-- Location: LABCELL_X64_Y11_N18
\Div0|auto_generated|divider|divider|op_11~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\ ) + ( !SW_val(3) $ (((\SW_val[2]~DUPLICATE_q\ & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_11~18\ ))
-- \Div0|auto_generated|divider|divider|op_11~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[104]~19_combout\ ) + ( !SW_val(3) $ (((\SW_val[2]~DUPLICATE_q\ & \Add0~4_combout\))) ) + ( \Div0|auto_generated|divider|divider|op_11~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011110000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(3),
	datac => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~19_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_11~18\,
	sumout => \Div0|auto_generated|divider|divider|op_11~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~14\);

-- Location: LABCELL_X64_Y11_N21
\Div0|auto_generated|divider|divider|op_11~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_11~9_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[98]~15_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_11~14\ ))
-- \Div0|auto_generated|divider|divider|op_11~10\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_10~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_10~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[98]~15_combout\)) ) + ( (!SW_val(3)) # (!\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_11~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011001100000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[98]~15_combout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~13_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_11~14\,
	sumout => \Div0|auto_generated|divider|divider|op_11~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_11~10\);

-- Location: LABCELL_X64_Y11_N24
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

-- Location: LABCELL_X64_Y11_N27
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

-- Location: LABCELL_X63_Y11_N24
\Div0|auto_generated|divider|divider|StageOut[102]~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[102]~28_combout\ = ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_10~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_10~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[102]~28_combout\);

-- Location: LABCELL_X63_Y11_N30
\Div0|auto_generated|divider|divider|op_12~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~9_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_12~10\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_12~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~10\);

-- Location: LABCELL_X63_Y11_N33
\Div0|auto_generated|divider|divider|op_12~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~21_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|op_11~21_sumout\) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_12~10\ ))
-- \Div0|auto_generated|divider|divider|op_12~22\ = CARRY(( (\Div0|auto_generated|divider|divider|op_11~21_sumout\) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\) ) + ( !SW_val(0) $ (SW_val(1)) ) + ( \Div0|auto_generated|divider|divider|op_12~10\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datab => ALT_INV_SW_val(0),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~21_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_12~10\,
	sumout => \Div0|auto_generated|divider|divider|op_12~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~22\);

-- Location: LABCELL_X63_Y11_N36
\Div0|auto_generated|divider|divider|op_12~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~25_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[102]~28_combout\)) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~22\ ))
-- \Div0|auto_generated|divider|divider|op_12~26\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~25_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[102]~28_combout\)) ) + ( !\Add0~2_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[102]~28_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~25_sumout\,
	dataf => \ALT_INV_Add0~2_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~22\,
	sumout => \Div0|auto_generated|divider|divider|op_12~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~26\);

-- Location: LABCELL_X63_Y11_N27
\Div0|auto_generated|divider|divider|StageOut[105]~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[105]~12_combout\ = ( \Div0|auto_generated|divider|divider|op_10~13_sumout\ & ( !\Div0|auto_generated|divider|divider|op_10~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[105]~12_combout\);

-- Location: LABCELL_X63_Y11_N18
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

-- Location: LABCELL_X63_Y11_N15
\Div0|auto_generated|divider|divider|StageOut[103]~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[103]~22_combout\ = ( \Div0|auto_generated|divider|divider|op_10~21_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_10~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[96]~21_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_10~21_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[96]~21_combout\ & \Div0|auto_generated|divider|divider|op_10~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[96]~21_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_10~21_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[103]~22_combout\);

-- Location: LABCELL_X63_Y11_N39
\Div0|auto_generated|divider|divider|op_12~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~17_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[103]~22_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_12~26\ ))
-- \Div0|auto_generated|divider|divider|op_12~18\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~17_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[103]~22_combout\)) ) + ( !SW_val(3) $ (\Add0~3_combout\) ) + ( \Div0|auto_generated|divider|divider|op_12~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datab => ALT_INV_SW_val(3),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[103]~22_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~17_sumout\,
	dataf => \ALT_INV_Add0~3_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~26\,
	sumout => \Div0|auto_generated|divider|divider|op_12~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~18\);

-- Location: LABCELL_X63_Y11_N42
\Div0|auto_generated|divider|divider|op_12~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~13_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[104]~19_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~18\ ))
-- \Div0|auto_generated|divider|divider|op_12~14\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[104]~19_combout\)) ) + ( !\Add0~0_combout\ ) + ( \Div0|auto_generated|divider|divider|op_12~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000010110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~19_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~13_sumout\,
	dataf => \ALT_INV_Add0~0_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~18\,
	sumout => \Div0|auto_generated|divider|divider|op_12~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_12~14\);

-- Location: LABCELL_X63_Y11_N45
\Div0|auto_generated|divider|divider|op_12~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_12~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & (((\Div0|auto_generated|divider|divider|op_11~9_sumout\)))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (((\Div0|auto_generated|divider|divider|StageOut[105]~16_combout\)) # (\Div0|auto_generated|divider|divider|StageOut[105]~12_combout\))) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_12~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001101101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~12_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[105]~16_combout\,
	cin => \Div0|auto_generated|divider|divider|op_12~14\,
	cout => \Div0|auto_generated|divider|divider|op_12~6_cout\);

-- Location: LABCELL_X63_Y11_N48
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

-- Location: LABCELL_X63_Y11_N21
\Div0|auto_generated|divider|divider|StageOut[116]~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\ = ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~25_sumout\))) # 
-- (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & (\Div0|auto_generated|divider|divider|StageOut[102]~28_combout\)) ) ) # ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100011011000110110001101100011011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[102]~28_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_12~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\);

-- Location: LABCELL_X63_Y11_N6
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

-- Location: LABCELL_X63_Y11_N3
\Div0|auto_generated|divider|divider|StageOut[115]~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[115]~25_combout\ = ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_11~1_sumout\) # (\Div0|auto_generated|divider|divider|op_11~21_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[115]~25_combout\);

-- Location: LABCELL_X62_Y11_N0
\Div0|auto_generated|divider|divider|op_14~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_14~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_14~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~26\);

-- Location: LABCELL_X62_Y11_N3
\Div0|auto_generated|divider|divider|op_14~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~9_sumout\ = SUM(( !SW_val(1) $ (SW_val(0)) ) + ( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & \Div0|auto_generated|divider|divider|op_12~9_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_14~26\ 
-- ))
-- \Div0|auto_generated|divider|divider|op_14~10\ = CARRY(( !SW_val(1) $ (SW_val(0)) ) + ( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & \Div0|auto_generated|divider|divider|op_12~9_sumout\) ) + ( \Div0|auto_generated|divider|divider|op_14~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000111100000000000000001001100110011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~9_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_14~26\,
	sumout => \Div0|auto_generated|divider|divider|op_14~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~10\);

-- Location: LABCELL_X62_Y11_N6
\Div0|auto_generated|divider|divider|op_14~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[115]~25_combout\) # (\Div0|auto_generated|divider|divider|StageOut[115]~24_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & SW_val(1)))) 
-- ) + ( \Div0|auto_generated|divider|divider|op_14~10\ ))
-- \Div0|auto_generated|divider|divider|op_14~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[115]~25_combout\) # (\Div0|auto_generated|divider|divider|StageOut[115]~24_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_14~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~24_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~25_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_14~10\,
	sumout => \Div0|auto_generated|divider|divider|op_14~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~18\);

-- Location: LABCELL_X62_Y11_N9
\Div0|auto_generated|divider|divider|op_14~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~21_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\ ) + ( !SW_val(3) $ (((\SW_val[2]~DUPLICATE_q\ & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_14~18\ ))
-- \Div0|auto_generated|divider|divider|op_14~22\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[116]~29_combout\ ) + ( !SW_val(3) $ (((\SW_val[2]~DUPLICATE_q\ & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_14~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[116]~29_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_14~18\,
	sumout => \Div0|auto_generated|divider|divider|op_14~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~22\);

-- Location: LABCELL_X63_Y11_N12
\Div0|auto_generated|divider|divider|StageOut[111]~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[111]~20_combout\ = (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_11~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[104]~19_combout\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010111110101000001011111010100000101111101010000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[104]~19_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_11~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[111]~20_combout\);

-- Location: LABCELL_X63_Y11_N54
\Div0|auto_generated|divider|divider|StageOut[117]~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\ = ( \Div0|auto_generated|divider|divider|op_12~17_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|op_11~17_sumout\)) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ((\Div0|auto_generated|divider|divider|StageOut[103]~22_combout\))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_12~17_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_11~1_sumout\ & (\Div0|auto_generated|divider|divider|op_11~17_sumout\)) # (\Div0|auto_generated|divider|divider|op_11~1_sumout\ & 
-- ((\Div0|auto_generated|divider|divider|StageOut[103]~22_combout\))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_12~17_sumout\ & ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100001010010111110000101001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_11~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[103]~22_combout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_12~17_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\);

-- Location: LABCELL_X62_Y11_N12
\Div0|auto_generated|divider|divider|op_14~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_14~22\ ))
-- \Div0|auto_generated|divider|divider|op_14~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[117]~23_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_14~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~23_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_14~22\,
	sumout => \Div0|auto_generated|divider|divider|op_14~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_14~14\);

-- Location: LABCELL_X62_Y11_N15
\Div0|auto_generated|divider|divider|op_14~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_14~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_12~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_12~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[111]~20_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_14~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[111]~20_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_12~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_14~14\,
	cout => \Div0|auto_generated|divider|divider|op_14~6_cout\);

-- Location: LABCELL_X62_Y11_N18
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

-- Location: LABCELL_X62_Y11_N24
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

-- Location: LABCELL_X62_Y11_N27
\Div0|auto_generated|divider|divider|StageOut[122]~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\ = ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[115]~25_combout\) # (\Div0|auto_generated|divider|divider|StageOut[115]~24_combout\) 
-- ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_14~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111101010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~24_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_14~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[115]~25_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\);

-- Location: LABCELL_X63_Y11_N0
\Div0|auto_generated|divider|divider|StageOut[121]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[121]~0_combout\ = ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_14~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_14~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[121]~0_combout\);

-- Location: LABCELL_X62_Y11_N54
\Div0|auto_generated|divider|divider|StageOut[121]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[121]~1_combout\ = ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_12~9_sumout\ & !\Div0|auto_generated|divider|divider|op_12~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_12~9_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[121]~1_combout\);

-- Location: LABCELL_X62_Y11_N30
\Div0|auto_generated|divider|divider|op_15~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~25_sumout\ = SUM(( SW_val(0) ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_15~26\ = CARRY(( SW_val(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_SW_val(0),
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_15~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~26\);

-- Location: LABCELL_X62_Y11_N33
\Div0|auto_generated|divider|divider|op_15~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~21_sumout\ = SUM(( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & \Div0|auto_generated|divider|divider|op_14~25_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_15~26\ ))
-- \Div0|auto_generated|divider|divider|op_15~22\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & \Div0|auto_generated|divider|divider|op_14~25_sumout\) ) + ( !SW_val(1) $ (SW_val(0)) ) + ( \Div0|auto_generated|divider|divider|op_15~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000011001100110011000000000000000000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_SW_val(1),
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_15~26\,
	sumout => \Div0|auto_generated|divider|divider|op_15~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~22\);

-- Location: LABCELL_X62_Y11_N36
\Div0|auto_generated|divider|divider|op_15~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~9_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[121]~1_combout\) # (\Div0|auto_generated|divider|divider|StageOut[121]~0_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & SW_val(1)))) ) + 
-- ( \Div0|auto_generated|divider|divider|op_15~22\ ))
-- \Div0|auto_generated|divider|divider|op_15~10\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[121]~1_combout\) # (\Div0|auto_generated|divider|divider|StageOut[121]~0_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((SW_val(0) & SW_val(1)))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_15~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datab => ALT_INV_SW_val(0),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~0_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~1_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_15~22\,
	sumout => \Div0|auto_generated|divider|divider|op_15~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~10\);

-- Location: LABCELL_X62_Y11_N39
\Div0|auto_generated|divider|divider|op_15~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~17_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\ ) + ( !SW_val(3) $ (((\SW_val[2]~DUPLICATE_q\ & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_15~10\ ))
-- \Div0|auto_generated|divider|divider|op_15~18\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\ ) + ( !SW_val(3) $ (((\SW_val[2]~DUPLICATE_q\ & (SW_val(0) & SW_val(1))))) ) + ( \Div0|auto_generated|divider|divider|op_15~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datab => ALT_INV_SW_val(0),
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[122]~26_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_15~10\,
	sumout => \Div0|auto_generated|divider|divider|op_15~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~18\);

-- Location: LABCELL_X62_Y11_N42
\Div0|auto_generated|divider|divider|op_15~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[123]~30_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_15~18\ ))
-- \Div0|auto_generated|divider|divider|op_15~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[123]~30_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_15~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[123]~30_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_15~18\,
	sumout => \Div0|auto_generated|divider|divider|op_15~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_15~14\);

-- Location: LABCELL_X62_Y11_N45
\Div0|auto_generated|divider|divider|op_15~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_15~6_cout\ = CARRY(( VCC ) + ( (!\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_14~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_14~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[117]~23_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_15~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111000000110000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[117]~23_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_15~14\,
	cout => \Div0|auto_generated|divider|divider|op_15~6_cout\);

-- Location: LABCELL_X62_Y11_N48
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

-- Location: LABCELL_X62_Y11_N57
\Div0|auto_generated|divider|divider|StageOut[129]~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[129]~27_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[122]~26_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_15~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_15~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[122]~26_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[129]~27_combout\);

-- Location: LABCELL_X63_Y10_N54
\Div0|auto_generated|divider|divider|StageOut[128]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[121]~1_combout\) # (\Div0|auto_generated|divider|divider|StageOut[121]~0_combout\) ) 
-- ) # ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_15~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~0_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[121]~1_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_15~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\);

-- Location: LABCELL_X62_Y10_N6
\Div0|auto_generated|divider|divider|StageOut[127]~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[127]~77_combout\ = ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_15~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_15~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[127]~77_combout\);

-- Location: LABCELL_X62_Y10_N45
\Div0|auto_generated|divider|divider|StageOut[127]~78\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[127]~78_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (\Div0|auto_generated|divider|divider|op_14~25_sumout\ & !\Div0|auto_generated|divider|divider|op_14~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101000000000101010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_14~25_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[127]~78_combout\);

-- Location: LABCELL_X63_Y10_N0
\Div0|auto_generated|divider|divider|op_16~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~25_sumout\ = SUM(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_16~26\ = CARRY(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_16~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~26\);

-- Location: LABCELL_X63_Y10_N3
\Div0|auto_generated|divider|divider|op_16~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~21_sumout\ = SUM(( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_15~1_sumout\ & \Div0|auto_generated|divider|divider|op_15~25_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_16~26\ ))
-- \Div0|auto_generated|divider|divider|op_16~22\ = CARRY(( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_15~1_sumout\ & \Div0|auto_generated|divider|divider|op_15~25_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_16~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110111011101110100000000000000001111000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\,
	datac => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datad => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_16~26\,
	sumout => \Div0|auto_generated|divider|divider|op_16~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~22\);

-- Location: LABCELL_X63_Y10_N6
\Div0|auto_generated|divider|divider|op_16~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[127]~78_combout\) # (\Div0|auto_generated|divider|divider|StageOut[127]~77_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((\SW_val[0]~DUPLICATE_q\ & 
-- SW_val(1)))) ) + ( \Div0|auto_generated|divider|divider|op_16~22\ ))
-- \Div0|auto_generated|divider|divider|op_16~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[127]~78_combout\) # (\Div0|auto_generated|divider|divider|StageOut[127]~77_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((\SW_val[0]~DUPLICATE_q\ & 
-- SW_val(1)))) ) + ( \Div0|auto_generated|divider|divider|op_16~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~77_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~78_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_16~22\,
	sumout => \Div0|auto_generated|divider|divider|op_16~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~18\);

-- Location: LABCELL_X63_Y10_N9
\Div0|auto_generated|divider|divider|op_16~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\ ) + ( !SW_val(3) $ (((\SW_val[0]~DUPLICATE_q\ & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_16~18\ ))
-- \Div0|auto_generated|divider|divider|op_16~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\ ) + ( !SW_val(3) $ (((\SW_val[0]~DUPLICATE_q\ & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_16~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[128]~2_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_16~18\,
	sumout => \Div0|auto_generated|divider|divider|op_16~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~10\);

-- Location: LABCELL_X63_Y10_N12
\Div0|auto_generated|divider|divider|op_16~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_16~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[129]~27_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_16~10\ ))
-- \Div0|auto_generated|divider|divider|op_16~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[129]~27_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_16~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[129]~27_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_16~10\,
	sumout => \Div0|auto_generated|divider|divider|op_16~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_16~14\);

-- Location: LABCELL_X63_Y10_N15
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

-- Location: LABCELL_X63_Y10_N18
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

-- Location: FF_X65_Y10_N22
\display_clock:loopcount[7]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~1_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[7]~DUPLICATE_q\);

-- Location: MLABCELL_X65_Y11_N36
\LessThan0~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~7_combout\ = ( \Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[7]~DUPLICATE_q\ & !\Div0|auto_generated|divider|divider|op_10~1_sumout\) ) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[6]~q\ & ((!\display_clock:loopcount[7]~DUPLICATE_q\) # (!\Div0|auto_generated|divider|divider|op_10~1_sumout\))) 
-- # (\display_clock:loopcount[6]~q\ & (!\display_clock:loopcount[7]~DUPLICATE_q\ & !\Div0|auto_generated|divider|divider|op_10~1_sumout\)) ) ) ) # ( \Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[7]~DUPLICATE_q\ & ((!\Div0|auto_generated|divider|divider|op_10~1_sumout\) # ((!\display_clock:loopcount[5]~q\ & !\display_clock:loopcount[6]~q\)))) # 
-- (\display_clock:loopcount[7]~DUPLICATE_q\ & (!\display_clock:loopcount[5]~q\ & (!\display_clock:loopcount[6]~q\ & !\Div0|auto_generated|divider|divider|op_10~1_sumout\))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[7]~DUPLICATE_q\ & ((!\display_clock:loopcount[5]~q\) # ((!\display_clock:loopcount[6]~q\) # (!\Div0|auto_generated|divider|divider|op_10~1_sumout\)))) # 
-- (\display_clock:loopcount[7]~DUPLICATE_q\ & (!\Div0|auto_generated|divider|divider|op_10~1_sumout\ & ((!\display_clock:loopcount[5]~q\) # (!\display_clock:loopcount[6]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111011100000111110001000000011111100110000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[5]~q\,
	datab => \ALT_INV_display_clock:loopcount[6]~q\,
	datac => \ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \LessThan0~7_combout\);

-- Location: MLABCELL_X65_Y11_N24
\LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ( \Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[5]~q\ & (!\display_clock:loopcount[6]~q\ & (!\display_clock:loopcount[7]~DUPLICATE_q\ $ 
-- (!\Div0|auto_generated|divider|divider|op_10~1_sumout\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (!\display_clock:loopcount[5]~q\ & (\display_clock:loopcount[6]~q\ & 
-- (!\display_clock:loopcount[7]~DUPLICATE_q\ $ (!\Div0|auto_generated|divider|divider|op_10~1_sumout\)))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( 
-- (\display_clock:loopcount[5]~q\ & (!\display_clock:loopcount[6]~q\ & (!\display_clock:loopcount[7]~DUPLICATE_q\ $ (!\Div0|auto_generated|divider|divider|op_10~1_sumout\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_11~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_12~1_sumout\ & ( (\display_clock:loopcount[5]~q\ & (\display_clock:loopcount[6]~q\ & (!\display_clock:loopcount[7]~DUPLICATE_q\ $ (!\Div0|auto_generated|divider|divider|op_10~1_sumout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100010000000001000100000000000010001000000000100010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[5]~q\,
	datab => \ALT_INV_display_clock:loopcount[6]~q\,
	datac => \ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_10~1_sumout\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_11~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_12~1_sumout\,
	combout => \LessThan0~0_combout\);

-- Location: MLABCELL_X65_Y11_N42
\LessThan0~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~8_combout\ = ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( !\LessThan0~7_combout\ ) ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (!\LessThan0~7_combout\ & ((!\LessThan0~0_combout\) # (\display_clock:loopcount[4]~q\))) ) ) ) # ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (!\LessThan0~7_combout\ & (((!\LessThan0~0_combout\) # (\display_clock:loopcount[3]~q\)) # (\display_clock:loopcount[4]~q\))) ) ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (!\LessThan0~7_combout\ & ((!\LessThan0~0_combout\) # ((\display_clock:loopcount[4]~q\ & \display_clock:loopcount[3]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100010101000101010101010100010101000101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~7_combout\,
	datab => \ALT_INV_display_clock:loopcount[4]~q\,
	datac => \ALT_INV_LessThan0~0_combout\,
	datad => \ALT_INV_display_clock:loopcount[3]~q\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \LessThan0~8_combout\);

-- Location: MLABCELL_X65_Y11_N48
\LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = ( \Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( !\display_clock:loopcount[4]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_14~1_sumout\ & ( \display_clock:loopcount[4]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001111001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[4]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_14~1_sumout\,
	combout => \LessThan0~1_combout\);

-- Location: MLABCELL_X65_Y11_N21
\LessThan0~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~6_combout\ = ( \LessThan0~1_combout\ & ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (!\display_clock:loopcount[3]~q\ & \LessThan0~0_combout\) ) ) ) # ( \LessThan0~1_combout\ & ( 
-- !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( (\display_clock:loopcount[3]~q\ & \LessThan0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000111100000000000000000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[3]~q\,
	datad => \ALT_INV_LessThan0~0_combout\,
	datae => \ALT_INV_LessThan0~1_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \LessThan0~6_combout\);

-- Location: LABCELL_X63_Y10_N24
\Div0|auto_generated|divider|divider|StageOut[135]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[135]~3_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \Div0|auto_generated|divider|divider|StageOut[128]~2_combout\ ) ) # ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( 
-- \Div0|auto_generated|divider|divider|op_16~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[128]~2_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_16~9_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[135]~3_combout\);

-- Location: LABCELL_X63_Y10_N27
\Div0|auto_generated|divider|divider|StageOut[134]~79\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[127]~77_combout\) # (\Div0|auto_generated|divider|divider|StageOut[127]~78_combout\) 
-- ) ) # ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_16~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111101010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~78_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_16~17_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[127]~77_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\);

-- Location: LABCELL_X64_Y10_N48
\Div0|auto_generated|divider|divider|StageOut[133]~82\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[133]~82_combout\ = ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \Div0|auto_generated|divider|divider|op_16~21_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_16~21_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[133]~82_combout\);

-- Location: LABCELL_X63_Y10_N57
\Div0|auto_generated|divider|divider|StageOut[133]~83\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[133]~83_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_15~1_sumout\ & \Div0|auto_generated|divider|divider|op_15~25_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_15~25_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[133]~83_combout\);

-- Location: LABCELL_X63_Y10_N30
\Div0|auto_generated|divider|divider|op_17~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~25_sumout\ = SUM(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))
-- \Div0|auto_generated|divider|divider|op_17~26\ = CARRY(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	cin => GND,
	sumout => \Div0|auto_generated|divider|divider|op_17~25_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~26\);

-- Location: LABCELL_X63_Y10_N33
\Div0|auto_generated|divider|divider|op_17~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~21_sumout\ = SUM(( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & \Div0|auto_generated|divider|divider|op_16~25_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_17~26\ ))
-- \Div0|auto_generated|divider|divider|op_17~22\ = CARRY(( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & \Div0|auto_generated|divider|divider|op_16~25_sumout\) ) + ( 
-- \Div0|auto_generated|divider|divider|op_17~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000111100000000000000001001100110011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datab => ALT_INV_SW_val(1),
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_17~26\,
	sumout => \Div0|auto_generated|divider|divider|op_17~21_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~22\);

-- Location: LABCELL_X63_Y10_N36
\Div0|auto_generated|divider|divider|op_17~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~17_sumout\ = SUM(( (\Div0|auto_generated|divider|divider|StageOut[133]~83_combout\) # (\Div0|auto_generated|divider|divider|StageOut[133]~82_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((\SW_val[0]~DUPLICATE_q\ & 
-- SW_val(1)))) ) + ( \Div0|auto_generated|divider|divider|op_17~22\ ))
-- \Div0|auto_generated|divider|divider|op_17~18\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[133]~83_combout\) # (\Div0|auto_generated|divider|divider|StageOut[133]~82_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((\SW_val[0]~DUPLICATE_q\ & 
-- SW_val(1)))) ) + ( \Div0|auto_generated|divider|divider|op_17~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~82_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~83_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_17~22\,
	sumout => \Div0|auto_generated|divider|divider|op_17~17_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~18\);

-- Location: LABCELL_X63_Y10_N39
\Div0|auto_generated|divider|divider|op_17~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~13_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\ ) + ( !SW_val(3) $ (((\SW_val[0]~DUPLICATE_q\ & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_17~18\ ))
-- \Div0|auto_generated|divider|divider|op_17~14\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[134]~79_combout\ ) + ( !SW_val(3) $ (((\SW_val[0]~DUPLICATE_q\ & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_17~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~79_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_17~18\,
	sumout => \Div0|auto_generated|divider|divider|op_17~13_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~14\);

-- Location: LABCELL_X63_Y10_N42
\Div0|auto_generated|divider|divider|op_17~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~9_sumout\ = SUM(( \Div0|auto_generated|divider|divider|StageOut[135]~3_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_17~14\ ))
-- \Div0|auto_generated|divider|divider|op_17~10\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[135]~3_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_17~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[135]~3_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_17~14\,
	sumout => \Div0|auto_generated|divider|divider|op_17~9_sumout\,
	cout => \Div0|auto_generated|divider|divider|op_17~10\);

-- Location: LABCELL_X63_Y10_N45
\Div0|auto_generated|divider|divider|op_17~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_17~6_cout\ = CARRY(( (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ((\Div0|auto_generated|divider|divider|op_16~13_sumout\))) # (\Div0|auto_generated|divider|divider|op_16~1_sumout\ & 
-- (\Div0|auto_generated|divider|divider|StageOut[129]~27_combout\)) ) + ( VCC ) + ( \Div0|auto_generated|divider|divider|op_17~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[129]~27_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_16~13_sumout\,
	cin => \Div0|auto_generated|divider|divider|op_17~10\,
	cout => \Div0|auto_generated|divider|divider|op_17~6_cout\);

-- Location: LABCELL_X63_Y10_N48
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

-- Location: MLABCELL_X65_Y10_N36
\LessThan0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~9_combout\ = ( \LessThan0~6_combout\ & ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( (\LessThan0~8_combout\ & ((\display_clock:loopcount[2]~q\) # (\Div0|auto_generated|divider|divider|op_16~1_sumout\))) ) ) ) # ( 
-- !\LessThan0~6_combout\ & ( \Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( \LessThan0~8_combout\ ) ) ) # ( \LessThan0~6_combout\ & ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( (\LessThan0~8_combout\ & 
-- ((!\display_clock:loopcount[1]~q\ & (\Div0|auto_generated|divider|divider|op_16~1_sumout\ & \display_clock:loopcount[2]~q\)) # (\display_clock:loopcount[1]~q\ & ((\display_clock:loopcount[2]~q\) # (\Div0|auto_generated|divider|divider|op_16~1_sumout\))))) 
-- ) ) ) # ( !\LessThan0~6_combout\ & ( !\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ( \LessThan0~8_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000000010000011100001111000011110000001100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[1]~q\,
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	datac => \ALT_INV_LessThan0~8_combout\,
	datad => \ALT_INV_display_clock:loopcount[2]~q\,
	datae => \ALT_INV_LessThan0~6_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \LessThan0~9_combout\);

-- Location: MLABCELL_X59_Y8_N12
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

-- Location: LABCELL_X60_Y8_N51
\LessThan0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~21_combout\ = ( \Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( !\display_clock:loopcount[17]~DUPLICATE_q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_23~1_sumout\ & ( \display_clock:loopcount[17]~DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[17]~DUPLICATE_q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_23~1_sumout\,
	combout => \LessThan0~21_combout\);

-- Location: LABCELL_X60_Y8_N36
\LessThan0~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~23_combout\ = ( !\display_clock:loopcount[15]~q\ & ( \Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (\LessThan0~19_combout\ & (\LessThan0~20_combout\ & (\LessThan0~22_combout\ & \LessThan0~21_combout\))) ) ) ) # ( 
-- \display_clock:loopcount[15]~q\ & ( !\Div0|auto_generated|divider|divider|op_25~1_sumout\ & ( (\LessThan0~19_combout\ & (\LessThan0~20_combout\ & (\LessThan0~22_combout\ & \LessThan0~21_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000100000000000000010000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~19_combout\,
	datab => \ALT_INV_LessThan0~20_combout\,
	datac => \ALT_INV_LessThan0~22_combout\,
	datad => \ALT_INV_LessThan0~21_combout\,
	datae => \ALT_INV_display_clock:loopcount[15]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_25~1_sumout\,
	combout => \LessThan0~23_combout\);

-- Location: MLABCELL_X65_Y11_N3
\LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = ( \Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( !\display_clock:loopcount[3]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_15~1_sumout\ & ( \display_clock:loopcount[3]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[3]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_15~1_sumout\,
	combout => \LessThan0~2_combout\);

-- Location: LABCELL_X66_Y10_N21
\LessThan0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~4_combout\ = ( \Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( !\display_clock:loopcount[2]~q\ ) ) # ( !\Div0|auto_generated|divider|divider|op_16~1_sumout\ & ( \display_clock:loopcount[2]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[2]~q\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	combout => \LessThan0~4_combout\);

-- Location: MLABCELL_X65_Y10_N33
\LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = !\Div0|auto_generated|divider|divider|op_17~1_sumout\ $ (!\display_clock:loopcount[1]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111110000000011111111000000001111111100000000111111110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	datad => \ALT_INV_display_clock:loopcount[1]~q\,
	combout => \LessThan0~3_combout\);

-- Location: MLABCELL_X65_Y10_N54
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

-- Location: LABCELL_X64_Y10_N51
\Div0|auto_generated|divider|divider|StageOut[141]~80\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[141]~80_combout\ = ( \Div0|auto_generated|divider|divider|op_17~13_sumout\ & ( (!\Div0|auto_generated|divider|divider|op_17~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[134]~79_combout\) ) ) # ( 
-- !\Div0|auto_generated|divider|divider|op_17~13_sumout\ & ( (\Div0|auto_generated|divider|divider|StageOut[134]~79_combout\ & \Div0|auto_generated|divider|divider|op_17~1_sumout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[134]~79_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~13_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[141]~80_combout\);

-- Location: LABCELL_X64_Y10_N54
\Div0|auto_generated|divider|divider|StageOut[140]~84\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[140]~84_combout\ = ( \Div0|auto_generated|divider|divider|op_17~17_sumout\ & ( ((!\Div0|auto_generated|divider|divider|op_17~1_sumout\) # (\Div0|auto_generated|divider|divider|StageOut[133]~82_combout\)) # 
-- (\Div0|auto_generated|divider|divider|StageOut[133]~83_combout\) ) ) # ( !\Div0|auto_generated|divider|divider|op_17~17_sumout\ & ( (\Div0|auto_generated|divider|divider|op_17~1_sumout\ & ((\Div0|auto_generated|divider|divider|StageOut[133]~82_combout\) # 
-- (\Div0|auto_generated|divider|divider|StageOut[133]~83_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000111111000000000011111111111111001111111111111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~83_combout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[133]~82_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_17~17_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[140]~84_combout\);

-- Location: LABCELL_X64_Y10_N24
\Div0|auto_generated|divider|divider|StageOut[139]~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[139]~85_combout\ = (\Div0|auto_generated|divider|divider|op_17~21_sumout\ & !\Div0|auto_generated|divider|divider|op_17~1_sumout\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000110011000000000011001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|ALT_INV_op_17~21_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[139]~85_combout\);

-- Location: LABCELL_X64_Y10_N57
\Div0|auto_generated|divider|divider|StageOut[139]~86\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[139]~86_combout\ = (\Div0|auto_generated|divider|divider|op_16~25_sumout\ & (!\Div0|auto_generated|divider|divider|op_16~1_sumout\ & \Div0|auto_generated|divider|divider|op_17~1_sumout\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010000000000000101000000000000010100000000000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_16~25_sumout\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_16~1_sumout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[139]~86_combout\);

-- Location: LABCELL_X64_Y10_N0
\Div0|auto_generated|divider|divider|op_18~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~26_cout\ = CARRY(( \SW_val[0]~DUPLICATE_q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	cin => GND,
	cout => \Div0|auto_generated|divider|divider|op_18~26_cout\);

-- Location: LABCELL_X64_Y10_N3
\Div0|auto_generated|divider|divider|op_18~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~22_cout\ = CARRY(( (\Div0|auto_generated|divider|divider|op_17~25_sumout\ & !\Div0|auto_generated|divider|divider|op_17~1_sumout\) ) + ( !\SW_val[0]~DUPLICATE_q\ $ (SW_val(1)) ) + ( 
-- \Div0|auto_generated|divider|divider|op_18~26_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100111100110000000000000000000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_op_17~25_sumout\,
	datab => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_op_17~1_sumout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_18~26_cout\,
	cout => \Div0|auto_generated|divider|divider|op_18~22_cout\);

-- Location: LABCELL_X64_Y10_N6
\Div0|auto_generated|divider|divider|op_18~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~18_cout\ = CARRY(( (\Div0|auto_generated|divider|divider|StageOut[139]~86_combout\) # (\Div0|auto_generated|divider|divider|StageOut[139]~85_combout\) ) + ( !\SW_val[2]~DUPLICATE_q\ $ (((\SW_val[0]~DUPLICATE_q\ & 
-- SW_val(1)))) ) + ( \Div0|auto_generated|divider|divider|op_18~22_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110110011000000000000000000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~85_combout\,
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[139]~86_combout\,
	dataf => ALT_INV_SW_val(1),
	cin => \Div0|auto_generated|divider|divider|op_18~22_cout\,
	cout => \Div0|auto_generated|divider|divider|op_18~18_cout\);

-- Location: LABCELL_X64_Y10_N9
\Div0|auto_generated|divider|divider|op_18~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~14_cout\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[140]~84_combout\ ) + ( !SW_val(3) $ (((\SW_val[0]~DUPLICATE_q\ & (\SW_val[2]~DUPLICATE_q\ & SW_val(1))))) ) + ( 
-- \Div0|auto_generated|divider|divider|op_18~18_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000011111111000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[0]~DUPLICATE_q\,
	datab => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(1),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[140]~84_combout\,
	dataf => ALT_INV_SW_val(3),
	cin => \Div0|auto_generated|divider|divider|op_18~18_cout\,
	cout => \Div0|auto_generated|divider|divider|op_18~14_cout\);

-- Location: LABCELL_X64_Y10_N12
\Div0|auto_generated|divider|divider|op_18~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_18~10_cout\ = CARRY(( \Div0|auto_generated|divider|divider|StageOut[141]~80_combout\ ) + ( (!\SW_val[2]~DUPLICATE_q\) # ((!SW_val(3)) # (!\Add0~4_combout\)) ) + ( \Div0|auto_generated|divider|divider|op_18~14_cout\ 
-- ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW_val[2]~DUPLICATE_q\,
	datac => ALT_INV_SW_val(3),
	datad => \Div0|auto_generated|divider|divider|ALT_INV_StageOut[141]~80_combout\,
	dataf => \ALT_INV_Add0~4_combout\,
	cin => \Div0|auto_generated|divider|divider|op_18~14_cout\,
	cout => \Div0|auto_generated|divider|divider|op_18~10_cout\);

-- Location: LABCELL_X64_Y10_N15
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

-- Location: LABCELL_X64_Y10_N18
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

-- Location: MLABCELL_X65_Y10_N42
\LessThan0~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~24_combout\ = ( \LessThan0~5_combout\ & ( \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (\LessThan0~23_combout\ & ((!\LessThan0~18_combout\) # ((\LessThan0~14_combout\ & !\LessThan0~9_combout\)))) ) ) ) # ( !\LessThan0~5_combout\ & ( 
-- \Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (\LessThan0~23_combout\ & ((!\LessThan0~18_combout\) # ((\LessThan0~14_combout\ & !\LessThan0~9_combout\)))) ) ) ) # ( \LessThan0~5_combout\ & ( !\Div0|auto_generated|divider|divider|op_18~1_sumout\ 
-- & ( (\LessThan0~23_combout\ & ((!\LessThan0~18_combout\) # (\LessThan0~14_combout\))) ) ) ) # ( !\LessThan0~5_combout\ & ( !\Div0|auto_generated|divider|divider|op_18~1_sumout\ & ( (\LessThan0~23_combout\ & ((!\LessThan0~18_combout\) # 
-- ((\LessThan0~14_combout\ & !\LessThan0~9_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010111010000000001011101100000000101110100000000010111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~18_combout\,
	datab => \ALT_INV_LessThan0~14_combout\,
	datac => \ALT_INV_LessThan0~9_combout\,
	datad => \ALT_INV_LessThan0~23_combout\,
	datae => \ALT_INV_LessThan0~5_combout\,
	dataf => \Div0|auto_generated|divider|divider|ALT_INV_op_18~1_sumout\,
	combout => \LessThan0~24_combout\);

-- Location: MLABCELL_X65_Y10_N30
\LessThan0~32\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~32_combout\ = ( \LessThan0~24_combout\ & ( (!\LessThan0~31_combout\) # ((!\LessThan0~29_combout\ & !\LessThan0~30_combout\)) ) ) # ( !\LessThan0~24_combout\ & ( (!\LessThan0~31_combout\) # ((!\LessThan0~30_combout\ & ((!\LessThan0~29_combout\) 
-- # (\LessThan0~28_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111110110000111111111011000011111111101000001111111110100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~29_combout\,
	datab => \ALT_INV_LessThan0~28_combout\,
	datac => \ALT_INV_LessThan0~30_combout\,
	datad => \ALT_INV_LessThan0~31_combout\,
	dataf => \ALT_INV_LessThan0~24_combout\,
	combout => \LessThan0~32_combout\);

-- Location: FF_X65_Y10_N2
\display_clock:loopcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~21_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[0]~q\);

-- Location: MLABCELL_X65_Y10_N3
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

-- Location: FF_X65_Y10_N5
\display_clock:loopcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~25_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[1]~q\);

-- Location: MLABCELL_X65_Y10_N6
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

-- Location: FF_X65_Y10_N8
\display_clock:loopcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~29_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[2]~q\);

-- Location: MLABCELL_X65_Y10_N9
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( \display_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~18\ = CARRY(( \display_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[3]~q\,
	cin => \Add1~30\,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: FF_X65_Y10_N10
\display_clock:loopcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~17_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[3]~q\);

-- Location: MLABCELL_X65_Y10_N12
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( \display_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~14\ = CARRY(( \display_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[4]~q\,
	cin => \Add1~18\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\);

-- Location: FF_X65_Y10_N13
\display_clock:loopcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~13_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[4]~q\);

-- Location: MLABCELL_X65_Y10_N15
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

-- Location: FF_X65_Y10_N16
\display_clock:loopcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~9_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[5]~q\);

-- Location: MLABCELL_X65_Y10_N18
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( \display_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~6\ = CARRY(( \display_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[6]~q\,
	cin => \Add1~10\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: FF_X65_Y10_N19
\display_clock:loopcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[6]~q\);

-- Location: MLABCELL_X65_Y10_N21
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

-- Location: FF_X65_Y10_N23
\display_clock:loopcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~1_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[7]~q\);

-- Location: MLABCELL_X65_Y10_N24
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

-- Location: FF_X65_Y10_N25
\display_clock:loopcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~53_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[8]~q\);

-- Location: MLABCELL_X65_Y10_N27
\Add1~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~57_sumout\ = SUM(( \display_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add1~54\ ))
-- \Add1~58\ = CARRY(( \display_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add1~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[9]~q\,
	cin => \Add1~54\,
	sumout => \Add1~57_sumout\,
	cout => \Add1~58\);

-- Location: FF_X65_Y10_N28
\display_clock:loopcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~57_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[9]~q\);

-- Location: MLABCELL_X65_Y9_N0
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

-- Location: FF_X65_Y9_N2
\display_clock:loopcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~49_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[10]~q\);

-- Location: MLABCELL_X65_Y9_N3
\Add1~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~45_sumout\ = SUM(( \display_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add1~50\ ))
-- \Add1~46\ = CARRY(( \display_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add1~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[11]~q\,
	cin => \Add1~50\,
	sumout => \Add1~45_sumout\,
	cout => \Add1~46\);

-- Location: FF_X65_Y9_N4
\display_clock:loopcount[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~45_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[11]~q\);

-- Location: MLABCELL_X65_Y9_N6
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

-- Location: FF_X65_Y9_N7
\display_clock:loopcount[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~41_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[12]~q\);

-- Location: MLABCELL_X65_Y9_N9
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

-- Location: FF_X65_Y9_N11
\display_clock:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~37_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[13]~q\);

-- Location: MLABCELL_X65_Y9_N12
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

-- Location: FF_X65_Y9_N13
\display_clock:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[14]~q\);

-- Location: MLABCELL_X65_Y9_N15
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

-- Location: FF_X64_Y10_N22
\display_clock:loopcount[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~81_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[15]~q\);

-- Location: MLABCELL_X65_Y9_N18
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

-- Location: FF_X65_Y9_N20
\display_clock:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~85_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[16]~q\);

-- Location: MLABCELL_X65_Y9_N21
\Add1~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~77_sumout\ = SUM(( \display_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add1~86\ ))
-- \Add1~78\ = CARRY(( \display_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add1~86\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[17]~q\,
	cin => \Add1~86\,
	sumout => \Add1~77_sumout\,
	cout => \Add1~78\);

-- Location: FF_X65_Y9_N23
\display_clock:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~77_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[17]~q\);

-- Location: MLABCELL_X65_Y9_N24
\Add1~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~73_sumout\ = SUM(( \display_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add1~78\ ))
-- \Add1~74\ = CARRY(( \display_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add1~78\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[18]~q\,
	cin => \Add1~78\,
	sumout => \Add1~73_sumout\,
	cout => \Add1~74\);

-- Location: FF_X65_Y9_N25
\display_clock:loopcount[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~73_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[18]~q\);

-- Location: MLABCELL_X65_Y9_N27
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

-- Location: FF_X65_Y9_N28
\display_clock:loopcount[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~69_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[19]~q\);

-- Location: MLABCELL_X65_Y9_N30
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

-- Location: FF_X65_Y10_N32
\display_clock:loopcount[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~65_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[20]~q\);

-- Location: MLABCELL_X65_Y9_N33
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

-- Location: FF_X65_Y9_N35
\display_clock:loopcount[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~61_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[21]~q\);

-- Location: MLABCELL_X65_Y9_N36
\Add1~97\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~97_sumout\ = SUM(( \display_clock:loopcount[22]~q\ ) + ( GND ) + ( \Add1~62\ ))
-- \Add1~98\ = CARRY(( \display_clock:loopcount[22]~q\ ) + ( GND ) + ( \Add1~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[22]~q\,
	cin => \Add1~62\,
	sumout => \Add1~97_sumout\,
	cout => \Add1~98\);

-- Location: FF_X65_Y10_N46
\display_clock:loopcount[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Add1~97_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[22]~q\);

-- Location: FF_X65_Y9_N40
\display_clock:loopcount[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~93_sumout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	sclr => \LessThan0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[23]~q\);

-- Location: LABCELL_X63_Y6_N36
\LessThan0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~29_combout\ = ( \Div0|auto_generated|divider|divider|selnose\(26) & ( \display_clock:loopcount[22]~q\ & ( (!\Div0|auto_generated|divider|divider|selnose\(52) & (!\display_clock:loopcount[23]~q\ & (!\Div0|auto_generated|divider|divider|sel\(0) $ 
-- (\display_clock:loopcount[24]~q\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|selnose\(26) & ( \display_clock:loopcount[22]~q\ & ( (!\Div0|auto_generated|divider|divider|selnose\(52) & (\display_clock:loopcount[23]~q\ & 
-- (!\Div0|auto_generated|divider|divider|sel\(0) $ (\display_clock:loopcount[24]~q\)))) ) ) ) # ( \Div0|auto_generated|divider|divider|selnose\(26) & ( !\display_clock:loopcount[22]~q\ & ( (\Div0|auto_generated|divider|divider|selnose\(52) & 
-- (!\display_clock:loopcount[23]~q\ & (!\Div0|auto_generated|divider|divider|sel\(0) $ (\display_clock:loopcount[24]~q\)))) ) ) ) # ( !\Div0|auto_generated|divider|divider|selnose\(26) & ( !\display_clock:loopcount[22]~q\ & ( 
-- (\Div0|auto_generated|divider|divider|selnose\(52) & (\display_clock:loopcount[23]~q\ & (!\Div0|auto_generated|divider|divider|sel\(0) $ (\display_clock:loopcount[24]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000000001010000000000010000100000000000101000000000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(52),
	datab => \ALT_INV_display_clock:loopcount[23]~q\,
	datac => \Div0|auto_generated|divider|divider|ALT_INV_sel\(0),
	datad => \ALT_INV_display_clock:loopcount[24]~q\,
	datae => \Div0|auto_generated|divider|divider|ALT_INV_selnose\(26),
	dataf => \ALT_INV_display_clock:loopcount[22]~q\,
	combout => \LessThan0~29_combout\);

-- Location: MLABCELL_X65_Y10_N48
\slow_clock~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \slow_clock~0_combout\ = ( \slow_clock~q\ & ( \LessThan0~24_combout\ & ( (\LessThan0~31_combout\ & ((\LessThan0~30_combout\) # (\LessThan0~29_combout\))) ) ) ) # ( !\slow_clock~q\ & ( \LessThan0~24_combout\ & ( (!\LessThan0~31_combout\) # 
-- ((!\LessThan0~29_combout\ & !\LessThan0~30_combout\)) ) ) ) # ( \slow_clock~q\ & ( !\LessThan0~24_combout\ & ( (\LessThan0~31_combout\ & (((\LessThan0~29_combout\ & !\LessThan0~28_combout\)) # (\LessThan0~30_combout\))) ) ) ) # ( !\slow_clock~q\ & ( 
-- !\LessThan0~24_combout\ & ( (!\LessThan0~31_combout\) # ((!\LessThan0~30_combout\ & ((!\LessThan0~29_combout\) # (\LessThan0~28_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110110011111100000100110000001111101100111011000001001100010011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~29_combout\,
	datab => \ALT_INV_LessThan0~31_combout\,
	datac => \ALT_INV_LessThan0~30_combout\,
	datad => \ALT_INV_LessThan0~28_combout\,
	datae => \ALT_INV_slow_clock~q\,
	dataf => \ALT_INV_LessThan0~24_combout\,
	combout => \slow_clock~0_combout\);

-- Location: FF_X65_Y10_N49
slow_clock : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \slow_clock~0_combout\,
	clrn => \ALT_INV_display_clock~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \slow_clock~q\);

-- Location: LABCELL_X68_Y5_N24
\Selector6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector6~0_combout\ = ( \TICKER.init2~q\ & ( (!\TICKER.shift2~q\ & ((!\slow_clock~q\) # ((\go~q\ & \TICKER.init1~q\)))) ) ) # ( !\TICKER.init2~q\ & ( (!\TICKER.shift2~q\ & ((!\slow_clock~q\) # (\TICKER.init1~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011110000110000001111000011000000110100001100000011010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_go~q\,
	datab => \ALT_INV_slow_clock~q\,
	datac => \ALT_INV_TICKER.shift2~q\,
	datad => \ALT_INV_TICKER.init1~q\,
	dataf => \ALT_INV_TICKER.init2~q\,
	combout => \Selector6~0_combout\);

-- Location: LABCELL_X63_Y7_N51
\Ticker_display~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Ticker_display~0_combout\ = ( \ESC_key_on~q\ ) # ( !\ESC_key_on~q\ & ( !\KEY[0]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	dataf => \ALT_INV_ESC_key_on~q\,
	combout => \Ticker_display~0_combout\);

-- Location: FF_X68_Y5_N25
\TICKER.init1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector6~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.init1~q\);

-- Location: LABCELL_X68_Y5_N33
\Selector7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector7~0_combout\ = ( \TICKER.init2~q\ & ( \TICKER.init1~q\ & ( !\slow_clock~q\ ) ) ) # ( \TICKER.init2~q\ & ( !\TICKER.init1~q\ & ( !\slow_clock~q\ ) ) ) # ( !\TICKER.init2~q\ & ( !\TICKER.init1~q\ & ( !\slow_clock~q\ ) ) )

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
	combout => \Selector7~0_combout\);

-- Location: FF_X68_Y5_N34
\TICKER.init2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector7~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.init2~q\);

-- Location: LABCELL_X68_Y5_N27
\Selector8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector8~0_combout\ = ( \TICKER.init2~q\ & ( (\go~q\ & \slow_clock~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_go~q\,
	datab => \ALT_INV_slow_clock~q\,
	dataf => \ALT_INV_TICKER.init2~q\,
	combout => \Selector8~0_combout\);

-- Location: FF_X68_Y5_N29
\TICKER.shift1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector8~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.shift1~q\);

-- Location: FF_X68_Y5_N38
\TICKER.shift2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \TICKER.shift1~q\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.shift2~q\);

-- Location: LABCELL_X68_Y3_N3
\align[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[6]~feeder_combout\ = align(5)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(5),
	combout => \align[6]~feeder_combout\);

-- Location: FF_X68_Y3_N5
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(6));

-- Location: LABCELL_X68_Y3_N0
\align[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[7]~feeder_combout\ = align(6)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(6),
	combout => \align[7]~feeder_combout\);

-- Location: FF_X68_Y3_N1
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(7));

-- Location: LABCELL_X68_Y3_N21
\align[8]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[8]~feeder_combout\ = align(7)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(7),
	combout => \align[8]~feeder_combout\);

-- Location: FF_X68_Y3_N23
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(8));

-- Location: LABCELL_X68_Y3_N18
\align[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[9]~feeder_combout\ = align(8)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(8),
	combout => \align[9]~feeder_combout\);

-- Location: FF_X68_Y3_N19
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(9));

-- Location: LABCELL_X68_Y3_N15
\align[10]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[10]~feeder_combout\ = align(9)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(9),
	combout => \align[10]~feeder_combout\);

-- Location: FF_X68_Y3_N17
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(10));

-- Location: LABCELL_X68_Y3_N36
\align[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[11]~feeder_combout\ = align(10)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(10),
	combout => \align[11]~feeder_combout\);

-- Location: FF_X68_Y3_N38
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(11));

-- Location: LABCELL_X68_Y3_N9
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

-- Location: FF_X68_Y3_N11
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(12));

-- Location: LABCELL_X68_Y3_N6
\align[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[13]~feeder_combout\ = align(12)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(12),
	combout => \align[13]~feeder_combout\);

-- Location: FF_X68_Y3_N8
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(13));

-- Location: LABCELL_X68_Y3_N39
\align[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[14]~feeder_combout\ = align(13)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(13),
	combout => \align[14]~feeder_combout\);

-- Location: FF_X68_Y3_N40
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(14));

-- Location: LABCELL_X68_Y3_N45
\align~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \align~0_combout\ = ( align(14) & ( (\shift_dir~q\ & !align(0)) ) ) # ( !align(14) & ( (!\shift_dir~q\) # (!align(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111011101110111011101110111001000100010001000100010001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => ALT_INV_align(0),
	dataf => ALT_INV_align(14),
	combout => \align~0_combout\);

-- Location: FF_X68_Y3_N46
\align[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(15));

-- Location: LABCELL_X67_Y3_N36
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

-- Location: FF_X67_Y3_N38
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(0));

-- Location: LABCELL_X68_Y3_N42
\align[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[1]~feeder_combout\ = align(0)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(0),
	combout => \align[1]~feeder_combout\);

-- Location: FF_X68_Y3_N34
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(2));

-- Location: FF_X68_Y3_N43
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(1));

-- Location: LABCELL_X68_Y3_N33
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

-- Location: FF_X68_Y3_N35
\align[2]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[2]~feeder_combout\,
	asdata => align(3),
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \align[2]~DUPLICATE_q\);

-- Location: LABCELL_X68_Y3_N30
\align[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[3]~feeder_combout\ = \align[2]~DUPLICATE_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_align[2]~DUPLICATE_q\,
	combout => \align[3]~feeder_combout\);

-- Location: FF_X68_Y3_N32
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(3));

-- Location: LABCELL_X68_Y3_N51
\align[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[4]~feeder_combout\ = align(3)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(3),
	combout => \align[4]~feeder_combout\);

-- Location: FF_X68_Y3_N53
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(4));

-- Location: LABCELL_X68_Y3_N48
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

-- Location: FF_X68_Y3_N50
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
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(5));

-- Location: LABCELL_X68_Y3_N24
\Equal33~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal33~1_combout\ = ( !align(15) & ( !\align[2]~DUPLICATE_q\ & ( (!align(5) & (!align(3) & (!align(4) & !align(1)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(5),
	datab => ALT_INV_align(3),
	datac => ALT_INV_align(4),
	datad => ALT_INV_align(1),
	datae => ALT_INV_align(15),
	dataf => \ALT_INV_align[2]~DUPLICATE_q\,
	combout => \Equal33~1_combout\);

-- Location: LABCELL_X68_Y3_N54
\Equal33~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal33~2_combout\ = ( !align(14) & ( !align(13) & ( (!align(7) & (!align(12) & (!align(11) & !align(0)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(7),
	datab => ALT_INV_align(12),
	datac => ALT_INV_align(11),
	datad => ALT_INV_align(0),
	datae => ALT_INV_align(14),
	dataf => ALT_INV_align(13),
	combout => \Equal33~2_combout\);

-- Location: LABCELL_X68_Y3_N12
\Equal33~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal33~0_combout\ = ( !align(10) & ( (!align(9) & (!align(6) & !align(8))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000110000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(9),
	datac => ALT_INV_align(6),
	datad => ALT_INV_align(8),
	dataf => ALT_INV_align(10),
	combout => \Equal33~0_combout\);

-- Location: LABCELL_X60_Y7_N6
\direction~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~4_combout\ = ( \Equal2~0_combout\ & ( (!\code_fifo[0][1]~q\ & (!\code_fifo[0][7]~q\ & \code_fifo[0][2]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000110000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_code_fifo[0][7]~q\,
	datad => \ALT_INV_code_fifo[0][2]~q\,
	dataf => \ALT_INV_Equal2~0_combout\,
	combout => \direction~4_combout\);

-- Location: LABCELL_X61_Y7_N54
\Equal3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~0_combout\ = ( !\code_fifo[0][7]~q\ & ( (\code_fifo[0][6]~q\ & (!\code_fifo[0][4]~DUPLICATE_q\ & (!\code_fifo[0][2]~q\ & \code_fifo[0][0]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000000000000000100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][6]~q\,
	datab => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	datac => \ALT_INV_code_fifo[0][2]~q\,
	datad => \ALT_INV_code_fifo[0][0]~q\,
	dataf => \ALT_INV_code_fifo[0][7]~q\,
	combout => \Equal3~0_combout\);

-- Location: LABCELL_X60_Y7_N3
\Equal3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~1_combout\ = ( \code_fifo[0][1]~q\ & ( (\code_fifo[0][3]~q\ & (\code_fifo[0][5]~q\ & \Equal3~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][3]~q\,
	datab => \ALT_INV_code_fifo[0][5]~q\,
	datac => \ALT_INV_Equal3~0_combout\,
	dataf => \ALT_INV_code_fifo[0][1]~q\,
	combout => \Equal3~1_combout\);

-- Location: LABCELL_X63_Y7_N21
\direction~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~3_combout\ = ( \Equal1~0_combout\ & ( (\direction~2_combout\ & \direction~0_combout\) ) ) # ( !\Equal1~0_combout\ & ( (\direction~0_combout\ & (((\direction~1_combout\ & !\Equal11~0_combout\)) # (\direction~2_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001001100010001000100110001000100010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_direction~2_combout\,
	datab => \ALT_INV_direction~0_combout\,
	datac => \ALT_INV_direction~1_combout\,
	datad => \ALT_INV_Equal11~0_combout\,
	dataf => \ALT_INV_Equal1~0_combout\,
	combout => \direction~3_combout\);

-- Location: LABCELL_X60_Y7_N36
\direction~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~5_combout\ = ( \direction~3_combout\ & ( (\Receive_and_Shift~1_combout\ & (!\Equal3~1_combout\ & ((\direction~q\) # (\direction~4_combout\)))) ) ) # ( !\direction~3_combout\ & ( \direction~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100010000001100000001000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_direction~4_combout\,
	datab => \ALT_INV_Receive_and_Shift~1_combout\,
	datac => \ALT_INV_Equal3~1_combout\,
	datad => \ALT_INV_direction~q\,
	dataf => \ALT_INV_direction~3_combout\,
	combout => \direction~5_combout\);

-- Location: FF_X60_Y7_N37
direction : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \direction~5_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \direction~q\);

-- Location: LABCELL_X68_Y5_N42
\shift_dir~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~0_combout\ = ( \shift_dir~q\ & ( \TICKER.shift2~q\ & ( (!\Equal33~1_combout\) # ((!\Equal33~2_combout\) # ((!\Equal33~0_combout\) # (\direction~q\))) ) ) ) # ( !\shift_dir~q\ & ( \TICKER.shift2~q\ & ( (\Equal33~1_combout\ & (\Equal33~2_combout\ 
-- & (\Equal33~0_combout\ & \direction~q\))) ) ) ) # ( \shift_dir~q\ & ( !\TICKER.shift2~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000011111111011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal33~1_combout\,
	datab => \ALT_INV_Equal33~2_combout\,
	datac => \ALT_INV_Equal33~0_combout\,
	datad => \ALT_INV_direction~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_TICKER.shift2~q\,
	combout => \shift_dir~0_combout\);

-- Location: FF_X68_Y5_N44
shift_dir : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \shift_dir~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \shift_dir~q\);

-- Location: LABCELL_X60_Y7_N30
\text_sel~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \text_sel~9_combout\ = ( \code_fifo[0][4]~q\ & ( \Equal16~0_combout\ & ( \text_sel~0_combout\ ) ) ) # ( !\code_fifo[0][4]~q\ & ( \Equal16~0_combout\ & ( (\text_sel~0_combout\ & ((!\code_fifo[0][1]~q\) # ((\code_fifo[0][2]~q\) # (\code_fifo[0][0]~q\)))) ) 
-- ) ) # ( \code_fifo[0][4]~q\ & ( !\Equal16~0_combout\ & ( \text_sel~0_combout\ ) ) ) # ( !\code_fifo[0][4]~q\ & ( !\Equal16~0_combout\ & ( \text_sel~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101000101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_text_sel~0_combout\,
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_code_fifo[0][0]~q\,
	datad => \ALT_INV_code_fifo[0][2]~q\,
	datae => \ALT_INV_code_fifo[0][4]~q\,
	dataf => \ALT_INV_Equal16~0_combout\,
	combout => \text_sel~9_combout\);

-- Location: FF_X60_Y7_N31
\text_sel[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \text_sel~9_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \text_sel[1]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => text_sel(1));

-- Location: FF_X68_Y5_N35
\TICKER.init2~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector7~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.init2~DUPLICATE_q\);

-- Location: LABCELL_X68_Y5_N39
\disp_buf[63]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[63]~5_combout\ = ( \Equal33~0_combout\ & ( !\TICKER.init2~DUPLICATE_q\ & ( (\TICKER.init1~q\ & ((!\TICKER.shift2~q\) # ((\Equal33~1_combout\ & \Equal33~2_combout\)))) ) ) ) # ( !\Equal33~0_combout\ & ( !\TICKER.init2~DUPLICATE_q\ & ( 
-- (\TICKER.init1~q\ & !\TICKER.shift2~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal33~1_combout\,
	datab => \ALT_INV_Equal33~2_combout\,
	datac => \ALT_INV_TICKER.init1~q\,
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_Equal33~0_combout\,
	dataf => \ALT_INV_TICKER.init2~DUPLICATE_q\,
	combout => \disp_buf[63]~5_combout\);

-- Location: FF_X67_Y4_N55
\disp_buf[57]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector16~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[57]~DUPLICATE_q\);

-- Location: MLABCELL_X65_Y5_N42
\Selector36~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector36~0_combout\ = ( disp_buf(41) & ( disp_buf(33) & ( (!\Ticker_display~0_combout\ & (text_sel(0) & \TICKER.shift2~q\)) ) ) ) # ( !disp_buf(41) & ( disp_buf(33) & ( (!\TICKER.shift2~q\ & (((\shift_dir~q\)))) # (\TICKER.shift2~q\ & 
-- (!\Ticker_display~0_combout\ & ((text_sel(0))))) ) ) ) # ( disp_buf(41) & ( !disp_buf(33) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)))) # (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & ((text_sel(0))))) ) ) ) # ( !disp_buf(41) & ( !disp_buf(33) & ( 
-- (!\TICKER.shift2~q\) # ((!\Ticker_display~0_combout\ & text_sel(0))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100001010110011000000101000110011000010100000000000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Ticker_display~0_combout\,
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_text_sel(0),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => ALT_INV_disp_buf(41),
	dataf => ALT_INV_disp_buf(33),
	combout => \Selector36~0_combout\);

-- Location: FF_X65_Y5_N44
\disp_buf[37]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector36~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(37));

-- Location: MLABCELL_X65_Y5_N30
\Selector40~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector40~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(29))))) # (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(37))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0010111000111111001011100011111100001100001111110000110000111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(37),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(29),
	combout => \Selector40~0_combout\);

-- Location: MLABCELL_X65_Y5_N0
\disp_buf[33]~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[33]~24_combout\ = ( !\Selector40~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector40~0_combout\,
	combout => \disp_buf[33]~24_combout\);

-- Location: FF_X65_Y5_N2
\disp_buf[33]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[33]~24_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(33));

-- Location: MLABCELL_X65_Y5_N54
\Selector44~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector44~0_combout\ = ( \Ticker_display~0_combout\ & ( disp_buf(33) & ( (disp_buf(25) & (!\shift_dir~q\ & !\TICKER.shift2~q\)) ) ) ) # ( !\Ticker_display~0_combout\ & ( disp_buf(33) & ( (!\TICKER.shift2~q\ & (disp_buf(25) & (!\shift_dir~q\))) # 
-- (\TICKER.shift2~q\ & (((text_sel(1))))) ) ) ) # ( \Ticker_display~0_combout\ & ( !disp_buf(33) & ( (!\TICKER.shift2~q\ & ((\shift_dir~q\) # (disp_buf(25)))) ) ) ) # ( !\Ticker_display~0_combout\ & ( !disp_buf(33) & ( (!\TICKER.shift2~q\ & 
-- (((\shift_dir~q\)) # (disp_buf(25)))) # (\TICKER.shift2~q\ & (((text_sel(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111011100001111011101110000000001000100000011110100010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(25),
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_text_sel(1),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_Ticker_display~0_combout\,
	dataf => ALT_INV_disp_buf(33),
	combout => \Selector44~0_combout\);

-- Location: FF_X65_Y5_N56
\disp_buf[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector44~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(29));

-- Location: MLABCELL_X65_Y5_N36
\Selector48~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector48~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(21))))) # (\TICKER.shift2~q\ & (text_sel(0) & (((!\Ticker_display~0_combout\ & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(29))))) # 
-- (\TICKER.shift2~q\ & (text_sel(0) & (((!\Ticker_display~0_combout\ & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1101000111000000000111010000110011000000110000000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(29),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(21),
	combout => \Selector48~0_combout\);

-- Location: FF_X65_Y5_N38
\disp_buf[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector48~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(25));

-- Location: MLABCELL_X65_Y5_N45
\Selector52~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector52~0_combout\ = ( disp_buf(25) & ( disp_buf(17) & ( (!\Ticker_display~0_combout\ & (\TICKER.shift2~q\ & text_sel(0))) ) ) ) # ( !disp_buf(25) & ( disp_buf(17) & ( (!\TICKER.shift2~q\ & (((\shift_dir~q\)))) # (\TICKER.shift2~q\ & 
-- (!\Ticker_display~0_combout\ & ((text_sel(0))))) ) ) ) # ( disp_buf(25) & ( !disp_buf(17) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)))) # (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & ((text_sel(0))))) ) ) ) # ( !disp_buf(25) & ( !disp_buf(17) & ( 
-- (!\TICKER.shift2~q\) # ((!\Ticker_display~0_combout\ & text_sel(0))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011111010110000001100101000110000001110100000000000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Ticker_display~0_combout\,
	datab => \ALT_INV_shift_dir~q\,
	datac => \ALT_INV_TICKER.shift2~q\,
	datad => ALT_INV_text_sel(0),
	datae => ALT_INV_disp_buf(25),
	dataf => ALT_INV_disp_buf(17),
	combout => \Selector52~0_combout\);

-- Location: FF_X65_Y5_N47
\disp_buf[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector52~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(21));

-- Location: MLABCELL_X65_Y5_N48
\Selector56~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector56~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(13))))) # (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\ & ((text_sel(1)) # (text_sel(0))))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(21))))) # 
-- (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\ & ((text_sel(1)) # (text_sel(0))))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1101000111000000110100011100000011110011110000001111001111000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(21),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(13),
	combout => \Selector56~0_combout\);

-- Location: FF_X65_Y5_N50
\disp_buf[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector56~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(17));

-- Location: MLABCELL_X65_Y5_N18
\Selector60~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector60~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(9))))) # (\TICKER.shift2~q\ & ((!text_sel(0)) # (((!text_sel(1)) # (\Ticker_display~0_combout\))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(17))))) # 
-- (\TICKER.shift2~q\ & ((!text_sel(0)) # (((!text_sel(1)) # (\Ticker_display~0_combout\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0011111100111111001111110011111100101110001111110010111000111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(17),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(9),
	combout => \Selector60~0_combout\);

-- Location: MLABCELL_X65_Y5_N3
\disp_buf[13]~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[13]~31_combout\ = ( !\Selector60~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector60~0_combout\,
	combout => \disp_buf[13]~31_combout\);

-- Location: FF_X65_Y5_N5
\disp_buf[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[13]~31_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(13));

-- Location: MLABCELL_X65_Y5_N6
\Selector64~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector64~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(5))))) # (\TICKER.shift2~q\ & (text_sel(0) & (((!\Ticker_display~0_combout\ & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(13))))) # 
-- (\TICKER.shift2~q\ & (text_sel(0) & (((!\Ticker_display~0_combout\ & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1101000111000000110100011100000011000000110000001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(13),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(5),
	combout => \Selector64~0_combout\);

-- Location: FF_X65_Y5_N8
\disp_buf[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector64~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(9));

-- Location: MLABCELL_X65_Y5_N12
\Selector68~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector68~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(1))))) # (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(9))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0010111000111111001011100011111100001100001111110000110000111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(9),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(1),
	combout => \Selector68~0_combout\);

-- Location: MLABCELL_X65_Y4_N42
\disp_buf[5]~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[5]~25_combout\ = !\Selector68~0_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Selector68~0_combout\,
	combout => \disp_buf[5]~25_combout\);

-- Location: FF_X65_Y4_N44
\disp_buf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[5]~25_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(5));

-- Location: LABCELL_X67_Y4_N15
\Selector72~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector72~0_combout\ = ( disp_buf(61) & ( (!disp_buf(5) & \shift_dir~q\) ) ) # ( !disp_buf(61) & ( (!disp_buf(5)) # (!\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101011111010111110101111101000001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(5),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(61),
	combout => \Selector72~0_combout\);

-- Location: FF_X67_Y4_N16
\disp_buf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector72~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(1));

-- Location: LABCELL_X67_Y4_N3
\Selector12~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector12~0_combout\ = ( \disp_buf[57]~DUPLICATE_q\ & ( disp_buf(1) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)))) # (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & ((text_sel(0))))) ) ) ) # ( !\disp_buf[57]~DUPLICATE_q\ & ( disp_buf(1) & ( 
-- (!\Ticker_display~0_combout\ & (\TICKER.shift2~q\ & text_sel(0))) ) ) ) # ( \disp_buf[57]~DUPLICATE_q\ & ( !disp_buf(1) & ( (!\TICKER.shift2~q\) # ((!\Ticker_display~0_combout\ & text_sel(0))) ) ) ) # ( !\disp_buf[57]~DUPLICATE_q\ & ( !disp_buf(1) & ( 
-- (!\TICKER.shift2~q\ & (((\shift_dir~q\)))) # (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & ((text_sel(0))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000111010111100001111101000000000000010101100000011001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Ticker_display~0_combout\,
	datab => \ALT_INV_shift_dir~q\,
	datac => \ALT_INV_TICKER.shift2~q\,
	datad => ALT_INV_text_sel(0),
	datae => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(1),
	combout => \Selector12~0_combout\);

-- Location: FF_X67_Y4_N5
\disp_buf[61]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector12~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(61));

-- Location: LABCELL_X67_Y4_N54
\Selector16~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector16~0_combout\ = ( \shift_dir~q\ & ( disp_buf(61) & ( !\TICKER.shift2~q\ ) ) ) # ( !\shift_dir~q\ & ( disp_buf(61) & ( (!disp_buf(53) & !\TICKER.shift2~q\) ) ) ) # ( !\shift_dir~q\ & ( !disp_buf(61) & ( (!disp_buf(53) & !\TICKER.shift2~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010001000000000000000000010001000100010001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(53),
	datab => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(61),
	combout => \Selector16~0_combout\);

-- Location: FF_X67_Y4_N56
\disp_buf[57]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector16~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(57));

-- Location: FF_X68_Y4_N2
\disp_buf[49]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector24~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[49]~DUPLICATE_q\);

-- Location: LABCELL_X67_Y4_N48
\Selector20~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector20~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!\disp_buf[49]~DUPLICATE_q\))))) # (\TICKER.shift2~q\ & (!text_sel(0) & (text_sel(1) & ((!\Ticker_display~0_combout\))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & 
-- ((((!disp_buf(57)))))) # (\TICKER.shift2~q\ & (!text_sel(0) & (text_sel(1) & ((!\Ticker_display~0_combout\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000000100010111100000010001011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(57),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	combout => \Selector20~0_combout\);

-- Location: FF_X67_Y4_N50
\disp_buf[53]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector20~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(53));

-- Location: LABCELL_X68_Y4_N0
\Selector24~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector24~0_combout\ = ( disp_buf(45) & ( (!\TICKER.shift2~q\ & (\shift_dir~q\ & !disp_buf(53))) ) ) # ( !disp_buf(45) & ( (!\TICKER.shift2~q\ & ((!\shift_dir~q\) # (!disp_buf(53)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010001000101010101000100000100010000000000010001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(53),
	dataf => ALT_INV_disp_buf(45),
	combout => \Selector24~0_combout\);

-- Location: FF_X68_Y4_N1
\disp_buf[49]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector24~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(49));

-- Location: LABCELL_X68_Y4_N39
\Selector28~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector28~0_combout\ = ( disp_buf(49) & ( (!disp_buf(41) & !\shift_dir~q\) ) ) # ( !disp_buf(49) & ( (!disp_buf(41)) # (\shift_dir~q\) ) )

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
	combout => \Selector28~0_combout\);

-- Location: FF_X68_Y4_N40
\disp_buf[45]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector28~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(45));

-- Location: MLABCELL_X65_Y5_N24
\Selector32~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector32~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(37))))) # (\TICKER.shift2~q\ & ((((!text_sel(1)) # (\Ticker_display~0_combout\))) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(45))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(1)) # (\Ticker_display~0_combout\))) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0011111100111111001111110011111100011101001111110001110100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(45),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(37),
	combout => \Selector32~0_combout\);

-- Location: LABCELL_X64_Y5_N24
\disp_buf[41]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[41]~9_combout\ = ( !\Selector32~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector32~0_combout\,
	combout => \disp_buf[41]~9_combout\);

-- Location: FF_X64_Y5_N26
\disp_buf[41]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[41]~9_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(41));

-- Location: FF_X62_Y4_N11
\disp_buf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector66~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(7));

-- Location: LABCELL_X68_Y4_N36
\Selector26~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector26~0_combout\ = ( disp_buf(43) & ( (\shift_dir~q\ & !disp_buf(51)) ) ) # ( !disp_buf(43) & ( (!\shift_dir~q\) # (!disp_buf(51)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110011111100111111001111110000110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(51),
	dataf => ALT_INV_disp_buf(43),
	combout => \Selector26~0_combout\);

-- Location: FF_X68_Y4_N37
\disp_buf[47]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector26~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(47));

-- Location: LABCELL_X66_Y4_N18
\Selector22~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector22~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(47)))))) # (\TICKER.shift2~q\ & ((((!text_sel(1) & !text_sel(0))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(55)))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(1) & !text_sel(0))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111110001000111100001000100000001111111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(1),
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(55),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(47),
	combout => \Selector22~0_combout\);

-- Location: LABCELL_X66_Y4_N57
\disp_buf[51]~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[51]~11_combout\ = ( !\Selector22~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector22~0_combout\,
	combout => \disp_buf[51]~11_combout\);

-- Location: FF_X66_Y4_N59
\disp_buf[51]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[51]~11_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(51));

-- Location: LABCELL_X68_Y4_N3
\Selector18~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector18~0_combout\ = ( disp_buf(59) & ( (!\TICKER.shift2~q\ & (!\shift_dir~q\ & disp_buf(51))) ) ) # ( !disp_buf(59) & ( (!\TICKER.shift2~q\ & ((disp_buf(51)) # (\shift_dir~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010101000101010001010100010101000001000000010000000100000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(51),
	dataf => ALT_INV_disp_buf(59),
	combout => \Selector18~0_combout\);

-- Location: FF_X68_Y4_N4
\disp_buf[55]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector18~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(55));

-- Location: LABCELL_X63_Y4_N39
\Selector14~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector14~0_combout\ = ( disp_buf(63) & ( (!\shift_dir~q\ & !disp_buf(55)) ) ) # ( !disp_buf(63) & ( (!disp_buf(55)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111010111110101111101011111010110100000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(55),
	dataf => ALT_INV_disp_buf(63),
	combout => \Selector14~0_combout\);

-- Location: FF_X63_Y4_N40
\disp_buf[59]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector14~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(59));

-- Location: LABCELL_X63_Y4_N33
\Selector10~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector10~0_combout\ = ( disp_buf(59) & ( (!disp_buf(3) & (!\TICKER.shift2~q\ & \shift_dir~q\)) ) ) # ( !disp_buf(59) & ( (!\TICKER.shift2~q\ & ((!disp_buf(3)) # (!\shift_dir~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110010001000110011001000100000000000100010000000000010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => \ALT_INV_TICKER.shift2~q\,
	datad => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(59),
	combout => \Selector10~0_combout\);

-- Location: FF_X63_Y4_N34
\disp_buf[63]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector10~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(63));

-- Location: LABCELL_X62_Y4_N51
\Selector70~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector70~0_combout\ = ( disp_buf(63) & ( (\shift_dir~q\ & disp_buf(7)) ) ) # ( !disp_buf(63) & ( (!\shift_dir~q\) # (disp_buf(7)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111111001111110011111100111100000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(7),
	dataf => ALT_INV_disp_buf(63),
	combout => \Selector70~0_combout\);

-- Location: FF_X62_Y4_N52
\disp_buf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector70~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(3));

-- Location: LABCELL_X62_Y4_N9
\Selector66~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector66~0_combout\ = ( disp_buf(11) & ( (!\shift_dir~q\ & disp_buf(3)) ) ) # ( !disp_buf(11) & ( (disp_buf(3)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001111111111001100111111111100000000110011000000000011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(3),
	dataf => ALT_INV_disp_buf(11),
	combout => \Selector66~0_combout\);

-- Location: FF_X62_Y4_N10
\disp_buf[7]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector66~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[7]~DUPLICATE_q\);

-- Location: LABCELL_X62_Y4_N42
\Selector62~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector62~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((\disp_buf[7]~DUPLICATE_q\))))) # (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & 
-- ((((disp_buf(15)))))) # (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111100001111000011110000111110001000111111111000100011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(15),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_TICKER.shift2~q\,
	datag => \ALT_INV_disp_buf[7]~DUPLICATE_q\,
	combout => \Selector62~0_combout\);

-- Location: LABCELL_X62_Y4_N48
\disp_buf[11]~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[11]~27_combout\ = ( !\Selector62~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector62~0_combout\,
	combout => \disp_buf[11]~27_combout\);

-- Location: FF_X62_Y4_N50
\disp_buf[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[11]~27_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(11));

-- Location: LABCELL_X62_Y4_N30
\Selector58~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector58~0_combout\ = ( text_sel(0) & ( disp_buf(11) & ( (!\TICKER.shift2~q\ & (disp_buf(19) & (\shift_dir~q\))) # (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\)))) ) ) ) # ( !text_sel(0) & ( disp_buf(11) & ( (disp_buf(19) & (\shift_dir~q\ & 
-- !\TICKER.shift2~q\)) ) ) ) # ( text_sel(0) & ( !disp_buf(11) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)) # (disp_buf(19)))) # (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\)))) ) ) ) # ( !text_sel(0) & ( !disp_buf(11) & ( (!\TICKER.shift2~q\ & 
-- ((!\shift_dir~q\) # (disp_buf(19)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101000011010000110111111101000000010000000100000001111100010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(19),
	datab => \ALT_INV_shift_dir~q\,
	datac => \ALT_INV_TICKER.shift2~q\,
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => ALT_INV_text_sel(0),
	dataf => ALT_INV_disp_buf(11),
	combout => \Selector58~0_combout\);

-- Location: FF_X62_Y4_N32
\disp_buf[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector58~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(15));

-- Location: LABCELL_X62_Y4_N18
\Selector54~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector54~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(15)))))) # (\TICKER.shift2~q\ & (!text_sel(0) & (text_sel(1) & ((!\Ticker_display~0_combout\))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(23)))))) # 
-- (\TICKER.shift2~q\ & (!text_sel(0) & (text_sel(1) & ((!\Ticker_display~0_combout\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111100001111111100001111000000100010000000000010001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(23),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_TICKER.shift2~q\,
	datag => ALT_INV_disp_buf(15),
	combout => \Selector54~0_combout\);

-- Location: FF_X62_Y4_N20
\disp_buf[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector54~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(19));

-- Location: LABCELL_X62_Y4_N12
\Selector50~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector50~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(19)))))) # (\TICKER.shift2~q\ & (((!text_sel(1)) # ((\Ticker_display~0_combout\))) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(27)))))) # 
-- (\TICKER.shift2~q\ & (((!text_sel(1)) # ((\Ticker_display~0_combout\))) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111100001111111100001111000011011101111111111101110111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(27),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_TICKER.shift2~q\,
	datag => ALT_INV_disp_buf(19),
	combout => \Selector50~0_combout\);

-- Location: LABCELL_X62_Y4_N39
\disp_buf[23]~34\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[23]~34_combout\ = ( !\Selector50~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector50~0_combout\,
	combout => \disp_buf[23]~34_combout\);

-- Location: FF_X62_Y4_N41
\disp_buf[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[23]~34_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(23));

-- Location: LABCELL_X62_Y4_N54
\Selector46~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector46~0_combout\ = ( disp_buf(31) & ( disp_buf(23) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)))) # (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & (text_sel(0)))) ) ) ) # ( !disp_buf(31) & ( disp_buf(23) & ( (!\TICKER.shift2~q\) # 
-- ((!\Ticker_display~0_combout\ & text_sel(0))) ) ) ) # ( disp_buf(31) & ( !disp_buf(23) & ( (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & text_sel(0))) ) ) ) # ( !disp_buf(31) & ( !disp_buf(23) & ( (!\TICKER.shift2~q\ & (((\shift_dir~q\)))) # 
-- (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & (text_sel(0)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010010101110000001000000010010101110101011101010111000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_Ticker_display~0_combout\,
	datac => ALT_INV_text_sel(0),
	datad => \ALT_INV_shift_dir~q\,
	datae => ALT_INV_disp_buf(31),
	dataf => ALT_INV_disp_buf(23),
	combout => \Selector46~0_combout\);

-- Location: FF_X62_Y4_N56
\disp_buf[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector46~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(27));

-- Location: LABCELL_X62_Y4_N0
\Selector42~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector42~0_combout\ = ( disp_buf(35) & ( (!\shift_dir~q\ & !disp_buf(27)) ) ) # ( !disp_buf(35) & ( (!disp_buf(27)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111001111110011111100111111001111000000110000001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(27),
	dataf => ALT_INV_disp_buf(35),
	combout => \Selector42~0_combout\);

-- Location: FF_X62_Y4_N2
\disp_buf[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector42~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(31));

-- Location: LABCELL_X62_Y4_N24
\Selector38~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector38~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(31)))))) # (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(39)))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111100001111111100001111000010001000111111111000100011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(39),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_TICKER.shift2~q\,
	datag => ALT_INV_disp_buf(31),
	combout => \Selector38~0_combout\);

-- Location: LABCELL_X62_Y4_N3
\disp_buf[35]~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[35]~23_combout\ = ( !\Selector38~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector38~0_combout\,
	combout => \disp_buf[35]~23_combout\);

-- Location: FF_X62_Y4_N5
\disp_buf[35]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[35]~23_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(35));

-- Location: LABCELL_X66_Y4_N30
\Selector34~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector34~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(35)))))) # (\TICKER.shift2~q\ & ((((!text_sel(1) & !text_sel(0))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(43)))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(1) & !text_sel(0))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000010001000111100001000100011110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(1),
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(43),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(35),
	combout => \Selector34~0_combout\);

-- Location: LABCELL_X62_Y4_N6
\disp_buf[39]~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[39]~20_combout\ = ( !\Selector34~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector34~0_combout\,
	combout => \disp_buf[39]~20_combout\);

-- Location: FF_X62_Y4_N8
\disp_buf[39]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[39]~20_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(39));

-- Location: LABCELL_X68_Y4_N18
\Selector30~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector30~0_combout\ = ( disp_buf(47) & ( (!\shift_dir~q\ & (!\TICKER.shift2~q\ & disp_buf(39))) ) ) # ( !disp_buf(47) & ( (!\TICKER.shift2~q\ & ((disp_buf(39)) # (\shift_dir~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000011110000001100001111000000000000110000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => \ALT_INV_TICKER.shift2~q\,
	datad => ALT_INV_disp_buf(39),
	dataf => ALT_INV_disp_buf(47),
	combout => \Selector30~0_combout\);

-- Location: FF_X68_Y4_N19
\disp_buf[43]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector30~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(43));

-- Location: LABCELL_X63_Y6_N15
\displ_text~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \displ_text~0_combout\ = ( text_sel(0) & ( \Ticker_display~0_combout\ ) ) # ( !text_sel(0) & ( \Ticker_display~0_combout\ ) ) # ( text_sel(0) & ( !\Ticker_display~0_combout\ & ( text_sel(1) ) ) ) # ( !text_sel(0) & ( !\Ticker_display~0_combout\ & ( 
-- !text_sel(1) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000000011110000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_text_sel(1),
	datae => ALT_INV_text_sel(0),
	dataf => \ALT_INV_Ticker_display~0_combout\,
	combout => \displ_text~0_combout\);

-- Location: LABCELL_X63_Y6_N6
\disp_buf[28]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[28]~1_combout\ = ( \disp_buf[28]~1_combout\ & ( \Ticker_display~0_combout\ & ( !\displ_text~0_combout\ ) ) ) # ( !\disp_buf[28]~1_combout\ & ( \Ticker_display~0_combout\ & ( !\displ_text~0_combout\ ) ) ) # ( \disp_buf[28]~1_combout\ & ( 
-- !\Ticker_display~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_displ_text~0_combout\,
	datae => \ALT_INV_disp_buf[28]~1_combout\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	combout => \disp_buf[28]~1_combout\);

-- Location: LABCELL_X63_Y4_N54
\Selector37~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector37~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(32)))))) # (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(40)))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111110001000000011111000100000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(40),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(32),
	combout => \Selector37~0_combout\);

-- Location: LABCELL_X63_Y4_N36
\disp_buf[36]~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[36]~21_combout\ = !\Selector37~0_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Selector37~0_combout\,
	combout => \disp_buf[36]~21_combout\);

-- Location: FF_X63_Y4_N38
\disp_buf[36]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[36]~21_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(36));

-- Location: LABCELL_X63_Y6_N30
\Selector41~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector41~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((\disp_buf[28]~2_combout\)))) # (\TICKER.shift2~q\ & (!text_sel(0) & (((text_sel(1) & !\Ticker_display~0_combout\))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & 
-- (((!disp_buf(36))))) # (\TICKER.shift2~q\ & (!text_sel(0) & (((text_sel(1) & !\Ticker_display~0_combout\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000110000101110110000001110001000001100000011001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(36),
	datad => ALT_INV_text_sel(1),
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => \ALT_INV_disp_buf[28]~2_combout\,
	combout => \Selector41~0_combout\);

-- Location: FF_X63_Y6_N32
\disp_buf[32]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector41~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(32));

-- Location: LABCELL_X63_Y6_N18
\Selector45~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector45~0_combout\ = ( disp_buf(32) & ( (!disp_buf(24)) # (\shift_dir~q\) ) ) # ( !disp_buf(32) & ( (!\shift_dir~q\ & !disp_buf(24)) ) )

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
	combout => \Selector45~0_combout\);

-- Location: LABCELL_X63_Y6_N24
\disp_buf[28]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[28]~3_combout\ = ( \Selector45~0_combout\ & ( !\disp_buf[28]~1_combout\ $ (((\displ_text~0_combout\ & \TICKER.shift2~q\))) ) ) # ( !\Selector45~0_combout\ & ( !\disp_buf[28]~1_combout\ $ (((!\TICKER.shift2~q\) # (\displ_text~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010110011001010101011001100110101010100110011010101010011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[28]~1_combout\,
	datab => \ALT_INV_displ_text~0_combout\,
	datad => \ALT_INV_TICKER.shift2~q\,
	dataf => \ALT_INV_Selector45~0_combout\,
	combout => \disp_buf[28]~3_combout\);

-- Location: FF_X63_Y6_N26
\disp_buf[28]~_emulated\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[28]~3_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[28]~_emulated_q\);

-- Location: LABCELL_X63_Y6_N27
\disp_buf[28]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[28]~2_combout\ = ( \disp_buf[28]~_emulated_q\ & ( (!\Ticker_display~0_combout\ & (!\disp_buf[28]~1_combout\)) # (\Ticker_display~0_combout\ & ((!\displ_text~0_combout\))) ) ) # ( !\disp_buf[28]~_emulated_q\ & ( (!\Ticker_display~0_combout\ & 
-- (\disp_buf[28]~1_combout\)) # (\Ticker_display~0_combout\ & ((!\displ_text~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101110001011100010111000101110010101100101011001010110010101100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[28]~1_combout\,
	datab => \ALT_INV_displ_text~0_combout\,
	datac => \ALT_INV_Ticker_display~0_combout\,
	dataf => \ALT_INV_disp_buf[28]~_emulated_q\,
	combout => \disp_buf[28]~2_combout\);

-- Location: LABCELL_X63_Y6_N48
\Selector49~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector49~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(20))))) # (\TICKER.shift2~q\ & ((!text_sel(0)) # (((!text_sel(1)) # (\Ticker_display~0_combout\))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & 
-- (((\disp_buf[28]~2_combout\)))) # (\TICKER.shift2~q\ & ((!text_sel(0)) # (((!text_sel(1)) # (\Ticker_display~0_combout\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0011111100101110001111110010111000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => \ALT_INV_disp_buf[28]~2_combout\,
	datad => ALT_INV_text_sel(1),
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(20),
	combout => \Selector49~0_combout\);

-- Location: LABCELL_X63_Y6_N21
\disp_buf[24]~36\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[24]~36_combout\ = ( !\Selector49~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector49~0_combout\,
	combout => \disp_buf[24]~36_combout\);

-- Location: FF_X63_Y6_N23
\disp_buf[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[24]~36_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(24));

-- Location: LABCELL_X63_Y6_N0
\Selector53~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector53~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(16))))) # (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\ & ((text_sel(1)) # (text_sel(0))))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(24))))) # 
-- (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\ & ((text_sel(1)) # (text_sel(0))))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1101000111110011110100011111001111000000110000001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(24),
	datad => ALT_INV_text_sel(1),
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(16),
	combout => \Selector53~0_combout\);

-- Location: FF_X63_Y6_N2
\disp_buf[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector53~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(20));

-- Location: LABCELL_X63_Y6_N54
\Selector57~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector57~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(12))))) # (\TICKER.shift2~q\ & ((((!text_sel(1)) # (\Ticker_display~0_combout\))) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(20))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(1)) # (\Ticker_display~0_combout\))) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111001111010001001111110001110111110011111100110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(20),
	datad => ALT_INV_text_sel(1),
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(12),
	combout => \Selector57~0_combout\);

-- Location: LABCELL_X64_Y5_N30
\disp_buf[16]~38\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[16]~38_combout\ = ( !\Selector57~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_Selector57~0_combout\,
	combout => \disp_buf[16]~38_combout\);

-- Location: FF_X64_Y5_N32
\disp_buf[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[16]~38_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(16));

-- Location: LABCELL_X67_Y4_N18
\Selector61~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector61~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(8)))))) # (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(16)))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000010001000111100001000100011110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(16),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(8),
	combout => \Selector61~0_combout\);

-- Location: LABCELL_X67_Y4_N9
\disp_buf[12]~32\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[12]~32_combout\ = ( !\Selector61~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector61~0_combout\,
	combout => \disp_buf[12]~32_combout\);

-- Location: FF_X67_Y4_N11
\disp_buf[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[12]~32_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(12));

-- Location: LABCELL_X67_Y4_N24
\Selector65~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector65~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(4)))))) # (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(12)))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000010001000111100001000100011110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(12),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(4),
	combout => \Selector65~0_combout\);

-- Location: LABCELL_X66_Y4_N39
\disp_buf[8]~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[8]~28_combout\ = ( !\Selector65~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector65~0_combout\,
	combout => \disp_buf[8]~28_combout\);

-- Location: FF_X66_Y4_N41
\disp_buf[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[8]~28_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(8));

-- Location: LABCELL_X63_Y4_N24
\Selector69~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector69~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(0)))))) # (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(8)))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(0) & !text_sel(1))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111110001000111100001000100000001111111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(8),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(0),
	combout => \Selector69~0_combout\);

-- Location: LABCELL_X63_Y4_N6
\disp_buf[4]~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[4]~26_combout\ = ( !\Selector69~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector69~0_combout\,
	combout => \disp_buf[4]~26_combout\);

-- Location: FF_X63_Y4_N8
\disp_buf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[4]~26_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(4));

-- Location: LABCELL_X63_Y4_N9
\Selector73~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector73~0_combout\ = ( disp_buf(60) & ( (\shift_dir~q\ & !disp_buf(4)) ) ) # ( !disp_buf(60) & ( (!\shift_dir~q\) # (!disp_buf(4)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101011111010111110101111101001010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(4),
	dataf => ALT_INV_disp_buf(60),
	combout => \Selector73~0_combout\);

-- Location: FF_X63_Y4_N10
\disp_buf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector73~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(0));

-- Location: LABCELL_X63_Y4_N48
\Selector13~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector13~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(56)))))) # (\TICKER.shift2~q\ & (((!text_sel(1)) # ((\Ticker_display~0_combout\))) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(0)))))) # 
-- (\TICKER.shift2~q\ & (((!text_sel(1)) # ((\Ticker_display~0_combout\))) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111111011101000011111101110100001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(0),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(56),
	combout => \Selector13~0_combout\);

-- Location: LABCELL_X63_Y4_N30
\disp_buf[60]~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[60]~18_combout\ = ( !\Selector13~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector13~0_combout\,
	combout => \disp_buf[60]~18_combout\);

-- Location: FF_X63_Y4_N32
\disp_buf[60]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[60]~18_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(60));

-- Location: LABCELL_X63_Y4_N18
\Selector17~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector17~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(52)))))) # (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\ & ((text_sel(1)) # (text_sel(0))))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(60)))))) # 
-- (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\ & ((text_sel(1)) # (text_sel(0))))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000001110111111100000111011111110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(60),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(52),
	combout => \Selector17~0_combout\);

-- Location: FF_X63_Y4_N20
\disp_buf[56]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector17~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(56));

-- Location: LABCELL_X63_Y4_N0
\Selector21~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector21~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(48)))))) # (\TICKER.shift2~q\ & (((!text_sel(1)) # ((\Ticker_display~0_combout\))) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(56)))))) # 
-- (\TICKER.shift2~q\ & (((!text_sel(1)) # ((\Ticker_display~0_combout\))) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111111011101000011111101110100001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(56),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(48),
	combout => \Selector21~0_combout\);

-- Location: LABCELL_X62_Y4_N36
\disp_buf[52]~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[52]~14_combout\ = ( !\Selector21~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector21~0_combout\,
	combout => \disp_buf[52]~14_combout\);

-- Location: FF_X62_Y4_N38
\disp_buf[52]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[52]~14_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(52));

-- Location: LABCELL_X62_Y4_N57
\Selector25~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector25~0_combout\ = ( disp_buf(52) & ( disp_buf(44) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)))) # (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & ((text_sel(0))))) ) ) ) # ( !disp_buf(52) & ( disp_buf(44) & ( (!\TICKER.shift2~q\) # 
-- ((!\Ticker_display~0_combout\ & text_sel(0))) ) ) ) # ( disp_buf(52) & ( !disp_buf(44) & ( (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & text_sel(0))) ) ) ) # ( !disp_buf(52) & ( !disp_buf(44) & ( (!\TICKER.shift2~q\ & (((\shift_dir~q\)))) # 
-- (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & ((text_sel(0))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101001001110000000000100010010101010111011101010000011100100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_TICKER.shift2~q\,
	datab => \ALT_INV_Ticker_display~0_combout\,
	datac => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_text_sel(0),
	datae => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(44),
	combout => \Selector25~0_combout\);

-- Location: FF_X62_Y4_N59
\disp_buf[48]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector25~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(48));

-- Location: LABCELL_X63_Y4_N12
\Selector29~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector29~0_combout\ = ( text_sel(0) & ( disp_buf(40) & ( (!\TICKER.shift2~q\ & ((!\shift_dir~q\) # ((disp_buf(48))))) # (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\)))) ) ) ) # ( !text_sel(0) & ( disp_buf(40) & ( (!\TICKER.shift2~q\ & 
-- ((!\shift_dir~q\) # (disp_buf(48)))) ) ) ) # ( text_sel(0) & ( !disp_buf(40) & ( (!\TICKER.shift2~q\ & (\shift_dir~q\ & (disp_buf(48)))) # (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\)))) ) ) ) # ( !text_sel(0) & ( !disp_buf(40) & ( (\shift_dir~q\ 
-- & (!\TICKER.shift2~q\ & disp_buf(48))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000100001101110000010010001100100011001011111110001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(48),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => ALT_INV_text_sel(0),
	dataf => ALT_INV_disp_buf(40),
	combout => \Selector29~0_combout\);

-- Location: FF_X63_Y4_N14
\disp_buf[44]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector29~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(44));

-- Location: LABCELL_X63_Y4_N42
\Selector33~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector33~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(36)))))) # (\TICKER.shift2~q\ & (!text_sel(0) & (text_sel(1) & ((!\Ticker_display~0_combout\))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(44)))))) # 
-- (\TICKER.shift2~q\ & (!text_sel(0) & (text_sel(1) & ((!\Ticker_display~0_combout\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000000100010000011110010001011110000000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(44),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(36),
	combout => \Selector33~0_combout\);

-- Location: FF_X63_Y4_N44
\disp_buf[40]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector33~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(40));

-- Location: LABCELL_X66_Y4_N24
\Selector35~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector35~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(34)))))) # (\TICKER.shift2~q\ & ((!text_sel(1)) # (((\Ticker_display~0_combout\)) # (text_sel(0))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(42)))))) # 
-- (\TICKER.shift2~q\ & ((!text_sel(1)) # (((\Ticker_display~0_combout\)) # (text_sel(0))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111100001111111100001111000010111011111111111011101111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(1),
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(42),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_TICKER.shift2~q\,
	datag => ALT_INV_disp_buf(34),
	combout => \Selector35~0_combout\);

-- Location: LABCELL_X66_Y4_N0
\disp_buf[38]~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[38]~22_combout\ = ( !\Selector35~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector35~0_combout\,
	combout => \disp_buf[38]~22_combout\);

-- Location: FF_X66_Y4_N2
\disp_buf[38]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[38]~22_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(38));

-- Location: MLABCELL_X65_Y4_N24
\Selector39~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector39~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(30))))) # (\TICKER.shift2~q\ & (!text_sel(0) & (((!\Ticker_display~0_combout\ & text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(38))))) # 
-- (\TICKER.shift2~q\ & (!text_sel(0) & (((!\Ticker_display~0_combout\ & text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000110000001100110000001100000000101110000011001110001011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(38),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(30),
	combout => \Selector39~0_combout\);

-- Location: FF_X65_Y4_N26
\disp_buf[34]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector39~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(34));

-- Location: MLABCELL_X65_Y4_N54
\Selector43~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector43~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((!disp_buf(26))))) # (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\ & ((text_sel(1)) # (text_sel(0))))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((disp_buf(34))))) # 
-- (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\ & ((text_sel(1)) # (text_sel(0))))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1101000111000000000111010000110011110011110000000011111100001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(34),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(26),
	combout => \Selector43~0_combout\);

-- Location: FF_X65_Y4_N56
\disp_buf[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector43~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(30));

-- Location: MLABCELL_X65_Y4_N18
\Selector47~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector47~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(22)))))) # (\TICKER.shift2~q\ & ((((!text_sel(1))) # (\Ticker_display~0_combout\)) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(30)))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(1))) # (\Ticker_display~0_combout\)) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000011111111000011111111111111110000011101110000111101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_Ticker_display~0_combout\,
	datac => ALT_INV_disp_buf(30),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(22),
	combout => \Selector47~0_combout\);

-- Location: MLABCELL_X65_Y4_N45
\disp_buf[26]~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[26]~30_combout\ = ( !\Selector47~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector47~0_combout\,
	combout => \disp_buf[26]~30_combout\);

-- Location: FF_X65_Y4_N47
\disp_buf[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[26]~30_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(26));

-- Location: MLABCELL_X65_Y4_N6
\Selector51~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector51~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(18)))))) # (\TICKER.shift2~q\ & (((!text_sel(0) & ((!text_sel(1))))) # (\Ticker_display~0_combout\))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(26)))))) 
-- # (\TICKER.shift2~q\ & (((!text_sel(0) & ((!text_sel(1))))) # (\Ticker_display~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000010111011111100001011101111110000001100111111000000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_Ticker_display~0_combout\,
	datac => ALT_INV_disp_buf(26),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(18),
	combout => \Selector51~0_combout\);

-- Location: MLABCELL_X65_Y4_N30
\disp_buf[22]~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[22]~37_combout\ = ( !\Selector51~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector51~0_combout\,
	combout => \disp_buf[22]~37_combout\);

-- Location: FF_X65_Y4_N32
\disp_buf[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[22]~37_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(22));

-- Location: MLABCELL_X65_Y4_N12
\Selector55~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector55~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(14)))))) # (\TICKER.shift2~q\ & ((!text_sel(0) $ (((text_sel(1))))) # (\Ticker_display~0_combout\))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(22)))))) # 
-- (\TICKER.shift2~q\ & ((!text_sel(0) $ (((text_sel(1))))) # (\Ticker_display~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000010111011111100001011101111110000011101111111000001110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_Ticker_display~0_combout\,
	datac => ALT_INV_disp_buf(22),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(14),
	combout => \Selector55~0_combout\);

-- Location: MLABCELL_X65_Y4_N0
\disp_buf[18]~39\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[18]~39_combout\ = ( !\Selector55~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector55~0_combout\,
	combout => \disp_buf[18]~39_combout\);

-- Location: FF_X65_Y4_N2
\disp_buf[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[18]~39_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(18));

-- Location: MLABCELL_X65_Y4_N36
\Selector59~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector59~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(10)))))) # (\TICKER.shift2~q\ & ((!text_sel(0)) # (((text_sel(1))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(18)))))) # 
-- (\TICKER.shift2~q\ & ((!text_sel(0)) # (((text_sel(1))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111110111011111100001011101100001111111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_Ticker_display~0_combout\,
	datac => ALT_INV_disp_buf(18),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(10),
	combout => \Selector59~0_combout\);

-- Location: MLABCELL_X65_Y4_N3
\disp_buf[14]~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[14]~33_combout\ = !\Selector59~0_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Selector59~0_combout\,
	combout => \disp_buf[14]~33_combout\);

-- Location: FF_X65_Y4_N5
\disp_buf[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[14]~33_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(14));

-- Location: FF_X67_Y4_N40
\disp_buf[6]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector67~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[6]~DUPLICATE_q\);

-- Location: MLABCELL_X65_Y4_N48
\Selector63~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector63~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & (((\disp_buf[6]~DUPLICATE_q\)))) # (\TICKER.shift2~q\ & (text_sel(0) & (((!\Ticker_display~0_combout\ & !text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & 
-- (((!disp_buf(14))))) # (\TICKER.shift2~q\ & (text_sel(0) & (((!\Ticker_display~0_combout\ & !text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0001110100001100110100011100000000001100000011001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => \ALT_INV_TICKER.shift2~q\,
	datac => ALT_INV_disp_buf(14),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => \ALT_INV_disp_buf[6]~DUPLICATE_q\,
	combout => \Selector63~0_combout\);

-- Location: FF_X65_Y4_N50
\disp_buf[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector63~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(10));

-- Location: LABCELL_X67_Y4_N39
\Selector67~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector67~0_combout\ = ( disp_buf(2) & ( (!\shift_dir~q\) # (disp_buf(10)) ) ) # ( !disp_buf(2) & ( (disp_buf(10) & \shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010111110101111101011111010111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(10),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(2),
	combout => \Selector67~0_combout\);

-- Location: FF_X67_Y4_N41
\disp_buf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector67~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(6));

-- Location: LABCELL_X67_Y4_N42
\Selector71~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector71~0_combout\ = ( disp_buf(62) & ( (\shift_dir~q\ & disp_buf(6)) ) ) # ( !disp_buf(62) & ( (!\shift_dir~q\) # (disp_buf(6)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011111111110011001111111100000000001100110000000000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(6),
	dataf => ALT_INV_disp_buf(62),
	combout => \Selector71~0_combout\);

-- Location: FF_X67_Y4_N43
\disp_buf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector71~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(2));

-- Location: LABCELL_X67_Y4_N30
\Selector11~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector11~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(58)))))) # (\TICKER.shift2~q\ & (((!text_sel(1)) # ((\Ticker_display~0_combout\))) # (text_sel(0)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(2)))))) # 
-- (\TICKER.shift2~q\ & (((!text_sel(1)) # ((\Ticker_display~0_combout\))) # (text_sel(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111111011101000011111101110100001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(0),
	datab => ALT_INV_text_sel(1),
	datac => ALT_INV_disp_buf(2),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(58),
	combout => \Selector11~0_combout\);

-- Location: LABCELL_X67_Y4_N36
\disp_buf[62]~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[62]~19_combout\ = ( !\Selector11~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector11~0_combout\,
	combout => \disp_buf[62]~19_combout\);

-- Location: FF_X67_Y4_N38
\disp_buf[62]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[62]~19_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(62));

-- Location: LABCELL_X67_Y4_N0
\Selector15~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector15~0_combout\ = ( disp_buf(54) & ( disp_buf(62) & ( (!\TICKER.shift2~q\ & (((!\shift_dir~q\)))) # (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & ((text_sel(0))))) ) ) ) # ( !disp_buf(54) & ( disp_buf(62) & ( (!\Ticker_display~0_combout\ & 
-- (text_sel(0) & \TICKER.shift2~q\)) ) ) ) # ( disp_buf(54) & ( !disp_buf(62) & ( (!\TICKER.shift2~q\) # ((!\Ticker_display~0_combout\ & text_sel(0))) ) ) ) # ( !disp_buf(54) & ( !disp_buf(62) & ( (!\TICKER.shift2~q\ & (((\shift_dir~q\)))) # 
-- (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & ((text_sel(0))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100001010111111110000101000000000000010101100110000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Ticker_display~0_combout\,
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_text_sel(0),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => ALT_INV_disp_buf(54),
	dataf => ALT_INV_disp_buf(62),
	combout => \Selector15~0_combout\);

-- Location: FF_X67_Y4_N2
\disp_buf[58]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector15~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(58));

-- Location: LABCELL_X68_Y4_N21
\Selector19~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector19~0_combout\ = (!\shift_dir~q\ & (disp_buf(50))) # (\shift_dir~q\ & ((disp_buf(58))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000111111000011000011111100001100001111110000110000111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(50),
	datad => ALT_INV_disp_buf(58),
	combout => \Selector19~0_combout\);

-- Location: FF_X68_Y4_N22
\disp_buf[54]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector19~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	sclr => \TICKER.shift2~q\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(54));

-- Location: LABCELL_X66_Y4_N48
\Selector23~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector23~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(46)))))) # (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\ & ((text_sel(0)) # (text_sel(1))))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(54)))))) # 
-- (\TICKER.shift2~q\ & (((!\Ticker_display~0_combout\ & ((text_sel(0)) # (text_sel(1))))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111100001111000011110000111101110111000000000111011100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(1),
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(54),
	datad => \ALT_INV_Ticker_display~0_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_TICKER.shift2~q\,
	datag => ALT_INV_disp_buf(46),
	combout => \Selector23~0_combout\);

-- Location: FF_X66_Y4_N50
\disp_buf[50]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector23~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(50));

-- Location: LABCELL_X66_Y4_N12
\Selector27~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector27~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(42)))))) # (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & (!text_sel(0) & ((text_sel(1)))))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(50)))))) # 
-- (\TICKER.shift2~q\ & (!\Ticker_display~0_combout\ & (!text_sel(0) & ((text_sel(1)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000000000000000011110000000011110000100010000000111110001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Ticker_display~0_combout\,
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(50),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_text_sel(1),
	datag => ALT_INV_disp_buf(42),
	combout => \Selector27~0_combout\);

-- Location: FF_X66_Y4_N14
\disp_buf[46]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector27~0_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(46));

-- Location: LABCELL_X66_Y4_N42
\Selector31~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector31~0_combout\ = ( !\shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((!disp_buf(38)))))) # (\TICKER.shift2~q\ & ((((!text_sel(1) & !text_sel(0))) # (\Ticker_display~0_combout\)))) ) ) # ( \shift_dir~q\ & ( (!\TICKER.shift2~q\ & ((((disp_buf(46)))))) # 
-- (\TICKER.shift2~q\ & ((((!text_sel(1) & !text_sel(0))) # (\Ticker_display~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "1111000010001000000011111000100011110000111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_text_sel(1),
	datab => ALT_INV_text_sel(0),
	datac => ALT_INV_disp_buf(46),
	datad => \ALT_INV_TICKER.shift2~q\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_Ticker_display~0_combout\,
	datag => ALT_INV_disp_buf(38),
	combout => \Selector31~0_combout\);

-- Location: LABCELL_X66_Y4_N3
\disp_buf[42]~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[42]~10_combout\ = ( !\Selector31~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector31~0_combout\,
	combout => \disp_buf[42]~10_combout\);

-- Location: FF_X66_Y4_N5
\disp_buf[42]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[42]~10_combout\,
	clrn => \ALT_INV_Ticker_display~0_combout\,
	ena => \disp_buf[63]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(42));

-- Location: LABCELL_X61_Y1_N51
\display0|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~0_combout\ = ( disp_buf(42) & ( (!disp_buf(41) & ((disp_buf(40)))) # (disp_buf(41) & ((!disp_buf(40)) # (disp_buf(43)))) ) ) # ( !disp_buf(42) & ( !disp_buf(43) $ (((!disp_buf(41)) # (!disp_buf(40)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011011000110110010110110101101100110110001101100101101101011011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(41),
	datab => ALT_INV_disp_buf(43),
	datac => ALT_INV_disp_buf(40),
	datae => ALT_INV_disp_buf(42),
	combout => \display0|aout[0]~0_combout\);

-- Location: LABCELL_X61_Y1_N54
\display0|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[1]~1_combout\ = ( disp_buf(42) & ( disp_buf(43) & ( (disp_buf(41)) # (disp_buf(40)) ) ) ) # ( !disp_buf(42) & ( disp_buf(43) ) ) # ( disp_buf(42) & ( !disp_buf(43) & ( !disp_buf(40) $ (!disp_buf(41)) ) ) ) # ( !disp_buf(42) & ( 
-- !disp_buf(43) & ( (!disp_buf(40)) # (!disp_buf(41)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110011111100001111000011110011111111111111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(40),
	datac => ALT_INV_disp_buf(41),
	datae => ALT_INV_disp_buf(42),
	dataf => ALT_INV_disp_buf(43),
	combout => \display0|aout[1]~1_combout\);

-- Location: LABCELL_X61_Y1_N27
\display0|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~2_combout\ = ( disp_buf(42) & ( (disp_buf(43) & ((!disp_buf(40)) # (disp_buf(41)))) ) ) # ( !disp_buf(42) & ( (!disp_buf(41) & ((!disp_buf(43)) # (!disp_buf(40)))) # (disp_buf(41) & (!disp_buf(43) & !disp_buf(40))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110100011101000001100010011000111101000111010000011000100110001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(41),
	datab => ALT_INV_disp_buf(43),
	datac => ALT_INV_disp_buf(40),
	datae => ALT_INV_disp_buf(42),
	combout => \display0|aout[2]~2_combout\);

-- Location: LABCELL_X61_Y1_N42
\display0|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~3_combout\ = ( disp_buf(42) & ( disp_buf(43) & ( (disp_buf(40) & disp_buf(41)) ) ) ) # ( !disp_buf(42) & ( disp_buf(43) & ( (!disp_buf(40)) # (disp_buf(41)) ) ) ) # ( disp_buf(42) & ( !disp_buf(43) & ( disp_buf(40) ) ) ) # ( 
-- !disp_buf(42) & ( !disp_buf(43) & ( (!disp_buf(40)) # (disp_buf(41)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111111001111001100110011001111001111110011110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(40),
	datac => ALT_INV_disp_buf(41),
	datae => ALT_INV_disp_buf(42),
	dataf => ALT_INV_disp_buf(43),
	combout => \display0|aout[3]~3_combout\);

-- Location: LABCELL_X61_Y1_N12
\display0|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~4_combout\ = ( disp_buf(42) & ( disp_buf(43) & ( (!disp_buf(40) & disp_buf(41)) ) ) ) # ( !disp_buf(42) & ( disp_buf(43) & ( disp_buf(40) ) ) ) # ( disp_buf(42) & ( !disp_buf(43) & ( (disp_buf(40) & disp_buf(41)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000110000001100110011001100110000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(40),
	datac => ALT_INV_disp_buf(41),
	datae => ALT_INV_disp_buf(42),
	dataf => ALT_INV_disp_buf(43),
	combout => \display0|aout[4]~4_combout\);

-- Location: LABCELL_X61_Y1_N33
\display0|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~5_combout\ = ( disp_buf(42) & ( (disp_buf(43) & (!disp_buf(41) $ (!disp_buf(40)))) ) ) # ( !disp_buf(42) & ( (!disp_buf(41) & (disp_buf(43) & disp_buf(40))) # (disp_buf(41) & (!disp_buf(43) $ (!disp_buf(40)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001011000010110000100100001001000010110000101100001001000010010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(41),
	datab => ALT_INV_disp_buf(43),
	datac => ALT_INV_disp_buf(40),
	datae => ALT_INV_disp_buf(42),
	combout => \display0|aout[5]~5_combout\);

-- Location: LABCELL_X61_Y1_N36
\display0|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~6_combout\ = ( disp_buf(42) & ( disp_buf(43) & ( (!disp_buf(40) & disp_buf(41)) ) ) ) # ( !disp_buf(42) & ( disp_buf(43) & ( !disp_buf(41) ) ) ) # ( !disp_buf(42) & ( !disp_buf(43) & ( (!disp_buf(40) & disp_buf(41)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000000000000000011110000111100000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(40),
	datac => ALT_INV_disp_buf(41),
	datae => ALT_INV_disp_buf(42),
	dataf => ALT_INV_disp_buf(43),
	combout => \display0|aout[6]~6_combout\);

-- Location: LABCELL_X63_Y2_N48
\display1|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~0_combout\ = ( disp_buf(44) & ( disp_buf(47) & ( !disp_buf(46) $ (!disp_buf(45)) ) ) ) # ( !disp_buf(44) & ( disp_buf(47) & ( (!disp_buf(46) & !disp_buf(45)) ) ) ) # ( disp_buf(44) & ( !disp_buf(47) & ( (!disp_buf(46)) # (disp_buf(45)) ) 
-- ) ) # ( !disp_buf(44) & ( !disp_buf(47) & ( (!disp_buf(45)) # (disp_buf(46)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111001111110011110011111100111111000000110000000011110000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(46),
	datac => ALT_INV_disp_buf(45),
	datae => ALT_INV_disp_buf(44),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[0]~0_combout\);

-- Location: LABCELL_X63_Y2_N9
\display1|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~1_combout\ = ( disp_buf(47) & ( (!disp_buf(45) & ((!disp_buf(44)))) # (disp_buf(45) & ((disp_buf(44)) # (disp_buf(46)))) ) ) # ( !disp_buf(47) & ( (!disp_buf(45)) # ((disp_buf(44)) # (disp_buf(46))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111111111111101011111111111110101111010101011010111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(45),
	datac => ALT_INV_disp_buf(46),
	datad => ALT_INV_disp_buf(44),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[1]~1_combout\);

-- Location: LABCELL_X63_Y2_N27
\display1|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~2_combout\ = ( disp_buf(47) & ( (disp_buf(46) & ((!disp_buf(44)) # (disp_buf(45)))) ) ) # ( !disp_buf(47) & ( (!disp_buf(45) & (!disp_buf(46))) # (disp_buf(45) & ((!disp_buf(44)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111010110100000111101011010000000001111000001010000111100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(45),
	datac => ALT_INV_disp_buf(46),
	datad => ALT_INV_disp_buf(44),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[2]~2_combout\);

-- Location: LABCELL_X63_Y2_N42
\display1|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[3]~3_combout\ = ( disp_buf(44) & ( disp_buf(47) & ( (!disp_buf(46)) # (!disp_buf(45)) ) ) ) # ( !disp_buf(44) & ( disp_buf(47) & ( disp_buf(46) ) ) ) # ( disp_buf(44) & ( !disp_buf(47) & ( !disp_buf(45) ) ) ) # ( !disp_buf(44) & ( 
-- !disp_buf(47) & ( disp_buf(46) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011111100001111000000110011001100111111110011111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(46),
	datac => ALT_INV_disp_buf(45),
	datae => ALT_INV_disp_buf(44),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[3]~3_combout\);

-- Location: LABCELL_X63_Y2_N15
\display1|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~4_combout\ = ( disp_buf(47) & ( (!disp_buf(45) & (!disp_buf(46) & disp_buf(44))) ) ) # ( !disp_buf(47) & ( (!disp_buf(46) & (!disp_buf(45) & !disp_buf(44))) # (disp_buf(46) & ((disp_buf(44)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000001111101000000000111100000000101000000000000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(45),
	datac => ALT_INV_disp_buf(46),
	datad => ALT_INV_disp_buf(44),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[4]~4_combout\);

-- Location: LABCELL_X63_Y2_N30
\display1|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~5_combout\ = ( disp_buf(47) & ( (!disp_buf(45) & (disp_buf(46) & disp_buf(44))) ) ) # ( !disp_buf(47) & ( !disp_buf(45) $ (disp_buf(44)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101001010101101010100101010100000000001000100000000000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(45),
	datab => ALT_INV_disp_buf(46),
	datad => ALT_INV_disp_buf(44),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[5]~5_combout\);

-- Location: LABCELL_X63_Y2_N33
\display1|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~6_combout\ = ( disp_buf(47) & ( (!disp_buf(45) & (disp_buf(46) & !disp_buf(44))) ) ) # ( !disp_buf(47) & ( (!disp_buf(45) & (!disp_buf(46) & !disp_buf(44))) # (disp_buf(45) & (disp_buf(46))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010010100000101101001010000010100001010000000000000101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(45),
	datac => ALT_INV_disp_buf(46),
	datad => ALT_INV_disp_buf(44),
	dataf => ALT_INV_disp_buf(47),
	combout => \display1|aout[6]~6_combout\);

-- Location: LABCELL_X68_Y4_N42
\display2|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~0_combout\ = ( disp_buf(48) & ( (!disp_buf(50) & ((!\disp_buf[49]~DUPLICATE_q\) # (disp_buf(51)))) # (disp_buf(50) & (!disp_buf(51) $ (!\disp_buf[49]~DUPLICATE_q\))) ) ) # ( !disp_buf(48) & ( (!disp_buf(50) & 
-- ((\disp_buf[49]~DUPLICATE_q\))) # (disp_buf(50) & (disp_buf(51))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001111001111000000111100111111001111001111001100111100111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(50),
	datac => ALT_INV_disp_buf(51),
	datad => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(48),
	combout => \display2|aout[0]~0_combout\);

-- Location: LABCELL_X68_Y4_N45
\display2|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~1_combout\ = ( disp_buf(48) & ( (!\disp_buf[49]~DUPLICATE_q\) # (disp_buf(51)) ) ) # ( !disp_buf(48) & ( (\disp_buf[49]~DUPLICATE_q\) # (disp_buf(50)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111111111111010101011111111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datac => ALT_INV_disp_buf(50),
	datad => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(48),
	combout => \display2|aout[1]~1_combout\);

-- Location: LABCELL_X68_Y4_N48
\display2|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~2_combout\ = ( disp_buf(48) & ( (!disp_buf(51) & (disp_buf(50) & !\disp_buf[49]~DUPLICATE_q\)) # (disp_buf(51) & (!disp_buf(50) & \disp_buf[49]~DUPLICATE_q\)) ) ) # ( !disp_buf(48) & ( (!disp_buf(51) & (disp_buf(50))) # (disp_buf(51) & 
-- ((!disp_buf(50)) # (!\disp_buf[49]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111011001110110011101100111011000100100001001000010010000100100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datab => ALT_INV_disp_buf(50),
	datac => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(48),
	combout => \display2|aout[2]~2_combout\);

-- Location: LABCELL_X68_Y4_N51
\display2|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~3_combout\ = ( disp_buf(48) & ( ((!disp_buf(50) & !disp_buf(51))) # (\disp_buf[49]~DUPLICATE_q\) ) ) # ( !disp_buf(48) & ( disp_buf(50) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001111000000111111111100000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(50),
	datac => ALT_INV_disp_buf(51),
	datad => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(48),
	combout => \display2|aout[3]~3_combout\);

-- Location: LABCELL_X68_Y4_N6
\display2|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~4_combout\ = ( disp_buf(49) & ( (!disp_buf(48) & (!disp_buf(50) & disp_buf(51))) # (disp_buf(48) & (!disp_buf(50) $ (disp_buf(51)))) ) ) # ( !disp_buf(49) & ( (disp_buf(48) & (disp_buf(50) & disp_buf(51))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010001000000000001000101000100100110010100010010011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(48),
	datab => ALT_INV_disp_buf(50),
	datad => ALT_INV_disp_buf(51),
	dataf => ALT_INV_disp_buf(49),
	combout => \display2|aout[4]~4_combout\);

-- Location: LABCELL_X68_Y4_N9
\display2|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~5_combout\ = ( disp_buf(49) & ( (!disp_buf(48) & ((disp_buf(51)))) # (disp_buf(48) & (disp_buf(50) & !disp_buf(51))) ) ) # ( !disp_buf(49) & ( (disp_buf(48) & disp_buf(51)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100000101101010100000010110101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(48),
	datac => ALT_INV_disp_buf(50),
	datad => ALT_INV_disp_buf(51),
	dataf => ALT_INV_disp_buf(49),
	combout => \display2|aout[5]~5_combout\);

-- Location: LABCELL_X68_Y4_N12
\display2|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~6_combout\ = ( disp_buf(48) & ( (disp_buf(50) & (!\disp_buf[49]~DUPLICATE_q\ & disp_buf(51))) ) ) # ( !disp_buf(48) & ( (!disp_buf(50) & (\disp_buf[49]~DUPLICATE_q\ & disp_buf(51))) # (disp_buf(50) & (!\disp_buf[49]~DUPLICATE_q\ $ 
-- (!disp_buf(51)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100111100000000110011110000000000001100000000000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(50),
	datac => \ALT_INV_disp_buf[49]~DUPLICATE_q\,
	datad => ALT_INV_disp_buf(51),
	dataf => ALT_INV_disp_buf(48),
	combout => \display2|aout[6]~6_combout\);

-- Location: LABCELL_X68_Y4_N15
\display3|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~0_combout\ = ( disp_buf(54) & ( !disp_buf(55) $ (((disp_buf(52)) # (disp_buf(53)))) ) ) # ( !disp_buf(54) & ( (!disp_buf(53) & ((disp_buf(52)) # (disp_buf(55)))) # (disp_buf(53) & ((!disp_buf(52)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111111110000010111111111000010100101010101011010010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	datac => ALT_INV_disp_buf(53),
	datad => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(54),
	combout => \display3|aout[0]~0_combout\);

-- Location: LABCELL_X68_Y4_N57
\display3|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~1_combout\ = ( disp_buf(54) & ( ((disp_buf(52)) # (disp_buf(53))) # (disp_buf(55)) ) ) # ( !disp_buf(54) & ( (!disp_buf(53) & ((disp_buf(52)) # (disp_buf(55)))) # (disp_buf(53) & ((!disp_buf(52)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111111110000010111111111000001011111111111110101111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	datac => ALT_INV_disp_buf(53),
	datad => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(54),
	combout => \display3|aout[1]~1_combout\);

-- Location: LABCELL_X68_Y4_N54
\display3|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~2_combout\ = ( disp_buf(54) & ( (!disp_buf(55) & ((disp_buf(53)) # (disp_buf(52)))) # (disp_buf(55) & (disp_buf(52) & disp_buf(53))) ) ) # ( !disp_buf(54) & ( (disp_buf(55) & ((!disp_buf(53)) # (disp_buf(52)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100010001010101010001000100100010101110110010001010111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	datab => ALT_INV_disp_buf(52),
	datad => ALT_INV_disp_buf(53),
	dataf => ALT_INV_disp_buf(54),
	combout => \display3|aout[2]~2_combout\);

-- Location: LABCELL_X68_Y4_N24
\display3|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~3_combout\ = ( disp_buf(54) & ( (!disp_buf(53)) # (disp_buf(52)) ) ) # ( !disp_buf(54) & ( (!disp_buf(52) & ((!disp_buf(55)) # (!disp_buf(53)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011000000110011001100000011111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(52),
	datac => ALT_INV_disp_buf(55),
	datad => ALT_INV_disp_buf(53),
	dataf => ALT_INV_disp_buf(54),
	combout => \display3|aout[3]~3_combout\);

-- Location: LABCELL_X68_Y4_N30
\display3|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~4_combout\ = ( disp_buf(54) & ( (!disp_buf(52) & disp_buf(55)) ) ) # ( !disp_buf(54) & ( (!disp_buf(53) & (!disp_buf(52) $ (disp_buf(55)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001100000000110000110000000000001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(52),
	datac => ALT_INV_disp_buf(55),
	datad => ALT_INV_disp_buf(53),
	dataf => ALT_INV_disp_buf(54),
	combout => \display3|aout[4]~4_combout\);

-- Location: LABCELL_X68_Y4_N27
\display3|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~5_combout\ = ( disp_buf(54) & ( (!disp_buf(55) & (!disp_buf(52) & !disp_buf(53))) # (disp_buf(55) & (!disp_buf(52) $ (!disp_buf(53)))) ) ) # ( !disp_buf(54) & ( (disp_buf(55) & (!disp_buf(52) $ (!disp_buf(53)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001010000010100000101000001010010010100100101001001010010010100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	datab => ALT_INV_disp_buf(52),
	datac => ALT_INV_disp_buf(53),
	dataf => ALT_INV_disp_buf(54),
	combout => \display3|aout[5]~5_combout\);

-- Location: LABCELL_X68_Y4_N33
\display3|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~6_combout\ = ( disp_buf(54) & ( (!disp_buf(55) & (disp_buf(52) & !disp_buf(53))) # (disp_buf(55) & ((disp_buf(53)))) ) ) # ( !disp_buf(54) & ( (disp_buf(55) & (disp_buf(52) & !disp_buf(53))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000000000001010000000000001010010101010000101001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	datac => ALT_INV_disp_buf(52),
	datad => ALT_INV_disp_buf(53),
	dataf => ALT_INV_disp_buf(54),
	combout => \display3|aout[6]~6_combout\);

-- Location: LABCELL_X68_Y5_N12
\display4|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[0]~0_combout\ = ( disp_buf(59) & ( disp_buf(56) & ( !\disp_buf[57]~DUPLICATE_q\ $ (disp_buf(58)) ) ) ) # ( !disp_buf(59) & ( disp_buf(56) & ( (!\disp_buf[57]~DUPLICATE_q\) # (!disp_buf(58)) ) ) ) # ( disp_buf(59) & ( !disp_buf(56) & ( 
-- (\disp_buf[57]~DUPLICATE_q\ & !disp_buf(58)) ) ) ) # ( !disp_buf(59) & ( !disp_buf(56) & ( (disp_buf(58)) # (\disp_buf[57]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101011111010100000101000011111010111110101010010110100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	datac => ALT_INV_disp_buf(58),
	datae => ALT_INV_disp_buf(59),
	dataf => ALT_INV_disp_buf(56),
	combout => \display4|aout[0]~0_combout\);

-- Location: LABCELL_X68_Y5_N21
\display4|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[1]~1_combout\ = ( \disp_buf[57]~DUPLICATE_q\ & ( disp_buf(56) & ( !disp_buf(59) ) ) ) # ( !\disp_buf[57]~DUPLICATE_q\ & ( disp_buf(56) ) ) # ( \disp_buf[57]~DUPLICATE_q\ & ( !disp_buf(56) ) ) # ( !\disp_buf[57]~DUPLICATE_q\ & ( 
-- !disp_buf(56) & ( disp_buf(58) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101111111111111111111111111111111111111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datad => ALT_INV_disp_buf(59),
	datae => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(56),
	combout => \display4|aout[1]~1_combout\);

-- Location: LABCELL_X68_Y5_N51
\display4|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[2]~2_combout\ = ( \disp_buf[57]~DUPLICATE_q\ & ( disp_buf(56) & ( (!disp_buf(58) & !disp_buf(59)) ) ) ) # ( !\disp_buf[57]~DUPLICATE_q\ & ( disp_buf(56) & ( (disp_buf(58) & disp_buf(59)) ) ) ) # ( \disp_buf[57]~DUPLICATE_q\ & ( 
-- !disp_buf(56) & ( !disp_buf(58) $ (disp_buf(59)) ) ) ) # ( !\disp_buf[57]~DUPLICATE_q\ & ( !disp_buf(56) & ( (!disp_buf(59)) # (disp_buf(58)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111101010101101010100101010100000000010101011010101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datad => ALT_INV_disp_buf(59),
	datae => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(56),
	combout => \display4|aout[2]~2_combout\);

-- Location: LABCELL_X68_Y5_N6
\display4|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[3]~3_combout\ = ( disp_buf(56) & ( ((!disp_buf(58) & disp_buf(59))) # (\disp_buf[57]~DUPLICATE_q\) ) ) # ( !disp_buf(56) & ( disp_buf(58) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100110011111100110011001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	datac => ALT_INV_disp_buf(58),
	datad => ALT_INV_disp_buf(59),
	dataf => ALT_INV_disp_buf(56),
	combout => \display4|aout[3]~3_combout\);

-- Location: LABCELL_X68_Y5_N3
\display4|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[4]~4_combout\ = ( \disp_buf[57]~DUPLICATE_q\ & ( disp_buf(56) & ( !disp_buf(58) $ (!disp_buf(59)) ) ) ) # ( !\disp_buf[57]~DUPLICATE_q\ & ( disp_buf(56) & ( (disp_buf(58) & !disp_buf(59)) ) ) ) # ( \disp_buf[57]~DUPLICATE_q\ & ( 
-- !disp_buf(56) & ( (!disp_buf(58) & !disp_buf(59)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100000000001010101000000000101010110101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datad => ALT_INV_disp_buf(59),
	datae => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(56),
	combout => \display4|aout[4]~4_combout\);

-- Location: LABCELL_X68_Y5_N9
\display4|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[5]~5_combout\ = ( disp_buf(56) & ( (!disp_buf(59) & (!\disp_buf[57]~DUPLICATE_q\)) # (disp_buf(59) & (\disp_buf[57]~DUPLICATE_q\ & disp_buf(58))) ) ) # ( !disp_buf(56) & ( (!disp_buf(59) & \disp_buf[57]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000100010001000100010001010001000100110011000100010011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(59),
	datab => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	datad => ALT_INV_disp_buf(58),
	dataf => ALT_INV_disp_buf(56),
	combout => \display4|aout[5]~5_combout\);

-- Location: LABCELL_X68_Y5_N57
\display4|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display4|aout[6]~6_combout\ = ( !\disp_buf[57]~DUPLICATE_q\ & ( disp_buf(56) & ( (disp_buf(58) & !disp_buf(59)) ) ) ) # ( \disp_buf[57]~DUPLICATE_q\ & ( !disp_buf(56) & ( !disp_buf(58) $ (disp_buf(59)) ) ) ) # ( !\disp_buf[57]~DUPLICATE_q\ & ( 
-- !disp_buf(56) & ( (disp_buf(58) & !disp_buf(59)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100000000101010100101010101010101000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(58),
	datad => ALT_INV_disp_buf(59),
	datae => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(56),
	combout => \display4|aout[6]~6_combout\);

-- Location: LABCELL_X63_Y2_N0
\display5|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[0]~0_combout\ = ( disp_buf(61) & ( (!disp_buf(62) & (!disp_buf(63) $ (disp_buf(60)))) # (disp_buf(62) & ((disp_buf(60)) # (disp_buf(63)))) ) ) # ( !disp_buf(61) & ( (!disp_buf(62) & (disp_buf(63))) # (disp_buf(62) & ((!disp_buf(60)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111100001010010111110000101010100101010111111010010101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datac => ALT_INV_disp_buf(63),
	datad => ALT_INV_disp_buf(60),
	dataf => ALT_INV_disp_buf(61),
	combout => \display5|aout[0]~0_combout\);

-- Location: LABCELL_X63_Y2_N3
\display5|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[1]~1_combout\ = ( disp_buf(63) & ( (!disp_buf(62)) # ((!disp_buf(60)) # (disp_buf(61))) ) ) # ( !disp_buf(63) & ( (!disp_buf(61) & ((!disp_buf(62)) # (!disp_buf(60)))) # (disp_buf(61) & ((disp_buf(60)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100101111001011110010111100101111111011111110111111101111111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datab => ALT_INV_disp_buf(61),
	datac => ALT_INV_disp_buf(60),
	dataf => ALT_INV_disp_buf(63),
	combout => \display5|aout[1]~1_combout\);

-- Location: LABCELL_X63_Y2_N54
\display5|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[2]~2_combout\ = ( disp_buf(61) & ( (!disp_buf(62) & (!disp_buf(63) & disp_buf(60))) # (disp_buf(62) & (disp_buf(63))) ) ) # ( !disp_buf(61) & ( (!disp_buf(63) & (!disp_buf(62))) # (disp_buf(63) & ((disp_buf(60)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010101111101000001010111100000101101001010000010110100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datac => ALT_INV_disp_buf(63),
	datad => ALT_INV_disp_buf(60),
	dataf => ALT_INV_disp_buf(61),
	combout => \display5|aout[2]~2_combout\);

-- Location: LABCELL_X63_Y2_N57
\display5|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[3]~3_combout\ = ( disp_buf(63) & ( (!disp_buf(60) & ((disp_buf(61)))) # (disp_buf(60) & (!disp_buf(62))) ) ) # ( !disp_buf(63) & ( (!disp_buf(62) & ((disp_buf(60)) # (disp_buf(61)))) # (disp_buf(62) & ((!disp_buf(60)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111101001111010011110100111101000111010001110100011101000111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datab => ALT_INV_disp_buf(61),
	datac => ALT_INV_disp_buf(60),
	dataf => ALT_INV_disp_buf(63),
	combout => \display5|aout[3]~3_combout\);

-- Location: LABCELL_X63_Y2_N36
\display5|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[4]~4_combout\ = ( disp_buf(62) & ( (disp_buf(61) & (!disp_buf(63) $ (disp_buf(60)))) ) ) # ( !disp_buf(62) & ( (disp_buf(63) & !disp_buf(60)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000110000000000110011000000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(61),
	datac => ALT_INV_disp_buf(63),
	datad => ALT_INV_disp_buf(60),
	dataf => ALT_INV_disp_buf(62),
	combout => \display5|aout[4]~4_combout\);

-- Location: LABCELL_X63_Y2_N39
\display5|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[5]~5_combout\ = ( disp_buf(63) & ( !disp_buf(61) $ (disp_buf(60)) ) ) # ( !disp_buf(63) & ( (!disp_buf(62) & (disp_buf(61) & !disp_buf(60))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000100000001000000010000011000011110000111100001111000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datab => ALT_INV_disp_buf(61),
	datac => ALT_INV_disp_buf(60),
	dataf => ALT_INV_disp_buf(63),
	combout => \display5|aout[5]~5_combout\);

-- Location: LABCELL_X63_Y2_N18
\display5|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display5|aout[6]~6_combout\ = ( disp_buf(61) & ( (disp_buf(60) & (!disp_buf(62) $ (disp_buf(63)))) ) ) # ( !disp_buf(61) & ( (!disp_buf(62) & disp_buf(63)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010100000101000100001001000010010000100100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(62),
	datab => ALT_INV_disp_buf(60),
	datac => ALT_INV_disp_buf(63),
	dataf => ALT_INV_disp_buf(61),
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

-- Location: LABCELL_X27_Y10_N3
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


