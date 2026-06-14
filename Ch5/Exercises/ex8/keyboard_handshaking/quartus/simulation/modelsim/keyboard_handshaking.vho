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

-- DATE "08/11/2022 23:11:03"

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

ENTITY 	keyboard_handshaking IS
    PORT (
	CLOCK_50M : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	HEX0 : OUT std_logic_vector(6 DOWNTO 0);
	HEX1 : OUT std_logic_vector(6 DOWNTO 0);
	HEX2 : OUT std_logic_vector(6 DOWNTO 0);
	HEX3 : OUT std_logic_vector(6 DOWNTO 0);
	ps2_clk : IN std_logic;
	ps2_dat : IN std_logic
	);
END keyboard_handshaking;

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
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2_dat	=>  Location: PIN_AA25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2_clk	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF keyboard_handshaking IS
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
SIGNAL \ps2keyboard|clk_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~2_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output~combout\ : std_logic;
SIGNAL \ps2_dat~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~feeder_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[3]~5_combout\ : std_logic;
SIGNAL \ps2keyboard|index~0_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|done~0_combout\ : std_logic;
SIGNAL \ps2keyboard|done~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|done~q\ : std_logic;
SIGNAL \ps2keyboard|ready~feeder_combout\ : std_logic;
SIGNAL \SV.chk2~q\ : std_logic;
SIGNAL \SV.ack1~feeder_combout\ : std_logic;
SIGNAL \SV.ack1~q\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \SV.rdy2~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \SV.rdy1~q\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \ack~feeder_combout\ : std_logic;
SIGNAL \ack~q\ : std_logic;
SIGNAL \ps2keyboard|ready~q\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \SV.chk1~q\ : std_logic;
SIGNAL \code_fifo[0][3]~DUPLICATE_q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~2_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[7]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][7]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[2]~6_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[2]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[2]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][2]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[5]~4_combout\ : std_logic;
SIGNAL \code_fifo[0][5]~q\ : std_logic;
SIGNAL \code_fifo[0][3]~q\ : std_logic;
SIGNAL \ps2keyboard|Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[1]~7_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[1]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[0][1]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[6]~3_combout\ : std_logic;
SIGNAL \code_fifo[0][6]~q\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[4]~1_combout\ : std_logic;
SIGNAL \code_fifo[0][4]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[0]~0_combout\ : std_logic;
SIGNAL \code_fifo[0][0]~q\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \code_fifo[1][0]~DUPLICATE_q\ : std_logic;
SIGNAL \code_fifo[1][1]~q\ : std_logic;
SIGNAL \code_fifo[2][1]~q\ : std_logic;
SIGNAL \code_fifo[2][0]~q\ : std_logic;
SIGNAL \Equal4~1_combout\ : std_logic;
SIGNAL \code_fifo[1][1]~DUPLICATE_q\ : std_logic;
SIGNAL \code_fifo[1][5]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[1][5]~q\ : std_logic;
SIGNAL \code_fifo[1][6]~DUPLICATE_q\ : std_logic;
SIGNAL \code_fifo[1][2]~DUPLICATE_q\ : std_logic;
SIGNAL \code_fifo[1][7]~q\ : std_logic;
SIGNAL \code_fifo[1][3]~q\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \code_fifo[1][4]~q\ : std_logic;
SIGNAL \code_fifo[2][3]~q\ : std_logic;
SIGNAL \code_fifo[2][4]~q\ : std_logic;
SIGNAL \code_fifo[2][5]~q\ : std_logic;
SIGNAL \code_fifo[2][7]~q\ : std_logic;
SIGNAL \code_fifo[2][2]~q\ : std_logic;
SIGNAL \code_fifo[2][6]~q\ : std_logic;
SIGNAL \Equal4~0_combout\ : std_logic;
SIGNAL \prev_oneB_make_code[7]~1_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \prev_twoB_make_code[15]~0_combout\ : std_logic;
SIGNAL \prev_twoB_make_code[14]~feeder_combout\ : std_logic;
SIGNAL \prev_twoB_make_code[15]~2_combout\ : std_logic;
SIGNAL \code_fifo[1][0]~q\ : std_logic;
SIGNAL \prev_twoB_make_code[15]~1_combout\ : std_logic;
SIGNAL \prev_twoB_make_code[11]~feeder_combout\ : std_logic;
SIGNAL \prev_twoB_make_code[15]~3_combout\ : std_logic;
SIGNAL \prev_twoB_make_code[15]~4_combout\ : std_logic;
SIGNAL \Equal3~2_combout\ : std_logic;
SIGNAL \Equal3~0_combout\ : std_logic;
SIGNAL \Equal3~1_combout\ : std_logic;
SIGNAL \Equal3~7_combout\ : std_logic;
SIGNAL \disp_buf[9]~1_combout\ : std_logic;
SIGNAL \prev_twoB_make_code[15]~5_combout\ : std_logic;
SIGNAL \Equal3~3_combout\ : std_logic;
SIGNAL \Equal3~4_combout\ : std_logic;
SIGNAL \Equal3~5_combout\ : std_logic;
SIGNAL \Equal3~6_combout\ : std_logic;
SIGNAL \Receive_and_Shift~0_combout\ : std_logic;
SIGNAL \Equal8~1_combout\ : std_logic;
SIGNAL \Equal8~0_combout\ : std_logic;
SIGNAL \Equal8~3_combout\ : std_logic;
SIGNAL \prev_oneB_make_code[7]~2_combout\ : std_logic;
SIGNAL \Equal8~2_combout\ : std_logic;
SIGNAL \prev_oneB_make_code~0_combout\ : std_logic;
SIGNAL \disp_buf[1]~0_combout\ : std_logic;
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
SIGNAL \code_fifo[1][2]~q\ : std_logic;
SIGNAL \disp_buf[10]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[9]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[11]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[11]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[8]~feeder_combout\ : std_logic;
SIGNAL \display2|aout[0]~0_combout\ : std_logic;
SIGNAL \display2|aout[1]~1_combout\ : std_logic;
SIGNAL \display2|aout[2]~2_combout\ : std_logic;
SIGNAL \display2|aout[3]~3_combout\ : std_logic;
SIGNAL \display2|aout[4]~4_combout\ : std_logic;
SIGNAL \display2|aout[5]~5_combout\ : std_logic;
SIGNAL \display2|aout[6]~6_combout\ : std_logic;
SIGNAL \code_fifo[1][6]~q\ : std_logic;
SIGNAL \disp_buf[14]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[13]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[15]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[12]~feeder_combout\ : std_logic;
SIGNAL \display3|aout[0]~0_combout\ : std_logic;
SIGNAL \display3|aout[1]~1_combout\ : std_logic;
SIGNAL \display3|aout[2]~2_combout\ : std_logic;
SIGNAL \display3|aout[3]~3_combout\ : std_logic;
SIGNAL \display3|aout[4]~4_combout\ : std_logic;
SIGNAL \display3|aout[5]~5_combout\ : std_logic;
SIGNAL \display3|aout[6]~6_combout\ : std_logic;
SIGNAL disp_buf : std_logic_vector(15 DOWNTO 0);
SIGNAL \ps2keyboard|clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL prev_oneB_make_code : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL prev_twoB_make_code : std_logic_vector(15 DOWNTO 0);
SIGNAL \ps2keyboard|scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL ALT_INV_disp_buf : std_logic_vector(15 DOWNTO 0);
SIGNAL ALT_INV_prev_twoB_make_code : std_logic_vector(15 DOWNTO 0);
SIGNAL ALT_INV_prev_oneB_make_code : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_code_fifo[0][3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][2]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][6]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][0]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[11]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_ps2_clk~input_o\ : std_logic;
SIGNAL \ALT_INV_ps2_dat~input_o\ : std_logic;
SIGNAL \ALT_INV_SV.ack1~q\ : std_logic;
SIGNAL \ALT_INV_Selector5~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_done~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ps2keyboard|ALT_INV_rxbuf[2]~6_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.rdy2~q\ : std_logic;
SIGNAL \ALT_INV_ack~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_done~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[0]~0_combout\ : std_logic;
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
SIGNAL \ALT_INV_prev_twoB_make_code[15]~4_combout\ : std_logic;
SIGNAL \ALT_INV_prev_twoB_make_code[15]~3_combout\ : std_logic;
SIGNAL \ALT_INV_prev_twoB_make_code[15]~2_combout\ : std_logic;
SIGNAL \ALT_INV_prev_twoB_make_code[15]~1_combout\ : std_logic;
SIGNAL \ALT_INV_disp_buf[9]~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~7_combout\ : std_logic;
SIGNAL \ALT_INV_Equal8~3_combout\ : std_logic;
SIGNAL \ALT_INV_Receive_and_Shift~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.chk1~q\ : std_logic;
SIGNAL \ALT_INV_prev_oneB_make_code[7]~1_combout\ : std_logic;
SIGNAL \ALT_INV_SV.chk2~q\ : std_logic;
SIGNAL \ALT_INV_Equal3~6_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~5_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~4_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~3_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal3~0_combout\ : std_logic;
SIGNAL \ALT_INV_prev_oneB_make_code~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal8~2_combout\ : std_logic;
SIGNAL \ALT_INV_Equal8~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal8~0_combout\ : std_logic;
SIGNAL \ALT_INV_prev_twoB_make_code[15]~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal4~1_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][0]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][1]~q\ : std_logic;
SIGNAL \ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][2]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][3]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][4]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][5]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][6]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[2][7]~q\ : std_logic;
SIGNAL \ALT_INV_Equal2~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][1]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][2]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][3]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][5]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][6]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][7]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][4]~q\ : std_logic;
SIGNAL \ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][1]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][2]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][3]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][5]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][6]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][7]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[1][4]~q\ : std_logic;
SIGNAL \ALT_INV_code_fifo[0][0]~q\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_KEY <= KEY;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
ww_ps2_clk <= ps2_clk;
ww_ps2_dat <= ps2_dat;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
ALT_INV_disp_buf(5) <= NOT disp_buf(5);
ALT_INV_disp_buf(6) <= NOT disp_buf(6);
ALT_INV_disp_buf(7) <= NOT disp_buf(7);
ALT_INV_disp_buf(4) <= NOT disp_buf(4);
ALT_INV_disp_buf(1) <= NOT disp_buf(1);
ALT_INV_disp_buf(2) <= NOT disp_buf(2);
ALT_INV_disp_buf(3) <= NOT disp_buf(3);
ALT_INV_disp_buf(0) <= NOT disp_buf(0);
ALT_INV_prev_twoB_make_code(13) <= NOT prev_twoB_make_code(13);
ALT_INV_prev_twoB_make_code(12) <= NOT prev_twoB_make_code(12);
ALT_INV_prev_twoB_make_code(11) <= NOT prev_twoB_make_code(11);
ALT_INV_prev_twoB_make_code(10) <= NOT prev_twoB_make_code(10);
ALT_INV_prev_twoB_make_code(9) <= NOT prev_twoB_make_code(9);
ALT_INV_prev_twoB_make_code(8) <= NOT prev_twoB_make_code(8);
ALT_INV_prev_twoB_make_code(15) <= NOT prev_twoB_make_code(15);
ALT_INV_prev_twoB_make_code(14) <= NOT prev_twoB_make_code(14);
ALT_INV_prev_twoB_make_code(5) <= NOT prev_twoB_make_code(5);
ALT_INV_prev_twoB_make_code(4) <= NOT prev_twoB_make_code(4);
ALT_INV_prev_twoB_make_code(3) <= NOT prev_twoB_make_code(3);
ALT_INV_prev_twoB_make_code(2) <= NOT prev_twoB_make_code(2);
ALT_INV_prev_twoB_make_code(1) <= NOT prev_twoB_make_code(1);
ALT_INV_prev_twoB_make_code(0) <= NOT prev_twoB_make_code(0);
ALT_INV_prev_twoB_make_code(7) <= NOT prev_twoB_make_code(7);
ALT_INV_prev_twoB_make_code(6) <= NOT prev_twoB_make_code(6);
ALT_INV_prev_oneB_make_code(5) <= NOT prev_oneB_make_code(5);
ALT_INV_prev_oneB_make_code(4) <= NOT prev_oneB_make_code(4);
ALT_INV_prev_oneB_make_code(3) <= NOT prev_oneB_make_code(3);
ALT_INV_prev_oneB_make_code(2) <= NOT prev_oneB_make_code(2);
ALT_INV_prev_oneB_make_code(1) <= NOT prev_oneB_make_code(1);
ALT_INV_prev_oneB_make_code(0) <= NOT prev_oneB_make_code(0);
ALT_INV_prev_oneB_make_code(7) <= NOT prev_oneB_make_code(7);
ALT_INV_prev_oneB_make_code(6) <= NOT prev_oneB_make_code(6);
ALT_INV_disp_buf(13) <= NOT disp_buf(13);
ALT_INV_disp_buf(14) <= NOT disp_buf(14);
ALT_INV_disp_buf(12) <= NOT disp_buf(12);
ALT_INV_disp_buf(15) <= NOT disp_buf(15);
ALT_INV_disp_buf(9) <= NOT disp_buf(9);
ALT_INV_disp_buf(10) <= NOT disp_buf(10);
ALT_INV_disp_buf(11) <= NOT disp_buf(11);
ALT_INV_disp_buf(8) <= NOT disp_buf(8);
\ALT_INV_code_fifo[0][3]~DUPLICATE_q\ <= NOT \code_fifo[0][3]~DUPLICATE_q\;
\ALT_INV_code_fifo[1][1]~DUPLICATE_q\ <= NOT \code_fifo[1][1]~DUPLICATE_q\;
\ALT_INV_code_fifo[1][2]~DUPLICATE_q\ <= NOT \code_fifo[1][2]~DUPLICATE_q\;
\ALT_INV_code_fifo[1][6]~DUPLICATE_q\ <= NOT \code_fifo[1][6]~DUPLICATE_q\;
\ALT_INV_code_fifo[1][0]~DUPLICATE_q\ <= NOT \code_fifo[1][0]~DUPLICATE_q\;
\ALT_INV_disp_buf[11]~DUPLICATE_q\ <= NOT \disp_buf[11]~DUPLICATE_q\;
\ALT_INV_ps2_clk~input_o\ <= NOT \ps2_clk~input_o\;
\ALT_INV_ps2_dat~input_o\ <= NOT \ps2_dat~input_o\;
\ALT_INV_SV.ack1~q\ <= NOT \SV.ack1~q\;
\ALT_INV_Selector5~0_combout\ <= NOT \Selector5~0_combout\;
\ps2keyboard|ALT_INV_done~0_combout\ <= NOT \ps2keyboard|done~0_combout\;
\ps2keyboard|ALT_INV_Equal1~1_combout\ <= NOT \ps2keyboard|Equal1~1_combout\;
\ps2keyboard|ALT_INV_Equal0~1_combout\ <= NOT \ps2keyboard|Equal0~1_combout\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~1_combout\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_shift\(4) <= NOT \ps2keyboard|clk_debounce|shift\(4);
\ps2keyboard|clk_debounce|ALT_INV_shift\(3) <= NOT \ps2keyboard|clk_debounce|shift\(3);
\ps2keyboard|clk_debounce|ALT_INV_shift\(2) <= NOT \ps2keyboard|clk_debounce|shift\(2);
\ps2keyboard|clk_debounce|ALT_INV_shift\(1) <= NOT \ps2keyboard|clk_debounce|shift\(1);
\ps2keyboard|clk_debounce|ALT_INV_shift\(0) <= NOT \ps2keyboard|clk_debounce|shift\(0);
\ps2keyboard|ALT_INV_rxbuf[2]~6_combout\ <= NOT \ps2keyboard|rxbuf[2]~6_combout\;
\ps2keyboard|ALT_INV_Equal0~0_combout\ <= NOT \ps2keyboard|Equal0~0_combout\;
\ALT_INV_SV.rdy2~q\ <= NOT \SV.rdy2~q\;
\ALT_INV_ack~q\ <= NOT \ack~q\;
\ps2keyboard|ALT_INV_done~q\ <= NOT \ps2keyboard|done~q\;
\ps2keyboard|ALT_INV_receiver:index[4]~0_combout\ <= NOT \ps2keyboard|receiver:index[4]~0_combout\;
\ps2keyboard|ALT_INV_receiver:index[0]~0_combout\ <= NOT \ps2keyboard|receiver:index[0]~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_init_state~q\ <= NOT \ps2keyboard|clk_debounce|init_state~q\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ <= NOT \ps2keyboard|clk_debounce|output_deb~q\;
\ps2keyboard|ALT_INV_receiver~0_combout\ <= NOT \ps2keyboard|receiver~0_combout\;
\ps2keyboard|ALT_INV_Equal1~0_combout\ <= NOT \ps2keyboard|Equal1~0_combout\;
\ps2keyboard|ALT_INV_rxbuf\(1) <= NOT \ps2keyboard|rxbuf\(1);
\ps2keyboard|ALT_INV_rxbuf\(2) <= NOT \ps2keyboard|rxbuf\(2);
\ps2keyboard|ALT_INV_rxbuf\(3) <= NOT \ps2keyboard|rxbuf\(3);
\ps2keyboard|ALT_INV_rxbuf\(5) <= NOT \ps2keyboard|rxbuf\(5);
\ps2keyboard|ALT_INV_rxbuf\(6) <= NOT \ps2keyboard|rxbuf\(6);
\ps2keyboard|ALT_INV_rxbuf\(7) <= NOT \ps2keyboard|rxbuf\(7);
\ps2keyboard|ALT_INV_rxbuf\(4) <= NOT \ps2keyboard|rxbuf\(4);
\ALT_INV_SV.rdy1~q\ <= NOT \SV.rdy1~q\;
\ps2keyboard|ALT_INV_ready~q\ <= NOT \ps2keyboard|ready~q\;
\ps2keyboard|ALT_INV_receiver:index[1]~q\ <= NOT \ps2keyboard|receiver:index[1]~q\;
\ps2keyboard|ALT_INV_receiver:index[2]~q\ <= NOT \ps2keyboard|receiver:index[2]~q\;
\ps2keyboard|ALT_INV_receiver:index[3]~q\ <= NOT \ps2keyboard|receiver:index[3]~q\;
\ps2keyboard|ALT_INV_receiver:index[4]~q\ <= NOT \ps2keyboard|receiver:index[4]~q\;
\ps2keyboard|ALT_INV_receiver:index[0]~q\ <= NOT \ps2keyboard|receiver:index[0]~q\;
\ps2keyboard|ALT_INV_rxbuf\(0) <= NOT \ps2keyboard|rxbuf\(0);
\ALT_INV_prev_twoB_make_code[15]~4_combout\ <= NOT \prev_twoB_make_code[15]~4_combout\;
\ALT_INV_prev_twoB_make_code[15]~3_combout\ <= NOT \prev_twoB_make_code[15]~3_combout\;
\ALT_INV_prev_twoB_make_code[15]~2_combout\ <= NOT \prev_twoB_make_code[15]~2_combout\;
\ALT_INV_prev_twoB_make_code[15]~1_combout\ <= NOT \prev_twoB_make_code[15]~1_combout\;
\ALT_INV_disp_buf[9]~1_combout\ <= NOT \disp_buf[9]~1_combout\;
\ALT_INV_Equal3~7_combout\ <= NOT \Equal3~7_combout\;
\ALT_INV_Equal8~3_combout\ <= NOT \Equal8~3_combout\;
\ALT_INV_Receive_and_Shift~0_combout\ <= NOT \Receive_and_Shift~0_combout\;
\ALT_INV_SV.chk1~q\ <= NOT \SV.chk1~q\;
\ALT_INV_prev_oneB_make_code[7]~1_combout\ <= NOT \prev_oneB_make_code[7]~1_combout\;
\ALT_INV_SV.chk2~q\ <= NOT \SV.chk2~q\;
\ALT_INV_Equal3~6_combout\ <= NOT \Equal3~6_combout\;
\ALT_INV_Equal3~5_combout\ <= NOT \Equal3~5_combout\;
\ALT_INV_Equal3~4_combout\ <= NOT \Equal3~4_combout\;
\ALT_INV_Equal3~3_combout\ <= NOT \Equal3~3_combout\;
\ALT_INV_Equal3~2_combout\ <= NOT \Equal3~2_combout\;
\ALT_INV_Equal3~1_combout\ <= NOT \Equal3~1_combout\;
\ALT_INV_Equal3~0_combout\ <= NOT \Equal3~0_combout\;
\ALT_INV_prev_oneB_make_code~0_combout\ <= NOT \prev_oneB_make_code~0_combout\;
\ALT_INV_Equal8~2_combout\ <= NOT \Equal8~2_combout\;
\ALT_INV_Equal8~1_combout\ <= NOT \Equal8~1_combout\;
\ALT_INV_Equal8~0_combout\ <= NOT \Equal8~0_combout\;
\ALT_INV_prev_twoB_make_code[15]~0_combout\ <= NOT \prev_twoB_make_code[15]~0_combout\;
\ALT_INV_Equal4~1_combout\ <= NOT \Equal4~1_combout\;
\ALT_INV_code_fifo[2][0]~q\ <= NOT \code_fifo[2][0]~q\;
\ALT_INV_code_fifo[2][1]~q\ <= NOT \code_fifo[2][1]~q\;
\ALT_INV_Equal4~0_combout\ <= NOT \Equal4~0_combout\;
\ALT_INV_code_fifo[2][2]~q\ <= NOT \code_fifo[2][2]~q\;
\ALT_INV_code_fifo[2][3]~q\ <= NOT \code_fifo[2][3]~q\;
\ALT_INV_code_fifo[2][4]~q\ <= NOT \code_fifo[2][4]~q\;
\ALT_INV_code_fifo[2][5]~q\ <= NOT \code_fifo[2][5]~q\;
\ALT_INV_code_fifo[2][6]~q\ <= NOT \code_fifo[2][6]~q\;
\ALT_INV_code_fifo[2][7]~q\ <= NOT \code_fifo[2][7]~q\;
\ALT_INV_Equal2~1_combout\ <= NOT \Equal2~1_combout\;
\ALT_INV_Equal2~0_combout\ <= NOT \Equal2~0_combout\;
\ALT_INV_code_fifo[0][1]~q\ <= NOT \code_fifo[0][1]~q\;
\ALT_INV_code_fifo[0][2]~q\ <= NOT \code_fifo[0][2]~q\;
\ALT_INV_code_fifo[0][3]~q\ <= NOT \code_fifo[0][3]~q\;
\ALT_INV_code_fifo[0][5]~q\ <= NOT \code_fifo[0][5]~q\;
\ALT_INV_code_fifo[0][6]~q\ <= NOT \code_fifo[0][6]~q\;
\ALT_INV_code_fifo[0][7]~q\ <= NOT \code_fifo[0][7]~q\;
\ALT_INV_code_fifo[0][4]~q\ <= NOT \code_fifo[0][4]~q\;
\ALT_INV_Equal1~1_combout\ <= NOT \Equal1~1_combout\;
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ALT_INV_code_fifo[1][1]~q\ <= NOT \code_fifo[1][1]~q\;
\ALT_INV_code_fifo[1][2]~q\ <= NOT \code_fifo[1][2]~q\;
\ALT_INV_code_fifo[1][3]~q\ <= NOT \code_fifo[1][3]~q\;
\ALT_INV_code_fifo[1][5]~q\ <= NOT \code_fifo[1][5]~q\;
\ALT_INV_code_fifo[1][6]~q\ <= NOT \code_fifo[1][6]~q\;
\ALT_INV_code_fifo[1][7]~q\ <= NOT \code_fifo[1][7]~q\;
\ALT_INV_code_fifo[1][4]~q\ <= NOT \code_fifo[1][4]~q\;
\ALT_INV_code_fifo[0][0]~q\ <= NOT \code_fifo[0][0]~q\;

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

