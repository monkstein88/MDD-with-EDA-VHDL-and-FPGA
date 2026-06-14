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

-- DATE "08/13/2022 16:23:34"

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

ENTITY 	keyboard_sequence IS
    PORT (
	CLOCK_50M : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	HEX0 : OUT std_logic_vector(6 DOWNTO 0);
	HEX1 : OUT std_logic_vector(6 DOWNTO 0);
	HEX2 : OUT std_logic_vector(6 DOWNTO 0);
	HEX3 : OUT std_logic_vector(6 DOWNTO 0);
	LEDR : OUT std_logic_vector(9 DOWNTO 0);
	ps2_clk : IN std_logic;
	ps2_dat : IN std_logic
	);
END keyboard_sequence;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2_dat	=>  Location: PIN_AA25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2_clk	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF keyboard_sequence IS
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
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_LEDR : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_ps2_clk : std_logic;
SIGNAL ww_ps2_dat : std_logic;
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \CLOCK_50M~inputCLKENA0_outclk\ : std_logic;
SIGNAL \ps2_clk~input_o\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|init_state~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~2_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~3_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~2_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output~combout\ : std_logic;
SIGNAL \ps2_dat~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~0_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[1]~2_combout\ : std_logic;
SIGNAL \ps2keyboard|index~0_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|done~0_combout\ : std_logic;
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
SIGNAL \code_fifo[0][1]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[4]~7_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[4]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][4]~DUPLICATE_q\ : std_logic;
SIGNAL \code_fifo[1][4]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[0]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][0]~q\ : std_logic;
SIGNAL \code_fifo[1][0]~q\ : std_logic;
SIGNAL \ps2keyboard|Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~5_combout\ : std_logic;
SIGNAL \code_fifo[0][7]~q\ : std_logic;
SIGNAL \code_fifo[1][7]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[3]~1_combout\ : std_logic;
SIGNAL \code_fifo[0][3]~q\ : std_logic;
SIGNAL \code_fifo[1][3]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[5]~3_combout\ : std_logic;
SIGNAL \code_fifo[0][5]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][5]~q\ : std_logic;
SIGNAL \code_fifo[1][5]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[6]~6_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[6]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][6]~q\ : std_logic;
SIGNAL \code_fifo[1][6]~q\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \code_fifo[1][1]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[2]~4_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[2]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][2]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][2]~q\ : std_logic;
SIGNAL \code_fifo[1][2]~q\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Receive_and_Shift~0_combout\ : std_logic;
SIGNAL \Receive_and_Shift~1_combout\ : std_logic;
SIGNAL \disp_buf[1]~0_combout\ : std_logic;
SIGNAL \display0|aout[0]~0_combout\ : std_logic;
SIGNAL \disp_buf[0]~DUPLICATE_q\ : std_logic;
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
SIGNAL \disp_buf[9]~feeder_combout\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \disp_buf[9]~DUPLICATE_q\ : std_logic;
SIGNAL \code_fifo[1][0]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[8]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[10]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[10]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[11]~feeder_combout\ : std_logic;
SIGNAL \display2|aout[0]~0_combout\ : std_logic;
SIGNAL \display2|aout[1]~1_combout\ : std_logic;
SIGNAL \display2|aout[2]~2_combout\ : std_logic;
SIGNAL \display2|aout[3]~3_combout\ : std_logic;
SIGNAL \display2|aout[4]~4_combout\ : std_logic;
SIGNAL \display2|aout[5]~5_combout\ : std_logic;
SIGNAL \display2|aout[6]~6_combout\ : std_logic;
SIGNAL \disp_buf[12]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[13]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[15]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[14]~feeder_combout\ : std_logic;
SIGNAL \display3|aout[0]~0_combout\ : std_logic;
SIGNAL \display3|aout[1]~1_combout\ : std_logic;
SIGNAL \display3|aout[2]~2_combout\ : std_logic;
SIGNAL \display3|aout[3]~3_combout\ : std_logic;
SIGNAL \display3|aout[4]~4_combout\ : std_logic;
SIGNAL \display3|aout[5]~5_combout\ : std_logic;
SIGNAL \display3|aout[6]~6_combout\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][3]~feeder_combout\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][3]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][2]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][5]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][1]~feeder_combout\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][1]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][6]~feeder_combout\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][6]~DUPLICATE_q\ : std_logic;
SIGNAL \LEDR[0]~6_combout\ : std_logic;
SIGNAL \code_fifo[0][4]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][0]~q\ : std_logic;
SIGNAL \LEDR[0]~7_combout\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][4]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][7]~q\ : std_logic;
SIGNAL \LEDR[0]~0_combout\ : std_logic;
SIGNAL \LEDR[0]~1_combout\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[1][1]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[1][0]~q\ : std_logic;
SIGNAL \LEDR[0]~2_combout\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[0][6]~q\ : std_logic;
SIGNAL \LEDR[0]~3_combout\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[1][6]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[1][7]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[1][4]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[1][3]~q\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[1][5]~q\ : std_logic;
SIGNAL \LEDR[0]~4_combout\ : std_logic;
SIGNAL \Receive_and_Shift:kbd_cmd_input[1][2]~q\ : std_logic;
SIGNAL \LEDR[0]~5_combout\ : std_logic;
SIGNAL \LEDR[0]~8_combout\ : std_logic;
SIGNAL \LEDR[0]~reg0_q\ : std_logic;
SIGNAL disp_buf : std_logic_vector(15 DOWNTO 0);
SIGNAL \ps2keyboard|scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ps2keyboard|ALT_INV_scan_code\ : std_logic_vector(5 DOWNTO 2);
SIGNAL \ALT_INV_SV.chk1~q\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~7_combout\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~6_combout\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~5_combout\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~4_combout\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][3]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][4]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][5]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][6]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][7]~q\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~3_combout\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][1]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][2]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][3]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][5]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][6]~q\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~2_combout\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][0]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][1]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][2]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][0]~q\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~1_combout\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~0_combout\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][4]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][7]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.chk2~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][4]~q\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift~1_combout\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift~0_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][6]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][7]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][2]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][5]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][1]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][3]~q\ : std_logic;
SIGNAL \ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][3]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][5]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][6]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][7]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][0]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][1]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][2]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][4]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][0]~q\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~reg0_q\ : std_logic;
SIGNAL ALT_INV_disp_buf : std_logic_vector(15 DOWNTO 0);
SIGNAL \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][6]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[10]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_ps2_clk~input_o\ : std_logic;
SIGNAL \ALT_INV_ps2_dat~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SV.ack1~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ps2keyboard|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.rdy2~q\ : std_logic;
SIGNAL \ALT_INV_ack~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_done~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_SV.rdy1~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_ready~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[0]~q\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_KEY <= KEY;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
LEDR <= ww_LEDR;
ww_ps2_clk <= ps2_clk;
ww_ps2_dat <= ps2_dat;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ps2keyboard|ALT_INV_scan_code\(2) <= NOT \ps2keyboard|scan_code\(2);
\ps2keyboard|ALT_INV_scan_code\(5) <= NOT \ps2keyboard|scan_code\(5);
\ALT_INV_SV.chk1~q\ <= NOT \SV.chk1~q\;
\ALT_INV_LEDR[0]~7_combout\ <= NOT \LEDR[0]~7_combout\;
\ALT_INV_LEDR[0]~6_combout\ <= NOT \LEDR[0]~6_combout\;
\ALT_INV_LEDR[0]~5_combout\ <= NOT \LEDR[0]~5_combout\;
\ALT_INV_LEDR[0]~4_combout\ <= NOT \LEDR[0]~4_combout\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[1][3]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[1][3]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[1][4]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[1][4]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[1][5]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[1][5]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[1][6]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[1][6]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[1][7]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[1][7]~q\;
\ALT_INV_LEDR[0]~3_combout\ <= NOT \LEDR[0]~3_combout\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[0][1]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[0][1]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[0][2]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[0][2]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[0][3]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[0][3]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[0][5]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[0][5]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[0][6]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[0][6]~q\;
\ALT_INV_LEDR[0]~2_combout\ <= NOT \LEDR[0]~2_combout\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[1][0]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[1][0]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[1][1]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[1][1]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[1][2]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[1][2]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[0][0]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[0][0]~q\;
\ALT_INV_LEDR[0]~1_combout\ <= NOT \LEDR[0]~1_combout\;
\ALT_INV_LEDR[0]~0_combout\ <= NOT \LEDR[0]~0_combout\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[0][4]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[0][4]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[0][7]~q\ <= NOT \Receive_and_Shift:kbd_cmd_input[0][7]~q\;
\ALT_INV_Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\ <= NOT \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\;
\ALT_INV_SV.chk2~q\ <= NOT \SV.chk2~q\;
\ALT_INV_code_fifo[0][4]~q\ <= NOT \code_fifo[0][4]~q\;
\ALT_INV_Receive_and_Shift~1_combout\ <= NOT \Receive_and_Shift~1_combout\;
\ALT_INV_Receive_and_Shift~0_combout\ <= NOT \Receive_and_Shift~0_combout\;
\ALT_INV_code_fifo[0][6]~q\ <= NOT \code_fifo[0][6]~q\;
\ALT_INV_code_fifo[0][7]~q\ <= NOT \code_fifo[0][7]~q\;
\ALT_INV_code_fifo[0][2]~q\ <= NOT \code_fifo[0][2]~q\;
\ALT_INV_code_fifo[0][5]~q\ <= NOT \code_fifo[0][5]~q\;
\ALT_INV_code_fifo[0][1]~q\ <= NOT \code_fifo[0][1]~q\;
\ALT_INV_code_fifo[0][3]~q\ <= NOT \code_fifo[0][3]~q\;
\ALT_INV_Equal0~1_combout\ <= NOT \Equal0~1_combout\;
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ALT_INV_code_fifo[1][3]~q\ <= NOT \code_fifo[1][3]~q\;
\ALT_INV_code_fifo[1][5]~q\ <= NOT \code_fifo[1][5]~q\;
\ALT_INV_code_fifo[1][6]~q\ <= NOT \code_fifo[1][6]~q\;
\ALT_INV_code_fifo[1][7]~q\ <= NOT \code_fifo[1][7]~q\;
\ALT_INV_code_fifo[1][0]~q\ <= NOT \code_fifo[1][0]~q\;
\ALT_INV_code_fifo[1][1]~q\ <= NOT \code_fifo[1][1]~q\;
\ALT_INV_code_fifo[1][2]~q\ <= NOT \code_fifo[1][2]~q\;
\ALT_INV_code_fifo[1][4]~q\ <= NOT \code_fifo[1][4]~q\;
\ALT_INV_code_fifo[0][0]~q\ <= NOT \code_fifo[0][0]~q\;
\ALT_INV_LEDR[0]~reg0_q\ <= NOT \LEDR[0]~reg0_q\;
ALT_INV_disp_buf(5) <= NOT disp_buf(5);
ALT_INV_disp_buf(6) <= NOT disp_buf(6);
ALT_INV_disp_buf(7) <= NOT disp_buf(7);
ALT_INV_disp_buf(4) <= NOT disp_buf(4);
ALT_INV_disp_buf(1) <= NOT disp_buf(1);
ALT_INV_disp_buf(2) <= NOT disp_buf(2);
ALT_INV_disp_buf(3) <= NOT disp_buf(3);
ALT_INV_disp_buf(0) <= NOT disp_buf(0);
ALT_INV_disp_buf(13) <= NOT disp_buf(13);
ALT_INV_disp_buf(14) <= NOT disp_buf(14);
ALT_INV_disp_buf(12) <= NOT disp_buf(12);
ALT_INV_disp_buf(15) <= NOT disp_buf(15);
ALT_INV_disp_buf(9) <= NOT disp_buf(9);
ALT_INV_disp_buf(10) <= NOT disp_buf(10);
ALT_INV_disp_buf(11) <= NOT disp_buf(11);
ALT_INV_disp_buf(8) <= NOT disp_buf(8);
\ALT_INV_Receive_and_Shift:kbd_cmd_input[0][6]~DUPLICATE_q\ <= NOT \Receive_and_Shift:kbd_cmd_input[0][6]~DUPLICATE_q\;
\ALT_INV_code_fifo[0][4]~DUPLICATE_q\ <= NOT \code_fifo[0][4]~DUPLICATE_q\;
\ALT_INV_code_fifo[1][0]~DUPLICATE_q\ <= NOT \code_fifo[1][0]~DUPLICATE_q\;
\ALT_INV_disp_buf[0]~DUPLICATE_q\ <= NOT \disp_buf[0]~DUPLICATE_q\;
\ALT_INV_disp_buf[9]~DUPLICATE_q\ <= NOT \disp_buf[9]~DUPLICATE_q\;
\ALT_INV_disp_buf[10]~DUPLICATE_q\ <= NOT \disp_buf[10]~DUPLICATE_q\;
\ALT_INV_ps2_clk~input_o\ <= NOT \ps2_clk~input_o\;
\ALT_INV_ps2_dat~input_o\ <= NOT \ps2_dat~input_o\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_SV.ack1~q\ <= NOT \SV.ack1~q\;
\ps2keyboard|ALT_INV_Equal1~1_combout\ <= NOT \ps2keyboard|Equal1~1_combout\;
\ps2keyboard|ALT_INV_Equal0~1_combout\ <= NOT \ps2keyboard|Equal0~1_combout\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~1_combout\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_shift\(4) <= NOT \ps2keyboard|clk_debounce|shift\(4);
\ps2keyboard|clk_debounce|ALT_INV_shift\(3) <= NOT \ps2keyboard|clk_debounce|shift\(3);
\ps2keyboard|clk_debounce|ALT_INV_shift\(2) <= NOT \ps2keyboard|clk_debounce|shift\(2);
\ps2keyboard|clk_debounce|ALT_INV_shift\(1) <= NOT \ps2keyboard|clk_debounce|shift\(1);
\ps2keyboard|clk_debounce|ALT_INV_shift\(0) <= NOT \ps2keyboard|clk_debounce|shift\(0);
\ps2keyboard|ALT_INV_Equal0~0_combout\ <= NOT \ps2keyboard|Equal0~0_combout\;
\ALT_INV_SV.rdy2~q\ <= NOT \SV.rdy2~q\;
\ALT_INV_ack~q\ <= NOT \ack~q\;
\ps2keyboard|ALT_INV_done~q\ <= NOT \ps2keyboard|done~q\;
\ps2keyboard|clk_debounce|ALT_INV_init_state~q\ <= NOT \ps2keyboard|clk_debounce|init_state~q\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ <= NOT \ps2keyboard|clk_debounce|output_deb~q\;
\ps2keyboard|ALT_INV_receiver~0_combout\ <= NOT \ps2keyboard|receiver~0_combout\;
\ps2keyboard|ALT_INV_Equal1~0_combout\ <= NOT \ps2keyboard|Equal1~0_combout\;
\ps2keyboard|ALT_INV_rxbuf\(4) <= NOT \ps2keyboard|rxbuf\(4);
\ps2keyboard|ALT_INV_rxbuf\(6) <= NOT \ps2keyboard|rxbuf\(6);
\ps2keyboard|ALT_INV_rxbuf\(7) <= NOT \ps2keyboard|rxbuf\(7);
\ps2keyboard|ALT_INV_rxbuf\(2) <= NOT \ps2keyboard|rxbuf\(2);
\ps2keyboard|ALT_INV_rxbuf\(5) <= NOT \ps2keyboard|rxbuf\(5);
\ps2keyboard|ALT_INV_rxbuf\(1) <= NOT \ps2keyboard|rxbuf\(1);
\ps2keyboard|ALT_INV_rxbuf\(3) <= NOT \ps2keyboard|rxbuf\(3);
\ALT_INV_SV.rdy1~q\ <= NOT \SV.rdy1~q\;
\ps2keyboard|ALT_INV_ready~q\ <= NOT \ps2keyboard|ready~q\;
\ps2keyboard|ALT_INV_receiver:index[1]~q\ <= NOT \ps2keyboard|receiver:index[1]~q\;
\ps2keyboard|ALT_INV_receiver:index[2]~q\ <= NOT \ps2keyboard|receiver:index[2]~q\;
\ps2keyboard|ALT_INV_receiver:index[3]~q\ <= NOT \ps2keyboard|receiver:index[3]~q\;
\ps2keyboard|ALT_INV_receiver:index[4]~q\ <= NOT \ps2keyboard|receiver:index[4]~q\;
\ps2keyboard|ALT_INV_receiver:index[0]~q\ <= NOT \ps2keyboard|receiver:index[0]~q\;
\ps2keyboard|ALT_INV_rxbuf\(0) <= NOT \ps2keyboard|rxbuf\(0);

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

