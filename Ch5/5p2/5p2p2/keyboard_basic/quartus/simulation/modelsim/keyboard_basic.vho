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

-- DATE "07/03/2022 00:27:13"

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

ENTITY 	keyboard_basic IS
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
END keyboard_basic;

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


ARCHITECTURE structure OF keyboard_basic IS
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
SIGNAL \ps2keyboard|clk_debounce|output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output~combout\ : std_logic;
SIGNAL \ps2_dat~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~0_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|Decoder0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[3]~7_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[6]~4_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[6]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~3_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[5]~5_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[5]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[4]~6_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[0]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[2]~1_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[1]~2_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \status~q\ : std_logic;
SIGNAL \disp_buf[15]~0_combout\ : std_logic;
SIGNAL \display0|aout[0]~0_combout\ : std_logic;
SIGNAL \display0|aout[1]~1_combout\ : std_logic;
SIGNAL \display0|aout[2]~2_combout\ : std_logic;
SIGNAL \display0|aout[3]~3_combout\ : std_logic;
SIGNAL \display0|aout[4]~4_combout\ : std_logic;
SIGNAL \display0|aout[5]~5_combout\ : std_logic;
SIGNAL \display0|aout[6]~6_combout\ : std_logic;
SIGNAL \disp_buf[6]~DUPLICATE_q\ : std_logic;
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
SIGNAL \disp_buf[15]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[12]~feeder_combout\ : std_logic;
SIGNAL \display3|aout[0]~0_combout\ : std_logic;
SIGNAL \disp_buf[12]~DUPLICATE_q\ : std_logic;
SIGNAL \display3|aout[1]~1_combout\ : std_logic;
SIGNAL \display3|aout[2]~2_combout\ : std_logic;
SIGNAL \disp_buf[14]~DUPLICATE_q\ : std_logic;
SIGNAL \display3|aout[3]~3_combout\ : std_logic;
SIGNAL \display3|aout[4]~4_combout\ : std_logic;
SIGNAL \display3|aout[5]~5_combout\ : std_logic;
SIGNAL \display3|aout[6]~6_combout\ : std_logic;
SIGNAL disp_buf : std_logic_vector(15 DOWNTO 0);
SIGNAL \ps2keyboard|scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_ps2_clk~input_o\ : std_logic;
SIGNAL \ALT_INV_ps2_dat~input_o\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ps2keyboard|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Decoder0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[0]~q\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_status~q\ : std_logic;
SIGNAL ALT_INV_disp_buf : std_logic_vector(15 DOWNTO 0);
SIGNAL \ALT_INV_disp_buf[14]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[12]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[6]~DUPLICATE_q\ : std_logic;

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
\ALT_INV_ps2_clk~input_o\ <= NOT \ps2_clk~input_o\;
\ALT_INV_ps2_dat~input_o\ <= NOT \ps2_dat~input_o\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~1_combout\;
\ps2keyboard|clk_debounce|ALT_INV_shift\(4) <= NOT \ps2keyboard|clk_debounce|shift\(4);
\ps2keyboard|clk_debounce|ALT_INV_shift\(3) <= NOT \ps2keyboard|clk_debounce|shift\(3);
\ps2keyboard|clk_debounce|ALT_INV_shift\(2) <= NOT \ps2keyboard|clk_debounce|shift\(2);
\ps2keyboard|clk_debounce|ALT_INV_shift\(1) <= NOT \ps2keyboard|clk_debounce|shift\(1);
\ps2keyboard|clk_debounce|ALT_INV_shift\(0) <= NOT \ps2keyboard|clk_debounce|shift\(0);
\ps2keyboard|ALT_INV_Equal0~0_combout\ <= NOT \ps2keyboard|Equal0~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_init_state~q\ <= NOT \ps2keyboard|clk_debounce|init_state~q\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ <= NOT \ps2keyboard|clk_debounce|output_deb~q\;
\ps2keyboard|ALT_INV_Decoder0~0_combout\ <= NOT \ps2keyboard|Decoder0~0_combout\;
\ps2keyboard|ALT_INV_Equal1~0_combout\ <= NOT \ps2keyboard|Equal1~0_combout\;
\ps2keyboard|ALT_INV_rxbuf\(3) <= NOT \ps2keyboard|rxbuf\(3);
\ps2keyboard|ALT_INV_rxbuf\(4) <= NOT \ps2keyboard|rxbuf\(4);
\ps2keyboard|ALT_INV_rxbuf\(5) <= NOT \ps2keyboard|rxbuf\(5);
\ps2keyboard|ALT_INV_rxbuf\(6) <= NOT \ps2keyboard|rxbuf\(6);
\ps2keyboard|ALT_INV_rxbuf\(7) <= NOT \ps2keyboard|rxbuf\(7);
\ps2keyboard|ALT_INV_rxbuf\(1) <= NOT \ps2keyboard|rxbuf\(1);
\ps2keyboard|ALT_INV_rxbuf\(2) <= NOT \ps2keyboard|rxbuf\(2);
\ps2keyboard|ALT_INV_receiver:index[1]~q\ <= NOT \ps2keyboard|receiver:index[1]~q\;
\ps2keyboard|ALT_INV_receiver:index[2]~q\ <= NOT \ps2keyboard|receiver:index[2]~q\;
\ps2keyboard|ALT_INV_receiver:index[3]~q\ <= NOT \ps2keyboard|receiver:index[3]~q\;
\ps2keyboard|ALT_INV_receiver:index[4]~q\ <= NOT \ps2keyboard|receiver:index[4]~q\;
\ps2keyboard|ALT_INV_receiver:index[0]~q\ <= NOT \ps2keyboard|receiver:index[0]~q\;
\ps2keyboard|ALT_INV_rxbuf\(0) <= NOT \ps2keyboard|rxbuf\(0);
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ps2keyboard|ALT_INV_scan_code\(3) <= NOT \ps2keyboard|scan_code\(3);
\ps2keyboard|ALT_INV_scan_code\(4) <= NOT \ps2keyboard|scan_code\(4);
\ps2keyboard|ALT_INV_scan_code\(5) <= NOT \ps2keyboard|scan_code\(5);
\ps2keyboard|ALT_INV_scan_code\(6) <= NOT \ps2keyboard|scan_code\(6);
\ps2keyboard|ALT_INV_scan_code\(7) <= NOT \ps2keyboard|scan_code\(7);
\ps2keyboard|ALT_INV_scan_code\(1) <= NOT \ps2keyboard|scan_code\(1);
\ps2keyboard|ALT_INV_scan_code\(2) <= NOT \ps2keyboard|scan_code\(2);
\ALT_INV_status~q\ <= NOT \status~q\;
\ps2keyboard|ALT_INV_scan_code\(0) <= NOT \ps2keyboard|scan_code\(0);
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
\ALT_INV_disp_buf[14]~DUPLICATE_q\ <= NOT \disp_buf[14]~DUPLICATE_q\;
\ALT_INV_disp_buf[12]~DUPLICATE_q\ <= NOT \disp_buf[12]~DUPLICATE_q\;
\ALT_INV_disp_buf[6]~DUPLICATE_q\ <= NOT \disp_buf[6]~DUPLICATE_q\;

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