-- Location: LABCELL_X56_Y4_N3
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

-- Location: FF_X56_Y4_N5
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

-- Location: FF_X57_Y4_N35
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

-- Location: LABCELL_X56_Y4_N18
\ps2keyboard|clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~0_combout\ = ( \ps2keyboard|clk_debounce|shift\(0) & ( (\ps2keyboard|clk_debounce|init_state~q\) # (\ps2_clk~input_o\) ) ) # ( !\ps2keyboard|clk_debounce|shift\(0) & ( (\ps2_clk~input_o\ & 
-- !\ps2keyboard|clk_debounce|init_state~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000010100000101000001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_clk~input_o\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	combout => \ps2keyboard|clk_debounce|shift~0_combout\);

-- Location: FF_X56_Y4_N20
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

-- Location: LABCELL_X56_Y4_N48
\ps2keyboard|clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~1_combout\ = ( \ps2keyboard|clk_debounce|shift\(1) & ( (\ps2keyboard|clk_debounce|init_state~q\) # (\ps2_clk~input_o\) ) ) # ( !\ps2keyboard|clk_debounce|shift\(1) & ( (\ps2_clk~input_o\ & 
-- !\ps2keyboard|clk_debounce|init_state~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001000100010001000100010001110111011101110111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_clk~input_o\,
	datab => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|shift~1_combout\);

-- Location: FF_X57_Y4_N59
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

-- Location: LABCELL_X57_Y4_N45
\ps2keyboard|clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~2_combout\ = ( \ps2_clk~input_o\ & ( (!\ps2keyboard|clk_debounce|init_state~q\) # (\ps2keyboard|clk_debounce|shift\(2)) ) ) # ( !\ps2_clk~input_o\ & ( (\ps2keyboard|clk_debounce|init_state~q\ & 
-- \ps2keyboard|clk_debounce|shift\(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	dataf => \ALT_INV_ps2_clk~input_o\,
	combout => \ps2keyboard|clk_debounce|shift~2_combout\);

-- Location: FF_X57_Y4_N47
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

-- Location: LABCELL_X56_Y4_N0
\ps2keyboard|clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~3_combout\ = ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(3) ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_clk~input_o\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~3_combout\);

-- Location: FF_X56_Y4_N2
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

-- Location: LABCELL_X56_Y4_N30
\ps2keyboard|clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~1_combout\ = ( !\ps2keyboard|clk_debounce|shift\(4) & ( !\ps2keyboard|clk_debounce|shift\(1) & ( (!\ps2keyboard|clk_debounce|shift\(3) & (!\ps2keyboard|clk_debounce|shift\(2) & !\ps2keyboard|clk_debounce|shift\(0))) ) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datae => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|output_deb~1_combout\);

-- Location: LABCELL_X56_Y4_N45
\ps2keyboard|clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~0_combout\ = ( \ps2keyboard|clk_debounce|shift\(1) & ( (\ps2keyboard|clk_debounce|shift\(3) & (\ps2keyboard|clk_debounce|shift\(4) & \ps2keyboard|clk_debounce|shift\(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|output_deb~0_combout\);

-- Location: LABCELL_X56_Y4_N12
\ps2keyboard|clk_debounce|output_deb~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~2_combout\ = ( \ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|shift\(0) & ( (!\ps2keyboard|clk_debounce|init_state~q\ & (\ps2_clk~input_o\)) # (\ps2keyboard|clk_debounce|init_state~q\ & 
-- (((!\ps2keyboard|clk_debounce|output_deb~1_combout\) # (\ps2keyboard|clk_debounce|output_deb~0_combout\)))) ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|shift\(0) & ( (!\ps2keyboard|clk_debounce|init_state~q\ & 
-- (\ps2_clk~input_o\)) # (\ps2keyboard|clk_debounce|init_state~q\ & ((\ps2keyboard|clk_debounce|output_deb~0_combout\))) ) ) ) # ( \ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|shift\(0) & ( (!\ps2keyboard|clk_debounce|init_state~q\ 
-- & (\ps2_clk~input_o\)) # (\ps2keyboard|clk_debounce|init_state~q\ & ((!\ps2keyboard|clk_debounce|output_deb~1_combout\))) ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|shift\(0) & ( (\ps2_clk~input_o\ & 
-- !\ps2keyboard|clk_debounce|init_state~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000010111000101110001010000010111110101110001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_clk~input_o\,
	datab => \ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datad => \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\,
	datae => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	combout => \ps2keyboard|clk_debounce|output_deb~2_combout\);

-- Location: FF_X56_Y4_N14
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

-- Location: LABCELL_X56_Y4_N42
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

-- Location: LABCELL_X57_Y4_N48
\ps2keyboard|receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[0]~0_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[2]~q\ & ( (!\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & \ps2keyboard|receiver:index[0]~q\)) # 
-- (\ps2keyboard|receiver:index[3]~q\ & ((!\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[0]~q\ ) ) ) # ( \ps2keyboard|receiver:index[4]~q\ & ( 
-- !\ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[3]~q\ $ (!\ps2keyboard|receiver:index[0]~q\) ) ) ) # ( !\ps2keyboard|receiver:index[4]~q\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( ((!\ps2keyboard|receiver:index[3]~q\ & 
-- (!\ps2keyboard|receiver:index[1]~q\ & !\ps2_dat~input_o\))) # (\ps2keyboard|receiver:index[0]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000111100001111010110100101101000001111000011110101100001011000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|receiver:index[0]~0_combout\);

-- Location: LABCELL_X57_Y4_N0
\ps2keyboard|receiver:index[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[0]~feeder_combout\ = ( \ps2keyboard|receiver:index[0]~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~0_combout\,
	combout => \ps2keyboard|receiver:index[0]~feeder_combout\);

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

-- Location: FF_X57_Y4_N2
\ps2keyboard|receiver:index[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|receiver:index[0]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[0]~q\);

-- Location: LABCELL_X55_Y4_N6
\ps2keyboard|receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[4]~0_combout\ = ( \ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[4]~q\ & (((!\ps2keyboard|receiver:index[2]~q\) # (\ps2keyboard|receiver:index[3]~q\)) # 
-- (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[4]~q\ ) ) ) # ( \ps2keyboard|receiver:index[1]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[4]~q\ ) ) ) # 
-- ( !\ps2keyboard|receiver:index[1]~q\ & ( !\ps2_dat~input_o\ & ( ((!\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[3]~q\))) # (\ps2keyboard|receiver:index[4]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100110011001100110011001100110011001100110011000100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[4]~0_combout\);

-- Location: LABCELL_X55_Y4_N42
\ps2keyboard|receiver:index[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[4]~feeder_combout\ = ( \ps2keyboard|receiver:index[4]~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~0_combout\,
	combout => \ps2keyboard|receiver:index[4]~feeder_combout\);

-- Location: FF_X55_Y4_N44
\ps2keyboard|receiver:index[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|receiver:index[4]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[4]~q\);

-- Location: LABCELL_X57_Y4_N54
\ps2keyboard|receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[1]~0_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[1]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[3]~q\ & 
-- (\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[2]~q\) # (!\ps2keyboard|receiver:index[4]~q\)))) # (\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[1]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\))))) ) ) ) # ( 
-- \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[1]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[3]~q\ & (((!\ps2keyboard|receiver:index[2]~q\ & 
-- !\ps2keyboard|receiver:index[4]~q\)) # (\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[1]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001101100110001100110011001100110011011001000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[1]~0_combout\);

-- Location: FF_X56_Y4_N59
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

-- Location: LABCELL_X57_Y4_N24
\ps2keyboard|receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[3]~0_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[3]~q\ & 
-- (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[2]~q\)) # (\ps2keyboard|receiver:index[1]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[2]~q\ & ((!\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[2]~q\ & 
-- (\ps2keyboard|receiver:index[3]~q\)))) # (\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver:index[3]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010100010101010101010101010101010101000101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[3]~0_combout\);

-- Location: FF_X57_Y4_N53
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

-- Location: LABCELL_X57_Y4_N6
\ps2keyboard|receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[2]~0_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[2]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[3]~q\ & 
-- (\ps2keyboard|receiver:index[2]~q\ & ((!\ps2keyboard|receiver:index[1]~q\) # (!\ps2keyboard|receiver:index[4]~q\)))) # (\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[2]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\) # 
-- (\ps2keyboard|receiver:index[1]~q\))))) ) ) ) # ( \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[2]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[3]~q\ & 
-- (((!\ps2keyboard|receiver:index[1]~q\ & !\ps2keyboard|receiver:index[4]~q\)) # (\ps2keyboard|receiver:index[2]~q\))) # (\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[2]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\) # 
-- (\ps2keyboard|receiver:index[1]~q\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000111101001011000011110000111100001111010010010000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[2]~0_combout\);

-- Location: FF_X56_Y4_N53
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

-- Location: LABCELL_X57_Y4_N15
\ps2keyboard|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~0_combout\ = ( !\ps2keyboard|receiver:index[1]~q\ & ( !\ps2keyboard|receiver:index[0]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|Equal0~0_combout\);

-- Location: LABCELL_X57_Y4_N12
\ps2keyboard|receiver~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver~0_combout\ = ( \ps2keyboard|receiver:index[3]~q\ & ( \ps2keyboard|receiver:index[4]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard|receiver~0_combout\);

-- Location: LABCELL_X57_Y4_N36
\ps2keyboard|rxbuf[3]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[3]~5_combout\ = ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|Equal0~0_combout\ & \ps2keyboard|receiver~0_combout\))) # (\ps2keyboard|rxbuf\(3)) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(3) & 
-- ((!\ps2keyboard|receiver:index[2]~q\) # ((!\ps2keyboard|Equal0~0_combout\) # (!\ps2keyboard|receiver~0_combout\)))) ) )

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
	datad => \ps2keyboard|ALT_INV_receiver~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[3]~5_combout\);

-- Location: FF_X56_Y4_N56
\ps2keyboard|rxbuf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[3]~5_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(3));