-- Location: IOOBUF_X89_Y11_N45
\LEDR[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \LEDR[0]~reg0_q\,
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

-- Location: LABCELL_X60_Y3_N57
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

-- Location: FF_X60_Y3_N59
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

-- Location: FF_X60_Y3_N5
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

-- Location: LABCELL_X60_Y3_N42
\ps2keyboard|clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~0_combout\ = ( \ps2_clk~input_o\ & ( (!\ps2keyboard|clk_debounce|init_state~q\) # (\ps2keyboard|clk_debounce|shift\(0)) ) ) # ( !\ps2_clk~input_o\ & ( (\ps2keyboard|clk_debounce|shift\(0) & 
-- \ps2keyboard|clk_debounce|init_state~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011111100111111001100000011000000111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datac => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datae => \ALT_INV_ps2_clk~input_o\,
	combout => \ps2keyboard|clk_debounce|shift~0_combout\);

-- Location: FF_X61_Y3_N35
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

-- Location: LABCELL_X60_Y3_N12
\ps2keyboard|clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~1_combout\ = ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(1) ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2_clk~input_o\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~1_combout\);

-- Location: FF_X61_Y3_N17
\ps2keyboard|clk_debounce|shift[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|clk_debounce|shift~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(2));

-- Location: LABCELL_X60_Y3_N27
\ps2keyboard|clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~2_combout\ = (!\ps2keyboard|clk_debounce|init_state~q\ & ((\ps2_clk~input_o\))) # (\ps2keyboard|clk_debounce|init_state~q\ & (\ps2keyboard|clk_debounce|shift\(2)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001110100011101000111010001110100011101000111010001110100011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datab => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datac => \ALT_INV_ps2_clk~input_o\,
	combout => \ps2keyboard|clk_debounce|shift~2_combout\);

-- Location: FF_X61_Y3_N53
\ps2keyboard|clk_debounce|shift[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|clk_debounce|shift~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(3));

-- Location: LABCELL_X60_Y3_N54
\ps2keyboard|clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~3_combout\ = ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(3) ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2_clk~input_o\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~3_combout\);

-- Location: FF_X60_Y3_N56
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