-- Location: LABCELL_X64_Y4_N6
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

-- Location: FF_X64_Y4_N8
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

-- Location: FF_X65_Y4_N31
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

-- Location: MLABCELL_X65_Y4_N36
\ps2keyboard|clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~0_combout\ = ( \ps2keyboard|clk_debounce|shift\(0) & ( (\ps2keyboard|clk_debounce|init_state~q\) # (\ps2_clk~input_o\) ) ) # ( !\ps2keyboard|clk_debounce|shift\(0) & ( (\ps2_clk~input_o\ & 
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
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	combout => \ps2keyboard|clk_debounce|shift~0_combout\);

-- Location: FF_X65_Y4_N38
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

-- Location: MLABCELL_X65_Y4_N39
\ps2keyboard|clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~1_combout\ = (!\ps2keyboard|clk_debounce|init_state~q\ & (\ps2_clk~input_o\)) # (\ps2keyboard|clk_debounce|init_state~q\ & ((\ps2keyboard|clk_debounce|shift\(1))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001110111010001000111011101000100011101110100010001110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_clk~input_o\,
	datab => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|shift~1_combout\);

-- Location: FF_X65_Y4_N41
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

-- Location: MLABCELL_X65_Y4_N45
\ps2keyboard|clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~2_combout\ = ( \ps2keyboard|clk_debounce|shift\(2) & ( (\ps2keyboard|clk_debounce|init_state~q\) # (\ps2_clk~input_o\) ) ) # ( !\ps2keyboard|clk_debounce|shift\(2) & ( (\ps2_clk~input_o\ & 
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
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	combout => \ps2keyboard|clk_debounce|shift~2_combout\);

-- Location: FF_X65_Y4_N47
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

-- Location: MLABCELL_X65_Y4_N42
\ps2keyboard|clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~3_combout\ = (!\ps2keyboard|clk_debounce|init_state~q\ & (\ps2_clk~input_o\)) # (\ps2keyboard|clk_debounce|init_state~q\ & ((\ps2keyboard|clk_debounce|shift\(3))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001110111010001000111011101000100011101110100010001110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_clk~input_o\,
	datab => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	combout => \ps2keyboard|clk_debounce|shift~3_combout\);

-- Location: FF_X65_Y4_N44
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