-- Location: LABCELL_X55_Y4_N18
\ps2keyboard|index~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|index~0_combout\ = ( \ps2keyboard|receiver:index[1]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|receiver:index[4]~q\ & (\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[3]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|index~0_combout\);

-- Location: FF_X56_Y4_N34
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

-- Location: LABCELL_X57_Y4_N42
\ps2keyboard|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~1_combout\ = ( !\ps2keyboard|receiver:index[3]~q\ & ( (!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[4]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & !\ps2keyboard|receiver:index[1]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard|Equal0~1_combout\);

-- Location: LABCELL_X56_Y4_N57
\ps2keyboard|Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~1_combout\ = ( \ps2keyboard|receiver:index[1]~q\ & ( !\ps2keyboard|receiver:index[3]~q\ & ( (\ps2keyboard|receiver:index[2]~q\ & \ps2keyboard|receiver:index[4]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001010000010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard|Equal1~1_combout\);

-- Location: LABCELL_X57_Y4_N30
\ps2keyboard|done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|done~0_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|Equal0~1_combout\ & \ps2keyboard|done~q\) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|Equal0~1_combout\ & (((\ps2keyboard|Equal1~1_combout\ & 
-- \ps2_dat~input_o\)) # (\ps2keyboard|done~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000101010000010100000101000001010001010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal0~1_combout\,
	datab => \ps2keyboard|ALT_INV_Equal1~1_combout\,
	datac => \ps2keyboard|ALT_INV_done~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|done~0_combout\);

-- Location: LABCELL_X57_Y4_N3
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

-- Location: FF_X57_Y4_N5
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

-- Location: LABCELL_X56_Y3_N36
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

-- Location: FF_X51_Y3_N19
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

-- Location: LABCELL_X50_Y3_N39
\SV.ack1~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \SV.ack1~feeder_combout\ = ( \SV.chk2~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_SV.chk2~q\,
	combout => \SV.ack1~feeder_combout\);

-- Location: FF_X50_Y3_N40
\SV.ack1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \SV.ack1~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.ack1~q\);

-- Location: LABCELL_X50_Y3_N3
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = ( \SV.rdy2~q\ & ( \SV.ack1~q\ ) ) # ( !\SV.rdy2~q\ & ( \SV.ack1~q\ ) ) # ( \SV.rdy2~q\ & ( !\SV.ack1~q\ & ( \ps2keyboard|ready~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_ready~q\,
	datae => \ALT_INV_SV.rdy2~q\,
	dataf => \ALT_INV_SV.ack1~q\,
	combout => \Selector4~0_combout\);

-- Location: FF_X50_Y3_N4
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

-- Location: LABCELL_X51_Y3_N24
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

-- Location: FF_X51_Y3_N25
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

-- Location: LABCELL_X51_Y3_N15
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = ( \ps2keyboard|ready~q\ & ( \ack~q\ ) ) # ( !\ps2keyboard|ready~q\ & ( \ack~q\ & ( (\SV.rdy1~q\ & !\SV.rdy2~q\) ) ) ) # ( \ps2keyboard|ready~q\ & ( !\ack~q\ & ( (!\SV.chk2~q\ & (\SV.rdy1~q\ & (!\SV.rdy2~q\ & !\SV.chk1~q\))) ) ) ) # 
-- ( !\ps2keyboard|ready~q\ & ( !\ack~q\ & ( (!\SV.chk2~q\ & (\SV.rdy1~q\ & (!\SV.rdy2~q\ & !\SV.chk1~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000000000001000000000000000110000001100001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.chk2~q\,
	datab => \ALT_INV_SV.rdy1~q\,
	datac => \ALT_INV_SV.rdy2~q\,
	datad => \ALT_INV_SV.chk1~q\,
	datae => \ps2keyboard|ALT_INV_ready~q\,
	dataf => \ALT_INV_ack~q\,
	combout => \Selector5~0_combout\);

-- Location: LABCELL_X51_Y3_N21
\ack~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ack~feeder_combout\ = ( \Selector5~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Selector5~0_combout\,
	combout => \ack~feeder_combout\);

-- Location: FF_X51_Y3_N23
ack : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ack~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ack~q\);

-- Location: FF_X56_Y3_N37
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

-- Location: LABCELL_X51_Y3_N27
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

-- Location: FF_X51_Y3_N29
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

-- Location: FF_X53_Y3_N40
\code_fifo[0][3]~DUPLICATE\ : dffeas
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
	q => \code_fifo[0][3]~DUPLICATE_q\);

-- Location: LABCELL_X57_Y4_N21
\ps2keyboard|rxbuf[7]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~2_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver~0_combout\ & ( ((!\ps2keyboard|receiver:index[2]~q\ & \ps2keyboard|Equal0~0_combout\)) # (\ps2keyboard|rxbuf\(7)) ) ) ) # ( !\ps2_dat~input_o\ & ( 
-- \ps2keyboard|receiver~0_combout\ & ( (\ps2keyboard|rxbuf\(7) & ((!\ps2keyboard|Equal0~0_combout\) # (\ps2keyboard|receiver:index[2]~q\))) ) ) ) # ( \ps2_dat~input_o\ & ( !\ps2keyboard|receiver~0_combout\ & ( \ps2keyboard|rxbuf\(7) ) ) ) # ( 
-- !\ps2_dat~input_o\ & ( !\ps2keyboard|receiver~0_combout\ & ( \ps2keyboard|rxbuf\(7) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001101000011010010111100101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(7),
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver~0_combout\,
	combout => \ps2keyboard|rxbuf[7]~2_combout\);

-- Location: FF_X56_Y4_N50
\ps2keyboard|rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[7]~2_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(7));

-- Location: LABCELL_X56_Y4_N9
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

-- Location: FF_X56_Y4_N10
\ps2keyboard|scan_code[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[7]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(7));

-- Location: FF_X53_Y3_N4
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

-- Location: LABCELL_X55_Y4_N0
\ps2keyboard|rxbuf[2]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[2]~6_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver~0_combout\ & (\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|rxbuf\(2)) ) ) ) # ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(2) ) ) ) # ( \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(2) & ((!\ps2keyboard|receiver~0_combout\) # 
-- ((!\ps2keyboard|receiver:index[2]~q\) # (\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100100011001100110011001100110011011100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datab => \ps2keyboard|ALT_INV_rxbuf\(2),
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[2]~6_combout\);

-- Location: LABCELL_X56_Y4_N24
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

-- Location: FF_X56_Y4_N26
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

-- Location: LABCELL_X56_Y4_N36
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

-- Location: FF_X56_Y4_N38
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

-- Location: FF_X53_Y3_N28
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

-- Location: LABCELL_X55_Y4_N48
\ps2keyboard|rxbuf[5]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[5]~4_combout\ = ( \ps2keyboard|receiver~0_combout\ & ( \ps2_dat~input_o\ & ( ((!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & \ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|rxbuf\(5)) ) ) ) # ( 
-- !\ps2keyboard|receiver~0_combout\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( \ps2keyboard|receiver~0_combout\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(5) & (((!\ps2keyboard|receiver:index[1]~q\) # 
-- (\ps2keyboard|receiver:index[0]~q\)) # (\ps2keyboard|receiver:index[2]~q\))) ) ) ) # ( !\ps2keyboard|receiver~0_combout\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(5) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110001001100110011001100110011001110110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_rxbuf\(5),
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[5]~4_combout\);

-- Location: FF_X55_Y4_N23
\ps2keyboard|rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[5]~4_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(5));

-- Location: FF_X56_Y4_N46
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

-- Location: FF_X53_Y3_N22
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

-- Location: FF_X53_Y3_N41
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

-- Location: LABCELL_X55_Y4_N57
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

-- Location: LABCELL_X55_Y4_N54
\ps2keyboard|rxbuf[1]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[1]~7_combout\ = ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver~0_combout\ & (\ps2keyboard|Equal1~0_combout\ & !\ps2keyboard|receiver:index[0]~q\))) # (\ps2keyboard|rxbuf\(1)) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(1) & 
-- ((!\ps2keyboard|receiver~0_combout\) # ((!\ps2keyboard|Equal1~0_combout\) # (\ps2keyboard|receiver:index[0]~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111000001111000011100000111100011111000011110001111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datab => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(1),
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[1]~7_combout\);

-- Location: FF_X55_Y4_N41
\ps2keyboard|rxbuf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[1]~7_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(1));

-- Location: LABCELL_X56_Y4_N39
\ps2keyboard|scan_code[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[1]~feeder_combout\ = ( \ps2keyboard|rxbuf\(1) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf\(1),
	combout => \ps2keyboard|scan_code[1]~feeder_combout\);

-- Location: FF_X56_Y4_N40
\ps2keyboard|scan_code[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[1]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(1));

-- Location: FF_X53_Y3_N26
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

-- Location: LABCELL_X55_Y4_N12
\ps2keyboard|rxbuf[6]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[6]~3_combout\ = ( \ps2keyboard|receiver~0_combout\ & ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(6) ) ) ) # ( !\ps2keyboard|receiver~0_combout\ & ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(6) ) ) ) # ( 
-- \ps2keyboard|receiver~0_combout\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( (!\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|rxbuf\(6))) # (\ps2keyboard|receiver:index[0]~q\ & ((\ps2_dat~input_o\))))) # 
-- (\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|rxbuf\(6))) ) ) ) # ( !\ps2keyboard|receiver~0_combout\ & ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(6) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010100010101110101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_rxbuf\(6),
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_receiver~0_combout\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|rxbuf[6]~3_combout\);

