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

-- DATE "08/09/2022 21:20:36"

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
SIGNAL \ps2keyboard|clk_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~2_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output~combout\ : std_logic;
SIGNAL \ps2_dat~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~0_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[3]~2_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[3]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~6_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|done~0_combout\ : std_logic;
SIGNAL \ps2keyboard|done~q\ : std_logic;
SIGNAL \ps2keyboard|busy~feeder_combout\ : std_logic;
SIGNAL \SV.chk2~DUPLICATE_q\ : std_logic;
SIGNAL \SV.ack1~q\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \SV.rdy2~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \SV.rdy1~q\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \ready~q\ : std_logic;
SIGNAL \ps2keyboard|busy~q\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \SV.chk1~q\ : std_logic;
SIGNAL \code_fifo[0]~0_combout\ : std_logic;
SIGNAL \code_fifo[15]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[6]~7_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[6]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[6]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[5]~8_combout\ : std_logic;
SIGNAL \code_fifo[5]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[13]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[4]~5_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[2]~3_combout\ : std_logic;
SIGNAL \code_fifo[2]~feeder_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[0]~1_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[0]~feeder_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[1]~4_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[1]~feeder_combout\ : std_logic;
SIGNAL \code_fifo[1]~feeder_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \SV.chk2~q\ : std_logic;
SIGNAL \disp_buf[0]~0_combout\ : std_logic;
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
SIGNAL disp_buf : std_logic_vector(15 DOWNTO 0);
SIGNAL \ps2keyboard|scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL code_fifo : std_logic_vector(15 DOWNTO 0);
SIGNAL \ps2keyboard|rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_SV.chk2~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_ps2_clk~input_o\ : std_logic;
SIGNAL \ALT_INV_ps2_dat~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SV.ack1~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ALT_INV_SV.rdy2~q\ : std_logic;
SIGNAL \ALT_INV_ready~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_done~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ps2keyboard|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.rdy1~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_busy~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[0]~1_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_SV.chk1~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[0]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_scan_code\ : std_logic_vector(6 DOWNTO 1);
SIGNAL \ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL ALT_INV_code_fifo : std_logic_vector(15 DOWNTO 0);
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_SV.chk2~q\ : std_logic;
SIGNAL ALT_INV_disp_buf : std_logic_vector(15 DOWNTO 0);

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
\ALT_INV_SV.chk2~DUPLICATE_q\ <= NOT \SV.chk2~DUPLICATE_q\;
\ALT_INV_ps2_clk~input_o\ <= NOT \ps2_clk~input_o\;
\ALT_INV_ps2_dat~input_o\ <= NOT \ps2_dat~input_o\;
\ALT_INV_KEY[0]~input_o\ <= NOT \KEY[0]~input_o\;
\ALT_INV_SV.ack1~q\ <= NOT \SV.ack1~q\;
\ps2keyboard|ALT_INV_Equal1~1_combout\ <= NOT \ps2keyboard|Equal1~1_combout\;
\ps2keyboard|ALT_INV_Equal0~1_combout\ <= NOT \ps2keyboard|Equal0~1_combout\;
\ALT_INV_SV.rdy2~q\ <= NOT \SV.rdy2~q\;
\ALT_INV_ready~q\ <= NOT \ready~q\;
\ps2keyboard|ALT_INV_done~q\ <= NOT \ps2keyboard|done~q\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~1_combout\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_shift\(4) <= NOT \ps2keyboard|clk_debounce|shift\(4);
\ps2keyboard|clk_debounce|ALT_INV_shift\(3) <= NOT \ps2keyboard|clk_debounce|shift\(3);
\ps2keyboard|clk_debounce|ALT_INV_shift\(2) <= NOT \ps2keyboard|clk_debounce|shift\(2);
\ps2keyboard|clk_debounce|ALT_INV_shift\(1) <= NOT \ps2keyboard|clk_debounce|shift\(1);
\ps2keyboard|clk_debounce|ALT_INV_shift\(0) <= NOT \ps2keyboard|clk_debounce|shift\(0);
\ps2keyboard|ALT_INV_Equal0~0_combout\ <= NOT \ps2keyboard|Equal0~0_combout\;
\ALT_INV_SV.rdy1~q\ <= NOT \SV.rdy1~q\;
\ps2keyboard|ALT_INV_busy~q\ <= NOT \ps2keyboard|busy~q\;
\ps2keyboard|ALT_INV_receiver:index[3]~0_combout\ <= NOT \ps2keyboard|receiver:index[3]~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_init_state~q\ <= NOT \ps2keyboard|clk_debounce|init_state~q\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ <= NOT \ps2keyboard|clk_debounce|output_deb~q\;
\ps2keyboard|ALT_INV_rxbuf[0]~1_combout\ <= NOT \ps2keyboard|rxbuf[0]~1_combout\;
\ps2keyboard|ALT_INV_rxbuf[7]~0_combout\ <= NOT \ps2keyboard|rxbuf[7]~0_combout\;
\ps2keyboard|ALT_INV_Equal1~0_combout\ <= NOT \ps2keyboard|Equal1~0_combout\;
\ps2keyboard|ALT_INV_rxbuf\(5) <= NOT \ps2keyboard|rxbuf\(5);
\ps2keyboard|ALT_INV_rxbuf\(6) <= NOT \ps2keyboard|rxbuf\(6);
\ps2keyboard|ALT_INV_rxbuf\(7) <= NOT \ps2keyboard|rxbuf\(7);
\ps2keyboard|ALT_INV_rxbuf\(4) <= NOT \ps2keyboard|rxbuf\(4);
\ps2keyboard|ALT_INV_rxbuf\(1) <= NOT \ps2keyboard|rxbuf\(1);
\ps2keyboard|ALT_INV_rxbuf\(2) <= NOT \ps2keyboard|rxbuf\(2);
\ps2keyboard|ALT_INV_rxbuf\(3) <= NOT \ps2keyboard|rxbuf\(3);
\ALT_INV_SV.chk1~q\ <= NOT \SV.chk1~q\;
\ps2keyboard|ALT_INV_receiver:index[1]~q\ <= NOT \ps2keyboard|receiver:index[1]~q\;
\ps2keyboard|ALT_INV_receiver:index[2]~q\ <= NOT \ps2keyboard|receiver:index[2]~q\;
\ps2keyboard|ALT_INV_receiver:index[3]~q\ <= NOT \ps2keyboard|receiver:index[3]~q\;
\ps2keyboard|ALT_INV_receiver:index[4]~q\ <= NOT \ps2keyboard|receiver:index[4]~q\;
\ps2keyboard|ALT_INV_receiver:index[0]~q\ <= NOT \ps2keyboard|receiver:index[0]~q\;
\ps2keyboard|ALT_INV_rxbuf\(0) <= NOT \ps2keyboard|rxbuf\(0);
\ps2keyboard|ALT_INV_scan_code\(5) <= NOT \ps2keyboard|scan_code\(5);
\ps2keyboard|ALT_INV_scan_code\(6) <= NOT \ps2keyboard|scan_code\(6);
\ps2keyboard|ALT_INV_scan_code\(1) <= NOT \ps2keyboard|scan_code\(1);
\ps2keyboard|ALT_INV_scan_code\(2) <= NOT \ps2keyboard|scan_code\(2);
\ALT_INV_Equal1~1_combout\ <= NOT \Equal1~1_combout\;
ALT_INV_code_fifo(8) <= NOT code_fifo(8);
ALT_INV_code_fifo(9) <= NOT code_fifo(9);
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
ALT_INV_code_fifo(10) <= NOT code_fifo(10);
ALT_INV_code_fifo(11) <= NOT code_fifo(11);
ALT_INV_code_fifo(12) <= NOT code_fifo(12);
ALT_INV_code_fifo(13) <= NOT code_fifo(13);
ALT_INV_code_fifo(14) <= NOT code_fifo(14);
ALT_INV_code_fifo(15) <= NOT code_fifo(15);
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
ALT_INV_code_fifo(3) <= NOT code_fifo(3);
ALT_INV_code_fifo(4) <= NOT code_fifo(4);
ALT_INV_code_fifo(5) <= NOT code_fifo(5);
ALT_INV_code_fifo(6) <= NOT code_fifo(6);
ALT_INV_code_fifo(7) <= NOT code_fifo(7);
ALT_INV_code_fifo(0) <= NOT code_fifo(0);
\ALT_INV_SV.chk2~q\ <= NOT \SV.chk2~q\;
ALT_INV_code_fifo(1) <= NOT code_fifo(1);
ALT_INV_code_fifo(2) <= NOT code_fifo(2);
ALT_INV_disp_buf(13) <= NOT disp_buf(13);
ALT_INV_disp_buf(14) <= NOT disp_buf(14);
ALT_INV_disp_buf(15) <= NOT disp_buf(15);
ALT_INV_disp_buf(12) <= NOT disp_buf(12);
ALT_INV_disp_buf(9) <= NOT disp_buf(9);
ALT_INV_disp_buf(10) <= NOT disp_buf(10);
ALT_INV_disp_buf(11) <= NOT disp_buf(11);
ALT_INV_disp_buf(8) <= NOT disp_buf(8);
ALT_INV_disp_buf(5) <= NOT disp_buf(5);
ALT_INV_disp_buf(6) <= NOT disp_buf(6);
ALT_INV_disp_buf(7) <= NOT disp_buf(7);
ALT_INV_disp_buf(4) <= NOT disp_buf(4);
ALT_INV_disp_buf(1) <= NOT disp_buf(1);
ALT_INV_disp_buf(2) <= NOT disp_buf(2);
ALT_INV_disp_buf(3) <= NOT disp_buf(3);
ALT_INV_disp_buf(0) <= NOT disp_buf(0);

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