-- Location: MLABCELL_X65_Y4_N30
\ps2keyboard|clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~1_combout\ = ( \ps2keyboard|clk_debounce|shift\(0) & ( \ps2keyboard|clk_debounce|output_deb~q\ ) ) # ( !\ps2keyboard|clk_debounce|shift\(0) & ( \ps2keyboard|clk_debounce|output_deb~q\ & ( 
-- (((\ps2keyboard|clk_debounce|shift\(4)) # (\ps2keyboard|clk_debounce|shift\(1))) # (\ps2keyboard|clk_debounce|shift\(3))) # (\ps2keyboard|clk_debounce|shift\(2)) ) ) ) # ( \ps2keyboard|clk_debounce|shift\(0) & ( !\ps2keyboard|clk_debounce|output_deb~q\ & 
-- ( (\ps2keyboard|clk_debounce|shift\(2) & (\ps2keyboard|clk_debounce|shift\(3) & (\ps2keyboard|clk_debounce|shift\(1) & \ps2keyboard|clk_debounce|shift\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000101111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	datae => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	combout => \ps2keyboard|clk_debounce|output_deb~1_combout\);

-- Location: LABCELL_X64_Y4_N9
\ps2keyboard|clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~0_combout\ = ( \ps2keyboard|clk_debounce|output_deb~1_combout\ & ( (\ps2_clk~input_o\) # (\ps2keyboard|clk_debounce|init_state~q\) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~1_combout\ & ( 
-- (!\ps2keyboard|clk_debounce|init_state~q\ & \ps2_clk~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000011000000110000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datac => \ALT_INV_ps2_clk~input_o\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_output_deb~1_combout\,
	combout => \ps2keyboard|clk_debounce|output_deb~0_combout\);

-- Location: FF_X64_Y4_N50
\ps2keyboard|clk_debounce|output_deb\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|clk_debounce|output_deb~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|output_deb~q\);

-- Location: LABCELL_X64_Y4_N24
\ps2keyboard|clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output~combout\ = LCELL(( \ps2keyboard|clk_debounce|output_deb~q\ & ( (\ps2keyboard|clk_debounce|init_state~q\) # (\ps2_clk~input_o\) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( (\ps2_clk~input_o\ & 
-- !\ps2keyboard|clk_debounce|init_state~q\) ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2_clk~input_o\,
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

-- Location: LABCELL_X63_Y4_N12
\ps2keyboard|receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[4]~0_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[4]~q\ ) ) ) # ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[4]~q\ ) ) ) # ( 
-- \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( (\ps2keyboard|receiver:index[4]~q\ & ((!\ps2keyboard|receiver:index[2]~q\) # ((!\ps2keyboard|receiver:index[1]~q\) # (\ps2keyboard|receiver:index[3]~q\)))) ) ) ) # ( !\ps2_dat~input_o\ & ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( ((!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & !\ps2keyboard|receiver:index[3]~q\))) # (\ps2keyboard|receiver:index[4]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000011111111000000001110111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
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

-- Location: FF_X63_Y4_N8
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

-- Location: LABCELL_X63_Y4_N36
\ps2keyboard|receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[0]~0_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[4]~q\) # ((!\ps2keyboard|receiver:index[3]~q\ & ((!\ps2keyboard|receiver:index[2]~q\) # 
-- (!\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[4]~q\) # ((!\ps2keyboard|receiver:index[3]~q\ & ((!\ps2keyboard|receiver:index[2]~q\) # 
-- (!\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( (\ps2keyboard|receiver:index[3]~q\ & \ps2keyboard|receiver:index[4]~q\) ) ) ) # ( !\ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( 
-- (!\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & !\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[3]~q\ & (((\ps2keyboard|receiver:index[4]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000001111000000000000111111111111111000001111111111100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|receiver:index[0]~0_combout\);

-- Location: FF_X63_Y4_N32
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

-- Location: LABCELL_X63_Y4_N54
\ps2keyboard|receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[1]~0_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[1]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( !\ps2_dat~input_o\ & ( 
-- \ps2keyboard|receiver:index[3]~q\ & ( !\ps2keyboard|receiver:index[1]~q\ $ (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[3]~q\ & ( 
-- (\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[2]~q\) # ((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[0]~q\)))) ) ) ) # ( !\ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[3]~q\ & ( 
-- ((!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[0]~q\ & !\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[1]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100110011001100110010001100110011110000110011001111000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	combout => \ps2keyboard|receiver:index[1]~0_combout\);

-- Location: FF_X63_Y4_N59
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

-- Location: LABCELL_X63_Y4_N6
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

-- Location: FF_X63_Y4_N20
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

-- Location: LABCELL_X63_Y4_N48
\ps2keyboard|receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[3]~0_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( 
-- \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( (\ps2keyboard|receiver:index[3]~q\ & (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[1]~q\)) # (\ps2keyboard|receiver:index[2]~q\))) ) ) ) # ( !\ps2_dat~input_o\ & ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[2]~q\ & ((!\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver:index[3]~q\)))) # 
-- (\ps2keyboard|receiver:index[2]~q\ & (((\ps2keyboard|receiver:index[3]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000111100000111000011110000011100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|receiver:index[3]~0_combout\);

-- Location: FF_X63_Y4_N47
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

-- Location: LABCELL_X64_Y4_N30
\ps2keyboard|Decoder0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Decoder0~0_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[3]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|Decoder0~0_combout\);

-- Location: LABCELL_X63_Y4_N21
\ps2keyboard|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~0_combout\ = ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2keyboard|receiver:index[1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|Equal0~0_combout\);

-- Location: LABCELL_X63_Y4_N18
\ps2keyboard|rxbuf[3]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[3]~7_combout\ = ( \ps2keyboard|rxbuf\(3) & ( (!\ps2keyboard|Decoder0~0_combout\) # (((!\ps2keyboard|Equal0~0_combout\) # (!\ps2keyboard|receiver:index[2]~q\)) # (\ps2_dat~input_o\)) ) ) # ( !\ps2keyboard|rxbuf\(3) & ( 
-- (\ps2keyboard|Decoder0~0_combout\ & (\ps2_dat~input_o\ & (\ps2keyboard|Equal0~0_combout\ & \ps2keyboard|receiver:index[2]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000111111111111110111111111111111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Decoder0~0_combout\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datad => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(3),
	combout => \ps2keyboard|rxbuf[3]~7_combout\);

-- Location: FF_X63_Y4_N53
\ps2keyboard|rxbuf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[3]~7_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(3));

-- Location: LABCELL_X64_Y4_N48
\ps2keyboard|scan_code[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[0]~0_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|receiver:index[4]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & \ps2keyboard|receiver:index[1]~q\))) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|scan_code[0]~0_combout\);

-- Location: FF_X64_Y4_N26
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(3));

-- Location: LABCELL_X64_Y4_N36
\ps2keyboard|rxbuf[6]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[6]~4_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(6) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver:index[0]~q\ & 
-- (\ps2keyboard|Decoder0~0_combout\ & !\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|rxbuf\(6)) ) ) ) # ( \ps2keyboard|receiver:index[2]~q\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(6) ) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( 
-- !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(6) & ((!\ps2keyboard|receiver:index[0]~q\) # ((!\ps2keyboard|Decoder0~0_combout\) # (\ps2keyboard|receiver:index[1]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001000110011001100110011001100110111001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_rxbuf\(6),
	datac => \ps2keyboard|ALT_INV_Decoder0~0_combout\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[6]~4_combout\);

-- Location: FF_X64_Y4_N41
\ps2keyboard|rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[6]~4_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(6));

-- Location: LABCELL_X64_Y4_N45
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

-- Location: FF_X64_Y4_N47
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

-- Location: LABCELL_X63_Y4_N24
\ps2keyboard|rxbuf[7]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~3_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(7) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( (!\ps2keyboard|Decoder0~0_combout\ & (((\ps2keyboard|rxbuf\(7))))) # (\ps2keyboard|Decoder0~0_combout\ & 
-- ((!\ps2keyboard|Equal0~0_combout\ & ((\ps2keyboard|rxbuf\(7)))) # (\ps2keyboard|Equal0~0_combout\ & (\ps2_dat~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000111111011000000011111101100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Decoder0~0_combout\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(7),
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|rxbuf[7]~3_combout\);

-- Location: FF_X63_Y4_N41
\ps2keyboard|rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[7]~3_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(7));

-- Location: FF_X64_Y4_N44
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

-- Location: LABCELL_X63_Y4_N3
\ps2keyboard|rxbuf[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[5]~5_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( \ps2_dat~input_o\ & ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( ((\ps2keyboard|Decoder0~0_combout\ & (\ps2keyboard|receiver:index[1]~q\ & !\ps2keyboard|receiver:index[2]~q\))) # (\ps2keyboard|rxbuf\(5)) ) ) ) # ( !\ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( 
-- (\ps2keyboard|rxbuf\(5) & ((!\ps2keyboard|Decoder0~0_combout\) # ((!\ps2keyboard|receiver:index[1]~q\) # (\ps2keyboard|receiver:index[2]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001000110011001101110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Decoder0~0_combout\,
	datab => \ps2keyboard|ALT_INV_rxbuf\(5),
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|rxbuf[5]~5_combout\);

-- Location: FF_X63_Y4_N17
\ps2keyboard|rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[5]~5_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(5));

-- Location: LABCELL_X64_Y4_N57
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

-- Location: FF_X64_Y4_N59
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(5));

-- Location: LABCELL_X63_Y4_N42
\ps2keyboard|rxbuf[4]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[4]~6_combout\ = ( \ps2keyboard|Decoder0~0_combout\ & ( \ps2keyboard|rxbuf\(4) & ( ((!\ps2keyboard|receiver:index[1]~q\) # ((!\ps2keyboard|receiver:index[0]~q\) # (\ps2_dat~input_o\))) # (\ps2keyboard|receiver:index[2]~q\) ) ) ) # ( 
-- !\ps2keyboard|Decoder0~0_combout\ & ( \ps2keyboard|rxbuf\(4) ) ) # ( \ps2keyboard|Decoder0~0_combout\ & ( !\ps2keyboard|rxbuf\(4) & ( (!\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver:index[0]~q\ & 
-- \ps2_dat~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001011111111111111111111110111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_Decoder0~0_combout\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(4),
	combout => \ps2keyboard|rxbuf[4]~6_combout\);

-- Location: FF_X63_Y4_N35
\ps2keyboard|rxbuf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[4]~6_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(4));

-- Location: FF_X64_Y4_N56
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

-- Location: LABCELL_X66_Y4_N54
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( !\ps2keyboard|scan_code\(3) & ( (\ps2keyboard|scan_code\(6) & (\ps2keyboard|scan_code\(7) & (\ps2keyboard|scan_code\(5) & \ps2keyboard|scan_code\(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(6),
	datab => \ps2keyboard|ALT_INV_scan_code\(7),
	datac => \ps2keyboard|ALT_INV_scan_code\(5),
	datad => \ps2keyboard|ALT_INV_scan_code\(4),
	dataf => \ps2keyboard|ALT_INV_scan_code\(3),
	combout => \Equal0~0_combout\);

-- Location: LABCELL_X63_Y4_N30
\ps2keyboard|Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~0_combout\ = (\ps2keyboard|receiver:index[1]~q\ & \ps2keyboard|receiver:index[2]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001100000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|Equal1~0_combout\);

-- Location: LABCELL_X64_Y4_N15
\ps2keyboard|rxbuf[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[0]~0_combout\ = ( \ps2keyboard|Decoder0~0_combout\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|Equal1~0_combout\ & \ps2keyboard|receiver:index[0]~q\)) # (\ps2keyboard|rxbuf\(0)) ) ) ) # ( !\ps2keyboard|Decoder0~0_combout\ & ( 
-- \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(0) ) ) ) # ( \ps2keyboard|Decoder0~0_combout\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(0) & ((!\ps2keyboard|Equal1~0_combout\) # (!\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( 
-- !\ps2keyboard|Decoder0~0_combout\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(0) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000101000001111000011110000111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(0),
	datad => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datae => \ps2keyboard|ALT_INV_Decoder0~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[0]~0_combout\);

-- Location: FF_X64_Y4_N32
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

-- Location: LABCELL_X64_Y4_N21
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

-- Location: FF_X64_Y4_N23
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(0));

-- Location: LABCELL_X64_Y4_N3
\ps2keyboard|rxbuf[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[2]~1_combout\ = ( \ps2keyboard|rxbuf\(2) & ( \ps2_dat~input_o\ ) ) # ( !\ps2keyboard|rxbuf\(2) & ( \ps2_dat~input_o\ & ( (\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|Decoder0~0_combout\ & 
-- \ps2keyboard|receiver:index[2]~q\))) ) ) ) # ( \ps2keyboard|rxbuf\(2) & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\) # (((!\ps2keyboard|Decoder0~0_combout\) # (!\ps2keyboard|receiver:index[2]~q\)) # (\ps2keyboard|receiver:index[1]~q\)) ) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111101100000000000001001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_Decoder0~0_combout\,
	datad => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datae => \ps2keyboard|ALT_INV_rxbuf\(2),
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[2]~1_combout\);

-- Location: FF_X64_Y4_N2
\ps2keyboard|rxbuf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[2]~1_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(2));

-- Location: FF_X64_Y4_N14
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

-- Location: LABCELL_X63_Y4_N27
\ps2keyboard|rxbuf[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[1]~2_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(1) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|Decoder0~0_combout\ & (((\ps2keyboard|rxbuf\(1))))) # (\ps2keyboard|Decoder0~0_combout\ & 
-- ((!\ps2keyboard|Equal1~0_combout\ & ((\ps2keyboard|rxbuf\(1)))) # (\ps2keyboard|Equal1~0_combout\ & (\ps2_dat~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000111111011000000011111101100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Decoder0~0_combout\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(1),
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|rxbuf[1]~2_combout\);

-- Location: FF_X63_Y4_N5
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

-- Location: FF_X64_Y4_N28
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
	ena => \ps2keyboard|scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(1));

-- Location: LABCELL_X66_Y4_N51
\Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = ( !\ps2keyboard|scan_code\(2) & ( (\Equal0~0_combout\ & (!\ps2keyboard|scan_code\(0) & !\ps2keyboard|scan_code\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010000000000010001000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	datad => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ps2keyboard|ALT_INV_scan_code\(2),
	combout => \Equal0~1_combout\);

-- Location: FF_X66_Y4_N53
status : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Equal0~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \status~q\);

-- Location: LABCELL_X66_Y4_N48
\disp_buf[15]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[15]~0_combout\ = ( \status~q\ & ( (!\Equal0~0_combout\) # (((\ps2keyboard|scan_code\(1)) # (\ps2keyboard|scan_code\(2))) # (\ps2keyboard|scan_code\(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010111111111111111011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Equal0~0_combout\,
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	datac => \ps2keyboard|ALT_INV_scan_code\(2),
	datad => \ps2keyboard|ALT_INV_scan_code\(1),
	dataf => \ALT_INV_status~q\,
	combout => \disp_buf[15]~0_combout\);

-- Location: FF_X66_Y4_N38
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(3));

-- Location: FF_X66_Y4_N41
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(2));

-- Location: FF_X66_Y4_N14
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(1));

-- Location: FF_X66_Y4_N32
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(0));

-- Location: LABCELL_X66_Y4_N33
\display0|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~0_combout\ = ( disp_buf(0) & ( (!disp_buf(3) & (!disp_buf(2) & !disp_buf(1))) # (disp_buf(3) & (!disp_buf(2) $ (!disp_buf(1)))) ) ) # ( !disp_buf(0) & ( (!disp_buf(3) & (disp_buf(2) & !disp_buf(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000100000001000000010000010010100100101001001010010010100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(2),
	datac => ALT_INV_disp_buf(1),
	dataf => ALT_INV_disp_buf(0),
	combout => \display0|aout[0]~0_combout\);

-- Location: LABCELL_X66_Y4_N18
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

-- Location: LABCELL_X66_Y4_N21
\display0|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~2_combout\ = ( disp_buf(0) & ( (disp_buf(3) & (disp_buf(1) & disp_buf(2))) ) ) # ( !disp_buf(0) & ( (!disp_buf(3) & (disp_buf(1) & !disp_buf(2))) # (disp_buf(3) & ((disp_buf(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010010100100101001001010010010100000001000000010000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(1),
	datac => ALT_INV_disp_buf(2),
	dataf => ALT_INV_disp_buf(0),
	combout => \display0|aout[2]~2_combout\);

-- Location: LABCELL_X66_Y4_N30
\display0|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~3_combout\ = ( disp_buf(1) & ( (!disp_buf(2) & (disp_buf(3) & !disp_buf(0))) # (disp_buf(2) & ((disp_buf(0)))) ) ) # ( !disp_buf(1) & ( (!disp_buf(2) & ((disp_buf(0)))) # (disp_buf(2) & (!disp_buf(3) & !disp_buf(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001011001100001000101100110001000100001100110100010000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(2),
	datad => ALT_INV_disp_buf(0),
	dataf => ALT_INV_disp_buf(1),
	combout => \display0|aout[3]~3_combout\);

-- Location: LABCELL_X66_Y4_N36
\display0|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~4_combout\ = ( disp_buf(1) & ( (disp_buf(0) & !disp_buf(3)) ) ) # ( !disp_buf(1) & ( (!disp_buf(2) & (disp_buf(0))) # (disp_buf(2) & ((!disp_buf(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111100110000001111110011000000110011000000000011001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(0),
	datac => ALT_INV_disp_buf(2),
	datad => ALT_INV_disp_buf(3),
	dataf => ALT_INV_disp_buf(1),
	combout => \display0|aout[4]~4_combout\);

-- Location: LABCELL_X66_Y4_N39
\display0|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~5_combout\ = (!disp_buf(0) & (!disp_buf(3) & (disp_buf(1) & !disp_buf(2)))) # (disp_buf(0) & (!disp_buf(3) $ (((!disp_buf(1) & disp_buf(2))))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010101000010010001010100001001000101010000100100010101000010010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(3),
	datab => ALT_INV_disp_buf(0),
	datac => ALT_INV_disp_buf(1),
	datad => ALT_INV_disp_buf(2),
	combout => \display0|aout[5]~5_combout\);

-- Location: LABCELL_X66_Y4_N12
\display0|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~6_combout\ = ( disp_buf(1) & ( disp_buf(0) & ( (disp_buf(2) & !disp_buf(3)) ) ) ) # ( !disp_buf(1) & ( disp_buf(0) & ( (!disp_buf(2) & !disp_buf(3)) ) ) ) # ( !disp_buf(1) & ( !disp_buf(0) & ( !disp_buf(2) $ (disp_buf(3)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001111000011000000000000000011000000110000000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(2),
	datac => ALT_INV_disp_buf(3),
	datae => ALT_INV_disp_buf(1),
	dataf => ALT_INV_disp_buf(0),
	combout => \display0|aout[6]~6_combout\);

-- Location: FF_X66_Y2_N32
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(7));

-- Location: FF_X66_Y4_N28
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(4));

-- Location: FF_X66_Y2_N8
\disp_buf[6]~DUPLICATE\ : dffeas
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[6]~DUPLICATE_q\);

-- Location: FF_X66_Y2_N14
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(5));

-- Location: MLABCELL_X65_Y2_N0
\display1|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~0_combout\ = ( !\disp_buf[6]~DUPLICATE_q\ & ( disp_buf(5) & ( (disp_buf(7) & disp_buf(4)) ) ) ) # ( \disp_buf[6]~DUPLICATE_q\ & ( !disp_buf(5) & ( !disp_buf(7) $ (disp_buf(4)) ) ) ) # ( !\disp_buf[6]~DUPLICATE_q\ & ( !disp_buf(5) & ( 
-- (!disp_buf(7) & disp_buf(4)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000111100000000111100000000000011110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(7),
	datad => ALT_INV_disp_buf(4),
	datae => \ALT_INV_disp_buf[6]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(5),
	combout => \display1|aout[0]~0_combout\);

-- Location: LABCELL_X66_Y2_N18
\display1|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~1_combout\ = ( disp_buf(7) & ( (!disp_buf(4) & ((\disp_buf[6]~DUPLICATE_q\))) # (disp_buf(4) & (disp_buf(5))) ) ) # ( !disp_buf(7) & ( (\disp_buf[6]~DUPLICATE_q\ & (!disp_buf(5) $ (!disp_buf(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000111100000000000011110000000011111100110000001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(5),
	datac => ALT_INV_disp_buf(4),
	datad => \ALT_INV_disp_buf[6]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(7),
	combout => \display1|aout[1]~1_combout\);

-- Location: MLABCELL_X65_Y2_N9
\display1|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~2_combout\ = ( \disp_buf[6]~DUPLICATE_q\ & ( disp_buf(5) & ( disp_buf(7) ) ) ) # ( !\disp_buf[6]~DUPLICATE_q\ & ( disp_buf(5) & ( (!disp_buf(7) & !disp_buf(4)) ) ) ) # ( \disp_buf[6]~DUPLICATE_q\ & ( !disp_buf(5) & ( (disp_buf(7) & 
-- !disp_buf(4)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010001000100010010001000100010000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datab => ALT_INV_disp_buf(4),
	datae => \ALT_INV_disp_buf[6]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(5),
	combout => \display1|aout[2]~2_combout\);

-- Location: MLABCELL_X65_Y2_N15
\display1|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[3]~3_combout\ = ( \disp_buf[6]~DUPLICATE_q\ & ( disp_buf(5) & ( disp_buf(4) ) ) ) # ( !\disp_buf[6]~DUPLICATE_q\ & ( disp_buf(5) & ( (disp_buf(7) & !disp_buf(4)) ) ) ) # ( \disp_buf[6]~DUPLICATE_q\ & ( !disp_buf(5) & ( (!disp_buf(7) & 
-- !disp_buf(4)) ) ) ) # ( !\disp_buf[6]~DUPLICATE_q\ & ( !disp_buf(5) & ( disp_buf(4) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011100010001000100001000100010001000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datab => ALT_INV_disp_buf(4),
	datae => \ALT_INV_disp_buf[6]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(5),
	combout => \display1|aout[3]~3_combout\);