-- Location: FF_X56_Y4_N29
\ps2keyboard|rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[6]~3_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(6));

-- Location: FF_X56_Y4_N8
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

-- Location: FF_X53_Y3_N20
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

-- Location: LABCELL_X53_Y3_N24
\Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = ( !\code_fifo[0][1]~q\ & ( \code_fifo[0][6]~q\ & ( (\code_fifo[0][7]~q\ & (!\code_fifo[0][2]~q\ & (\code_fifo[0][5]~q\ & !\code_fifo[0][3]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][7]~q\,
	datab => \ALT_INV_code_fifo[0][2]~q\,
	datac => \ALT_INV_code_fifo[0][5]~q\,
	datad => \ALT_INV_code_fifo[0][3]~q\,
	datae => \ALT_INV_code_fifo[0][1]~q\,
	dataf => \ALT_INV_code_fifo[0][6]~q\,
	combout => \Equal2~0_combout\);

-- Location: LABCELL_X55_Y4_N36
\ps2keyboard|rxbuf[4]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[4]~1_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver~0_combout\ & (\ps2keyboard|receiver:index[1]~q\ & !\ps2keyboard|receiver:index[2]~q\))) # (\ps2keyboard|rxbuf\(4)) ) ) ) # ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) ) # ( \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(4) & ((!\ps2keyboard|receiver~0_combout\) # 
-- ((!\ps2keyboard|receiver:index[1]~q\) # (\ps2keyboard|receiver:index[2]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001110111100000000111111110001000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(4),
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[4]~1_combout\);

-- Location: FF_X55_Y4_N47
\ps2keyboard|rxbuf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[4]~1_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(4));

-- Location: FF_X55_Y4_N4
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

-- Location: FF_X53_Y3_N46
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

-- Location: LABCELL_X55_Y4_N33
\ps2keyboard|rxbuf[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[0]~0_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|Equal1~0_combout\ & \ps2keyboard|receiver~0_combout\)) # (\ps2keyboard|rxbuf\(0)) ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( 
-- \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(0) ) ) ) # ( \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(0) & ((!\ps2keyboard|Equal1~0_combout\) # (!\ps2keyboard|receiver~0_combout\))) ) ) ) # ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(0) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101000001010101010101010101010101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_rxbuf\(0),
	datac => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datad => \ps2keyboard|ALT_INV_receiver~0_combout\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[0]~0_combout\);

-- Location: FF_X55_Y4_N38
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

-- Location: FF_X56_Y4_N37
\ps2keyboard|scan_code[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(0),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \ps2keyboard|index~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(0));

-- Location: FF_X53_Y3_N2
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

-- Location: LABCELL_X53_Y3_N33
\Equal2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = (\Equal2~0_combout\ & (\code_fifo[0][4]~q\ & !\code_fifo[0][0]~q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000000000001010000000000000101000000000000010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~0_combout\,
	datac => \ALT_INV_code_fifo[0][4]~q\,
	datad => \ALT_INV_code_fifo[0][0]~q\,
	combout => \Equal2~1_combout\);

-- Location: FF_X51_Y3_N37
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

-- Location: FF_X52_Y3_N34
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

-- Location: FF_X52_Y3_N28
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

-- Location: FF_X52_Y3_N50
\code_fifo[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][0]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][0]~q\);

-- Location: MLABCELL_X52_Y3_N48
\Equal4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~1_combout\ = ( !\code_fifo[2][0]~q\ & ( !\code_fifo[2][1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100000000000000000011001100110011000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[2][1]~q\,
	datae => \ALT_INV_code_fifo[2][0]~q\,
	combout => \Equal4~1_combout\);

-- Location: FF_X52_Y3_N35
\code_fifo[1][1]~DUPLICATE\ : dffeas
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
	q => \code_fifo[1][1]~DUPLICATE_q\);

-- Location: LABCELL_X51_Y3_N39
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

-- Location: FF_X51_Y3_N41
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

-- Location: FF_X52_Y3_N20
\code_fifo[1][6]~DUPLICATE\ : dffeas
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
	q => \code_fifo[1][6]~DUPLICATE_q\);

-- Location: FF_X52_Y3_N59
\code_fifo[1][2]~DUPLICATE\ : dffeas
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
	q => \code_fifo[1][2]~DUPLICATE_q\);

-- Location: FF_X51_Y3_N13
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

-- Location: FF_X52_Y3_N23
\code_fifo[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][3]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][3]~q\);

-- Location: MLABCELL_X52_Y3_N54
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( \code_fifo[1][7]~q\ & ( !\code_fifo[1][3]~q\ & ( (!\code_fifo[1][1]~DUPLICATE_q\ & (\code_fifo[1][5]~q\ & (\code_fifo[1][6]~DUPLICATE_q\ & !\code_fifo[1][2]~DUPLICATE_q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000100000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][1]~DUPLICATE_q\,
	datab => \ALT_INV_code_fifo[1][5]~q\,
	datac => \ALT_INV_code_fifo[1][6]~DUPLICATE_q\,
	datad => \ALT_INV_code_fifo[1][2]~DUPLICATE_q\,
	datae => \ALT_INV_code_fifo[1][7]~q\,
	dataf => \ALT_INV_code_fifo[1][3]~q\,
	combout => \Equal1~0_combout\);

-- Location: FF_X53_Y3_N38
\code_fifo[1][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][4]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[1][4]~q\);

-- Location: FF_X52_Y3_N52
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

-- Location: FF_X52_Y3_N17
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

-- Location: FF_X52_Y3_N14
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

-- Location: FF_X52_Y3_N32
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

-- Location: FF_X52_Y3_N26
\code_fifo[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][2]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][2]~q\);

-- Location: FF_X52_Y3_N8
\code_fifo[2][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][6]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \SV.chk1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \code_fifo[2][6]~q\);