-- Location: FF_X60_Y1_N59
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

-- Location: LABCELL_X60_Y1_N15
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

-- Location: FF_X60_Y1_N17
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

-- Location: LABCELL_X60_Y1_N6
\ps2keyboard|clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~0_combout\ = ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(0) ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datad => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~0_combout\);

-- Location: FF_X59_Y1_N47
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

-- Location: LABCELL_X60_Y1_N42
\ps2keyboard|clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~1_combout\ = ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(1) ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	datad => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~1_combout\);

-- Location: FF_X59_Y1_N53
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

-- Location: LABCELL_X60_Y1_N3
\ps2keyboard|clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~2_combout\ = ( \ps2keyboard|clk_debounce|shift\(2) & ( \ps2keyboard|clk_debounce|init_state~q\ ) ) # ( \ps2keyboard|clk_debounce|shift\(2) & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) ) # ( 
-- !\ps2keyboard|clk_debounce|shift\(2) & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_ps2_clk~input_o\,
	datae => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~2_combout\);

-- Location: FF_X60_Y1_N5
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

-- Location: LABCELL_X60_Y1_N12
\ps2keyboard|clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~3_combout\ = ( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|shift\(3) ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2_clk~input_o\,
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~3_combout\);

-- Location: FF_X60_Y1_N14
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