-- Location: FF_X66_Y2_N7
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(6));

-- Location: LABCELL_X66_Y2_N27
\display1|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~4_combout\ = ( disp_buf(7) & ( (disp_buf(4) & (!disp_buf(5) & !disp_buf(6))) ) ) # ( !disp_buf(7) & ( ((!disp_buf(5) & disp_buf(6))) # (disp_buf(4)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111110101010101011111010101010000000000000101000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(4),
	datac => ALT_INV_disp_buf(5),
	datad => ALT_INV_disp_buf(6),
	dataf => ALT_INV_disp_buf(7),
	combout => \display1|aout[4]~4_combout\);

-- Location: MLABCELL_X65_Y2_N51
\display1|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~5_combout\ = ( \disp_buf[6]~DUPLICATE_q\ & ( disp_buf(5) & ( (!disp_buf(7) & disp_buf(4)) ) ) ) # ( !\disp_buf[6]~DUPLICATE_q\ & ( disp_buf(5) & ( !disp_buf(7) ) ) ) # ( \disp_buf[6]~DUPLICATE_q\ & ( !disp_buf(5) & ( (disp_buf(7) & 
-- disp_buf(4)) ) ) ) # ( !\disp_buf[6]~DUPLICATE_q\ & ( !disp_buf(5) & ( (!disp_buf(7) & disp_buf(4)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000100010000100010001000110101010101010100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(7),
	datab => ALT_INV_disp_buf(4),
	datae => \ALT_INV_disp_buf[6]~DUPLICATE_q\,
	dataf => ALT_INV_disp_buf(5),
	combout => \display1|aout[5]~5_combout\);