-- Location: MLABCELL_X52_Y3_N24
\Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal4~0_combout\ = ( !\code_fifo[2][2]~q\ & ( \code_fifo[2][6]~q\ & ( (!\code_fifo[2][3]~q\ & (!\code_fifo[2][4]~q\ & (\code_fifo[2][5]~q\ & \code_fifo[2][7]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000010000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[2][3]~q\,
	datab => \ALT_INV_code_fifo[2][4]~q\,
	datac => \ALT_INV_code_fifo[2][5]~q\,
	datad => \ALT_INV_code_fifo[2][7]~q\,
	datae => \ALT_INV_code_fifo[2][2]~q\,
	dataf => \ALT_INV_code_fifo[2][6]~q\,
	combout => \Equal4~0_combout\);

-- Location: LABCELL_X53_Y3_N36
\prev_oneB_make_code[7]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_oneB_make_code[7]~1_combout\ = ( \code_fifo[1][4]~q\ & ( \Equal4~0_combout\ & ( (\SV.chk2~q\ & (((!\Equal1~0_combout\) # (\Equal4~1_combout\)) # (\code_fifo[1][0]~DUPLICATE_q\))) ) ) ) # ( !\code_fifo[1][4]~q\ & ( \Equal4~0_combout\ & ( \SV.chk2~q\ 
-- ) ) ) # ( \code_fifo[1][4]~q\ & ( !\Equal4~0_combout\ & ( (\SV.chk2~q\ & ((!\Equal1~0_combout\) # (\code_fifo[1][0]~DUPLICATE_q\))) ) ) ) # ( !\code_fifo[1][4]~q\ & ( !\Equal4~0_combout\ & ( \SV.chk2~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000010100001111000011110000111100000111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][0]~DUPLICATE_q\,
	datab => \ALT_INV_Equal4~1_combout\,
	datac => \ALT_INV_SV.chk2~q\,
	datad => \ALT_INV_Equal1~0_combout\,
	datae => \ALT_INV_code_fifo[1][4]~q\,
	dataf => \ALT_INV_Equal4~0_combout\,
	combout => \prev_oneB_make_code[7]~1_combout\);

-- Location: LABCELL_X51_Y3_N33
\Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = ( \Equal1~0_combout\ & ( (\code_fifo[1][4]~q\) # (\code_fifo[1][0]~DUPLICATE_q\) ) ) # ( !\Equal1~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[1][0]~DUPLICATE_q\,
	datac => \ALT_INV_code_fifo[1][4]~q\,
	dataf => \ALT_INV_Equal1~0_combout\,
	combout => \Equal1~1_combout\);

-- Location: LABCELL_X53_Y3_N42
\prev_twoB_make_code[15]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_twoB_make_code[15]~0_combout\ = ( \code_fifo[1][4]~q\ & ( (\Equal4~0_combout\ & (\Equal1~0_combout\ & (!\code_fifo[1][0]~DUPLICATE_q\ & \Equal4~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000001000000000000000000000000000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal4~0_combout\,
	datab => \ALT_INV_Equal1~0_combout\,
	datac => \ALT_INV_code_fifo[1][0]~DUPLICATE_q\,
	datad => \ALT_INV_Equal4~1_combout\,
	datae => \ALT_INV_code_fifo[1][4]~q\,
	combout => \prev_twoB_make_code[15]~0_combout\);

-- Location: MLABCELL_X52_Y3_N0
\prev_twoB_make_code[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_twoB_make_code[14]~feeder_combout\ = \code_fifo[1][6]~DUPLICATE_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_code_fifo[1][6]~DUPLICATE_q\,
	combout => \prev_twoB_make_code[14]~feeder_combout\);

-- Location: FF_X52_Y3_N37
\prev_twoB_make_code[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][7]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(15));

-- Location: FF_X52_Y3_N41
\prev_twoB_make_code[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][5]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(13));

-- Location: MLABCELL_X52_Y3_N12
\prev_twoB_make_code[15]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_twoB_make_code[15]~2_combout\ = ( \code_fifo[2][5]~q\ & ( prev_twoB_make_code(13) & ( (!prev_twoB_make_code(15) & (!\code_fifo[2][7]~q\ & (!\code_fifo[2][6]~q\ $ (prev_twoB_make_code(14))))) # (prev_twoB_make_code(15) & (\code_fifo[2][7]~q\ & 
-- (!\code_fifo[2][6]~q\ $ (prev_twoB_make_code(14))))) ) ) ) # ( !\code_fifo[2][5]~q\ & ( !prev_twoB_make_code(13) & ( (!prev_twoB_make_code(15) & (!\code_fifo[2][7]~q\ & (!\code_fifo[2][6]~q\ $ (prev_twoB_make_code(14))))) # (prev_twoB_make_code(15) & 
-- (\code_fifo[2][7]~q\ & (!\code_fifo[2][6]~q\ $ (prev_twoB_make_code(14))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001001000001000000000000000000000000000000001000001001000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_prev_twoB_make_code(15),
	datab => \ALT_INV_code_fifo[2][6]~q\,
	datac => ALT_INV_prev_twoB_make_code(14),
	datad => \ALT_INV_code_fifo[2][7]~q\,
	datae => \ALT_INV_code_fifo[2][5]~q\,
	dataf => ALT_INV_prev_twoB_make_code(13),
	combout => \prev_twoB_make_code[15]~2_combout\);

-- Location: FF_X51_Y3_N38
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

-- Location: FF_X52_Y3_N44
\prev_twoB_make_code[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][0]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(8));

-- Location: FF_X52_Y3_N4
\prev_twoB_make_code[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][1]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(9));

-- Location: MLABCELL_X52_Y3_N3
\prev_twoB_make_code[15]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_twoB_make_code[15]~1_combout\ = ( \code_fifo[2][1]~q\ & ( (\SV.chk2~q\ & (prev_twoB_make_code(9) & (!\code_fifo[2][0]~q\ $ (prev_twoB_make_code(8))))) ) ) # ( !\code_fifo[2][1]~q\ & ( (\SV.chk2~q\ & (!prev_twoB_make_code(9) & (!\code_fifo[2][0]~q\ $ 
-- (prev_twoB_make_code(8))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100100000000000010010000000000000000000010010000000000001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[2][0]~q\,
	datab => ALT_INV_prev_twoB_make_code(8),
	datac => \ALT_INV_SV.chk2~q\,
	datad => ALT_INV_prev_twoB_make_code(9),
	dataf => \ALT_INV_code_fifo[2][1]~q\,
	combout => \prev_twoB_make_code[15]~1_combout\);

-- Location: FF_X52_Y3_N2
\prev_twoB_make_code[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][2]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(10));

-- Location: FF_X52_Y3_N46
\prev_twoB_make_code[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[1][4]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(12));

-- Location: MLABCELL_X52_Y3_N36
\prev_twoB_make_code[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_twoB_make_code[11]~feeder_combout\ = \code_fifo[1][3]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_code_fifo[1][3]~q\,
	combout => \prev_twoB_make_code[11]~feeder_combout\);

-- Location: FF_X52_Y3_N38
\prev_twoB_make_code[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \prev_twoB_make_code[11]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(11));

-- Location: MLABCELL_X52_Y3_N45
\prev_twoB_make_code[15]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_twoB_make_code[15]~3_combout\ = ( prev_twoB_make_code(12) & ( prev_twoB_make_code(11) & ( (\code_fifo[2][4]~q\ & (\code_fifo[2][3]~q\ & (!\code_fifo[2][2]~q\ $ (prev_twoB_make_code(10))))) ) ) ) # ( !prev_twoB_make_code(12) & ( 
-- prev_twoB_make_code(11) & ( (!\code_fifo[2][4]~q\ & (\code_fifo[2][3]~q\ & (!\code_fifo[2][2]~q\ $ (prev_twoB_make_code(10))))) ) ) ) # ( prev_twoB_make_code(12) & ( !prev_twoB_make_code(11) & ( (\code_fifo[2][4]~q\ & (!\code_fifo[2][3]~q\ & 
-- (!\code_fifo[2][2]~q\ $ (prev_twoB_make_code(10))))) ) ) ) # ( !prev_twoB_make_code(12) & ( !prev_twoB_make_code(11) & ( (!\code_fifo[2][4]~q\ & (!\code_fifo[2][3]~q\ & (!\code_fifo[2][2]~q\ $ (prev_twoB_make_code(10))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000001000000001000000001000000001000000001000000001000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[2][2]~q\,
	datab => \ALT_INV_code_fifo[2][4]~q\,
	datac => \ALT_INV_code_fifo[2][3]~q\,
	datad => ALT_INV_prev_twoB_make_code(10),
	datae => ALT_INV_prev_twoB_make_code(12),
	dataf => ALT_INV_prev_twoB_make_code(11),
	combout => \prev_twoB_make_code[15]~3_combout\);

-- Location: MLABCELL_X52_Y3_N21
\prev_twoB_make_code[15]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_twoB_make_code[15]~4_combout\ = ( \prev_twoB_make_code[15]~3_combout\ & ( \Equal1~0_combout\ & ( (\prev_twoB_make_code[15]~2_combout\ & (\prev_twoB_make_code[15]~1_combout\ & ((\code_fifo[1][4]~q\) # (\code_fifo[1][0]~DUPLICATE_q\)))) ) ) ) # ( 
-- \prev_twoB_make_code[15]~3_combout\ & ( !\Equal1~0_combout\ & ( (\prev_twoB_make_code[15]~2_combout\ & \prev_twoB_make_code[15]~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000111100000000000000000000000000000111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][0]~DUPLICATE_q\,
	datab => \ALT_INV_code_fifo[1][4]~q\,
	datac => \ALT_INV_prev_twoB_make_code[15]~2_combout\,
	datad => \ALT_INV_prev_twoB_make_code[15]~1_combout\,
	datae => \ALT_INV_prev_twoB_make_code[15]~3_combout\,
	dataf => \ALT_INV_Equal1~0_combout\,
	combout => \prev_twoB_make_code[15]~4_combout\);

-- Location: FF_X51_Y3_N4
\prev_twoB_make_code[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][4]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(4));

-- Location: FF_X51_Y3_N55
\prev_twoB_make_code[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][5]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(5));

-- Location: FF_X51_Y3_N58
\prev_twoB_make_code[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][3]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(3));

-- Location: LABCELL_X51_Y3_N54
\Equal3~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~2_combout\ = ( \code_fifo[0][4]~q\ & ( \code_fifo[0][3]~DUPLICATE_q\ & ( (prev_twoB_make_code(4) & (prev_twoB_make_code(3) & (!prev_twoB_make_code(5) $ (\code_fifo[0][5]~q\)))) ) ) ) # ( !\code_fifo[0][4]~q\ & ( \code_fifo[0][3]~DUPLICATE_q\ & ( 
-- (!prev_twoB_make_code(4) & (prev_twoB_make_code(3) & (!prev_twoB_make_code(5) $ (\code_fifo[0][5]~q\)))) ) ) ) # ( \code_fifo[0][4]~q\ & ( !\code_fifo[0][3]~DUPLICATE_q\ & ( (prev_twoB_make_code(4) & (!prev_twoB_make_code(3) & (!prev_twoB_make_code(5) $ 
-- (\code_fifo[0][5]~q\)))) ) ) ) # ( !\code_fifo[0][4]~q\ & ( !\code_fifo[0][3]~DUPLICATE_q\ & ( (!prev_twoB_make_code(4) & (!prev_twoB_make_code(3) & (!prev_twoB_make_code(5) $ (\code_fifo[0][5]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000100000010000000001000000001000000000100000010000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_prev_twoB_make_code(4),
	datab => ALT_INV_prev_twoB_make_code(5),
	datac => ALT_INV_prev_twoB_make_code(3),
	datad => \ALT_INV_code_fifo[0][5]~q\,
	datae => \ALT_INV_code_fifo[0][4]~q\,
	dataf => \ALT_INV_code_fifo[0][3]~DUPLICATE_q\,
	combout => \Equal3~2_combout\);

-- Location: FF_X51_Y3_N31
\prev_twoB_make_code[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][6]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(6));

-- Location: FF_X51_Y3_N11
\prev_twoB_make_code[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][7]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(7));

-- Location: LABCELL_X51_Y3_N30
\Equal3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~0_combout\ = ( prev_twoB_make_code(7) & ( (\code_fifo[0][7]~q\ & (!prev_twoB_make_code(6) $ (\code_fifo[0][6]~q\))) ) ) # ( !prev_twoB_make_code(7) & ( (!\code_fifo[0][7]~q\ & (!prev_twoB_make_code(6) $ (\code_fifo[0][6]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000001010101000000000101001010000000001010101000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][7]~q\,
	datac => ALT_INV_prev_twoB_make_code(6),
	datad => \ALT_INV_code_fifo[0][6]~q\,
	dataf => ALT_INV_prev_twoB_make_code(7),
	combout => \Equal3~0_combout\);

-- Location: FF_X51_Y3_N49
\prev_twoB_make_code[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][2]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(2));

-- Location: FF_X51_Y3_N52
\prev_twoB_make_code[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][1]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(1));

-- Location: FF_X51_Y3_N44
\prev_twoB_make_code[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][0]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	sload => VCC,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(0));

-- Location: LABCELL_X51_Y3_N48
\Equal3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~1_combout\ = ( \code_fifo[0][2]~q\ & ( \code_fifo[0][1]~q\ & ( (prev_twoB_make_code(2) & (prev_twoB_make_code(1) & (!\code_fifo[0][0]~q\ $ (prev_twoB_make_code(0))))) ) ) ) # ( !\code_fifo[0][2]~q\ & ( \code_fifo[0][1]~q\ & ( 
-- (!prev_twoB_make_code(2) & (prev_twoB_make_code(1) & (!\code_fifo[0][0]~q\ $ (prev_twoB_make_code(0))))) ) ) ) # ( \code_fifo[0][2]~q\ & ( !\code_fifo[0][1]~q\ & ( (prev_twoB_make_code(2) & (!prev_twoB_make_code(1) & (!\code_fifo[0][0]~q\ $ 
-- (prev_twoB_make_code(0))))) ) ) ) # ( !\code_fifo[0][2]~q\ & ( !\code_fifo[0][1]~q\ & ( (!prev_twoB_make_code(2) & (!prev_twoB_make_code(1) & (!\code_fifo[0][0]~q\ $ (prev_twoB_make_code(0))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000001000000001000000001000000001000000001000000001000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][0]~q\,
	datab => ALT_INV_prev_twoB_make_code(2),
	datac => ALT_INV_prev_twoB_make_code(1),
	datad => ALT_INV_prev_twoB_make_code(0),
	datae => \ALT_INV_code_fifo[0][2]~q\,
	dataf => \ALT_INV_code_fifo[0][1]~q\,
	combout => \Equal3~1_combout\);