-- Location: LABCELL_X60_Y3_N33
\ps2keyboard|clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~0_combout\ = ( \ps2keyboard|clk_debounce|shift\(1) & ( (\ps2keyboard|clk_debounce|shift\(4) & (\ps2keyboard|clk_debounce|shift\(2) & \ps2keyboard|clk_debounce|shift\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|output_deb~0_combout\);

-- Location: LABCELL_X60_Y3_N36
\ps2keyboard|clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~1_combout\ = ( !\ps2keyboard|clk_debounce|shift\(1) & ( (!\ps2keyboard|clk_debounce|shift\(4) & (!\ps2keyboard|clk_debounce|shift\(0) & (!\ps2keyboard|clk_debounce|shift\(2) & !\ps2keyboard|clk_debounce|shift\(3)))) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|output_deb~1_combout\);

-- Location: LABCELL_X60_Y3_N18
\ps2keyboard|clk_debounce|output_deb~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~2_combout\ = ( \ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|shift\(0) & ( (!\ps2keyboard|clk_debounce|init_state~q\ & (((\ps2_clk~input_o\)))) # (\ps2keyboard|clk_debounce|init_state~q\ & 
-- (((!\ps2keyboard|clk_debounce|output_deb~1_combout\)) # (\ps2keyboard|clk_debounce|output_deb~0_combout\))) ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|shift\(0) & ( (!\ps2keyboard|clk_debounce|init_state~q\ & 
-- ((\ps2_clk~input_o\))) # (\ps2keyboard|clk_debounce|init_state~q\ & (\ps2keyboard|clk_debounce|output_deb~0_combout\)) ) ) ) # ( \ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|shift\(0) & ( (!\ps2keyboard|clk_debounce|init_state~q\ 
-- & ((\ps2_clk~input_o\))) # (\ps2keyboard|clk_debounce|init_state~q\ & (!\ps2keyboard|clk_debounce|output_deb~1_combout\)) ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|shift\(0) & ( 
-- (!\ps2keyboard|clk_debounce|init_state~q\ & \ps2_clk~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001100001100001111110000010001110111010011000111111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\,
	datab => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\,
	datad => \ALT_INV_ps2_clk~input_o\,
	datae => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	combout => \ps2keyboard|clk_debounce|output_deb~2_combout\);

-- Location: FF_X60_Y3_N20
\ps2keyboard|clk_debounce|output_deb\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard|clk_debounce|output_deb~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|output_deb~q\);

-- Location: LABCELL_X60_Y3_N30
\ps2keyboard|clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output~combout\ = LCELL(( \ps2keyboard|clk_debounce|output_deb~q\ & ( (\ps2keyboard|clk_debounce|init_state~q\) # (\ps2_clk~input_o\) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( (\ps2_clk~input_o\ & 
-- !\ps2keyboard|clk_debounce|init_state~q\) ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_ps2_clk~input_o\,
	datad => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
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

-- Location: LABCELL_X61_Y3_N30
\ps2keyboard|receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[0]~0_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[4]~q\) # ((!\ps2keyboard|receiver:index[3]~q\ & ((!\ps2keyboard|receiver:index[1]~q\) # 
-- (!\ps2keyboard|receiver:index[2]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[3]~q\ & \ps2keyboard|receiver:index[4]~q\) ) ) ) # ( \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( 
-- (!\ps2keyboard|receiver:index[4]~q\) # ((!\ps2keyboard|receiver:index[3]~q\ & ((!\ps2keyboard|receiver:index[1]~q\) # (!\ps2keyboard|receiver:index[2]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( 
-- (!\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[3]~q\ & (((\ps2keyboard|receiver:index[4]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000110011111111111100100000000000001100111111111111001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[0]~0_combout\);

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

-- Location: FF_X60_Y3_N26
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

-- Location: MLABCELL_X59_Y3_N54
\ps2keyboard|receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[4]~0_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[1]~q\) # ((!\ps2keyboard|receiver:index[2]~q\) # ((\ps2keyboard|receiver:index[0]~q\) # 
-- (\ps2keyboard|receiver:index[3]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[4]~q\ & ( !\ps2_dat~input_o\ ) ) # ( !\ps2keyboard|receiver:index[4]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & 
-- (!\ps2keyboard|receiver:index[3]~q\ & !\ps2keyboard|receiver:index[0]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000111111111111111100000000000000001110111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[4]~0_combout\);

-- Location: FF_X59_Y3_N14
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

-- Location: LABCELL_X61_Y3_N12
\ps2keyboard|receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[3]~0_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[3]~q\ & 
-- (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[2]~q\)) # (\ps2keyboard|receiver:index[1]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[2]~q\ & ((!\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[2]~q\ & 
-- (\ps2keyboard|receiver:index[3]~q\)))) # (\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver:index[3]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100010011001100110011001100110011000100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[3]~0_combout\);

-- Location: FF_X61_Y3_N41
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

-- Location: LABCELL_X61_Y3_N36
\ps2keyboard|receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[1]~0_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[1]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[1]~q\ & 
-- (\ps2keyboard|receiver:index[3]~q\ & ((\ps2keyboard|receiver:index[4]~q\)))) # (\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[4]~q\) # ((!\ps2keyboard|receiver:index[3]~q\ & !\ps2keyboard|receiver:index[2]~q\)))) ) ) ) # ( 
-- \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[1]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[3]~q\ & (((!\ps2keyboard|receiver:index[2]~q\ & 
-- !\ps2keyboard|receiver:index[4]~q\)) # (\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[1]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101100110010101010101010101010101011000100101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[1]~0_combout\);

-- Location: FF_X61_Y3_N26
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

-- Location: LABCELL_X61_Y3_N48
\ps2keyboard|receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[2]~0_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[2]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[1]~q\ & 
-- (!\ps2keyboard|receiver:index[2]~q\ $ (((!\ps2keyboard|receiver:index[3]~q\) # (!\ps2keyboard|receiver:index[4]~q\))))) # (\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver:index[2]~q\ & ((!\ps2keyboard|receiver:index[4]~q\) # 
-- (\ps2keyboard|receiver:index[3]~q\)))) ) ) ) # ( \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[2]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[1]~q\ & 
-- ((!\ps2keyboard|receiver:index[3]~q\ & ((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[2]~q\))) # (\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[2]~q\ $ (!\ps2keyboard|receiver:index[4]~q\))))) # 
-- (\ps2keyboard|receiver:index[1]~q\ & (((\ps2keyboard|receiver:index[2]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000111100101101000011110000111100001111001010010000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[2]~0_combout\);

-- Location: FF_X60_Y3_N14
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

-- Location: LABCELL_X61_Y3_N3
\ps2keyboard|Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~0_combout\ = (\ps2keyboard|receiver:index[2]~q\ & \ps2keyboard|receiver:index[1]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|Equal1~0_combout\);

-- Location: MLABCELL_X59_Y3_N9
\ps2keyboard|receiver~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[4]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard|receiver~0_combout\);

-- Location: LABCELL_X61_Y3_N21
\ps2keyboard|rxbuf[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[1]~2_combout\ = ( \ps2_dat~input_o\ & ( ((\ps2keyboard|Equal1~0_combout\ & (\ps2keyboard|receiver~0_combout\ & !\ps2keyboard|receiver:index[0]~q\))) # (\ps2keyboard|rxbuf\(1)) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(1) & 
-- ((!\ps2keyboard|Equal1~0_combout\) # ((!\ps2keyboard|receiver~0_combout\) # (\ps2keyboard|receiver:index[0]~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101111000000001110111100010000111111110001000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datab => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(1),
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[1]~2_combout\);

-- Location: FF_X61_Y3_N29
\ps2keyboard|rxbuf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[1]~2_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(1));

-- Location: MLABCELL_X59_Y3_N18
\ps2keyboard|index~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|index~0_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & !\ps2keyboard|receiver:index[0]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|index~0_combout\);

-- Location: FF_X60_Y3_N52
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

-- Location: LABCELL_X61_Y3_N24
\ps2keyboard|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~1_combout\ = ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[4]~q\ & !\ps2keyboard|receiver:index[1]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|Equal0~1_combout\);

-- Location: LABCELL_X61_Y3_N27
\ps2keyboard|Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~1_combout\ = ( \ps2keyboard|receiver:index[1]~q\ & ( (\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & \ps2keyboard|receiver:index[4]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000001000000010000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|Equal1~1_combout\);

-- Location: LABCELL_X61_Y3_N45
\ps2keyboard|done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|done~0_combout\ = ( \ps2keyboard|Equal1~1_combout\ & ( (!\ps2keyboard|Equal0~1_combout\ & (((!\ps2keyboard|receiver:index[0]~q\ & \ps2_dat~input_o\)) # (\ps2keyboard|done~q\))) ) ) # ( !\ps2keyboard|Equal1~1_combout\ & ( 
-- (!\ps2keyboard|Equal0~1_combout\ & \ps2keyboard|done~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010101000101000001010000010100000101010001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal0~1_combout\,
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard|ALT_INV_done~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_Equal1~1_combout\,
	combout => \ps2keyboard|done~0_combout\);

-- Location: FF_X61_Y3_N44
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

-- Location: LABCELL_X62_Y3_N6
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

-- Location: FF_X59_Y2_N25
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

-- Location: FF_X62_Y3_N28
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

-- Location: LABCELL_X62_Y3_N24
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = ( \SV.rdy2~q\ & ( \SV.ack1~q\ ) ) # ( !\SV.rdy2~q\ & ( \SV.ack1~q\ ) ) # ( \SV.rdy2~q\ & ( !\SV.ack1~q\ & ( \ps2keyboard|ready~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011001111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_ready~q\,
	datae => \ALT_INV_SV.rdy2~q\,
	dataf => \ALT_INV_SV.ack1~q\,
	combout => \Selector4~0_combout\);

-- Location: FF_X62_Y3_N25
\SV.rdy2\ : dffeas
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
	q => \SV.rdy2~q\);

-- Location: LABCELL_X62_Y3_N42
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

-- Location: FF_X62_Y3_N44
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

-- Location: LABCELL_X62_Y3_N48
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = ( \SV.chk1~q\ & ( \SV.rdy1~q\ & ( (\ack~q\ & ((!\SV.rdy2~q\) # (\ps2keyboard|ready~q\))) ) ) ) # ( !\SV.chk1~q\ & ( \SV.rdy1~q\ & ( (!\ack~q\ & (!\SV.chk2~q\ & ((!\SV.rdy2~q\)))) # (\ack~q\ & (((!\SV.rdy2~q\) # 
-- (\ps2keyboard|ready~q\)))) ) ) ) # ( \SV.chk1~q\ & ( !\SV.rdy1~q\ & ( (\ps2keyboard|ready~q\ & \ack~q\) ) ) ) # ( !\SV.chk1~q\ & ( !\SV.rdy1~q\ & ( (\ps2keyboard|ready~q\ & \ack~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001110101111000000110000111100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.chk2~q\,
	datab => \ps2keyboard|ALT_INV_ready~q\,
	datac => \ALT_INV_ack~q\,
	datad => \ALT_INV_SV.rdy2~q\,
	datae => \ALT_INV_SV.chk1~q\,
	dataf => \ALT_INV_SV.rdy1~q\,
	combout => \Selector5~0_combout\);

-- Location: FF_X62_Y3_N53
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

-- Location: FF_X62_Y3_N8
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

-- Location: LABCELL_X62_Y3_N45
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

-- Location: FF_X62_Y3_N47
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

-- Location: FF_X59_Y2_N56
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

-- Location: MLABCELL_X59_Y3_N48
\ps2keyboard|rxbuf[4]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[4]~7_combout\ = ( \ps2keyboard|receiver~0_combout\ & ( \ps2_dat~input_o\ & ( ((!\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|receiver:index[1]~q\ & \ps2keyboard|receiver:index[0]~q\))) # (\ps2keyboard|rxbuf\(4)) ) ) ) # ( 
-- !\ps2keyboard|receiver~0_combout\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) ) # ( \ps2keyboard|receiver~0_combout\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(4) & (((!\ps2keyboard|receiver:index[1]~q\) # 
-- (!\ps2keyboard|receiver:index[0]~q\)) # (\ps2keyboard|receiver:index[2]~q\))) ) ) ) # ( !\ps2keyboard|receiver~0_combout\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101000101010101010101010101010101011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_rxbuf\(4),
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard|ALT_INV_receiver~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[4]~7_combout\);

-- Location: FF_X60_Y3_N17
\ps2keyboard|rxbuf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[4]~7_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(4));

-- Location: LABCELL_X60_Y3_N6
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

-- Location: FF_X60_Y3_N7
\ps2keyboard|scan_code[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[4]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(4));

-- Location: FF_X61_Y3_N58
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

-- Location: FF_X59_Y2_N2
\code_fifo[1][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][4]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][4]~q\);