-- Location: LABCELL_X66_Y2_N0
\display1|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~6_combout\ = ( disp_buf(7) & ( (!disp_buf(5) & (!disp_buf(4) & disp_buf(6))) ) ) # ( !disp_buf(7) & ( (!disp_buf(5) & ((!disp_buf(6)))) # (disp_buf(5) & (disp_buf(4) & disp_buf(6))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110000000011110011000000001100000000110000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(5),
	datac => ALT_INV_disp_buf(4),
	datad => ALT_INV_disp_buf(6),
	dataf => ALT_INV_disp_buf(7),
	combout => \display1|aout[6]~6_combout\);

-- Location: FF_X66_Y4_N11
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(9));

-- Location: FF_X66_Y4_N2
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(11));

-- Location: FF_X66_Y4_N5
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(8));

-- Location: FF_X66_Y4_N8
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(10));

-- Location: LABCELL_X66_Y4_N42
\display2|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~0_combout\ = ( disp_buf(10) & ( (!disp_buf(9) & (!disp_buf(11) $ (disp_buf(8)))) ) ) # ( !disp_buf(10) & ( (disp_buf(8) & (!disp_buf(9) $ (disp_buf(11)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011000011000000001100001111000000000011001100000000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(9),
	datac => ALT_INV_disp_buf(11),
	datad => ALT_INV_disp_buf(8),
	dataf => ALT_INV_disp_buf(10),
	combout => \display2|aout[0]~0_combout\);