-- Location: LABCELL_X51_Y3_N0
\Equal3~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~7_combout\ = ( \Equal3~1_combout\ & ( (\Equal3~2_combout\ & \Equal3~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Equal3~2_combout\,
	datad => \ALT_INV_Equal3~0_combout\,
	dataf => \ALT_INV_Equal3~1_combout\,
	combout => \Equal3~7_combout\);

-- Location: LABCELL_X51_Y3_N3
\disp_buf[9]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[9]~1_combout\ = ( \Equal1~0_combout\ & ( (\SV.chk2~q\ & (!\code_fifo[1][0]~DUPLICATE_q\ & !\code_fifo[1][4]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000000010000000100000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.chk2~q\,
	datab => \ALT_INV_code_fifo[1][0]~DUPLICATE_q\,
	datac => \ALT_INV_code_fifo[1][4]~q\,
	dataf => \ALT_INV_Equal1~0_combout\,
	combout => \disp_buf[9]~1_combout\);

-- Location: LABCELL_X51_Y3_N45
\prev_twoB_make_code[15]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_twoB_make_code[15]~5_combout\ = ( \disp_buf[9]~1_combout\ & ( \Equal3~6_combout\ & ( (\prev_twoB_make_code[15]~4_combout\ & (\prev_twoB_make_code[15]~0_combout\ & \Equal3~7_combout\)) ) ) ) # ( !\disp_buf[9]~1_combout\ & ( \Equal3~6_combout\ & ( 
-- (\prev_twoB_make_code[15]~4_combout\ & (\prev_twoB_make_code[15]~0_combout\ & \Equal3~7_combout\)) ) ) ) # ( \disp_buf[9]~1_combout\ & ( !\Equal3~6_combout\ & ( (!\Equal2~1_combout\) # ((\prev_twoB_make_code[15]~4_combout\ & 
-- (\prev_twoB_make_code[15]~0_combout\ & \Equal3~7_combout\))) ) ) ) # ( !\disp_buf[9]~1_combout\ & ( !\Equal3~6_combout\ & ( (\prev_twoB_make_code[15]~4_combout\ & (\prev_twoB_make_code[15]~0_combout\ & \Equal3~7_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000001111111110000000100000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_prev_twoB_make_code[15]~4_combout\,
	datab => \ALT_INV_prev_twoB_make_code[15]~0_combout\,
	datac => \ALT_INV_Equal3~7_combout\,
	datad => \ALT_INV_Equal2~1_combout\,
	datae => \ALT_INV_disp_buf[9]~1_combout\,
	dataf => \ALT_INV_Equal3~6_combout\,
	combout => \prev_twoB_make_code[15]~5_combout\);

-- Location: FF_X52_Y3_N1
\prev_twoB_make_code[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \prev_twoB_make_code[14]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \Equal1~1_combout\,
	ena => \prev_twoB_make_code[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_twoB_make_code(14));

-- Location: MLABCELL_X52_Y3_N39
\Equal3~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~3_combout\ = ( \code_fifo[1][6]~DUPLICATE_q\ & ( (prev_twoB_make_code(14) & (!prev_twoB_make_code(15) $ (\code_fifo[1][7]~q\))) ) ) # ( !\code_fifo[1][6]~DUPLICATE_q\ & ( (!prev_twoB_make_code(14) & (!prev_twoB_make_code(15) $ 
-- (\code_fifo[1][7]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000001010101000000000101001010000000001010101000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_prev_twoB_make_code(14),
	datac => ALT_INV_prev_twoB_make_code(15),
	datad => \ALT_INV_code_fifo[1][7]~q\,
	dataf => \ALT_INV_code_fifo[1][6]~DUPLICATE_q\,
	combout => \Equal3~3_combout\);

-- Location: MLABCELL_X52_Y3_N6
\Equal3~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~4_combout\ = ( prev_twoB_make_code(10) & ( \code_fifo[1][1]~DUPLICATE_q\ & ( (prev_twoB_make_code(9) & (\code_fifo[1][2]~DUPLICATE_q\ & (!prev_twoB_make_code(8) $ (\code_fifo[1][0]~DUPLICATE_q\)))) ) ) ) # ( !prev_twoB_make_code(10) & ( 
-- \code_fifo[1][1]~DUPLICATE_q\ & ( (prev_twoB_make_code(9) & (!\code_fifo[1][2]~DUPLICATE_q\ & (!prev_twoB_make_code(8) $ (\code_fifo[1][0]~DUPLICATE_q\)))) ) ) ) # ( prev_twoB_make_code(10) & ( !\code_fifo[1][1]~DUPLICATE_q\ & ( (!prev_twoB_make_code(9) & 
-- (\code_fifo[1][2]~DUPLICATE_q\ & (!prev_twoB_make_code(8) $ (\code_fifo[1][0]~DUPLICATE_q\)))) ) ) ) # ( !prev_twoB_make_code(10) & ( !\code_fifo[1][1]~DUPLICATE_q\ & ( (!prev_twoB_make_code(9) & (!\code_fifo[1][2]~DUPLICATE_q\ & (!prev_twoB_make_code(8) 
-- $ (\code_fifo[1][0]~DUPLICATE_q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000001000000000000000001000001001000001000000000000000001000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_prev_twoB_make_code(9),
	datab => ALT_INV_prev_twoB_make_code(8),
	datac => \ALT_INV_code_fifo[1][0]~DUPLICATE_q\,
	datad => \ALT_INV_code_fifo[1][2]~DUPLICATE_q\,
	datae => ALT_INV_prev_twoB_make_code(10),
	dataf => \ALT_INV_code_fifo[1][1]~DUPLICATE_q\,
	combout => \Equal3~4_combout\);

-- Location: MLABCELL_X52_Y3_N30
\Equal3~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~5_combout\ = ( \code_fifo[1][4]~q\ & ( \code_fifo[1][5]~q\ & ( (prev_twoB_make_code(13) & (prev_twoB_make_code(12) & (!\code_fifo[1][3]~q\ $ (prev_twoB_make_code(11))))) ) ) ) # ( !\code_fifo[1][4]~q\ & ( \code_fifo[1][5]~q\ & ( 
-- (prev_twoB_make_code(13) & (!prev_twoB_make_code(12) & (!\code_fifo[1][3]~q\ $ (prev_twoB_make_code(11))))) ) ) ) # ( \code_fifo[1][4]~q\ & ( !\code_fifo[1][5]~q\ & ( (!prev_twoB_make_code(13) & (prev_twoB_make_code(12) & (!\code_fifo[1][3]~q\ $ 
-- (prev_twoB_make_code(11))))) ) ) ) # ( !\code_fifo[1][4]~q\ & ( !\code_fifo[1][5]~q\ & ( (!prev_twoB_make_code(13) & (!prev_twoB_make_code(12) & (!\code_fifo[1][3]~q\ $ (prev_twoB_make_code(11))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000010000000000000000001000010000100001000000000000000000100001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][3]~q\,
	datab => ALT_INV_prev_twoB_make_code(13),
	datac => ALT_INV_prev_twoB_make_code(11),
	datad => ALT_INV_prev_twoB_make_code(12),
	datae => \ALT_INV_code_fifo[1][4]~q\,
	dataf => \ALT_INV_code_fifo[1][5]~q\,
	combout => \Equal3~5_combout\);

-- Location: LABCELL_X51_Y3_N6
\Equal3~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal3~6_combout\ = ( \Equal3~2_combout\ & ( \Equal3~1_combout\ & ( (\Equal3~3_combout\ & (\Equal3~4_combout\ & (\Equal3~5_combout\ & \Equal3~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal3~3_combout\,
	datab => \ALT_INV_Equal3~4_combout\,
	datac => \ALT_INV_Equal3~5_combout\,
	datad => \ALT_INV_Equal3~0_combout\,
	datae => \ALT_INV_Equal3~2_combout\,
	dataf => \ALT_INV_Equal3~1_combout\,
	combout => \Equal3~6_combout\);

-- Location: LABCELL_X53_Y3_N57
\Receive_and_Shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Receive_and_Shift~0_combout\ = ( \code_fifo[1][4]~q\ & ( !\code_fifo[1][0]~DUPLICATE_q\ & ( (\Equal1~0_combout\ & ((!\Equal4~0_combout\) # (!\Equal4~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011100000111000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal4~0_combout\,
	datab => \ALT_INV_Equal4~1_combout\,
	datac => \ALT_INV_Equal1~0_combout\,
	datae => \ALT_INV_code_fifo[1][4]~q\,
	dataf => \ALT_INV_code_fifo[1][0]~DUPLICATE_q\,
	combout => \Receive_and_Shift~0_combout\);

-- Location: FF_X53_Y3_N14
\prev_oneB_make_code[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][1]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Receive_and_Shift~0_combout\,
	sload => VCC,
	ena => \prev_oneB_make_code[7]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_oneB_make_code(1));

-- Location: FF_X53_Y3_N16
\prev_oneB_make_code[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][2]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Receive_and_Shift~0_combout\,
	sload => VCC,
	ena => \prev_oneB_make_code[7]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_oneB_make_code(2));

-- Location: FF_X53_Y3_N7
\prev_oneB_make_code[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][0]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Receive_and_Shift~0_combout\,
	sload => VCC,
	ena => \prev_oneB_make_code[7]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_oneB_make_code(0));

-- Location: LABCELL_X53_Y3_N15
\Equal8~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal8~1_combout\ = ( prev_oneB_make_code(0) & ( \code_fifo[0][2]~q\ & ( (\code_fifo[0][0]~q\ & (prev_oneB_make_code(2) & (!prev_oneB_make_code(1) $ (\code_fifo[0][1]~q\)))) ) ) ) # ( !prev_oneB_make_code(0) & ( \code_fifo[0][2]~q\ & ( 
-- (!\code_fifo[0][0]~q\ & (prev_oneB_make_code(2) & (!prev_oneB_make_code(1) $ (\code_fifo[0][1]~q\)))) ) ) ) # ( prev_oneB_make_code(0) & ( !\code_fifo[0][2]~q\ & ( (\code_fifo[0][0]~q\ & (!prev_oneB_make_code(2) & (!prev_oneB_make_code(1) $ 
-- (\code_fifo[0][1]~q\)))) ) ) ) # ( !prev_oneB_make_code(0) & ( !\code_fifo[0][2]~q\ & ( (!\code_fifo[0][0]~q\ & (!prev_oneB_make_code(2) & (!prev_oneB_make_code(1) $ (\code_fifo[0][1]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000100000010000000001000000001000000000100000010000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][0]~q\,
	datab => ALT_INV_prev_oneB_make_code(1),
	datac => ALT_INV_prev_oneB_make_code(2),
	datad => \ALT_INV_code_fifo[0][1]~q\,
	datae => ALT_INV_prev_oneB_make_code(0),
	dataf => \ALT_INV_code_fifo[0][2]~q\,
	combout => \Equal8~1_combout\);

-- Location: FF_X53_Y3_N32
\prev_oneB_make_code[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][6]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Receive_and_Shift~0_combout\,
	sload => VCC,
	ena => \prev_oneB_make_code[7]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_oneB_make_code(6));

-- Location: FF_X53_Y3_N35
\prev_oneB_make_code[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][7]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Receive_and_Shift~0_combout\,
	sload => VCC,
	ena => \prev_oneB_make_code[7]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_oneB_make_code(7));

-- Location: LABCELL_X53_Y3_N30
\Equal8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal8~0_combout\ = ( \code_fifo[0][7]~q\ & ( (prev_oneB_make_code(7) & (!prev_oneB_make_code(6) $ (\code_fifo[0][6]~q\))) ) ) # ( !\code_fifo[0][7]~q\ & ( (!prev_oneB_make_code(7) & (!prev_oneB_make_code(6) $ (\code_fifo[0][6]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000110000110000000011000000001100000000110000110000000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_prev_oneB_make_code(6),
	datac => ALT_INV_prev_oneB_make_code(7),
	datad => \ALT_INV_code_fifo[0][6]~q\,
	dataf => \ALT_INV_code_fifo[0][7]~q\,
	combout => \Equal8~0_combout\);