-- Location: LABCELL_X61_Y3_N18
\ps2keyboard|rxbuf[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[0]~0_combout\ = ( \ps2keyboard|rxbuf\(0) & ( (!\ps2keyboard|Equal1~0_combout\) # ((!\ps2keyboard|receiver~0_combout\) # ((!\ps2keyboard|receiver:index[0]~q\) # (\ps2_dat~input_o\))) ) ) # ( !\ps2keyboard|rxbuf\(0) & ( 
-- (\ps2keyboard|Equal1~0_combout\ & (\ps2keyboard|receiver~0_combout\ & (\ps2_dat~input_o\ & \ps2keyboard|receiver:index[0]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000111111111111011111111111111101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datab => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datac => \ALT_INV_ps2_dat~input_o\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(0),
	combout => \ps2keyboard|rxbuf[0]~0_combout\);

-- Location: FF_X60_Y3_N44
\ps2keyboard|rxbuf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[0]~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(0));

-- Location: LABCELL_X60_Y3_N9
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

-- Location: FF_X60_Y3_N10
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

-- Location: FF_X61_Y3_N1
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

-- Location: FF_X59_Y2_N5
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

-- Location: MLABCELL_X59_Y3_N6
\ps2keyboard|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~0_combout\ = ( !\ps2keyboard|receiver:index[1]~q\ & ( !\ps2keyboard|receiver:index[0]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|Equal0~0_combout\);

-- Location: MLABCELL_X59_Y3_N15
\ps2keyboard|rxbuf[7]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~5_combout\ = ( \ps2keyboard|rxbuf\(7) & ( \ps2_dat~input_o\ ) ) # ( !\ps2keyboard|rxbuf\(7) & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|Equal0~0_combout\ & \ps2keyboard|receiver~0_combout\)) ) ) ) # 
-- ( \ps2keyboard|rxbuf\(7) & ( !\ps2_dat~input_o\ & ( ((!\ps2keyboard|Equal0~0_combout\) # (!\ps2keyboard|receiver~0_combout\)) # (\ps2keyboard|receiver:index[2]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111001100000000000011001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datad => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datae => \ps2keyboard|ALT_INV_rxbuf\(7),
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[7]~5_combout\);

-- Location: FF_X59_Y3_N2
\ps2keyboard|rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[7]~5_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(7));

-- Location: FF_X59_Y3_N38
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

-- Location: FF_X59_Y2_N59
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

-- Location: FF_X59_Y2_N41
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

-- Location: MLABCELL_X59_Y3_N45
\ps2keyboard|rxbuf[3]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[3]~1_combout\ = ( \ps2keyboard|rxbuf\(3) & ( \ps2_dat~input_o\ ) ) # ( !\ps2keyboard|rxbuf\(3) & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|Equal0~0_combout\ & \ps2keyboard|receiver~0_combout\)) ) ) ) # ( 
-- \ps2keyboard|rxbuf\(3) & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[2]~q\) # ((!\ps2keyboard|Equal0~0_combout\) # (!\ps2keyboard|receiver~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111110000000000000000111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datad => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datae => \ps2keyboard|ALT_INV_rxbuf\(3),
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[3]~1_combout\);

-- Location: FF_X59_Y3_N59
\ps2keyboard|rxbuf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[3]~1_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(3));

-- Location: FF_X60_Y3_N40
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

-- Location: FF_X62_Y3_N16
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

-- Location: FF_X59_Y2_N23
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

-- Location: LABCELL_X61_Y3_N54
\ps2keyboard|rxbuf[5]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[5]~3_combout\ = ( \ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver~0_combout\ & (!\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[0]~q\))) # (\ps2keyboard|rxbuf\(5)) ) ) ) # ( 
-- !\ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( \ps2keyboard|receiver:index[1]~q\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(5) & ((!\ps2keyboard|receiver~0_combout\) # 
-- ((\ps2keyboard|receiver:index[0]~q\) # (\ps2keyboard|receiver:index[2]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[1]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(5) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010001010101010101010101010101010111010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_rxbuf\(5),
	datab => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[5]~3_combout\);

-- Location: FF_X60_Y3_N29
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

-- Location: FF_X60_Y3_N37
\ps2keyboard|scan_code[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(5),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(5));

-- Location: LABCELL_X62_Y3_N57
\code_fifo[0][5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[0][5]~feeder_combout\ = ( \ps2keyboard|scan_code\(5) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_scan_code\(5),
	combout => \code_fifo[0][5]~feeder_combout\);

-- Location: FF_X62_Y3_N58
\code_fifo[0][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \code_fifo[0][5]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][5]~q\);

-- Location: FF_X59_Y2_N14
\code_fifo[1][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][5]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][5]~q\);

-- Location: LABCELL_X61_Y3_N6
\ps2keyboard|rxbuf[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[6]~6_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(6) ) ) # ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(6) & ( ((!\ps2keyboard|receiver~0_combout\) # ((!\ps2keyboard|receiver:index[0]~q\) # 
-- (\ps2keyboard|receiver:index[2]~q\))) # (\ps2keyboard|receiver:index[1]~q\) ) ) ) # ( \ps2_dat~input_o\ & ( !\ps2keyboard|rxbuf\(6) & ( (!\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver~0_combout\ & (!\ps2keyboard|receiver:index[2]~q\ & 
-- \ps2keyboard|receiver:index[0]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000010000011111111110111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(6),
	combout => \ps2keyboard|rxbuf[6]~6_combout\);

-- Location: FF_X60_Y3_N35
\ps2keyboard|rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[6]~6_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(6));

-- Location: LABCELL_X60_Y3_N48
\ps2keyboard|scan_code[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[6]~feeder_combout\ = ( \ps2keyboard|rxbuf\(6) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf\(6),
	combout => \ps2keyboard|scan_code[6]~feeder_combout\);

-- Location: FF_X60_Y3_N49
\ps2keyboard|scan_code[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[6]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(6));

-- Location: FF_X62_Y3_N1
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

-- Location: FF_X59_Y2_N20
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

-- Location: MLABCELL_X59_Y2_N12
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( \code_fifo[1][6]~q\ & ( (\code_fifo[1][7]~q\ & (!\code_fifo[1][3]~q\ & \code_fifo[1][5]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000001100000000000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[1][7]~q\,
	datac => \ALT_INV_code_fifo[1][3]~q\,
	datad => \ALT_INV_code_fifo[1][5]~q\,
	dataf => \ALT_INV_code_fifo[1][6]~q\,
	combout => \Equal0~0_combout\);

-- Location: FF_X59_Y2_N17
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

-- Location: MLABCELL_X59_Y3_N3
\ps2keyboard|rxbuf[2]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[2]~4_combout\ = ( \ps2keyboard|receiver~0_combout\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|rxbuf\(2)) ) ) ) # ( 
-- !\ps2keyboard|receiver~0_combout\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(2) ) ) ) # ( \ps2keyboard|receiver~0_combout\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(2) & ((!\ps2keyboard|receiver:index[0]~q\) # 
-- ((!\ps2keyboard|receiver:index[2]~q\) # (\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( !\ps2keyboard|receiver~0_combout\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101000101010101010101010101010101011101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_rxbuf\(2),
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[2]~4_combout\);