-- Location: LABCELL_X66_Y4_N45
\display2|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~1_combout\ = ( disp_buf(11) & ( (!disp_buf(8) & ((disp_buf(10)))) # (disp_buf(8) & (disp_buf(9))) ) ) # ( !disp_buf(11) & ( (disp_buf(10) & (!disp_buf(9) $ (!disp_buf(8)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100001100000000110000110000001111001100110000111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(9),
	datac => ALT_INV_disp_buf(10),
	datad => ALT_INV_disp_buf(8),
	dataf => ALT_INV_disp_buf(11),
	combout => \display2|aout[1]~1_combout\);

-- Location: LABCELL_X66_Y4_N24
\display2|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~2_combout\ = ( disp_buf(9) & ( (!disp_buf(10) & (!disp_buf(8) & !disp_buf(11))) # (disp_buf(10) & ((disp_buf(11)))) ) ) # ( !disp_buf(9) & ( (!disp_buf(8) & (disp_buf(10) & disp_buf(11))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000010000000100000001010000011100000111000001110000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(8),
	datab => ALT_INV_disp_buf(10),
	datac => ALT_INV_disp_buf(11),
	dataf => ALT_INV_disp_buf(9),
	combout => \display2|aout[2]~2_combout\);

-- Location: LABCELL_X66_Y4_N3
\display2|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~3_combout\ = ( disp_buf(10) & ( (!disp_buf(9) & (!disp_buf(11) & !disp_buf(8))) # (disp_buf(9) & ((disp_buf(8)))) ) ) # ( !disp_buf(10) & ( (!disp_buf(9) & ((disp_buf(8)))) # (disp_buf(9) & (disp_buf(11) & !disp_buf(8))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010110101010000001011010101010100000010101011010000001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datac => ALT_INV_disp_buf(11),
	datad => ALT_INV_disp_buf(8),
	dataf => ALT_INV_disp_buf(10),
	combout => \display2|aout[3]~3_combout\);

-- Location: LABCELL_X66_Y4_N0
\display2|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~4_combout\ = (!disp_buf(9) & ((!disp_buf(10) & (disp_buf(8))) # (disp_buf(10) & ((!disp_buf(11)))))) # (disp_buf(9) & (((disp_buf(8) & !disp_buf(11)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010111100001000001011110000100000101111000010000010111100001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	datab => ALT_INV_disp_buf(10),
	datac => ALT_INV_disp_buf(8),
	datad => ALT_INV_disp_buf(11),
	combout => \display2|aout[4]~4_combout\);

-- Location: LABCELL_X66_Y4_N6
\display2|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~5_combout\ = ( disp_buf(9) & ( (!disp_buf(11) & ((!disp_buf(10)) # (disp_buf(8)))) ) ) # ( !disp_buf(9) & ( (disp_buf(8) & (!disp_buf(11) $ (disp_buf(10)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000000000101010100000000010111110000010100001111000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(8),
	datac => ALT_INV_disp_buf(11),
	datad => ALT_INV_disp_buf(10),
	dataf => ALT_INV_disp_buf(9),
	combout => \display2|aout[5]~5_combout\);

-- Location: LABCELL_X66_Y4_N9
\display2|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~6_combout\ = (!disp_buf(8) & (!disp_buf(9) & (!disp_buf(11) $ (disp_buf(10))))) # (disp_buf(8) & (!disp_buf(11) & (!disp_buf(10) $ (disp_buf(9)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100001000000100110000100000010011000010000001001100001000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(8),
	datab => ALT_INV_disp_buf(11),
	datac => ALT_INV_disp_buf(10),
	datad => ALT_INV_disp_buf(9),
	combout => \display2|aout[6]~6_combout\);

-- Location: LABCELL_X66_Y2_N36
\disp_buf[15]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[15]~feeder_combout\ = disp_buf(7)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(7),
	combout => \disp_buf[15]~feeder_combout\);

-- Location: FF_X66_Y2_N38
\disp_buf[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[15]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(15));

-- Location: FF_X66_Y2_N44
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
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(13));

-- Location: LABCELL_X66_Y2_N39
\disp_buf[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[12]~feeder_combout\ = ( disp_buf(4) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(4),
	combout => \disp_buf[12]~feeder_combout\);

-- Location: FF_X66_Y2_N40
\disp_buf[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[12]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(12));

-- Location: FF_X66_Y2_N46
\disp_buf[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \disp_buf[6]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(14));

-- Location: LABCELL_X66_Y2_N48
\display3|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~0_combout\ = ( disp_buf(14) & ( (!disp_buf(13) & (!disp_buf(15) $ (disp_buf(12)))) ) ) # ( !disp_buf(14) & ( (disp_buf(12) & (!disp_buf(15) $ (disp_buf(13)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010011001000000001001100110001000010001001000100001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(15),
	datab => ALT_INV_disp_buf(13),
	datad => ALT_INV_disp_buf(12),
	dataf => ALT_INV_disp_buf(14),
	combout => \display3|aout[0]~0_combout\);

-- Location: FF_X66_Y2_N41
\disp_buf[12]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[12]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[12]~DUPLICATE_q\);

-- Location: LABCELL_X66_Y2_N51
\display3|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~1_combout\ = ( \disp_buf[12]~DUPLICATE_q\ & ( (!disp_buf(15) & (!disp_buf(13) & disp_buf(14))) # (disp_buf(15) & (disp_buf(13))) ) ) # ( !\disp_buf[12]~DUPLICATE_q\ & ( (disp_buf(14) & ((disp_buf(13)) # (disp_buf(15)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000011100000111000001110000011100011001000110010001100100011001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(15),
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(14),
	dataf => \ALT_INV_disp_buf[12]~DUPLICATE_q\,
	combout => \display3|aout[1]~1_combout\);

-- Location: LABCELL_X66_Y2_N24
\display3|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~2_combout\ = ( disp_buf(14) & ( (disp_buf(15) & ((!disp_buf(12)) # (disp_buf(13)))) ) ) # ( !disp_buf(14) & ( (disp_buf(13) & (!disp_buf(15) & !disp_buf(12))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000000000001100000000000000001111000000110000111100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(13),
	datac => ALT_INV_disp_buf(15),
	datad => ALT_INV_disp_buf(12),
	dataf => ALT_INV_disp_buf(14),
	combout => \display3|aout[2]~2_combout\);

-- Location: FF_X66_Y2_N47
\disp_buf[14]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \disp_buf[6]~DUPLICATE_q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \disp_buf[15]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[14]~DUPLICATE_q\);

-- Location: LABCELL_X66_Y2_N33
\display3|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~3_combout\ = ( disp_buf(12) & ( !disp_buf(13) $ (\disp_buf[14]~DUPLICATE_q\) ) ) # ( !disp_buf(12) & ( (!disp_buf(15) & (!disp_buf(13) & \disp_buf[14]~DUPLICATE_q\)) # (disp_buf(15) & (disp_buf(13) & !\disp_buf[14]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001100000011000110000111100001100011000000110001100001111000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(15),
	datab => ALT_INV_disp_buf(13),
	datac => \ALT_INV_disp_buf[14]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(12),
	combout => \display3|aout[3]~3_combout\);

-- Location: LABCELL_X66_Y2_N3
\display3|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~4_combout\ = ( disp_buf(14) & ( (!disp_buf(15) & ((!disp_buf(13)) # (disp_buf(12)))) ) ) # ( !disp_buf(14) & ( (disp_buf(12) & ((!disp_buf(15)) # (!disp_buf(13)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111010000000001111101010100000101010101010000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(15),
	datac => ALT_INV_disp_buf(13),
	datad => ALT_INV_disp_buf(12),
	dataf => ALT_INV_disp_buf(14),
	combout => \display3|aout[4]~4_combout\);

-- Location: LABCELL_X66_Y2_N15
\display3|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~5_combout\ = ( disp_buf(15) & ( \disp_buf[12]~DUPLICATE_q\ & ( (!disp_buf(13) & \disp_buf[14]~DUPLICATE_q\) ) ) ) # ( !disp_buf(15) & ( \disp_buf[12]~DUPLICATE_q\ & ( (!\disp_buf[14]~DUPLICATE_q\) # (disp_buf(13)) ) ) ) # ( !disp_buf(15) 
-- & ( !\disp_buf[12]~DUPLICATE_q\ & ( (disp_buf(13) & !\disp_buf[14]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000000000000000000011110011111100110000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(13),
	datac => \ALT_INV_disp_buf[14]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(15),
	dataf => \ALT_INV_disp_buf[12]~DUPLICATE_q\,
	combout => \display3|aout[5]~5_combout\);

-- Location: LABCELL_X66_Y2_N9
\display3|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~6_combout\ = ( !disp_buf(15) & ( \disp_buf[12]~DUPLICATE_q\ & ( !disp_buf(13) $ (\disp_buf[14]~DUPLICATE_q\) ) ) ) # ( disp_buf(15) & ( !\disp_buf[12]~DUPLICATE_q\ & ( (!disp_buf(13) & \disp_buf[14]~DUPLICATE_q\) ) ) ) # ( !disp_buf(15) 
-- & ( !\disp_buf[12]~DUPLICATE_q\ & ( (!disp_buf(13) & !\disp_buf[14]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000000011000000110011000011110000110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(13),
	datac => \ALT_INV_disp_buf[14]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(15),
	dataf => \ALT_INV_disp_buf[12]~DUPLICATE_q\,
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

-- Location: LABCELL_X23_Y36_N0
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