-- Location: LABCELL_X60_Y1_N39
\ps2keyboard|clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~0_combout\ = ( \ps2keyboard|clk_debounce|shift\(1) & ( (\ps2keyboard|clk_debounce|shift\(3) & (\ps2keyboard|clk_debounce|shift\(2) & \ps2keyboard|clk_debounce|shift\(4))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|output_deb~0_combout\);

-- Location: LABCELL_X60_Y1_N30
\ps2keyboard|clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~1_combout\ = ( !\ps2keyboard|clk_debounce|shift\(2) & ( !\ps2keyboard|clk_debounce|shift\(4) & ( (!\ps2keyboard|clk_debounce|shift\(3) & (!\ps2keyboard|clk_debounce|shift\(0) & !\ps2keyboard|clk_debounce|shift\(1))) ) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	datae => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	combout => \ps2keyboard|clk_debounce|output_deb~1_combout\);

-- Location: LABCELL_X60_Y1_N24
\ps2keyboard|clk_debounce|output_deb~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~2_combout\ = ( \ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|shift\(0) & ( (!\ps2keyboard|clk_debounce|init_state~q\ & (((\ps2_clk~input_o\)))) # (\ps2keyboard|clk_debounce|init_state~q\ & 
-- (((!\ps2keyboard|clk_debounce|output_deb~1_combout\)) # (\ps2keyboard|clk_debounce|output_deb~0_combout\))) ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|shift\(0) & ( (!\ps2keyboard|clk_debounce|init_state~q\ & 
-- ((\ps2_clk~input_o\))) # (\ps2keyboard|clk_debounce|init_state~q\ & (\ps2keyboard|clk_debounce|output_deb~0_combout\)) ) ) ) # ( \ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|shift\(0) & ( (!\ps2keyboard|clk_debounce|init_state~q\ 
-- & (\ps2_clk~input_o\)) # (\ps2keyboard|clk_debounce|init_state~q\ & ((!\ps2keyboard|clk_debounce|output_deb~1_combout\))) ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|shift\(0) & ( (\ps2_clk~input_o\ & 
-- !\ps2keyboard|clk_debounce|init_state~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100111111000000110011010101010011001111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\,
	datab => \ALT_INV_ps2_clk~input_o\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\,
	datad => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datae => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	combout => \ps2keyboard|clk_debounce|output_deb~2_combout\);

-- Location: FF_X60_Y1_N26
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

-- Location: LABCELL_X60_Y1_N36
\ps2keyboard|clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output~combout\ = LCELL(( \ps2keyboard|clk_debounce|init_state~q\ & ( \ps2keyboard|clk_debounce|output_deb~q\ ) ) # ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	datad => \ALT_INV_ps2_clk~input_o\,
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

-- Location: LABCELL_X62_Y1_N42
\ps2keyboard|receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[4]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ & ( ((!\ps2keyboard|receiver:index[1]~q\) # ((!\ps2_dat~input_o\) # (\ps2keyboard|receiver:index[0]~q\))) # 
-- (\ps2keyboard|receiver:index[3]~q\) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[4]~q\ & ( (!\ps2keyboard|receiver:index[3]~q\ & 
-- (!\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & !\ps2_dat~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000011111111111111111111111111011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|receiver:index[4]~0_combout\);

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

-- Location: FF_X62_Y1_N26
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

-- Location: LABCELL_X62_Y1_N24
\ps2keyboard|receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[2]~0_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[2]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[0]~q\ & ( 
-- \ps2keyboard|receiver:index[2]~q\ ) ) ) # ( \ps2keyboard|receiver:index[4]~q\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[2]~q\ $ ((!\ps2keyboard|receiver:index[3]~q\)))) # 
-- (\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver:index[2]~q\ & ((!\ps2_dat~input_o\) # (\ps2keyboard|receiver:index[3]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[4]~q\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( 
-- ((!\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & !\ps2_dat~input_o\))) # (\ps2keyboard|receiver:index[2]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010110010100100101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|receiver:index[2]~0_combout\);

-- Location: FF_X59_Y1_N14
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

-- Location: LABCELL_X62_Y1_N0
\ps2keyboard|receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[0]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ & ( (!\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & \ps2keyboard|receiver:index[0]~q\)) # 
-- (\ps2keyboard|receiver:index[3]~q\ & ((!\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ & ( !\ps2keyboard|receiver:index[3]~q\ $ (!\ps2keyboard|receiver:index[0]~q\) ) ) ) # ( 
-- \ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[0]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[4]~q\ & ( ((!\ps2keyboard|receiver:index[3]~q\ & 
-- (!\ps2keyboard|receiver:index[1]~q\ & !\ps2_dat~input_o\))) # (\ps2keyboard|receiver:index[0]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000111100001111000011110000111101011010010110100101100001011000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|receiver:index[0]~0_combout\);

-- Location: FF_X59_Y1_N41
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

-- Location: LABCELL_X62_Y1_N48
\ps2keyboard|receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[1]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ & ( (!\ps2keyboard|receiver:index[3]~q\ & (\ps2keyboard|receiver:index[1]~q\ & ((!\ps2_dat~input_o\) # 
-- (\ps2keyboard|receiver:index[0]~q\)))) # (\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[1]~q\ $ ((\ps2keyboard|receiver:index[0]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ & ( 
-- !\ps2keyboard|receiver:index[1]~q\ $ (((!\ps2keyboard|receiver:index[3]~q\) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[1]~q\ ) ) ) # ( 
-- !\ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[4]~q\ & ( ((!\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & !\ps2_dat~input_o\))) # (\ps2keyboard|receiver:index[1]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100110011001100110011001101100011011000110110001101000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|receiver:index[1]~0_combout\);

-- Location: FF_X59_Y1_N20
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

-- Location: LABCELL_X62_Y1_N18
\ps2keyboard|receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[3]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ & ( 
-- (\ps2keyboard|receiver:index[3]~q\ & ((\ps2keyboard|receiver:index[0]~q\) # (\ps2keyboard|receiver:index[1]~q\))) ) ) ) # ( \ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( 
-- !\ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[4]~q\ & ( ((!\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & !\ps2_dat~input_o\))) # (\ps2keyboard|receiver:index[3]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101010101010100010101000101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|receiver:index[3]~0_combout\);

-- Location: LABCELL_X61_Y1_N18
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

-- Location: FF_X61_Y1_N20
\ps2keyboard|receiver:index[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|receiver:index[3]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[3]~q\);

-- Location: LABCELL_X62_Y1_N30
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

-- Location: MLABCELL_X59_Y1_N30
\ps2keyboard|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~0_combout\ = ( !\ps2keyboard|receiver:index[1]~q\ & ( !\ps2keyboard|receiver:index[0]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|Equal0~0_combout\);

-- Location: MLABCELL_X59_Y1_N9
\ps2keyboard|rxbuf[3]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[3]~2_combout\ = ( \ps2_dat~input_o\ & ( ((\ps2keyboard|rxbuf[7]~0_combout\ & (\ps2keyboard|receiver:index[2]~q\ & \ps2keyboard|Equal0~0_combout\))) # (\ps2keyboard|rxbuf\(3)) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(3) & 
-- ((!\ps2keyboard|rxbuf[7]~0_combout\) # ((!\ps2keyboard|receiver:index[2]~q\) # (!\ps2keyboard|Equal0~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001110000011110000111000001111000111110000111100011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(3),
	datad => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[3]~2_combout\);

-- Location: FF_X59_Y1_N59
\ps2keyboard|rxbuf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[3]~2_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(3));

-- Location: LABCELL_X60_Y1_N21
\ps2keyboard|scan_code[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[3]~feeder_combout\ = ( \ps2keyboard|rxbuf\(3) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf\(3),
	combout => \ps2keyboard|scan_code[3]~feeder_combout\);

-- Location: LABCELL_X62_Y1_N9
\ps2keyboard|scan_code[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[0]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[4]~q\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (\ps2_dat~input_o\ & (\ps2keyboard|receiver:index[1]~q\ & !\ps2keyboard|receiver:index[3]~q\))) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|scan_code[0]~0_combout\);

-- Location: FF_X60_Y1_N23
\ps2keyboard|scan_code[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[3]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(3));

-- Location: MLABCELL_X59_Y1_N6
\ps2keyboard|rxbuf[7]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~6_combout\ = ( \ps2_dat~input_o\ & ( ((\ps2keyboard|rxbuf[7]~0_combout\ & (!\ps2keyboard|receiver:index[2]~q\ & \ps2keyboard|Equal0~0_combout\))) # (\ps2keyboard|rxbuf\(7)) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(7) & 
-- ((!\ps2keyboard|rxbuf[7]~0_combout\) # ((!\ps2keyboard|Equal0~0_combout\) # (\ps2keyboard|receiver:index[2]~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001011000011110000101100001111010011110000111101001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(7),
	datad => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[7]~6_combout\);

-- Location: FF_X60_Y1_N47
\ps2keyboard|rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[7]~6_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(7));

-- Location: FF_X60_Y1_N35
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(7));

-- Location: LABCELL_X61_Y1_N27
\ps2keyboard|Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~1_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( (!\ps2keyboard|receiver:index[3]~q\ & (\ps2keyboard|receiver:index[2]~q\ & \ps2keyboard|receiver:index[1]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000010100000000000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|Equal1~1_combout\);

-- Location: LABCELL_X62_Y1_N54
\ps2keyboard|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~1_combout\ = ( !\ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[4]~q\ & ( (!\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & !\ps2keyboard|receiver:index[0]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|Equal0~1_combout\);

-- Location: LABCELL_X62_Y1_N33
\ps2keyboard|done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|done~0_combout\ = ( \ps2_dat~input_o\ & ( (!\ps2keyboard|Equal0~1_combout\ & (((!\ps2keyboard|receiver:index[0]~q\ & \ps2keyboard|Equal1~1_combout\)) # (\ps2keyboard|done~q\))) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|done~q\ & 
-- !\ps2keyboard|Equal0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000101111000000000010111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_Equal1~1_combout\,
	datac => \ps2keyboard|ALT_INV_done~q\,
	datad => \ps2keyboard|ALT_INV_Equal0~1_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|done~0_combout\);

-- Location: FF_X62_Y1_N41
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

-- Location: LABCELL_X63_Y1_N30
\ps2keyboard|busy~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|busy~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	combout => \ps2keyboard|busy~feeder_combout\);

-- Location: FF_X64_Y2_N13
\SV.chk2~DUPLICATE\ : dffeas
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
	q => \SV.chk2~DUPLICATE_q\);

-- Location: FF_X65_Y2_N28
\SV.ack1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \SV.chk2~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SV.ack1~q\);

-- Location: MLABCELL_X65_Y2_N18
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = ( \SV.rdy2~q\ & ( \SV.ack1~q\ ) ) # ( !\SV.rdy2~q\ & ( \SV.ack1~q\ ) ) # ( \SV.rdy2~q\ & ( !\SV.ack1~q\ & ( \ps2keyboard|busy~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_busy~q\,
	datae => \ALT_INV_SV.rdy2~q\,
	dataf => \ALT_INV_SV.ack1~q\,
	combout => \Selector4~0_combout\);

-- Location: FF_X65_Y2_N19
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

-- Location: MLABCELL_X65_Y2_N6
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = ( \SV.rdy1~q\ & ( \SV.rdy2~q\ & ( \ps2keyboard|busy~q\ ) ) ) # ( !\SV.rdy1~q\ & ( \SV.rdy2~q\ & ( \ps2keyboard|busy~q\ ) ) ) # ( \SV.rdy1~q\ & ( !\SV.rdy2~q\ ) ) # ( !\SV.rdy1~q\ & ( !\SV.rdy2~q\ & ( \ps2keyboard|busy~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111111111111111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_busy~q\,
	datae => \ALT_INV_SV.rdy1~q\,
	dataf => \ALT_INV_SV.rdy2~q\,
	combout => \Selector0~0_combout\);

-- Location: FF_X65_Y2_N7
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

-- Location: MLABCELL_X65_Y2_N42
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = ( \ready~q\ & ( \ps2keyboard|busy~q\ ) ) # ( !\ready~q\ & ( \ps2keyboard|busy~q\ & ( (!\SV.chk1~q\ & (!\SV.rdy2~q\ & (!\SV.chk2~DUPLICATE_q\ & \SV.rdy1~q\))) ) ) ) # ( \ready~q\ & ( !\ps2keyboard|busy~q\ & ( (!\SV.rdy2~q\ & 
-- \SV.rdy1~q\) ) ) ) # ( !\ready~q\ & ( !\ps2keyboard|busy~q\ & ( (!\SV.chk1~q\ & (!\SV.rdy2~q\ & (!\SV.chk2~DUPLICATE_q\ & \SV.rdy1~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010000000000000001100110000000000100000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SV.chk1~q\,
	datab => \ALT_INV_SV.rdy2~q\,
	datac => \ALT_INV_SV.chk2~DUPLICATE_q\,
	datad => \ALT_INV_SV.rdy1~q\,
	datae => \ALT_INV_ready~q\,
	dataf => \ps2keyboard|ALT_INV_busy~q\,
	combout => \Selector5~0_combout\);

-- Location: FF_X65_Y2_N47
ready : dffeas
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
	q => \ready~q\);

-- Location: FF_X63_Y1_N31
\ps2keyboard|busy\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|done~q\,
	d => \ps2keyboard|busy~feeder_combout\,
	clrn => \ALT_INV_ready~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|busy~q\);

-- Location: MLABCELL_X65_Y2_N33
\Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = ( !\SV.rdy1~q\ & ( \ps2keyboard|busy~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_busy~q\,
	dataf => \ALT_INV_SV.rdy1~q\,
	combout => \Selector1~0_combout\);

-- Location: FF_X65_Y2_N35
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

-- Location: LABCELL_X64_Y2_N15
\code_fifo[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[0]~0_combout\ = ( \SV.chk1~q\ & ( \KEY[0]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[0]~input_o\,
	dataf => \ALT_INV_SV.chk1~q\,
	combout => \code_fifo[0]~0_combout\);

-- Location: FF_X64_Y2_N26
\code_fifo[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(7),
	sload => VCC,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(7));

-- Location: LABCELL_X63_Y2_N0
\code_fifo[15]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[15]~feeder_combout\ = ( code_fifo(7) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_code_fifo(7),
	combout => \code_fifo[15]~feeder_combout\);

-- Location: FF_X63_Y2_N2
\code_fifo[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \code_fifo[15]~feeder_combout\,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(15));

-- Location: MLABCELL_X59_Y1_N42
\ps2keyboard|rxbuf[6]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[6]~7_combout\ = ( \ps2keyboard|rxbuf\(6) & ( \ps2_dat~input_o\ ) ) # ( !\ps2keyboard|rxbuf\(6) & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|rxbuf[7]~0_combout\ & 
-- \ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( \ps2keyboard|rxbuf\(6) & ( !\ps2_dat~input_o\ & ( (((!\ps2keyboard|rxbuf[7]~0_combout\) # (!\ps2keyboard|receiver:index[0]~q\)) # (\ps2keyboard|receiver:index[2]~q\)) # (\ps2keyboard|receiver:index[1]~q\) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111011100000000000010001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard|ALT_INV_rxbuf\(6),
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[6]~7_combout\);

-- Location: FF_X59_Y1_N32
\ps2keyboard|rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[6]~7_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(6));

-- Location: LABCELL_X60_Y1_N48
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

-- Location: FF_X60_Y1_N50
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(6));

-- Location: LABCELL_X63_Y2_N42
\code_fifo[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[6]~feeder_combout\ = ( \ps2keyboard|scan_code\(6) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_scan_code\(6),
	combout => \code_fifo[6]~feeder_combout\);

-- Location: FF_X63_Y2_N44
\code_fifo[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \code_fifo[6]~feeder_combout\,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(6));

-- Location: FF_X63_Y2_N11
\code_fifo[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => code_fifo(6),
	sload => VCC,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(14));

-- Location: MLABCELL_X59_Y1_N54
\ps2keyboard|rxbuf[5]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[5]~8_combout\ = ( \ps2keyboard|rxbuf\(5) & ( \ps2keyboard|rxbuf[7]~0_combout\ & ( (!\ps2keyboard|receiver:index[1]~q\) # (((\ps2_dat~input_o\) # (\ps2keyboard|receiver:index[0]~q\)) # (\ps2keyboard|receiver:index[2]~q\)) ) ) ) # ( 
-- !\ps2keyboard|rxbuf\(5) & ( \ps2keyboard|rxbuf[7]~0_combout\ & ( (\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & \ps2_dat~input_o\))) ) ) ) # ( \ps2keyboard|rxbuf\(5) & ( 
-- !\ps2keyboard|rxbuf[7]~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000010000001011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_rxbuf\(5),
	dataf => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	combout => \ps2keyboard|rxbuf[5]~8_combout\);

-- Location: FF_X59_Y1_N23
\ps2keyboard|rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[5]~8_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(5));

-- Location: FF_X60_Y1_N41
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(5));

-- Location: LABCELL_X63_Y2_N48
\code_fifo[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[5]~feeder_combout\ = ( \ps2keyboard|scan_code\(5) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_scan_code\(5),
	combout => \code_fifo[5]~feeder_combout\);

-- Location: FF_X63_Y2_N50
\code_fifo[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \code_fifo[5]~feeder_combout\,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(5));

-- Location: LABCELL_X63_Y2_N3
\code_fifo[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[13]~feeder_combout\ = code_fifo(5)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_code_fifo(5),
	combout => \code_fifo[13]~feeder_combout\);

-- Location: FF_X63_Y2_N4
\code_fifo[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \code_fifo[13]~feeder_combout\,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(13));

-- Location: LABCELL_X62_Y1_N15
\ps2keyboard|rxbuf[4]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[4]~5_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver:index[0]~q\ & 
-- (\ps2keyboard|receiver:index[1]~q\ & \ps2keyboard|rxbuf[7]~0_combout\))) # (\ps2keyboard|rxbuf\(4)) ) ) ) # ( \ps2keyboard|receiver:index[2]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( 
-- !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(4) & ((!\ps2keyboard|receiver:index[0]~q\) # ((!\ps2keyboard|receiver:index[1]~q\) # (!\ps2keyboard|rxbuf[7]~0_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111110000000001111111100000001111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(4),
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[4]~5_combout\);

-- Location: FF_X61_Y1_N47
\ps2keyboard|rxbuf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[4]~5_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(4));

-- Location: FF_X61_Y1_N17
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(4));

-- Location: FF_X63_Y2_N35
\code_fifo[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(4),
	sload => VCC,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(4));

-- Location: FF_X63_Y2_N55
\code_fifo[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => code_fifo(4),
	sload => VCC,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(12));

-- Location: LABCELL_X62_Y1_N36
\ps2keyboard|rxbuf[2]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[2]~3_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[1]~q\ & ( \ps2keyboard|rxbuf\(2) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|receiver:index[1]~q\ & ( \ps2keyboard|rxbuf\(2) ) ) ) # ( 
-- \ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[1]~q\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|rxbuf\(2))) # (\ps2keyboard|receiver:index[0]~q\ & ((!\ps2keyboard|rxbuf[7]~0_combout\ & (\ps2keyboard|rxbuf\(2))) # 
-- (\ps2keyboard|rxbuf[7]~0_combout\ & ((\ps2_dat~input_o\))))) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( !\ps2keyboard|receiver:index[1]~q\ & ( \ps2keyboard|rxbuf\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101001101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_rxbuf\(2),
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|rxbuf[2]~3_combout\);

-- Location: FF_X61_Y1_N29
\ps2keyboard|rxbuf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[2]~3_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(2));

-- Location: FF_X60_Y1_N11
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(2));

-- Location: LABCELL_X63_Y2_N30
\code_fifo[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[2]~feeder_combout\ = ( \ps2keyboard|scan_code\(2) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_scan_code\(2),
	combout => \code_fifo[2]~feeder_combout\);

-- Location: FF_X63_Y2_N32
\code_fifo[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \code_fifo[2]~feeder_combout\,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(2));

-- Location: FF_X63_Y2_N8
\code_fifo[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => code_fifo(2),
	sload => VCC,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(10));

-- Location: FF_X63_Y2_N59
\code_fifo[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(3),
	sload => VCC,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(3));

-- Location: FF_X63_Y2_N53
\code_fifo[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => code_fifo(3),
	sload => VCC,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(11));

-- Location: LABCELL_X63_Y2_N6
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( !code_fifo(10) & ( !code_fifo(11) & ( (code_fifo(15) & (code_fifo(14) & (code_fifo(13) & code_fifo(12)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_code_fifo(15),
	datab => ALT_INV_code_fifo(14),
	datac => ALT_INV_code_fifo(13),
	datad => ALT_INV_code_fifo(12),
	datae => ALT_INV_code_fifo(10),
	dataf => ALT_INV_code_fifo(11),
	combout => \Equal1~0_combout\);

-- Location: MLABCELL_X59_Y1_N15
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

-- Location: MLABCELL_X59_Y1_N39
\ps2keyboard|rxbuf[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[0]~1_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|Equal1~0_combout\ & \ps2keyboard|rxbuf[7]~0_combout\)) # (\ps2keyboard|rxbuf\(0)) ) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( 
-- \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(0) ) ) ) # ( \ps2keyboard|receiver:index[0]~q\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(0) & ((!\ps2keyboard|Equal1~0_combout\) # (!\ps2keyboard|rxbuf[7]~0_combout\))) ) ) ) # ( 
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
	datad => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datae => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[0]~1_combout\);

-- Location: MLABCELL_X59_Y1_N0
\ps2keyboard|rxbuf[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[0]~feeder_combout\ = ( \ps2keyboard|rxbuf[0]~1_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf[0]~1_combout\,
	combout => \ps2keyboard|rxbuf[0]~feeder_combout\);

-- Location: FF_X59_Y1_N2
\ps2keyboard|rxbuf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|rxbuf[0]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(0));

-- Location: FF_X60_Y1_N8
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(0));

-- Location: FF_X64_Y2_N23
\code_fifo[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|scan_code\(0),
	sload => VCC,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(0));

-- Location: LABCELL_X63_Y2_N57
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( !code_fifo(3) & ( !code_fifo(0) & ( (code_fifo(4) & (code_fifo(7) & (code_fifo(6) & code_fifo(5)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_code_fifo(4),
	datab => ALT_INV_code_fifo(7),
	datac => ALT_INV_code_fifo(6),
	datad => ALT_INV_code_fifo(5),
	datae => ALT_INV_code_fifo(3),
	dataf => ALT_INV_code_fifo(0),
	combout => \Equal0~0_combout\);

-- Location: FF_X64_Y2_N29
\code_fifo[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => code_fifo(0),
	sload => VCC,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(8));

-- Location: MLABCELL_X59_Y1_N12
\ps2keyboard|rxbuf[1]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[1]~4_combout\ = ( \ps2_dat~input_o\ & ( ((!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|Equal1~0_combout\ & \ps2keyboard|rxbuf[7]~0_combout\))) # (\ps2keyboard|rxbuf\(1)) ) ) # ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(1) & 
-- (((!\ps2keyboard|Equal1~0_combout\) # (!\ps2keyboard|rxbuf[7]~0_combout\)) # (\ps2keyboard|receiver:index[0]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111101000000001111110100000010111111110000001011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datac => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(1),
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[1]~4_combout\);

-- Location: FF_X60_Y1_N44
\ps2keyboard|rxbuf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[1]~4_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(1));

-- Location: LABCELL_X60_Y1_N18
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

-- Location: FF_X60_Y1_N20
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(1));

-- Location: LABCELL_X63_Y2_N39
\code_fifo[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \code_fifo[1]~feeder_combout\ = ( \ps2keyboard|scan_code\(1) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_scan_code\(1),
	combout => \code_fifo[1]~feeder_combout\);

-- Location: FF_X63_Y2_N41
\code_fifo[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \code_fifo[1]~feeder_combout\,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(1));

-- Location: FF_X64_Y2_N19
\code_fifo[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => code_fifo(1),
	sload => VCC,
	ena => \code_fifo[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => code_fifo(9));

-- Location: LABCELL_X64_Y2_N27
\Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = ( !code_fifo(8) & ( !code_fifo(9) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => ALT_INV_code_fifo(8),
	dataf => ALT_INV_code_fifo(9),
	combout => \Equal1~1_combout\);

-- Location: FF_X64_Y2_N14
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

-- Location: LABCELL_X64_Y2_N18
\disp_buf[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[0]~0_combout\ = ( code_fifo(1) & ( code_fifo(2) & ( (\SV.chk2~q\ & ((!\Equal1~0_combout\) # (!\Equal1~1_combout\))) ) ) ) # ( !code_fifo(1) & ( code_fifo(2) & ( (\SV.chk2~q\ & ((!\Equal1~0_combout\) # (!\Equal1~1_combout\))) ) ) ) # ( 
-- code_fifo(1) & ( !code_fifo(2) & ( (\SV.chk2~q\ & ((!\Equal1~0_combout\) # (!\Equal1~1_combout\))) ) ) ) # ( !code_fifo(1) & ( !code_fifo(2) & ( (!\Equal0~0_combout\ & (\SV.chk2~q\ & ((!\Equal1~0_combout\) # (!\Equal1~1_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001000000000001111101000000000111110100000000011111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal1~0_combout\,
	datab => \ALT_INV_Equal0~0_combout\,
	datac => \ALT_INV_Equal1~1_combout\,
	datad => \ALT_INV_SV.chk2~q\,
	datae => ALT_INV_code_fifo(1),
	dataf => ALT_INV_code_fifo(2),
	combout => \disp_buf[0]~0_combout\);

-- Location: FF_X61_Y1_N2
\disp_buf[3]\ : dffeas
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
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(3));

-- Location: FF_X61_Y1_N11
\disp_buf[1]\ : dffeas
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
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(1));

-- Location: FF_X61_Y1_N5
\disp_buf[0]\ : dffeas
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
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(0));

-- Location: FF_X61_Y1_N8
\disp_buf[2]\ : dffeas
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
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(2));

-- Location: LABCELL_X61_Y1_N42
\display0|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~0_combout\ = ( disp_buf(2) & ( (!disp_buf(1) & (!disp_buf(3) $ (disp_buf(0)))) ) ) # ( !disp_buf(2) & ( (disp_buf(0) & (!disp_buf(3) $ (disp_buf(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100100001001000010010000100110000100100001001000010010000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(0),
	dataf => ALT_INV_disp_buf(2),
	combout => \display0|aout[0]~0_combout\);

-- Location: LABCELL_X61_Y1_N45
\display0|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[1]~1_combout\ = ( disp_buf(0) & ( (!disp_buf(3) & (!disp_buf(1) & disp_buf(2))) # (disp_buf(3) & (disp_buf(1))) ) ) # ( !disp_buf(0) & ( (disp_buf(2) & ((disp_buf(1)) # (disp_buf(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000011100000111000001110000011100011001000110010001100100011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(2),
	dataf => ALT_INV_disp_buf(0),
	combout => \display0|aout[1]~1_combout\);

-- Location: LABCELL_X61_Y1_N48
\display0|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~2_combout\ = ( disp_buf(1) & ( (!disp_buf(2) & (!disp_buf(0) & !disp_buf(3))) # (disp_buf(2) & ((disp_buf(3)))) ) ) # ( !disp_buf(1) & ( (disp_buf(2) & (!disp_buf(0) & disp_buf(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110000000000000011000011000000001100111100000000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(2),
	datac => ALT_INV_disp_buf(0),
	datad => ALT_INV_disp_buf(3),
	dataf => ALT_INV_disp_buf(1),
	combout => \display0|aout[2]~2_combout\);

-- Location: LABCELL_X61_Y1_N3
\display0|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~3_combout\ = (!disp_buf(0) & ((!disp_buf(3) & (!disp_buf(1) & disp_buf(2))) # (disp_buf(3) & (disp_buf(1) & !disp_buf(2))))) # (disp_buf(0) & ((!disp_buf(1) $ (disp_buf(2)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001100011000011000110001100001100011000110000110001100011000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(2),
	datad => ALT_INV_disp_buf(0),
	combout => \display0|aout[3]~3_combout\);

-- Location: LABCELL_X61_Y1_N0
\display0|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~4_combout\ = ( disp_buf(2) & ( (!disp_buf(3) & ((!disp_buf(1)) # (disp_buf(0)))) ) ) # ( !disp_buf(2) & ( (disp_buf(0) & ((!disp_buf(1)) # (!disp_buf(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001100000011110000110011001111000000001100111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(0),
	datad => ALT_INV_disp_buf(3),
	dataf => ALT_INV_disp_buf(2),
	combout => \display0|aout[4]~4_combout\);

-- Location: LABCELL_X61_Y1_N6
\display0|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~5_combout\ = ( disp_buf(0) & ( !disp_buf(3) $ (((!disp_buf(1) & disp_buf(2)))) ) ) # ( !disp_buf(0) & ( (disp_buf(1) & (!disp_buf(3) & !disp_buf(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000000000001100000000000011110000001111001111000000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(3),
	datad => ALT_INV_disp_buf(2),
	dataf => ALT_INV_disp_buf(0),
	combout => \display0|aout[5]~5_combout\);

-- Location: LABCELL_X61_Y1_N9
\display0|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~6_combout\ = ( disp_buf(0) & ( (!disp_buf(3) & (!disp_buf(2) $ (disp_buf(1)))) ) ) # ( !disp_buf(0) & ( (!disp_buf(1) & (!disp_buf(3) $ (disp_buf(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010010100000000101001010000000010100000000010101010000000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datac => ALT_INV_disp_buf(2),
	datad => ALT_INV_disp_buf(1),
	dataf => ALT_INV_disp_buf(0),
	combout => \display0|aout[6]~6_combout\);

-- Location: FF_X64_Y2_N38
\disp_buf[7]\ : dffeas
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
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(7));

-- Location: FF_X64_Y2_N41
\disp_buf[5]\ : dffeas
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
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(5));

-- Location: FF_X64_Y2_N44
\disp_buf[6]\ : dffeas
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
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(6));

-- Location: FF_X64_Y2_N5
\disp_buf[4]\ : dffeas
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
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(4));

-- Location: LABCELL_X64_Y2_N45
\display1|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~0_combout\ = (!disp_buf(7) & (!disp_buf(5) & (!disp_buf(6) $ (!disp_buf(4))))) # (disp_buf(7) & (disp_buf(4) & (!disp_buf(5) $ (!disp_buf(6)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100010010100000010001001010000001000100101000000100010010100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datab => ALT_INV_disp_buf(5),
	datac => ALT_INV_disp_buf(6),
	datad => ALT_INV_disp_buf(4),
	combout => \display1|aout[0]~0_combout\);

-- Location: LABCELL_X64_Y2_N48
\display1|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~1_combout\ = ( disp_buf(6) & ( (!disp_buf(7) & (!disp_buf(5) $ (!disp_buf(4)))) # (disp_buf(7) & ((!disp_buf(4)) # (disp_buf(5)))) ) ) # ( !disp_buf(6) & ( (disp_buf(7) & (disp_buf(5) & disp_buf(4))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000001000000010000000101111001011110010111100101111001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datab => ALT_INV_disp_buf(5),
	datac => ALT_INV_disp_buf(4),
	dataf => ALT_INV_disp_buf(6),
	combout => \display1|aout[1]~1_combout\);

-- Location: LABCELL_X64_Y2_N51
\display1|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~2_combout\ = (!disp_buf(7) & (disp_buf(5) & (!disp_buf(6) & !disp_buf(4)))) # (disp_buf(7) & (disp_buf(6) & ((!disp_buf(4)) # (disp_buf(5)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010010100000001001001010000000100100101000000010010010100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datab => ALT_INV_disp_buf(5),
	datac => ALT_INV_disp_buf(6),
	datad => ALT_INV_disp_buf(4),
	combout => \display1|aout[2]~2_combout\);

-- Location: LABCELL_X64_Y2_N3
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

-- Location: LABCELL_X64_Y2_N36
\display1|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~4_combout\ = ( disp_buf(5) & ( (disp_buf(4) & !disp_buf(7)) ) ) # ( !disp_buf(5) & ( (!disp_buf(6) & (disp_buf(4))) # (disp_buf(6) & ((!disp_buf(7)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111100001100001111110000110000001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(6),
	datac => ALT_INV_disp_buf(4),
	datad => ALT_INV_disp_buf(7),
	dataf => ALT_INV_disp_buf(5),
	combout => \display1|aout[4]~4_combout\);

-- Location: LABCELL_X64_Y2_N42
\display1|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~5_combout\ = (!disp_buf(5) & (disp_buf(4) & (!disp_buf(7) $ (disp_buf(6))))) # (disp_buf(5) & (!disp_buf(7) & ((!disp_buf(6)) # (disp_buf(4)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010101000000110001010100000011000101010000001100010101000000110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datab => ALT_INV_disp_buf(5),
	datac => ALT_INV_disp_buf(4),
	datad => ALT_INV_disp_buf(6),
	combout => \display1|aout[5]~5_combout\);

-- Location: LABCELL_X64_Y2_N39
\display1|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~6_combout\ = ( disp_buf(4) & ( (!disp_buf(7) & (!disp_buf(6) $ (disp_buf(5)))) ) ) # ( !disp_buf(4) & ( (!disp_buf(5) & (!disp_buf(7) $ (disp_buf(6)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001100100000000100110010000000010001000001000101000100000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datab => ALT_INV_disp_buf(6),
	datad => ALT_INV_disp_buf(5),
	dataf => ALT_INV_disp_buf(4),
	combout => \display1|aout[6]~6_combout\);

-- Location: FF_X61_Y1_N53
\disp_buf[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => disp_buf(1),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(9));

-- Location: FF_X61_Y1_N59
\disp_buf[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => disp_buf(0),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(8));

-- Location: FF_X61_Y1_N56
\disp_buf[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => disp_buf(2),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(10));

-- Location: FF_X61_Y1_N32
\disp_buf[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => disp_buf(3),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(11));

-- Location: LABCELL_X61_Y1_N33
\display2|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~0_combout\ = ( disp_buf(11) & ( (disp_buf(8) & (!disp_buf(9) $ (!disp_buf(10)))) ) ) # ( !disp_buf(11) & ( (!disp_buf(9) & (!disp_buf(8) $ (!disp_buf(10)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001010001000001000101000100000010001001000100001000100100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datab => ALT_INV_disp_buf(8),
	datad => ALT_INV_disp_buf(10),
	dataf => ALT_INV_disp_buf(11),
	combout => \display2|aout[0]~0_combout\);

-- Location: LABCELL_X61_Y1_N36
\display2|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~1_combout\ = (!disp_buf(9) & (disp_buf(10) & (!disp_buf(11) $ (!disp_buf(8))))) # (disp_buf(9) & ((!disp_buf(8) & ((disp_buf(10)))) # (disp_buf(8) & (disp_buf(11)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000011100011001000001110001100100000111000110010000011100011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datab => ALT_INV_disp_buf(11),
	datac => ALT_INV_disp_buf(10),
	datad => ALT_INV_disp_buf(8),
	combout => \display2|aout[1]~1_combout\);

-- Location: LABCELL_X61_Y1_N39
\display2|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~2_combout\ = (!disp_buf(11) & (disp_buf(9) & (!disp_buf(8) & !disp_buf(10)))) # (disp_buf(11) & (disp_buf(10) & ((!disp_buf(8)) # (disp_buf(9)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000000110001010000000011000101000000001100010100000000110001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datab => ALT_INV_disp_buf(11),
	datac => ALT_INV_disp_buf(8),
	datad => ALT_INV_disp_buf(10),
	combout => \display2|aout[2]~2_combout\);

-- Location: LABCELL_X61_Y1_N57
\display2|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~3_combout\ = (!disp_buf(8) & ((!disp_buf(9) & (!disp_buf(11) & disp_buf(10))) # (disp_buf(9) & (disp_buf(11) & !disp_buf(10))))) # (disp_buf(8) & (!disp_buf(9) $ (((disp_buf(10))))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001100010100101000110001010010100011000101001010001100010100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datab => ALT_INV_disp_buf(11),
	datac => ALT_INV_disp_buf(10),
	datad => ALT_INV_disp_buf(8),
	combout => \display2|aout[3]~3_combout\);

-- Location: LABCELL_X61_Y1_N30
\display2|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~4_combout\ = (!disp_buf(9) & ((!disp_buf(10) & (disp_buf(8))) # (disp_buf(10) & ((!disp_buf(11)))))) # (disp_buf(9) & (disp_buf(8) & ((!disp_buf(11)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011101100100000001110110010000000111011001000000011101100100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datab => ALT_INV_disp_buf(8),
	datac => ALT_INV_disp_buf(10),
	datad => ALT_INV_disp_buf(11),
	combout => \display2|aout[4]~4_combout\);

-- Location: LABCELL_X61_Y1_N54
\display2|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~5_combout\ = (!disp_buf(9) & (disp_buf(8) & (!disp_buf(11) $ (disp_buf(10))))) # (disp_buf(9) & (!disp_buf(11) & ((!disp_buf(10)) # (disp_buf(8)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100110000000110010011000000011001001100000001100100110000000110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datab => ALT_INV_disp_buf(11),
	datac => ALT_INV_disp_buf(8),
	datad => ALT_INV_disp_buf(10),
	combout => \display2|aout[5]~5_combout\);

-- Location: LABCELL_X61_Y1_N51
\display2|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~6_combout\ = ( disp_buf(11) & ( (disp_buf(10) & (!disp_buf(8) & !disp_buf(9))) ) ) # ( !disp_buf(11) & ( (!disp_buf(10) & ((!disp_buf(9)))) # (disp_buf(10) & (disp_buf(8) & disp_buf(9))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101000000101101010100000010101010000000000000101000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(10),
	datac => ALT_INV_disp_buf(8),
	datad => ALT_INV_disp_buf(9),
	dataf => ALT_INV_disp_buf(11),
	combout => \display2|aout[6]~6_combout\);

-- Location: FF_X64_Y2_N2
\disp_buf[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => disp_buf(5),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(13));

-- Location: FF_X64_Y2_N32
\disp_buf[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => disp_buf(7),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(15));

-- Location: FF_X64_Y2_N35
\disp_buf[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => disp_buf(6),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(14));

-- Location: FF_X64_Y2_N56
\disp_buf[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => disp_buf(4),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(12));

-- Location: LABCELL_X64_Y2_N57
\display3|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~0_combout\ = (!disp_buf(15) & (!disp_buf(13) & (!disp_buf(14) $ (!disp_buf(12))))) # (disp_buf(15) & (disp_buf(12) & (!disp_buf(13) $ (!disp_buf(14)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100010010010000010001001001000001000100100100000100010010010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(13),
	datab => ALT_INV_disp_buf(15),
	datac => ALT_INV_disp_buf(14),
	datad => ALT_INV_disp_buf(12),
	combout => \display3|aout[0]~0_combout\);

-- Location: LABCELL_X64_Y2_N6
\display3|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~1_combout\ = ( disp_buf(14) & ( (!disp_buf(15) & (!disp_buf(13) $ (!disp_buf(12)))) # (disp_buf(15) & ((!disp_buf(12)) # (disp_buf(13)))) ) ) # ( !disp_buf(14) & ( (disp_buf(15) & (disp_buf(13) & disp_buf(12))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000001100111111110000110011111111000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(15),
	datac => ALT_INV_disp_buf(13),
	datad => ALT_INV_disp_buf(12),
	dataf => ALT_INV_disp_buf(14),
	combout => \display3|aout[1]~1_combout\);

-- Location: LABCELL_X64_Y2_N9
\display3|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~2_combout\ = ( disp_buf(14) & ( (disp_buf(15) & ((!disp_buf(12)) # (disp_buf(13)))) ) ) # ( !disp_buf(14) & ( (disp_buf(13) & (!disp_buf(15) & !disp_buf(12))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010000000000010001000000000000110011000100010011001100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(13),
	datab => ALT_INV_disp_buf(15),
	datad => ALT_INV_disp_buf(12),
	dataf => ALT_INV_disp_buf(14),
	combout => \display3|aout[2]~2_combout\);

-- Location: LABCELL_X64_Y2_N54
\display3|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~3_combout\ = ( disp_buf(14) & ( (!disp_buf(13) & (!disp_buf(15) & !disp_buf(12))) # (disp_buf(13) & ((disp_buf(12)))) ) ) # ( !disp_buf(14) & ( (!disp_buf(13) & ((disp_buf(12)))) # (disp_buf(13) & (disp_buf(15) & !disp_buf(12))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000110101010000100011010101010001000010101011000100001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(13),
	datab => ALT_INV_disp_buf(15),
	datad => ALT_INV_disp_buf(12),
	dataf => ALT_INV_disp_buf(14),
	combout => \display3|aout[3]~3_combout\);

-- Location: LABCELL_X64_Y2_N30
\display3|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~4_combout\ = (!disp_buf(13) & ((!disp_buf(14) & (disp_buf(12))) # (disp_buf(14) & ((!disp_buf(15)))))) # (disp_buf(13) & (disp_buf(12) & ((!disp_buf(15)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011101100100000001110110010000000111011001000000011101100100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(13),
	datab => ALT_INV_disp_buf(12),
	datac => ALT_INV_disp_buf(14),
	datad => ALT_INV_disp_buf(15),
	combout => \display3|aout[4]~4_combout\);

-- Location: LABCELL_X64_Y2_N33
\display3|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~5_combout\ = ( disp_buf(15) & ( (!disp_buf(13) & (disp_buf(12) & disp_buf(14))) ) ) # ( !disp_buf(15) & ( (!disp_buf(13) & (disp_buf(12) & !disp_buf(14))) # (disp_buf(13) & ((!disp_buf(14)) # (disp_buf(12)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111011100010001011101110001000100000000001000100000000000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(13),
	datab => ALT_INV_disp_buf(12),
	datad => ALT_INV_disp_buf(14),
	dataf => ALT_INV_disp_buf(15),
	combout => \display3|aout[5]~5_combout\);

-- Location: LABCELL_X64_Y2_N0
\display3|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~6_combout\ = ( disp_buf(15) & ( (!disp_buf(12) & (disp_buf(14) & !disp_buf(13))) ) ) # ( !disp_buf(15) & ( (!disp_buf(14) & ((!disp_buf(13)))) # (disp_buf(14) & (disp_buf(12) & disp_buf(13))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000011111100000000001100001100000000000000110000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(12),
	datac => ALT_INV_disp_buf(14),
	datad => ALT_INV_disp_buf(13),
	dataf => ALT_INV_disp_buf(15),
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

-- Location: LABCELL_X23_Y76_N3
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