-- Location: FF_X60_Y3_N47
\ps2keyboard|rxbuf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[2]~4_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(2));

-- Location: MLABCELL_X59_Y3_N39
\ps2keyboard|scan_code[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[2]~feeder_combout\ = ( \ps2keyboard|rxbuf\(2) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf\(2),
	combout => \ps2keyboard|scan_code[2]~feeder_combout\);

-- Location: FF_X59_Y3_N41
\ps2keyboard|scan_code[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[2]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(2));

-- Location: MLABCELL_X59_Y3_N30
\code_fifo[0][2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[0][2]~feeder_combout\ = ( \ps2keyboard|scan_code\(2) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_scan_code\(2),
	combout => \code_fifo[0][2]~feeder_combout\);

-- Location: FF_X59_Y3_N31
\code_fifo[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \code_fifo[0][2]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[0][2]~q\);

-- Location: FF_X59_Y2_N38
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

-- Location: MLABCELL_X59_Y2_N15
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( !\code_fifo[1][2]~q\ & ( (!\code_fifo[1][0]~q\ & (\Equal0~0_combout\ & !\code_fifo[1][1]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000000000000010100000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][0]~q\,
	datac => \ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_code_fifo[1][1]~q\,
	dataf => \ALT_INV_code_fifo[1][2]~q\,
	combout => \Equal0~1_combout\);

-- Location: MLABCELL_X59_Y2_N57
\Receive_and_Shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Receive_and_Shift~0_combout\ = ( !\code_fifo[0][0]~q\ & ( (\code_fifo[0][6]~q\ & \code_fifo[0][7]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_code_fifo[0][6]~q\,
	datad => \ALT_INV_code_fifo[0][7]~q\,
	dataf => \ALT_INV_code_fifo[0][0]~q\,
	combout => \Receive_and_Shift~0_combout\);

-- Location: MLABCELL_X59_Y2_N54
\Receive_and_Shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Receive_and_Shift~1_combout\ = ( !\code_fifo[0][3]~q\ & ( (\Receive_and_Shift~0_combout\ & (!\code_fifo[0][2]~q\ & (\code_fifo[0][5]~q\ & !\code_fifo[0][1]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000000000001000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Receive_and_Shift~0_combout\,
	datab => \ALT_INV_code_fifo[0][2]~q\,
	datac => \ALT_INV_code_fifo[0][5]~q\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	dataf => \ALT_INV_code_fifo[0][3]~q\,
	combout => \Receive_and_Shift~1_combout\);

-- Location: MLABCELL_X59_Y2_N0
\disp_buf[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[1]~0_combout\ = ( \code_fifo[0][4]~DUPLICATE_q\ & ( (!\Receive_and_Shift~1_combout\ & (\SV.chk2~q\ & ((!\code_fifo[1][4]~q\) # (!\Equal0~1_combout\)))) ) ) # ( !\code_fifo[0][4]~DUPLICATE_q\ & ( (\SV.chk2~q\ & ((!\Equal0~1_combout\ & 
-- ((!\Receive_and_Shift~1_combout\))) # (\Equal0~1_combout\ & (!\code_fifo[1][4]~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011100010000000001110000000000000111000100000000011100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][4]~q\,
	datab => \ALT_INV_Equal0~1_combout\,
	datac => \ALT_INV_Receive_and_Shift~1_combout\,
	datad => \ALT_INV_SV.chk2~q\,
	datae => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	combout => \disp_buf[1]~0_combout\);

-- Location: FF_X61_Y2_N23
\disp_buf[1]\ : dffeas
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
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(1));

-- Location: FF_X61_Y2_N44
\disp_buf[2]\ : dffeas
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
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(2));

-- Location: FF_X61_Y2_N47
\disp_buf[0]\ : dffeas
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
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(0));

-- Location: FF_X61_Y2_N20
\disp_buf[3]\ : dffeas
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
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(3));

-- Location: LABCELL_X61_Y2_N27
\display0|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~0_combout\ = ( disp_buf(3) & ( (disp_buf(0) & (!disp_buf(1) $ (!disp_buf(2)))) ) ) # ( !disp_buf(3) & ( (!disp_buf(1) & (!disp_buf(2) $ (!disp_buf(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101010100000000010101010000000000000010110100000000001011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(2),
	datad => ALT_INV_disp_buf(0),
	dataf => ALT_INV_disp_buf(3),
	combout => \display0|aout[0]~0_combout\);

-- Location: FF_X61_Y2_N46
\disp_buf[0]~DUPLICATE\ : dffeas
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
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[0]~DUPLICATE_q\);

-- Location: LABCELL_X57_Y2_N3
\display0|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[1]~1_combout\ = ( disp_buf(2) & ( (!disp_buf(1) & (!disp_buf(3) $ (!\disp_buf[0]~DUPLICATE_q\))) # (disp_buf(1) & ((!\disp_buf[0]~DUPLICATE_q\) # (disp_buf(3)))) ) ) # ( !disp_buf(2) & ( (disp_buf(1) & (disp_buf(3) & 
-- \disp_buf[0]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101010111111010010100000000000001010101111110100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(3),
	datad => \ALT_INV_disp_buf[0]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(2),
	combout => \display0|aout[1]~1_combout\);

-- Location: LABCELL_X61_Y2_N42
\display0|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~2_combout\ = ( disp_buf(2) & ( (disp_buf(3) & ((!disp_buf(0)) # (disp_buf(1)))) ) ) # ( !disp_buf(2) & ( (!disp_buf(3) & (!disp_buf(0) & disp_buf(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000010001010100010100001000000010000100010101000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(0),
	datac => ALT_INV_disp_buf(1),
	datae => ALT_INV_disp_buf(2),
	combout => \display0|aout[2]~2_combout\);

-- Location: LABCELL_X61_Y2_N3
\display0|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~3_combout\ = ( disp_buf(3) & ( (!disp_buf(2) & (!disp_buf(0) $ (!disp_buf(1)))) # (disp_buf(2) & (disp_buf(0) & disp_buf(1))) ) ) # ( !disp_buf(3) & ( (!disp_buf(2) & (disp_buf(0) & !disp_buf(1))) # (disp_buf(2) & (!disp_buf(0) $ 
-- (disp_buf(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110000000011001111000000001100001100110000110000110011000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(2),
	datac => ALT_INV_disp_buf(0),
	datad => ALT_INV_disp_buf(1),
	dataf => ALT_INV_disp_buf(3),
	combout => \display0|aout[3]~3_combout\);

-- Location: LABCELL_X61_Y2_N18
\display0|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~4_combout\ = ( disp_buf(2) & ( (!disp_buf(3) & ((!disp_buf(1)) # (disp_buf(0)))) ) ) # ( !disp_buf(2) & ( (disp_buf(0) & ((!disp_buf(1)) # (!disp_buf(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110000001100110011000011110011000000001111001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(0),
	datac => ALT_INV_disp_buf(1),
	datad => ALT_INV_disp_buf(3),
	dataf => ALT_INV_disp_buf(2),
	combout => \display0|aout[4]~4_combout\);

-- Location: LABCELL_X57_Y2_N9
\display0|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~5_combout\ = ( disp_buf(2) & ( (\disp_buf[0]~DUPLICATE_q\ & (!disp_buf(1) $ (!disp_buf(3)))) ) ) # ( !disp_buf(2) & ( (!disp_buf(3) & ((\disp_buf[0]~DUPLICATE_q\) # (disp_buf(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000011110000000000000101101001010000111100000000000001011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(3),
	datad => \ALT_INV_disp_buf[0]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(2),
	combout => \display0|aout[5]~5_combout\);

-- Location: LABCELL_X61_Y2_N21
\display0|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~6_combout\ = ( disp_buf(2) & ( (!disp_buf(3) & (disp_buf(0) & disp_buf(1))) # (disp_buf(3) & (!disp_buf(0) & !disp_buf(1))) ) ) # ( !disp_buf(2) & ( (!disp_buf(3) & !disp_buf(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101000000000101010100000000001000100001000100100010000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(0),
	datad => ALT_INV_disp_buf(1),
	dataf => ALT_INV_disp_buf(2),
	combout => \display0|aout[6]~6_combout\);

-- Location: FF_X59_Y2_N50
\disp_buf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][5]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(5));

-- Location: FF_X59_Y2_N53
\disp_buf[7]\ : dffeas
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
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(7));

-- Location: FF_X59_Y2_N47
\disp_buf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][4]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(4));

-- Location: FF_X59_Y2_N44
\disp_buf[6]\ : dffeas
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
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(6));

-- Location: MLABCELL_X59_Y2_N27
\display1|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~0_combout\ = ( disp_buf(4) & ( disp_buf(6) & ( (!disp_buf(5) & disp_buf(7)) ) ) ) # ( !disp_buf(4) & ( disp_buf(6) & ( (!disp_buf(5) & !disp_buf(7)) ) ) ) # ( disp_buf(4) & ( !disp_buf(6) & ( !disp_buf(5) $ (disp_buf(7)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010100101010110101010000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(5),
	datad => ALT_INV_disp_buf(7),
	datae => ALT_INV_disp_buf(4),
	dataf => ALT_INV_disp_buf(6),
	combout => \display1|aout[0]~0_combout\);

-- Location: MLABCELL_X59_Y2_N51
\display1|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~1_combout\ = ( disp_buf(5) & ( (!disp_buf(4) & (disp_buf(6))) # (disp_buf(4) & ((disp_buf(7)))) ) ) # ( !disp_buf(5) & ( (disp_buf(6) & (!disp_buf(4) $ (!disp_buf(7)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000101000100000100010100010001000100011101110100010001110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(6),
	datab => ALT_INV_disp_buf(4),
	datad => ALT_INV_disp_buf(7),
	dataf => ALT_INV_disp_buf(5),
	combout => \display1|aout[1]~1_combout\);

-- Location: MLABCELL_X59_Y2_N42
\display1|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~2_combout\ = ( disp_buf(5) & ( (!disp_buf(7) & (!disp_buf(4) & !disp_buf(6))) # (disp_buf(7) & ((disp_buf(6)))) ) ) # ( !disp_buf(5) & ( (disp_buf(7) & (!disp_buf(4) & disp_buf(6))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000100000000000100010010001000010101011000100001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datab => ALT_INV_disp_buf(4),
	datad => ALT_INV_disp_buf(6),
	dataf => ALT_INV_disp_buf(5),
	combout => \display1|aout[2]~2_combout\);

-- Location: MLABCELL_X59_Y2_N45
\display1|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[3]~3_combout\ = ( disp_buf(5) & ( (!disp_buf(6) & (disp_buf(7) & !disp_buf(4))) # (disp_buf(6) & ((disp_buf(4)))) ) ) # ( !disp_buf(5) & ( (!disp_buf(6) & ((disp_buf(4)))) # (disp_buf(6) & (!disp_buf(7) & !disp_buf(4))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101011110000000010101111000001010000000011110101000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datac => ALT_INV_disp_buf(6),
	datad => ALT_INV_disp_buf(4),
	dataf => ALT_INV_disp_buf(5),
	combout => \display1|aout[3]~3_combout\);

-- Location: LABCELL_X62_Y3_N33
\display1|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~4_combout\ = ( !disp_buf(7) & ( disp_buf(6) & ( (!disp_buf(5)) # (disp_buf(4)) ) ) ) # ( disp_buf(7) & ( !disp_buf(6) & ( (disp_buf(4) & !disp_buf(5)) ) ) ) # ( !disp_buf(7) & ( !disp_buf(6) & ( disp_buf(4) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010000000011111111010101010000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(4),
	datad => ALT_INV_disp_buf(5),
	datae => ALT_INV_disp_buf(7),
	dataf => ALT_INV_disp_buf(6),
	combout => \display1|aout[4]~4_combout\);

-- Location: LABCELL_X62_Y3_N36
\display1|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~5_combout\ = ( disp_buf(6) & ( (disp_buf(4) & (!disp_buf(7) $ (!disp_buf(5)))) ) ) # ( !disp_buf(6) & ( (!disp_buf(7) & ((disp_buf(5)) # (disp_buf(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110011001100000011001100110000000011000011000000001100001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(7),
	datac => ALT_INV_disp_buf(4),
	datad => ALT_INV_disp_buf(5),
	dataf => ALT_INV_disp_buf(6),
	combout => \display1|aout[5]~5_combout\);

-- Location: MLABCELL_X59_Y2_N48
\display1|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~6_combout\ = (!disp_buf(4) & (!disp_buf(5) & (!disp_buf(6) $ (disp_buf(7))))) # (disp_buf(4) & (!disp_buf(7) & (!disp_buf(6) $ (disp_buf(5)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010010000010000101001000001000010100100000100001010010000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(6),
	datab => ALT_INV_disp_buf(4),
	datac => ALT_INV_disp_buf(7),
	datad => ALT_INV_disp_buf(5),
	combout => \display1|aout[6]~6_combout\);

-- Location: LABCELL_X61_Y2_N30
\disp_buf[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[9]~feeder_combout\ = ( \code_fifo[1][1]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_code_fifo[1][1]~q\,
	combout => \disp_buf[9]~feeder_combout\);

-- Location: MLABCELL_X59_Y2_N36
\Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = ( \code_fifo[1][2]~q\ & ( \code_fifo[1][1]~q\ ) ) # ( !\code_fifo[1][2]~q\ & ( \code_fifo[1][1]~q\ ) ) # ( \code_fifo[1][2]~q\ & ( !\code_fifo[1][1]~q\ ) ) # ( !\code_fifo[1][2]~q\ & ( !\code_fifo[1][1]~q\ & ( ((!\Equal0~0_combout\) # 
-- (\code_fifo[1][4]~q\)) # (\code_fifo[1][0]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101111111011111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][0]~q\,
	datab => \ALT_INV_Equal0~0_combout\,
	datac => \ALT_INV_code_fifo[1][4]~q\,
	datae => \ALT_INV_code_fifo[1][2]~q\,
	dataf => \ALT_INV_code_fifo[1][1]~q\,
	combout => \Equal0~2_combout\);

-- Location: FF_X61_Y2_N31
\disp_buf[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[9]~feeder_combout\,
	asdata => disp_buf(1),
	clrn => \KEY[0]~input_o\,
	sload => \Equal0~2_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[9]~DUPLICATE_q\);

-- Location: FF_X59_Y2_N4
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

-- Location: LABCELL_X61_Y2_N33
\disp_buf[8]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[8]~feeder_combout\ = \code_fifo[1][0]~DUPLICATE_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_code_fifo[1][0]~DUPLICATE_q\,
	combout => \disp_buf[8]~feeder_combout\);

-- Location: FF_X61_Y2_N34
\disp_buf[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[8]~feeder_combout\,
	asdata => disp_buf(0),
	clrn => \KEY[0]~input_o\,
	sload => \Equal0~2_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(8));

-- Location: LABCELL_X61_Y2_N36
\disp_buf[10]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[10]~feeder_combout\ = \code_fifo[1][2]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_code_fifo[1][2]~q\,
	combout => \disp_buf[10]~feeder_combout\);

-- Location: FF_X61_Y2_N37
\disp_buf[10]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[10]~feeder_combout\,
	asdata => disp_buf(2),
	clrn => \KEY[0]~input_o\,
	sload => \Equal0~2_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[10]~DUPLICATE_q\);

-- Location: LABCELL_X61_Y2_N39
\disp_buf[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[11]~feeder_combout\ = \code_fifo[1][3]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_code_fifo[1][3]~q\,
	combout => \disp_buf[11]~feeder_combout\);

-- Location: FF_X61_Y2_N41
\disp_buf[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[11]~feeder_combout\,
	asdata => disp_buf(3),
	clrn => \KEY[0]~input_o\,
	sload => \Equal0~2_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(11));

-- Location: LABCELL_X62_Y3_N39
\display2|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~0_combout\ = ( disp_buf(11) & ( (disp_buf(8) & (!\disp_buf[9]~DUPLICATE_q\ $ (!\disp_buf[10]~DUPLICATE_q\))) ) ) # ( !disp_buf(11) & ( (!\disp_buf[9]~DUPLICATE_q\ & (!disp_buf(8) $ (!\disp_buf[10]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101010100000000010101010000000000101000010100000010100001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[9]~DUPLICATE_q\,
	datac => ALT_INV_disp_buf(8),
	datad => \ALT_INV_disp_buf[10]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(11),
	combout => \display2|aout[0]~0_combout\);

-- Location: FF_X61_Y2_N38
\disp_buf[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[10]~feeder_combout\,
	asdata => disp_buf(2),
	clrn => \KEY[0]~input_o\,
	sload => \Equal0~2_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(10));

-- Location: FF_X61_Y2_N32
\disp_buf[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[9]~feeder_combout\,
	asdata => disp_buf(1),
	clrn => \KEY[0]~input_o\,
	sload => \Equal0~2_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(9));

-- Location: LABCELL_X61_Y2_N9
\display2|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~1_combout\ = ( disp_buf(9) & ( (!disp_buf(8) & (disp_buf(10))) # (disp_buf(8) & ((disp_buf(11)))) ) ) # ( !disp_buf(9) & ( (disp_buf(10) & (!disp_buf(11) $ (!disp_buf(8)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001010000010100000101000001010001010011010100110101001101010011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(10),
	datab => ALT_INV_disp_buf(11),
	datac => ALT_INV_disp_buf(8),
	dataf => ALT_INV_disp_buf(9),
	combout => \display2|aout[1]~1_combout\);

-- Location: LABCELL_X62_Y3_N12
\display2|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~2_combout\ = (!disp_buf(11) & (!disp_buf(8) & (\disp_buf[9]~DUPLICATE_q\ & !\disp_buf[10]~DUPLICATE_q\))) # (disp_buf(11) & (\disp_buf[10]~DUPLICATE_q\ & ((!disp_buf(8)) # (\disp_buf[9]~DUPLICATE_q\))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100001000101000010000100010100001000010001010000100001000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(11),
	datab => ALT_INV_disp_buf(8),
	datac => \ALT_INV_disp_buf[9]~DUPLICATE_q\,
	datad => \ALT_INV_disp_buf[10]~DUPLICATE_q\,
	combout => \display2|aout[2]~2_combout\);

-- Location: LABCELL_X62_Y3_N18
\display2|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~3_combout\ = ( \disp_buf[10]~DUPLICATE_q\ & ( disp_buf(8) & ( \disp_buf[9]~DUPLICATE_q\ ) ) ) # ( !\disp_buf[10]~DUPLICATE_q\ & ( disp_buf(8) & ( !\disp_buf[9]~DUPLICATE_q\ ) ) ) # ( \disp_buf[10]~DUPLICATE_q\ & ( !disp_buf(8) & ( 
-- (!disp_buf(11) & !\disp_buf[9]~DUPLICATE_q\) ) ) ) # ( !\disp_buf[10]~DUPLICATE_q\ & ( !disp_buf(8) & ( (disp_buf(11) & \disp_buf[9]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101101000001010000011110000111100000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(11),
	datac => \ALT_INV_disp_buf[9]~DUPLICATE_q\,
	datae => \ALT_INV_disp_buf[10]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(8),
	combout => \display2|aout[3]~3_combout\);

-- Location: LABCELL_X61_Y2_N24
\display2|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~4_combout\ = ( disp_buf(11) & ( (!disp_buf(9) & (!disp_buf(10) & disp_buf(8))) ) ) # ( !disp_buf(11) & ( ((!disp_buf(9) & disp_buf(10))) # (disp_buf(8)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110011111111000011001111111100000000110000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(9),
	datac => ALT_INV_disp_buf(10),
	datad => ALT_INV_disp_buf(8),
	dataf => ALT_INV_disp_buf(11),
	combout => \display2|aout[4]~4_combout\);

-- Location: LABCELL_X61_Y2_N6
\display2|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~5_combout\ = ( disp_buf(9) & ( (!disp_buf(11) & ((!disp_buf(10)) # (disp_buf(8)))) ) ) # ( !disp_buf(9) & ( (disp_buf(8) & (!disp_buf(10) $ (disp_buf(11)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010011001000000001001100110001000110011001000100011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(10),
	datab => ALT_INV_disp_buf(11),
	datad => ALT_INV_disp_buf(8),
	dataf => ALT_INV_disp_buf(9),
	combout => \display2|aout[5]~5_combout\);

-- Location: LABCELL_X62_Y3_N15
\display2|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~6_combout\ = ( \disp_buf[9]~DUPLICATE_q\ & ( (!disp_buf(11) & (disp_buf(8) & \disp_buf[10]~DUPLICATE_q\)) ) ) # ( !\disp_buf[9]~DUPLICATE_q\ & ( (!disp_buf(11) & ((!\disp_buf[10]~DUPLICATE_q\))) # (disp_buf(11) & (!disp_buf(8) & 
-- \disp_buf[10]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101001000100101010100100010000000000001000100000000000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(11),
	datab => ALT_INV_disp_buf(8),
	datad => \ALT_INV_disp_buf[10]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[9]~DUPLICATE_q\,
	combout => \display2|aout[6]~6_combout\);

-- Location: MLABCELL_X59_Y2_N33
\disp_buf[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[12]~feeder_combout\ = \code_fifo[1][4]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][4]~q\,
	combout => \disp_buf[12]~feeder_combout\);

-- Location: FF_X59_Y2_N34
\disp_buf[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[12]~feeder_combout\,
	asdata => disp_buf(4),
	clrn => \KEY[0]~input_o\,
	sload => \Equal0~2_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(12));

-- Location: MLABCELL_X59_Y2_N9
\disp_buf[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[13]~feeder_combout\ = \code_fifo[1][5]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_code_fifo[1][5]~q\,
	combout => \disp_buf[13]~feeder_combout\);

-- Location: FF_X59_Y2_N10
\disp_buf[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[13]~feeder_combout\,
	asdata => disp_buf(5),
	clrn => \KEY[0]~input_o\,
	sload => \Equal0~2_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(13));

-- Location: MLABCELL_X59_Y2_N30
\disp_buf[15]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[15]~feeder_combout\ = \code_fifo[1][7]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[1][7]~q\,
	combout => \disp_buf[15]~feeder_combout\);

-- Location: FF_X59_Y2_N31
\disp_buf[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[15]~feeder_combout\,
	asdata => disp_buf(7),
	clrn => \KEY[0]~input_o\,
	sload => \Equal0~2_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(15));

-- Location: MLABCELL_X59_Y2_N6
\disp_buf[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[14]~feeder_combout\ = \code_fifo[1][6]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_code_fifo[1][6]~q\,
	combout => \disp_buf[14]~feeder_combout\);

-- Location: FF_X59_Y2_N7
\disp_buf[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[14]~feeder_combout\,
	asdata => disp_buf(6),
	clrn => \KEY[0]~input_o\,
	sload => \Equal0~2_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(14));

-- Location: LABCELL_X61_Y2_N12
\display3|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~0_combout\ = ( disp_buf(14) & ( (!disp_buf(13) & (!disp_buf(12) $ (disp_buf(15)))) ) ) # ( !disp_buf(14) & ( (disp_buf(12) & (!disp_buf(13) $ (disp_buf(15)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000101000001010000010100000110000100100001001000010010000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(12),
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(15),
	dataf => ALT_INV_disp_buf(14),
	combout => \display3|aout[0]~0_combout\);

-- Location: LABCELL_X61_Y2_N15
\display3|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~1_combout\ = ( disp_buf(15) & ( (!disp_buf(12) & ((disp_buf(14)))) # (disp_buf(12) & (disp_buf(13))) ) ) # ( !disp_buf(15) & ( (disp_buf(14) & (!disp_buf(12) $ (!disp_buf(13)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000011000000110000001100000011000011011000110110001101100011011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(12),
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(14),
	dataf => ALT_INV_disp_buf(15),
	combout => \display3|aout[1]~1_combout\);

-- Location: LABCELL_X61_Y2_N48
\display3|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~2_combout\ = ( disp_buf(15) & ( (disp_buf(14) & ((!disp_buf(12)) # (disp_buf(13)))) ) ) # ( !disp_buf(15) & ( (disp_buf(13) & (!disp_buf(12) & !disp_buf(14))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000000000001100000000000000000000111100110000000011110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(12),
	datad => ALT_INV_disp_buf(14),
	dataf => ALT_INV_disp_buf(15),
	combout => \display3|aout[2]~2_combout\);

-- Location: LABCELL_X61_Y2_N51
\display3|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~3_combout\ = ( disp_buf(15) & ( (!disp_buf(12) & (disp_buf(13) & !disp_buf(14))) # (disp_buf(12) & (!disp_buf(13) $ (disp_buf(14)))) ) ) # ( !disp_buf(15) & ( (!disp_buf(12) & (!disp_buf(13) & disp_buf(14))) # (disp_buf(12) & 
-- (!disp_buf(13) $ (disp_buf(14)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100100101001001010010010100100101100001011000010110000101100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(12),
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(14),
	dataf => ALT_INV_disp_buf(15),
	combout => \display3|aout[3]~3_combout\);

-- Location: LABCELL_X61_Y2_N54
\display3|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~4_combout\ = ( disp_buf(15) & ( (!disp_buf(13) & (disp_buf(12) & !disp_buf(14))) ) ) # ( !disp_buf(15) & ( ((!disp_buf(13) & disp_buf(14))) # (disp_buf(12)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111001111000011111100111100001100000000000000110000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(12),
	datad => ALT_INV_disp_buf(14),
	dataf => ALT_INV_disp_buf(15),
	combout => \display3|aout[4]~4_combout\);

-- Location: LABCELL_X61_Y2_N57
\display3|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~5_combout\ = ( disp_buf(15) & ( (disp_buf(12) & (!disp_buf(13) & disp_buf(14))) ) ) # ( !disp_buf(15) & ( (!disp_buf(12) & (disp_buf(13) & !disp_buf(14))) # (disp_buf(12) & ((!disp_buf(14)) # (disp_buf(13)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111000101110001011100010111000100000100000001000000010000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(12),
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(14),
	dataf => ALT_INV_disp_buf(15),
	combout => \display3|aout[5]~5_combout\);

-- Location: LABCELL_X61_Y2_N0
\display3|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~6_combout\ = ( disp_buf(13) & ( (disp_buf(12) & (!disp_buf(15) & disp_buf(14))) ) ) # ( !disp_buf(13) & ( (!disp_buf(15) & ((!disp_buf(14)))) # (disp_buf(15) & (!disp_buf(12) & disp_buf(14))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000001010111100000000101000000000010100000000000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(12),
	datac => ALT_INV_disp_buf(15),
	datad => ALT_INV_disp_buf(14),
	dataf => ALT_INV_disp_buf(13),
	combout => \display3|aout[6]~6_combout\);

-- Location: MLABCELL_X59_Y2_N21
\Receive_and_Shift:kbd_cmd_input[0][7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\ = ( !\Receive_and_Shift~1_combout\ & ( !\Equal0~1_combout\ & ( \SV.chk2~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SV.chk2~q\,
	datae => \ALT_INV_Receive_and_Shift~1_combout\,
	dataf => \ALT_INV_Equal0~1_combout\,
	combout => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\);

-- Location: LABCELL_X63_Y3_N36
\Receive_and_Shift:kbd_cmd_input[0][3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \Receive_and_Shift:kbd_cmd_input[0][3]~feeder_combout\ = ( \code_fifo[0][3]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_code_fifo[0][3]~q\,
	combout => \Receive_and_Shift:kbd_cmd_input[0][3]~feeder_combout\);

-- Location: FF_X63_Y3_N37
\Receive_and_Shift:kbd_cmd_input[0][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Receive_and_Shift:kbd_cmd_input[0][3]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[0][3]~q\);

-- Location: FF_X63_Y3_N40
\Receive_and_Shift:kbd_cmd_input[0][2]\ : dffeas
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
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[0][2]~q\);

-- Location: FF_X63_Y3_N1
\Receive_and_Shift:kbd_cmd_input[0][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][5]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[0][5]~q\);

-- Location: LABCELL_X63_Y3_N15
\Receive_and_Shift:kbd_cmd_input[0][1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \Receive_and_Shift:kbd_cmd_input[0][1]~feeder_combout\ = ( \code_fifo[0][1]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_code_fifo[0][1]~q\,
	combout => \Receive_and_Shift:kbd_cmd_input[0][1]~feeder_combout\);

-- Location: FF_X63_Y3_N17
\Receive_and_Shift:kbd_cmd_input[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Receive_and_Shift:kbd_cmd_input[0][1]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[0][1]~q\);

-- Location: LABCELL_X63_Y3_N3
\Receive_and_Shift:kbd_cmd_input[0][6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \Receive_and_Shift:kbd_cmd_input[0][6]~feeder_combout\ = ( \code_fifo[0][6]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_code_fifo[0][6]~q\,
	combout => \Receive_and_Shift:kbd_cmd_input[0][6]~feeder_combout\);

-- Location: FF_X63_Y3_N4
\Receive_and_Shift:kbd_cmd_input[0][6]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Receive_and_Shift:kbd_cmd_input[0][6]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[0][6]~DUPLICATE_q\);

-- Location: LABCELL_X62_Y3_N9
\LEDR[0]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~6_combout\ = ( \Receive_and_Shift:kbd_cmd_input[0][6]~DUPLICATE_q\ & ( (!\Receive_and_Shift:kbd_cmd_input[0][3]~q\ & (\Receive_and_Shift:kbd_cmd_input[0][2]~q\ & (!\Receive_and_Shift:kbd_cmd_input[0][5]~q\ & 
-- !\Receive_and_Shift:kbd_cmd_input[0][1]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000100000000000000010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][3]~q\,
	datab => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][2]~q\,
	datac => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][5]~q\,
	datad => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][1]~q\,
	dataf => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][6]~DUPLICATE_q\,
	combout => \LEDR[0]~6_combout\);

-- Location: FF_X61_Y3_N59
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

-- Location: FF_X63_Y3_N46
\Receive_and_Shift:kbd_cmd_input[0][0]\ : dffeas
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
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[0][0]~q\);

-- Location: LABCELL_X61_Y3_N0
\LEDR[0]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~7_combout\ = ( !\Receive_and_Shift:kbd_cmd_input[0][0]~q\ & ( (!\code_fifo[0][3]~q\ & (!\code_fifo[0][1]~q\ & (\LEDR[0]~6_combout\ & \code_fifo[0][4]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000000000000000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][3]~q\,
	datab => \ALT_INV_code_fifo[0][1]~q\,
	datac => \ALT_INV_LEDR[0]~6_combout\,
	datad => \ALT_INV_code_fifo[0][4]~q\,
	dataf => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][0]~q\,
	combout => \LEDR[0]~7_combout\);

-- Location: FF_X63_Y3_N8
\Receive_and_Shift:kbd_cmd_input[0][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][4]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[0][4]~q\);

-- Location: FF_X63_Y3_N11
\Receive_and_Shift:kbd_cmd_input[0][7]\ : dffeas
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
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[0][7]~q\);

-- Location: LABCELL_X63_Y3_N42
\LEDR[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~0_combout\ = ( !\code_fifo[0][7]~q\ & ( !\Receive_and_Shift:kbd_cmd_input[0][7]~q\ & ( (!\Receive_and_Shift:kbd_cmd_input[0][4]~q\ & !\code_fifo[0][6]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][4]~q\,
	datad => \ALT_INV_code_fifo[0][6]~q\,
	datae => \ALT_INV_code_fifo[0][7]~q\,
	dataf => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][7]~q\,
	combout => \LEDR[0]~0_combout\);

-- Location: LABCELL_X62_Y3_N3
\LEDR[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~1_combout\ = ( \KEY[0]~input_o\ & ( \LEDR[0]~0_combout\ & ( (\code_fifo[0][5]~q\ & (!\code_fifo[0][2]~q\ & \code_fifo[0][0]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][5]~q\,
	datac => \ALT_INV_code_fifo[0][2]~q\,
	datad => \ALT_INV_code_fifo[0][0]~q\,
	datae => \ALT_INV_KEY[0]~input_o\,
	dataf => \ALT_INV_LEDR[0]~0_combout\,
	combout => \LEDR[0]~1_combout\);

-- Location: FF_X63_Y3_N52
\Receive_and_Shift:kbd_cmd_input[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Receive_and_Shift:kbd_cmd_input[0][1]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[1][1]~q\);

-- Location: FF_X63_Y3_N59
\Receive_and_Shift:kbd_cmd_input[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Receive_and_Shift:kbd_cmd_input[0][0]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[1][0]~q\);

-- Location: LABCELL_X63_Y3_N57
\LEDR[0]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~2_combout\ = ( !\Receive_and_Shift:kbd_cmd_input[1][0]~q\ & ( (!\code_fifo[0][4]~DUPLICATE_q\ & (!\Receive_and_Shift:kbd_cmd_input[1][1]~q\ & (\code_fifo[0][3]~q\ & \code_fifo[0][1]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000000000000000000000000000000010000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][4]~DUPLICATE_q\,
	datab => \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][1]~q\,
	datac => \ALT_INV_code_fifo[0][3]~q\,
	datad => \ALT_INV_code_fifo[0][1]~q\,
	datae => \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][0]~q\,
	combout => \LEDR[0]~2_combout\);

-- Location: FF_X63_Y3_N5
\Receive_and_Shift:kbd_cmd_input[0][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Receive_and_Shift:kbd_cmd_input[0][6]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[0][6]~q\);

-- Location: LABCELL_X63_Y3_N6
\LEDR[0]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~3_combout\ = ( \Receive_and_Shift:kbd_cmd_input[0][3]~q\ & ( (!\Receive_and_Shift:kbd_cmd_input[0][6]~q\ & (\Receive_and_Shift:kbd_cmd_input[0][1]~q\ & (\Receive_and_Shift:kbd_cmd_input[0][5]~q\ & !\Receive_and_Shift:kbd_cmd_input[0][2]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000010000000000000001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][6]~q\,
	datab => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][1]~q\,
	datac => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][5]~q\,
	datad => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][2]~q\,
	dataf => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][3]~q\,
	combout => \LEDR[0]~3_combout\);

-- Location: FF_X63_Y3_N28
\Receive_and_Shift:kbd_cmd_input[1][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Receive_and_Shift:kbd_cmd_input[0][6]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[1][6]~q\);

-- Location: FF_X63_Y3_N23
\Receive_and_Shift:kbd_cmd_input[1][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Receive_and_Shift:kbd_cmd_input[0][7]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[1][7]~q\);

-- Location: FF_X63_Y3_N55
\Receive_and_Shift:kbd_cmd_input[1][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Receive_and_Shift:kbd_cmd_input[0][4]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[1][4]~q\);

-- Location: FF_X63_Y3_N26
\Receive_and_Shift:kbd_cmd_input[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Receive_and_Shift:kbd_cmd_input[0][3]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[1][3]~q\);

-- Location: FF_X63_Y3_N20
\Receive_and_Shift:kbd_cmd_input[1][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Receive_and_Shift:kbd_cmd_input[0][5]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[1][5]~q\);

-- Location: LABCELL_X63_Y3_N24
\LEDR[0]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~4_combout\ = ( !\Receive_and_Shift:kbd_cmd_input[1][3]~q\ & ( !\Receive_and_Shift:kbd_cmd_input[1][5]~q\ & ( (\Receive_and_Shift:kbd_cmd_input[1][6]~q\ & (!\Receive_and_Shift:kbd_cmd_input[1][7]~q\ & !\Receive_and_Shift:kbd_cmd_input[1][4]~q\)) ) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][6]~q\,
	datac => \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][7]~q\,
	datad => \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][4]~q\,
	datae => \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][3]~q\,
	dataf => \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][5]~q\,
	combout => \LEDR[0]~4_combout\);

-- Location: FF_X63_Y3_N50
\Receive_and_Shift:kbd_cmd_input[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Receive_and_Shift:kbd_cmd_input[0][2]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Receive_and_Shift:kbd_cmd_input[1][2]~q\);

-- Location: LABCELL_X63_Y3_N48
\LEDR[0]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~5_combout\ = ( \Receive_and_Shift:kbd_cmd_input[1][2]~q\ & ( (\Receive_and_Shift:kbd_cmd_input[0][0]~q\ & (\LEDR[0]~2_combout\ & (\LEDR[0]~3_combout\ & \LEDR[0]~4_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000100000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][0]~q\,
	datab => \ALT_INV_LEDR[0]~2_combout\,
	datac => \ALT_INV_LEDR[0]~3_combout\,
	datad => \ALT_INV_LEDR[0]~4_combout\,
	datae => \ALT_INV_Receive_and_Shift:kbd_cmd_input[1][2]~q\,
	combout => \LEDR[0]~5_combout\);

-- Location: LABCELL_X63_Y3_N30
\LEDR[0]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~8_combout\ = ( \LEDR[0]~reg0_q\ & ( \LEDR[0]~5_combout\ & ( (!\Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\) # ((!\LEDR[0]~1_combout\) # (\LEDR[0]~7_combout\)) ) ) ) # ( !\LEDR[0]~reg0_q\ & ( \LEDR[0]~5_combout\ & ( 
-- (\Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\ & (\LEDR[0]~7_combout\ & \LEDR[0]~1_combout\)) ) ) ) # ( \LEDR[0]~reg0_q\ & ( !\LEDR[0]~5_combout\ ) ) # ( !\LEDR[0]~reg0_q\ & ( !\LEDR[0]~5_combout\ & ( (\Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\ 
-- & (\LEDR[0]~7_combout\ & \LEDR[0]~1_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011111111111111111100000000000000111111111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Receive_and_Shift:kbd_cmd_input[0][7]~0_combout\,
	datac => \ALT_INV_LEDR[0]~7_combout\,
	datad => \ALT_INV_LEDR[0]~1_combout\,
	datae => \ALT_INV_LEDR[0]~reg0_q\,
	dataf => \ALT_INV_LEDR[0]~5_combout\,
	combout => \LEDR[0]~8_combout\);

-- Location: FF_X63_Y3_N31
\LEDR[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \LEDR[0]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \LEDR[0]~reg0_q\);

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

-- Location: LABCELL_X27_Y35_N3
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