-- Location: LABCELL_X53_Y3_N9
\Equal8~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal8~3_combout\ = ( \Equal8~0_combout\ & ( (\Equal8~2_combout\ & \Equal8~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal8~2_combout\,
	datab => \ALT_INV_Equal8~1_combout\,
	dataf => \ALT_INV_Equal8~0_combout\,
	combout => \Equal8~3_combout\);

-- Location: LABCELL_X53_Y3_N0
\prev_oneB_make_code[7]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_oneB_make_code[7]~2_combout\ = ( \Receive_and_Shift~0_combout\ & ( \prev_twoB_make_code[15]~0_combout\ & ( (\SV.chk2~q\ & \Equal8~3_combout\) ) ) ) # ( \Receive_and_Shift~0_combout\ & ( !\prev_twoB_make_code[15]~0_combout\ & ( (\SV.chk2~q\ & 
-- \Equal8~3_combout\) ) ) ) # ( !\Receive_and_Shift~0_combout\ & ( !\prev_twoB_make_code[15]~0_combout\ & ( (\SV.chk2~q\ & (!\prev_oneB_make_code~0_combout\ & \Equal1~1_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000100000000000101010100000000000000000000000001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.chk2~q\,
	datab => \ALT_INV_prev_oneB_make_code~0_combout\,
	datac => \ALT_INV_Equal1~1_combout\,
	datad => \ALT_INV_Equal8~3_combout\,
	datae => \ALT_INV_Receive_and_Shift~0_combout\,
	dataf => \ALT_INV_prev_twoB_make_code[15]~0_combout\,
	combout => \prev_oneB_make_code[7]~2_combout\);

-- Location: FF_X53_Y3_N49
\prev_oneB_make_code[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][5]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Receive_and_Shift~0_combout\,
	sload => VCC,
	ena => \prev_oneB_make_code[7]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_oneB_make_code(5));

-- Location: FF_X53_Y3_N53
\prev_oneB_make_code[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][3]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Receive_and_Shift~0_combout\,
	sload => VCC,
	ena => \prev_oneB_make_code[7]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_oneB_make_code(3));

-- Location: FF_X53_Y3_N55
\prev_oneB_make_code[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][4]~q\,
	clrn => \KEY[0]~input_o\,
	sclr => \Receive_and_Shift~0_combout\,
	sload => VCC,
	ena => \prev_oneB_make_code[7]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => prev_oneB_make_code(4));

-- Location: LABCELL_X53_Y3_N48
\Equal8~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal8~2_combout\ = ( \code_fifo[0][4]~q\ & ( \code_fifo[0][3]~q\ & ( (prev_oneB_make_code(3) & (prev_oneB_make_code(4) & (!\code_fifo[0][5]~q\ $ (prev_oneB_make_code(5))))) ) ) ) # ( !\code_fifo[0][4]~q\ & ( \code_fifo[0][3]~q\ & ( 
-- (prev_oneB_make_code(3) & (!prev_oneB_make_code(4) & (!\code_fifo[0][5]~q\ $ (prev_oneB_make_code(5))))) ) ) ) # ( \code_fifo[0][4]~q\ & ( !\code_fifo[0][3]~q\ & ( (!prev_oneB_make_code(3) & (prev_oneB_make_code(4) & (!\code_fifo[0][5]~q\ $ 
-- (prev_oneB_make_code(5))))) ) ) ) # ( !\code_fifo[0][4]~q\ & ( !\code_fifo[0][3]~q\ & ( (!prev_oneB_make_code(3) & (!prev_oneB_make_code(4) & (!\code_fifo[0][5]~q\ $ (prev_oneB_make_code(5))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001000000000000000000001001000000001001000000000000000000001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[0][5]~q\,
	datab => ALT_INV_prev_oneB_make_code(5),
	datac => ALT_INV_prev_oneB_make_code(3),
	datad => ALT_INV_prev_oneB_make_code(4),
	datae => \ALT_INV_code_fifo[0][4]~q\,
	dataf => \ALT_INV_code_fifo[0][3]~q\,
	combout => \Equal8~2_combout\);

-- Location: LABCELL_X53_Y3_N6
\prev_oneB_make_code~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \prev_oneB_make_code~0_combout\ = ( \Equal8~0_combout\ & ( (!\Equal8~2_combout\ & (((\Equal2~0_combout\ & !\code_fifo[0][0]~q\)))) # (\Equal8~2_combout\ & (((\Equal2~0_combout\ & !\code_fifo[0][0]~q\)) # (\Equal8~1_combout\))) ) ) # ( !\Equal8~0_combout\ 
-- & ( (\Equal2~0_combout\ & !\code_fifo[0][0]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000011111000100010001111100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal8~2_combout\,
	datab => \ALT_INV_Equal8~1_combout\,
	datac => \ALT_INV_Equal2~0_combout\,
	datad => \ALT_INV_code_fifo[0][0]~q\,
	dataf => \ALT_INV_Equal8~0_combout\,
	combout => \prev_oneB_make_code~0_combout\);

-- Location: LABCELL_X53_Y3_N18
\disp_buf[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[1]~0_combout\ = ( !\Equal3~6_combout\ & ( \prev_oneB_make_code~0_combout\ & ( (!\Equal2~1_combout\ & (\prev_oneB_make_code[7]~1_combout\ & !\Equal1~1_combout\)) ) ) ) # ( \Equal3~6_combout\ & ( !\prev_oneB_make_code~0_combout\ & ( 
-- (\prev_oneB_make_code[7]~1_combout\ & (\Equal1~1_combout\ & !\prev_twoB_make_code[15]~0_combout\)) ) ) ) # ( !\Equal3~6_combout\ & ( !\prev_oneB_make_code~0_combout\ & ( (\prev_oneB_make_code[7]~1_combout\ & ((!\Equal1~1_combout\ & (!\Equal2~1_combout\)) 
-- # (\Equal1~1_combout\ & ((!\prev_twoB_make_code[15]~0_combout\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001100100000000000110000000000100000001000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal2~1_combout\,
	datab => \ALT_INV_prev_oneB_make_code[7]~1_combout\,
	datac => \ALT_INV_Equal1~1_combout\,
	datad => \ALT_INV_prev_twoB_make_code[15]~0_combout\,
	datae => \ALT_INV_Equal3~6_combout\,
	dataf => \ALT_INV_prev_oneB_make_code~0_combout\,
	combout => \disp_buf[1]~0_combout\);

-- Location: FF_X55_Y3_N5
\disp_buf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][3]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(3));

-- Location: FF_X55_Y3_N11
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

-- Location: FF_X55_Y3_N2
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

-- Location: FF_X55_Y3_N8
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

-- Location: LABCELL_X55_Y3_N15
\display0|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~0_combout\ = ( disp_buf(2) & ( (!disp_buf(1) & (!disp_buf(3) $ (disp_buf(0)))) ) ) # ( !disp_buf(2) & ( (disp_buf(0) & (!disp_buf(3) $ (disp_buf(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010011001000000001001100110001000010001001000100001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(1),
	datad => ALT_INV_disp_buf(0),
	dataf => ALT_INV_disp_buf(2),
	combout => \display0|aout[0]~0_combout\);

-- Location: LABCELL_X55_Y3_N12
\display0|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[1]~1_combout\ = ( disp_buf(2) & ( (!disp_buf(3) & (!disp_buf(1) $ (!disp_buf(0)))) # (disp_buf(3) & ((!disp_buf(0)) # (disp_buf(1)))) ) ) # ( !disp_buf(2) & ( (disp_buf(3) & (disp_buf(1) & disp_buf(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000001000000010000000101111001011110010111100101111001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(0),
	dataf => ALT_INV_disp_buf(2),
	combout => \display0|aout[1]~1_combout\);

-- Location: LABCELL_X55_Y3_N42
\display0|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~2_combout\ = ( disp_buf(1) & ( (!disp_buf(2) & (!disp_buf(0) & !disp_buf(3))) # (disp_buf(2) & ((disp_buf(3)))) ) ) # ( !disp_buf(1) & ( (!disp_buf(0) & (disp_buf(2) & disp_buf(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000010000000100000001010000011100000111000001110000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(0),
	datab => ALT_INV_disp_buf(2),
	datac => ALT_INV_disp_buf(3),
	dataf => ALT_INV_disp_buf(1),
	combout => \display0|aout[2]~2_combout\);

-- Location: LABCELL_X55_Y3_N0
\display0|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~3_combout\ = ( disp_buf(2) & ( (!disp_buf(1) & (!disp_buf(3) & !disp_buf(0))) # (disp_buf(1) & ((disp_buf(0)))) ) ) # ( !disp_buf(2) & ( (!disp_buf(1) & ((disp_buf(0)))) # (disp_buf(1) & (disp_buf(3) & !disp_buf(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001111001100000000111100110011000000001100111100000000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(3),
	datad => ALT_INV_disp_buf(0),
	dataf => ALT_INV_disp_buf(2),
	combout => \display0|aout[3]~3_combout\);

-- Location: LABCELL_X55_Y3_N3
\display0|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~4_combout\ = ( disp_buf(1) & ( (disp_buf(0) & !disp_buf(3)) ) ) # ( !disp_buf(1) & ( (!disp_buf(2) & (disp_buf(0))) # (disp_buf(2) & ((!disp_buf(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101010000010111110101000001010101000000000101010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(0),
	datac => ALT_INV_disp_buf(2),
	datad => ALT_INV_disp_buf(3),
	dataf => ALT_INV_disp_buf(1),
	combout => \display0|aout[4]~4_combout\);

-- Location: LABCELL_X55_Y3_N6
\display0|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~5_combout\ = ( disp_buf(1) & ( (!disp_buf(3) & ((!disp_buf(2)) # (disp_buf(0)))) ) ) # ( !disp_buf(1) & ( (disp_buf(0) & (!disp_buf(3) $ (disp_buf(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000000000101010100000000010111110000010100001111000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(0),
	datac => ALT_INV_disp_buf(3),
	datad => ALT_INV_disp_buf(2),
	dataf => ALT_INV_disp_buf(1),
	combout => \display0|aout[5]~5_combout\);

-- Location: LABCELL_X55_Y3_N9
\display0|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~6_combout\ = (!disp_buf(0) & (!disp_buf(1) & (!disp_buf(3) $ (disp_buf(2))))) # (disp_buf(0) & (!disp_buf(3) & (!disp_buf(2) $ (disp_buf(1)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001000000100110000100000010011000010000001001100001000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(0),
	datab => ALT_INV_disp_buf(3),
	datac => ALT_INV_disp_buf(2),
	datad => ALT_INV_disp_buf(1),
	combout => \display0|aout[6]~6_combout\);

-- Location: FF_X55_Y3_N50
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

-- Location: FF_X55_Y3_N56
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

-- Location: FF_X55_Y3_N29
\disp_buf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \code_fifo[0][4]~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(4));

-- Location: FF_X55_Y3_N53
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

-- Location: LABCELL_X55_Y3_N27
\display1|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~0_combout\ = ( disp_buf(5) & ( (disp_buf(7) & (!disp_buf(6) & disp_buf(4))) ) ) # ( !disp_buf(5) & ( (!disp_buf(7) & (!disp_buf(6) $ (!disp_buf(4)))) # (disp_buf(7) & (disp_buf(6) & disp_buf(4))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101010100101000010101010010100000000010100000000000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datac => ALT_INV_disp_buf(6),
	datad => ALT_INV_disp_buf(4),
	dataf => ALT_INV_disp_buf(5),
	combout => \display1|aout[0]~0_combout\);

-- Location: LABCELL_X55_Y3_N54
\display1|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~1_combout\ = (!disp_buf(5) & (disp_buf(6) & (!disp_buf(4) $ (!disp_buf(7))))) # (disp_buf(5) & ((!disp_buf(4) & ((disp_buf(6)))) # (disp_buf(4) & (disp_buf(7)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000101101011000000010110101100000001011010110000000101101011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(4),
	datab => ALT_INV_disp_buf(5),
	datac => ALT_INV_disp_buf(7),
	datad => ALT_INV_disp_buf(6),
	combout => \display1|aout[1]~1_combout\);

-- Location: LABCELL_X55_Y3_N57
\display1|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~2_combout\ = ( disp_buf(7) & ( (disp_buf(6) & ((!disp_buf(4)) # (disp_buf(5)))) ) ) # ( !disp_buf(7) & ( (!disp_buf(4) & (disp_buf(5) & !disp_buf(6))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000000000001000100000000000000000101110110000000010111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(4),
	datab => ALT_INV_disp_buf(5),
	datad => ALT_INV_disp_buf(6),
	dataf => ALT_INV_disp_buf(7),
	combout => \display1|aout[2]~2_combout\);

-- Location: LABCELL_X56_Y3_N3
\display1|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[3]~3_combout\ = ( disp_buf(7) & ( (!disp_buf(6) & (!disp_buf(5) $ (!disp_buf(4)))) # (disp_buf(6) & (disp_buf(5) & disp_buf(4))) ) ) # ( !disp_buf(7) & ( (!disp_buf(6) & (!disp_buf(5) & disp_buf(4))) # (disp_buf(6) & (!disp_buf(5) $ 
-- (disp_buf(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000010100101010100001010010100001010101001010000101010100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(6),
	datac => ALT_INV_disp_buf(5),
	datad => ALT_INV_disp_buf(4),
	dataf => ALT_INV_disp_buf(7),
	combout => \display1|aout[3]~3_combout\);

-- Location: LABCELL_X56_Y3_N39
\display1|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~4_combout\ = ( disp_buf(7) & ( (!disp_buf(6) & (disp_buf(4) & !disp_buf(5))) ) ) # ( !disp_buf(7) & ( ((disp_buf(6) & !disp_buf(5))) # (disp_buf(4)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111001101110011011100110111001100100000001000000010000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(6),
	datab => ALT_INV_disp_buf(4),
	datac => ALT_INV_disp_buf(5),
	dataf => ALT_INV_disp_buf(7),
	combout => \display1|aout[4]~4_combout\);

-- Location: LABCELL_X56_Y3_N15
\display1|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~5_combout\ = ( disp_buf(5) & ( (!disp_buf(7) & ((!disp_buf(6)) # (disp_buf(4)))) ) ) # ( !disp_buf(5) & ( (disp_buf(4) & (!disp_buf(6) $ (disp_buf(7)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000000101101011110000000000001010000001011010111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(6),
	datac => ALT_INV_disp_buf(4),
	datad => ALT_INV_disp_buf(7),
	datae => ALT_INV_disp_buf(5),
	combout => \display1|aout[5]~5_combout\);

-- Location: LABCELL_X56_Y3_N18
\display1|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~6_combout\ = ( disp_buf(5) & ( (!disp_buf(7) & (disp_buf(4) & disp_buf(6))) ) ) # ( !disp_buf(5) & ( (!disp_buf(7) & ((!disp_buf(6)))) # (disp_buf(7) & (!disp_buf(4) & disp_buf(6))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010010010100100000000100000001010100100101001000000001000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datab => ALT_INV_disp_buf(4),
	datac => ALT_INV_disp_buf(6),
	datae => ALT_INV_disp_buf(5),
	combout => \display1|aout[6]~6_combout\);

-- Location: FF_X52_Y3_N58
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

-- Location: LABCELL_X55_Y3_N39
\disp_buf[10]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[10]~feeder_combout\ = ( \code_fifo[1][2]~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_code_fifo[1][2]~q\,
	combout => \disp_buf[10]~feeder_combout\);

-- Location: FF_X55_Y3_N40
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
	sload => \Equal1~1_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(10));

-- Location: LABCELL_X55_Y3_N45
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

-- Location: FF_X55_Y3_N46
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
	sload => \Equal1~1_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(9));

-- Location: LABCELL_X55_Y3_N36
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

-- Location: FF_X55_Y3_N37
\disp_buf[11]~DUPLICATE\ : dffeas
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
	sload => \Equal1~1_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[11]~DUPLICATE_q\);

-- Location: LABCELL_X55_Y3_N30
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

-- Location: FF_X55_Y3_N31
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
	sload => \Equal1~1_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(8));

-- Location: LABCELL_X56_Y3_N24
\display2|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~0_combout\ = ( disp_buf(8) & ( (!disp_buf(10) & (!disp_buf(9) $ (\disp_buf[11]~DUPLICATE_q\))) # (disp_buf(10) & (!disp_buf(9) & \disp_buf[11]~DUPLICATE_q\)) ) ) # ( !disp_buf(8) & ( (disp_buf(10) & (!disp_buf(9) & 
-- !\disp_buf[11]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000000000001100000000000011000000001111001100000000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(10),
	datac => ALT_INV_disp_buf(9),
	datad => \ALT_INV_disp_buf[11]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(8),
	combout => \display2|aout[0]~0_combout\);

-- Location: LABCELL_X56_Y3_N33
\display2|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~1_combout\ = ( \disp_buf[11]~DUPLICATE_q\ & ( disp_buf(8) & ( disp_buf(9) ) ) ) # ( !\disp_buf[11]~DUPLICATE_q\ & ( disp_buf(8) & ( (!disp_buf(9) & disp_buf(10)) ) ) ) # ( \disp_buf[11]~DUPLICATE_q\ & ( !disp_buf(8) & ( disp_buf(10) ) ) 
-- ) # ( !\disp_buf[11]~DUPLICATE_q\ & ( !disp_buf(8) & ( (disp_buf(9) & disp_buf(10)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000011110000111100001010000010100101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datac => ALT_INV_disp_buf(10),
	datae => \ALT_INV_disp_buf[11]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(8),
	combout => \display2|aout[1]~1_combout\);

-- Location: LABCELL_X56_Y3_N27
\display2|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~2_combout\ = ( disp_buf(8) & ( (disp_buf(9) & (disp_buf(10) & \disp_buf[11]~DUPLICATE_q\)) ) ) # ( !disp_buf(8) & ( (!disp_buf(10) & (disp_buf(9) & !\disp_buf[11]~DUPLICATE_q\)) # (disp_buf(10) & ((\disp_buf[11]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100001101000011010000110100001100000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datab => ALT_INV_disp_buf(10),
	datac => \ALT_INV_disp_buf[11]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(8),
	combout => \display2|aout[2]~2_combout\);

-- Location: LABCELL_X56_Y3_N6
\display2|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~3_combout\ = ( disp_buf(8) & ( !disp_buf(10) $ (disp_buf(9)) ) ) # ( !disp_buf(8) & ( (!disp_buf(10) & (disp_buf(9) & \disp_buf[11]~DUPLICATE_q\)) # (disp_buf(10) & (!disp_buf(9) & !\disp_buf[11]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000001100001100000000110011000011110000111100001111000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(10),
	datac => ALT_INV_disp_buf(9),
	datad => \ALT_INV_disp_buf[11]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(8),
	combout => \display2|aout[3]~3_combout\);

-- Location: LABCELL_X56_Y3_N9
\display2|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~4_combout\ = ( disp_buf(8) & ( (!\disp_buf[11]~DUPLICATE_q\) # ((!disp_buf(9) & !disp_buf(10))) ) ) # ( !disp_buf(8) & ( (!disp_buf(9) & (disp_buf(10) & !\disp_buf[11]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000100000001000000010000011111000111110001111100011111000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datab => ALT_INV_disp_buf(10),
	datac => \ALT_INV_disp_buf[11]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(8),
	combout => \display2|aout[4]~4_combout\);

-- Location: LABCELL_X55_Y3_N51
\display2|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~5_combout\ = ( disp_buf(8) & ( !\disp_buf[11]~DUPLICATE_q\ $ (((disp_buf(10) & !disp_buf(9)))) ) ) # ( !disp_buf(8) & ( (!disp_buf(10) & (disp_buf(9) & !\disp_buf[11]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000100000001000000010000010110100101101001011010010110100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(10),
	datab => ALT_INV_disp_buf(9),
	datac => \ALT_INV_disp_buf[11]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(8),
	combout => \display2|aout[5]~5_combout\);

-- Location: FF_X55_Y3_N38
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
	sload => \Equal1~1_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(11));

-- Location: LABCELL_X55_Y3_N48
\display2|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~6_combout\ = ( disp_buf(8) & ( (!disp_buf(11) & (!disp_buf(10) $ (disp_buf(9)))) ) ) # ( !disp_buf(8) & ( (!disp_buf(9) & (!disp_buf(10) $ (disp_buf(11)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000010010000100100001001000010010010000100100001001000010010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(10),
	datab => ALT_INV_disp_buf(9),
	datac => ALT_INV_disp_buf(11),
	dataf => ALT_INV_disp_buf(8),
	combout => \display2|aout[6]~6_combout\);

-- Location: FF_X52_Y3_N19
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

-- Location: LABCELL_X55_Y3_N21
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

-- Location: FF_X55_Y3_N22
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
	sload => \Equal1~1_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(14));

-- Location: LABCELL_X55_Y3_N24
\disp_buf[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[13]~feeder_combout\ = \code_fifo[1][5]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[1][5]~q\,
	combout => \disp_buf[13]~feeder_combout\);

-- Location: FF_X55_Y3_N25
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
	sload => \Equal1~1_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(13));

-- Location: LABCELL_X55_Y3_N33
\disp_buf[15]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[15]~feeder_combout\ = \code_fifo[1][7]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_code_fifo[1][7]~q\,
	combout => \disp_buf[15]~feeder_combout\);

-- Location: FF_X55_Y3_N34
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
	sload => \Equal1~1_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(15));

-- Location: LABCELL_X55_Y3_N18
\disp_buf[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[12]~feeder_combout\ = \code_fifo[1][4]~q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_code_fifo[1][4]~q\,
	combout => \disp_buf[12]~feeder_combout\);

-- Location: FF_X55_Y3_N19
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
	sload => \Equal1~1_combout\,
	ena => \disp_buf[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(12));

-- Location: LABCELL_X56_Y3_N42
\display3|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~0_combout\ = ( disp_buf(12) & ( (!disp_buf(14) & (!disp_buf(13) $ (disp_buf(15)))) # (disp_buf(14) & (!disp_buf(13) & disp_buf(15))) ) ) # ( !disp_buf(12) & ( (disp_buf(14) & (!disp_buf(13) & !disp_buf(15))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010000000000010001000000000010001000011001101000100001100110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(14),
	datab => ALT_INV_disp_buf(13),
	datad => ALT_INV_disp_buf(15),
	dataf => ALT_INV_disp_buf(12),
	combout => \display3|aout[0]~0_combout\);

-- Location: LABCELL_X56_Y3_N45
\display3|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~1_combout\ = ( disp_buf(12) & ( (!disp_buf(13) & (disp_buf(14) & !disp_buf(15))) # (disp_buf(13) & ((disp_buf(15)))) ) ) # ( !disp_buf(12) & ( (disp_buf(14) & ((disp_buf(15)) # (disp_buf(13)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001010100010101000101010001010101000011010000110100001101000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(14),
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(15),
	dataf => ALT_INV_disp_buf(12),
	combout => \display3|aout[1]~1_combout\);

-- Location: LABCELL_X56_Y3_N48
\display3|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~2_combout\ = ( disp_buf(12) & ( (disp_buf(14) & (disp_buf(13) & disp_buf(15))) ) ) # ( !disp_buf(12) & ( (!disp_buf(14) & (disp_buf(13) & !disp_buf(15))) # (disp_buf(14) & ((disp_buf(15)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001001010101001000100101010100000000000100010000000000010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(14),
	datab => ALT_INV_disp_buf(13),
	datad => ALT_INV_disp_buf(15),
	dataf => ALT_INV_disp_buf(12),
	combout => \display3|aout[2]~2_combout\);

-- Location: LABCELL_X56_Y3_N51
\display3|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~3_combout\ = ( disp_buf(12) & ( !disp_buf(14) $ (disp_buf(13)) ) ) # ( !disp_buf(12) & ( (!disp_buf(14) & (disp_buf(13) & disp_buf(15))) # (disp_buf(14) & (!disp_buf(13) & !disp_buf(15))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100001001000010010000100100001010011001100110011001100110011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(14),
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(15),
	dataf => ALT_INV_disp_buf(12),
	combout => \display3|aout[3]~3_combout\);

-- Location: LABCELL_X56_Y3_N54
\display3|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~4_combout\ = ( disp_buf(12) & ( (!disp_buf(15)) # ((!disp_buf(14) & !disp_buf(13))) ) ) # ( !disp_buf(12) & ( (disp_buf(14) & (!disp_buf(13) & !disp_buf(15))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010000000000010001000000000011111111100010001111111110001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(14),
	datab => ALT_INV_disp_buf(13),
	datad => ALT_INV_disp_buf(15),
	dataf => ALT_INV_disp_buf(12),
	combout => \display3|aout[4]~4_combout\);

-- Location: LABCELL_X56_Y3_N57
\display3|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~5_combout\ = ( disp_buf(12) & ( !disp_buf(15) $ (((disp_buf(14) & !disp_buf(13)))) ) ) # ( !disp_buf(12) & ( (!disp_buf(14) & (disp_buf(13) & !disp_buf(15))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000000000000010100000000010101111010100001010111101010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(14),
	datac => ALT_INV_disp_buf(13),
	datad => ALT_INV_disp_buf(15),
	dataf => ALT_INV_disp_buf(12),
	combout => \display3|aout[5]~5_combout\);

-- Location: LABCELL_X56_Y3_N0
\display3|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~6_combout\ = ( disp_buf(12) & ( (!disp_buf(15) & (!disp_buf(13) $ (disp_buf(14)))) ) ) # ( !disp_buf(12) & ( (!disp_buf(13) & (!disp_buf(14) $ (disp_buf(15)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000001100110000000000110011000011000000001100001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(14),
	datad => ALT_INV_disp_buf(15),
	dataf => ALT_INV_disp_buf(12),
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

-- Location: LABCELL_X22_Y79_N3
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


