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

-- DATE "07/02/2022 17:36:04"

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

ENTITY 	PS2_Keyboard_5p1p3 IS
    PORT (
	clock : IN std_logic;
	reset : IN std_logic;
	scan_code : OUT std_logic_vector(7 DOWNTO 0);
	ready : OUT std_logic;
	ack : IN std_logic;
	ps2clk : IN std_logic;
	ps2data : IN std_logic
	);
END PS2_Keyboard_5p1p3;

-- Design Ports Information
-- scan_code[0]	=>  Location: PIN_AE29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[1]	=>  Location: PIN_AC29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[2]	=>  Location: PIN_AA28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[3]	=>  Location: PIN_AB27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[4]	=>  Location: PIN_V25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[5]	=>  Location: PIN_AA26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[6]	=>  Location: PIN_Y26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[7]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ready	=>  Location: PIN_AD29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_AB30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2data	=>  Location: PIN_AA30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ack	=>  Location: PIN_W25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2clk	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clock	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF PS2_Keyboard_5p1p3 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clock : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_scan_code : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_ready : std_logic;
SIGNAL ww_ack : std_logic;
SIGNAL ww_ps2clk : std_logic;
SIGNAL ww_ps2data : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \ps2clk~input_o\ : std_logic;
SIGNAL \clock~input_o\ : std_logic;
SIGNAL \clock~inputCLKENA0_outclk\ : std_logic;
SIGNAL \clk_debounce|init_state~feeder_combout\ : std_logic;
SIGNAL \clk_debounce|init_state~q\ : std_logic;
SIGNAL \clk_debounce|shift~0_combout\ : std_logic;
SIGNAL \clk_debounce|shift~1_combout\ : std_logic;
SIGNAL \clk_debounce|shift~2_combout\ : std_logic;
SIGNAL \clk_debounce|shift~3_combout\ : std_logic;
SIGNAL \clk_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \clk_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \clk_debounce|output_deb~q\ : std_logic;
SIGNAL \clk_debounce|output~combout\ : std_logic;
SIGNAL \ps2data~input_o\ : std_logic;
SIGNAL \receiver:index[4]~0_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \receiver:index[4]~q\ : std_logic;
SIGNAL \receiver:index[2]~0_combout\ : std_logic;
SIGNAL \receiver:index[2]~q\ : std_logic;
SIGNAL \receiver:index[0]~0_combout\ : std_logic;
SIGNAL \receiver:index[0]~feeder_combout\ : std_logic;
SIGNAL \receiver:index[0]~q\ : std_logic;
SIGNAL \receiver:index[3]~0_combout\ : std_logic;
SIGNAL \receiver:index[3]~q\ : std_logic;
SIGNAL \receiver:index[1]~0_combout\ : std_logic;
SIGNAL \receiver:index[1]~q\ : std_logic;
SIGNAL \rxbuf[0]~0_combout\ : std_logic;
SIGNAL \rxbuf[0]~1_combout\ : std_logic;
SIGNAL \scan_code[0]~reg0feeder_combout\ : std_logic;
SIGNAL \scan_code[0]~0_combout\ : std_logic;
SIGNAL \scan_code[0]~reg0_q\ : std_logic;
SIGNAL \rxbuf[0]~2_combout\ : std_logic;
SIGNAL \rxbuf[1]~3_combout\ : std_logic;
SIGNAL \scan_code[1]~reg0_q\ : std_logic;
SIGNAL \rxbuf[2]~4_combout\ : std_logic;
SIGNAL \scan_code[2]~reg0_q\ : std_logic;
SIGNAL \rxbuf[3]~5_combout\ : std_logic;
SIGNAL \scan_code[3]~reg0_q\ : std_logic;
SIGNAL \rxbuf[4]~6_combout\ : std_logic;
SIGNAL \rxbuf[4]~7_combout\ : std_logic;
SIGNAL \scan_code[4]~reg0feeder_combout\ : std_logic;
SIGNAL \scan_code[4]~reg0_q\ : std_logic;
SIGNAL \rxbuf[5]~8_combout\ : std_logic;
SIGNAL \rxbuf[5]~9_combout\ : std_logic;
SIGNAL \scan_code[5]~reg0_q\ : std_logic;
SIGNAL \rxbuf[6]~10_combout\ : std_logic;
SIGNAL \rxbuf[6]~feeder_combout\ : std_logic;
SIGNAL \scan_code[6]~reg0feeder_combout\ : std_logic;
SIGNAL \scan_code[6]~reg0_q\ : std_logic;
SIGNAL \rxbuf[7]~11_combout\ : std_logic;
SIGNAL \scan_code[7]~reg0_q\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \done~0_combout\ : std_logic;
SIGNAL \done~q\ : std_logic;
SIGNAL \ready~reg0feeder_combout\ : std_logic;
SIGNAL \ack~input_o\ : std_logic;
SIGNAL \ready~reg0_q\ : std_logic;
SIGNAL rxbuf : std_logic_vector(7 DOWNTO 0);
SIGNAL \clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_ps2clk~input_o\ : std_logic;
SIGNAL \ALT_INV_ack~input_o\ : std_logic;
SIGNAL \ALT_INV_ps2data~input_o\ : std_logic;
SIGNAL \ALT_INV_reset~input_o\ : std_logic;
SIGNAL \clk_debounce|ALT_INV_output_deb~1_combout\ : std_logic;
SIGNAL \clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_rxbuf[6]~10_combout\ : std_logic;
SIGNAL \ALT_INV_rxbuf[5]~8_combout\ : std_logic;
SIGNAL \ALT_INV_rxbuf[4]~6_combout\ : std_logic;
SIGNAL \ALT_INV_rxbuf[0]~2_combout\ : std_logic;
SIGNAL \ALT_INV_receiver:index[0]~0_combout\ : std_logic;
SIGNAL \clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ALT_INV_rxbuf[0]~0_combout\ : std_logic;
SIGNAL \ALT_INV_done~q\ : std_logic;
SIGNAL ALT_INV_rxbuf : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_receiver:index[0]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[4]~q\ : std_logic;

BEGIN

ww_clock <= clock;
ww_reset <= reset;
scan_code <= ww_scan_code;
ready <= ww_ready;
ww_ack <= ack;
ww_ps2clk <= ps2clk;
ww_ps2data <= ps2data;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_ps2clk~input_o\ <= NOT \ps2clk~input_o\;
\ALT_INV_ack~input_o\ <= NOT \ack~input_o\;
\ALT_INV_ps2data~input_o\ <= NOT \ps2data~input_o\;
\ALT_INV_reset~input_o\ <= NOT \reset~input_o\;
\clk_debounce|ALT_INV_output_deb~1_combout\ <= NOT \clk_debounce|output_deb~1_combout\;
\clk_debounce|ALT_INV_shift\(4) <= NOT \clk_debounce|shift\(4);
\clk_debounce|ALT_INV_shift\(3) <= NOT \clk_debounce|shift\(3);
\clk_debounce|ALT_INV_shift\(2) <= NOT \clk_debounce|shift\(2);
\clk_debounce|ALT_INV_shift\(1) <= NOT \clk_debounce|shift\(1);
\clk_debounce|ALT_INV_shift\(0) <= NOT \clk_debounce|shift\(0);
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ALT_INV_rxbuf[6]~10_combout\ <= NOT \rxbuf[6]~10_combout\;
\ALT_INV_rxbuf[5]~8_combout\ <= NOT \rxbuf[5]~8_combout\;
\ALT_INV_rxbuf[4]~6_combout\ <= NOT \rxbuf[4]~6_combout\;
\ALT_INV_rxbuf[0]~2_combout\ <= NOT \rxbuf[0]~2_combout\;
\ALT_INV_receiver:index[0]~0_combout\ <= NOT \receiver:index[0]~0_combout\;
\clk_debounce|ALT_INV_init_state~q\ <= NOT \clk_debounce|init_state~q\;
\clk_debounce|ALT_INV_output_deb~q\ <= NOT \clk_debounce|output_deb~q\;
\ALT_INV_rxbuf[0]~0_combout\ <= NOT \rxbuf[0]~0_combout\;
\ALT_INV_done~q\ <= NOT \done~q\;
ALT_INV_rxbuf(7) <= NOT rxbuf(7);
ALT_INV_rxbuf(6) <= NOT rxbuf(6);
ALT_INV_rxbuf(5) <= NOT rxbuf(5);
ALT_INV_rxbuf(4) <= NOT rxbuf(4);
ALT_INV_rxbuf(3) <= NOT rxbuf(3);
ALT_INV_rxbuf(2) <= NOT rxbuf(2);
ALT_INV_rxbuf(1) <= NOT rxbuf(1);
\ALT_INV_receiver:index[0]~q\ <= NOT \receiver:index[0]~q\;
\ALT_INV_receiver:index[1]~q\ <= NOT \receiver:index[1]~q\;
\ALT_INV_receiver:index[2]~q\ <= NOT \receiver:index[2]~q\;
\ALT_INV_receiver:index[3]~q\ <= NOT \receiver:index[3]~q\;
\ALT_INV_receiver:index[4]~q\ <= NOT \receiver:index[4]~q\;
ALT_INV_rxbuf(0) <= NOT rxbuf(0);

-- Location: IOOBUF_X89_Y23_N39
\scan_code[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \scan_code[0]~reg0_q\,
	devoe => ww_devoe,
	o => ww_scan_code(0));

-- Location: IOOBUF_X89_Y20_N96
\scan_code[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \scan_code[1]~reg0_q\,
	devoe => ww_devoe,
	o => ww_scan_code(1));

-- Location: IOOBUF_X89_Y21_N56
\scan_code[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \scan_code[2]~reg0_q\,
	devoe => ww_devoe,
	o => ww_scan_code(2));

-- Location: IOOBUF_X89_Y23_N22
\scan_code[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \scan_code[3]~reg0_q\,
	devoe => ww_devoe,
	o => ww_scan_code(3));

-- Location: IOOBUF_X89_Y20_N62
\scan_code[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \scan_code[4]~reg0_q\,
	devoe => ww_devoe,
	o => ww_scan_code(4));

-- Location: IOOBUF_X89_Y23_N5
\scan_code[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \scan_code[5]~reg0_q\,
	devoe => ww_devoe,
	o => ww_scan_code(5));

-- Location: IOOBUF_X89_Y25_N5
\scan_code[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \scan_code[6]~reg0_q\,
	devoe => ww_devoe,
	o => ww_scan_code(6));

-- Location: IOOBUF_X89_Y21_N39
\scan_code[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \scan_code[7]~reg0_q\,
	devoe => ww_devoe,
	o => ww_scan_code(7));

-- Location: IOOBUF_X89_Y23_N56
\ready~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ready~reg0_q\,
	devoe => ww_devoe,
	o => ww_ready);

-- Location: IOIBUF_X89_Y20_N78
\ps2clk~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ps2clk,
	o => \ps2clk~input_o\);

-- Location: IOIBUF_X89_Y25_N21
\clock~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clock,
	o => \clock~input_o\);

-- Location: CLKCTRL_G10
\clock~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \clock~input_o\,
	outclk => \clock~inputCLKENA0_outclk\);

-- Location: MLABCELL_X84_Y22_N54
\clk_debounce|init_state~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|init_state~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	combout => \clk_debounce|init_state~feeder_combout\);

-- Location: FF_X84_Y22_N56
\clk_debounce|init_state\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputCLKENA0_outclk\,
	d => \clk_debounce|init_state~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clk_debounce|init_state~q\);

-- Location: FF_X84_Y22_N31
\clk_debounce|shift[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputCLKENA0_outclk\,
	asdata => \ps2clk~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clk_debounce|shift\(0));

-- Location: MLABCELL_X84_Y22_N3
\clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~0_combout\ = ( \clk_debounce|shift\(0) & ( (\clk_debounce|init_state~q\) # (\ps2clk~input_o\) ) ) # ( !\clk_debounce|shift\(0) & ( (\ps2clk~input_o\ & !\clk_debounce|init_state~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2clk~input_o\,
	datad => \clk_debounce|ALT_INV_init_state~q\,
	dataf => \clk_debounce|ALT_INV_shift\(0),
	combout => \clk_debounce|shift~0_combout\);

-- Location: FF_X84_Y22_N5
\clk_debounce|shift[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputCLKENA0_outclk\,
	d => \clk_debounce|shift~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clk_debounce|shift\(1));

-- Location: MLABCELL_X84_Y22_N36
\clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~1_combout\ = ( \clk_debounce|init_state~q\ & ( \clk_debounce|shift\(1) ) ) # ( !\clk_debounce|init_state~q\ & ( \ps2clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2clk~input_o\,
	datad => \clk_debounce|ALT_INV_shift\(1),
	dataf => \clk_debounce|ALT_INV_init_state~q\,
	combout => \clk_debounce|shift~1_combout\);

-- Location: FF_X84_Y22_N38
\clk_debounce|shift[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputCLKENA0_outclk\,
	d => \clk_debounce|shift~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clk_debounce|shift\(2));

-- Location: MLABCELL_X84_Y22_N39
\clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~2_combout\ = ( \clk_debounce|init_state~q\ & ( \clk_debounce|shift\(2) ) ) # ( !\clk_debounce|init_state~q\ & ( \ps2clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2clk~input_o\,
	datad => \clk_debounce|ALT_INV_shift\(2),
	dataf => \clk_debounce|ALT_INV_init_state~q\,
	combout => \clk_debounce|shift~2_combout\);

-- Location: FF_X84_Y22_N41
\clk_debounce|shift[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputCLKENA0_outclk\,
	d => \clk_debounce|shift~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clk_debounce|shift\(3));

-- Location: MLABCELL_X84_Y22_N15
\clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~3_combout\ = ( \clk_debounce|init_state~q\ & ( \clk_debounce|shift\(3) ) ) # ( !\clk_debounce|init_state~q\ & ( \ps2clk~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2clk~input_o\,
	datac => \clk_debounce|ALT_INV_shift\(3),
	dataf => \clk_debounce|ALT_INV_init_state~q\,
	combout => \clk_debounce|shift~3_combout\);

-- Location: FF_X84_Y22_N17
\clk_debounce|shift[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputCLKENA0_outclk\,
	d => \clk_debounce|shift~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clk_debounce|shift\(4));

-- Location: MLABCELL_X84_Y22_N30
\clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|output_deb~1_combout\ = ( \clk_debounce|shift\(0) & ( \clk_debounce|output_deb~q\ ) ) # ( !\clk_debounce|shift\(0) & ( \clk_debounce|output_deb~q\ & ( (((\clk_debounce|shift\(3)) # (\clk_debounce|shift\(2))) # (\clk_debounce|shift\(4))) # 
-- (\clk_debounce|shift\(1)) ) ) ) # ( \clk_debounce|shift\(0) & ( !\clk_debounce|output_deb~q\ & ( (\clk_debounce|shift\(1) & (\clk_debounce|shift\(4) & (\clk_debounce|shift\(2) & \clk_debounce|shift\(3)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000101111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \clk_debounce|ALT_INV_shift\(1),
	datab => \clk_debounce|ALT_INV_shift\(4),
	datac => \clk_debounce|ALT_INV_shift\(2),
	datad => \clk_debounce|ALT_INV_shift\(3),
	datae => \clk_debounce|ALT_INV_shift\(0),
	dataf => \clk_debounce|ALT_INV_output_deb~q\,
	combout => \clk_debounce|output_deb~1_combout\);

-- Location: MLABCELL_X84_Y22_N12
\clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|output_deb~0_combout\ = ( \clk_debounce|output_deb~1_combout\ & ( (\clk_debounce|init_state~q\) # (\ps2clk~input_o\) ) ) # ( !\clk_debounce|output_deb~1_combout\ & ( (\ps2clk~input_o\ & !\clk_debounce|init_state~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2clk~input_o\,
	datad => \clk_debounce|ALT_INV_init_state~q\,
	dataf => \clk_debounce|ALT_INV_output_deb~1_combout\,
	combout => \clk_debounce|output_deb~0_combout\);

-- Location: FF_X84_Y22_N14
\clk_debounce|output_deb\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputCLKENA0_outclk\,
	d => \clk_debounce|output_deb~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clk_debounce|output_deb~q\);

-- Location: MLABCELL_X84_Y22_N0
\clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|output~combout\ = LCELL(( \clk_debounce|output_deb~q\ & ( (\clk_debounce|init_state~q\) # (\ps2clk~input_o\) ) ) # ( !\clk_debounce|output_deb~q\ & ( (\ps2clk~input_o\ & !\clk_debounce|init_state~q\) ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_ps2clk~input_o\,
	datad => \clk_debounce|ALT_INV_init_state~q\,
	dataf => \clk_debounce|ALT_INV_output_deb~q\,
	combout => \clk_debounce|output~combout\);

-- Location: IOIBUF_X89_Y21_N21
\ps2data~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ps2data,
	o => \ps2data~input_o\);

-- Location: LABCELL_X83_Y22_N24
\receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[4]~0_combout\ = ( \ps2data~input_o\ & ( \receiver:index[4]~q\ & ( (!\receiver:index[1]~q\) # (((!\receiver:index[2]~q\) # (\receiver:index[0]~q\)) # (\receiver:index[3]~q\)) ) ) ) # ( !\ps2data~input_o\ & ( \receiver:index[4]~q\ ) ) # ( 
-- !\ps2data~input_o\ & ( !\receiver:index[4]~q\ & ( (!\receiver:index[1]~q\ & (!\receiver:index[3]~q\ & (!\receiver:index[0]~q\ & !\receiver:index[2]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000011111111111111111111111110111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_receiver:index[3]~q\,
	datac => \ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_ps2data~input_o\,
	dataf => \ALT_INV_receiver:index[4]~q\,
	combout => \receiver:index[4]~0_combout\);

-- Location: IOIBUF_X89_Y21_N4
\reset~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: FF_X84_Y22_N20
\receiver:index[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \receiver:index[4]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \receiver:index[4]~q\);

-- Location: LABCELL_X83_Y22_N6
\receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[2]~0_combout\ = ( \ps2data~input_o\ & ( \receiver:index[3]~q\ & ( !\receiver:index[2]~q\ $ ((((!\receiver:index[4]~q\) # (\receiver:index[0]~q\)) # (\receiver:index[1]~q\))) ) ) ) # ( !\ps2data~input_o\ & ( \receiver:index[3]~q\ & ( 
-- !\receiver:index[2]~q\ $ ((((!\receiver:index[4]~q\) # (\receiver:index[0]~q\)) # (\receiver:index[1]~q\))) ) ) ) # ( \ps2data~input_o\ & ( !\receiver:index[3]~q\ & ( (\receiver:index[2]~q\ & ((!\receiver:index[1]~q\) # ((!\receiver:index[4]~q\) # 
-- (\receiver:index[0]~q\)))) ) ) ) # ( !\ps2data~input_o\ & ( !\receiver:index[3]~q\ & ( ((!\receiver:index[1]~q\ & (!\receiver:index[4]~q\ & !\receiver:index[0]~q\))) # (\receiver:index[2]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000011111111000000001110111100100000110111110010000011011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_receiver:index[4]~q\,
	datac => \ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_ps2data~input_o\,
	dataf => \ALT_INV_receiver:index[3]~q\,
	combout => \receiver:index[2]~0_combout\);

-- Location: FF_X84_Y22_N50
\receiver:index[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \receiver:index[2]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \receiver:index[2]~q\);

-- Location: LABCELL_X83_Y22_N42
\receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[0]~0_combout\ = ( \ps2data~input_o\ & ( \receiver:index[4]~q\ & ( (!\receiver:index[3]~q\ & (\receiver:index[0]~q\ & ((!\receiver:index[1]~q\) # (!\receiver:index[2]~q\)))) # (\receiver:index[3]~q\ & (((!\receiver:index[0]~q\)))) ) ) ) # ( 
-- !\ps2data~input_o\ & ( \receiver:index[4]~q\ & ( (!\receiver:index[3]~q\ & (\receiver:index[0]~q\ & ((!\receiver:index[1]~q\) # (!\receiver:index[2]~q\)))) # (\receiver:index[3]~q\ & (((!\receiver:index[0]~q\)))) ) ) ) # ( \ps2data~input_o\ & ( 
-- !\receiver:index[4]~q\ & ( \receiver:index[0]~q\ ) ) ) # ( !\ps2data~input_o\ & ( !\receiver:index[4]~q\ & ( ((!\receiver:index[1]~q\ & (!\receiver:index[3]~q\ & !\receiver:index[2]~q\))) # (\receiver:index[0]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000111100001111000011110000111100111100001110000011110000111000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_receiver:index[3]~q\,
	datac => \ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_ps2data~input_o\,
	dataf => \ALT_INV_receiver:index[4]~q\,
	combout => \receiver:index[0]~0_combout\);

-- Location: LABCELL_X83_Y22_N18
\receiver:index[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[0]~feeder_combout\ = ( \receiver:index[0]~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_receiver:index[0]~0_combout\,
	combout => \receiver:index[0]~feeder_combout\);

-- Location: FF_X83_Y22_N20
\receiver:index[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	d => \receiver:index[0]~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \receiver:index[0]~q\);

-- Location: LABCELL_X83_Y22_N54
\receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[3]~0_combout\ = ( \ps2data~input_o\ & ( \receiver:index[4]~q\ & ( (\receiver:index[3]~q\ & (((\receiver:index[2]~q\) # (\receiver:index[0]~q\)) # (\receiver:index[1]~q\))) ) ) ) # ( !\ps2data~input_o\ & ( \receiver:index[4]~q\ & ( 
-- (\receiver:index[3]~q\ & (((\receiver:index[2]~q\) # (\receiver:index[0]~q\)) # (\receiver:index[1]~q\))) ) ) ) # ( \ps2data~input_o\ & ( !\receiver:index[4]~q\ & ( \receiver:index[3]~q\ ) ) ) # ( !\ps2data~input_o\ & ( !\receiver:index[4]~q\ & ( 
-- ((!\receiver:index[1]~q\ & (!\receiver:index[0]~q\ & !\receiver:index[2]~q\))) # (\receiver:index[3]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100110011001100110011001100010011001100110001001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_receiver:index[3]~q\,
	datac => \ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_ps2data~input_o\,
	dataf => \ALT_INV_receiver:index[4]~q\,
	combout => \receiver:index[3]~0_combout\);

-- Location: FF_X83_Y22_N17
\receiver:index[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \receiver:index[3]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \receiver:index[3]~q\);

-- Location: LABCELL_X83_Y22_N48
\receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[1]~0_combout\ = ( \ps2data~input_o\ & ( \receiver:index[4]~q\ & ( (!\receiver:index[1]~q\ & (\receiver:index[3]~q\ & (!\receiver:index[0]~q\))) # (\receiver:index[1]~q\ & (((!\receiver:index[3]~q\ & !\receiver:index[2]~q\)) # 
-- (\receiver:index[0]~q\))) ) ) ) # ( !\ps2data~input_o\ & ( \receiver:index[4]~q\ & ( !\receiver:index[1]~q\ $ (((!\receiver:index[3]~q\) # (\receiver:index[0]~q\))) ) ) ) # ( \ps2data~input_o\ & ( !\receiver:index[4]~q\ & ( \receiver:index[1]~q\ ) ) ) # ( 
-- !\ps2data~input_o\ & ( !\receiver:index[4]~q\ & ( ((!\receiver:index[3]~q\ & (!\receiver:index[0]~q\ & !\receiver:index[2]~q\))) # (\receiver:index[1]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101010101010101100101011001010110010100100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_receiver:index[3]~q\,
	datac => \ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_ps2data~input_o\,
	dataf => \ALT_INV_receiver:index[4]~q\,
	combout => \receiver:index[1]~0_combout\);

-- Location: FF_X84_Y22_N53
\receiver:index[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \receiver:index[1]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \receiver:index[1]~q\);

-- Location: LABCELL_X83_Y22_N3
\rxbuf[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[0]~0_combout\ = ( \receiver:index[4]~q\ & ( (\receiver:index[0]~q\ & (\receiver:index[3]~q\ & \receiver:index[2]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[0]~q\,
	datac => \ALT_INV_receiver:index[3]~q\,
	datad => \ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_receiver:index[4]~q\,
	combout => \rxbuf[0]~0_combout\);

-- Location: MLABCELL_X82_Y22_N0
\rxbuf[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[0]~1_combout\ = ( rxbuf(0) & ( \ps2data~input_o\ ) ) # ( !rxbuf(0) & ( \ps2data~input_o\ & ( (\receiver:index[1]~q\ & \rxbuf[0]~0_combout\) ) ) ) # ( rxbuf(0) & ( !\ps2data~input_o\ & ( (!\receiver:index[1]~q\) # (!\rxbuf[0]~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111001111110000000011000000111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_receiver:index[1]~q\,
	datac => \ALT_INV_rxbuf[0]~0_combout\,
	datae => ALT_INV_rxbuf(0),
	dataf => \ALT_INV_ps2data~input_o\,
	combout => \rxbuf[0]~1_combout\);

-- Location: FF_X83_Y22_N29
\rxbuf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[0]~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(0));

-- Location: LABCELL_X85_Y22_N0
\scan_code[0]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \scan_code[0]~reg0feeder_combout\ = ( rxbuf(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_rxbuf(0),
	combout => \scan_code[0]~reg0feeder_combout\);

-- Location: LABCELL_X85_Y22_N15
\scan_code[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \scan_code[0]~0_combout\ = ( \receiver:index[1]~q\ & ( \ps2data~input_o\ & ( (!\receiver:index[3]~q\ & (\receiver:index[4]~q\ & (\receiver:index[2]~q\ & !\receiver:index[0]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[3]~q\,
	datab => \ALT_INV_receiver:index[4]~q\,
	datac => \ALT_INV_receiver:index[2]~q\,
	datad => \ALT_INV_receiver:index[0]~q\,
	datae => \ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_ps2data~input_o\,
	combout => \scan_code[0]~0_combout\);

-- Location: FF_X85_Y22_N1
\scan_code[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	d => \scan_code[0]~reg0feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[0]~reg0_q\);

-- Location: LABCELL_X85_Y22_N57
\rxbuf[0]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[0]~2_combout\ = ( \receiver:index[3]~q\ & ( (\receiver:index[4]~q\ & \receiver:index[2]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000110000001100000000000000000000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_receiver:index[4]~q\,
	datac => \ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_receiver:index[3]~q\,
	combout => \rxbuf[0]~2_combout\);

-- Location: LABCELL_X85_Y22_N42
\rxbuf[1]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[1]~3_combout\ = ( \rxbuf[0]~2_combout\ & ( (!\receiver:index[1]~q\ & (((rxbuf(1))))) # (\receiver:index[1]~q\ & ((!\receiver:index[0]~q\ & (\ps2data~input_o\)) # (\receiver:index[0]~q\ & ((rxbuf(1)))))) ) ) # ( !\rxbuf[0]~2_combout\ & ( rxbuf(1) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100011011000011110001101100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_ps2data~input_o\,
	datac => ALT_INV_rxbuf(1),
	datad => \ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_rxbuf[0]~2_combout\,
	combout => \rxbuf[1]~3_combout\);

-- Location: FF_X85_Y22_N50
\rxbuf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[1]~3_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(1));

-- Location: FF_X84_Y22_N46
\scan_code[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => rxbuf(1),
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[1]~reg0_q\);

-- Location: LABCELL_X83_Y22_N33
\rxbuf[2]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[2]~4_combout\ = ( \receiver:index[1]~q\ & ( rxbuf(2) ) ) # ( !\receiver:index[1]~q\ & ( (!\rxbuf[0]~0_combout\ & (rxbuf(2))) # (\rxbuf[0]~0_combout\ & ((\ps2data~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101001011111000010100101111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_rxbuf[0]~0_combout\,
	datac => ALT_INV_rxbuf(2),
	datad => \ALT_INV_ps2data~input_o\,
	dataf => \ALT_INV_receiver:index[1]~q\,
	combout => \rxbuf[2]~4_combout\);

-- Location: FF_X83_Y22_N11
\rxbuf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[2]~4_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(2));

-- Location: FF_X84_Y22_N28
\scan_code[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => rxbuf(2),
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[2]~reg0_q\);

-- Location: LABCELL_X85_Y22_N45
\rxbuf[3]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[3]~5_combout\ = ( rxbuf(3) & ( (((!\rxbuf[0]~2_combout\) # (\receiver:index[0]~q\)) # (\ps2data~input_o\)) # (\receiver:index[1]~q\) ) ) # ( !rxbuf(3) & ( (!\receiver:index[1]~q\ & (\ps2data~input_o\ & (\rxbuf[0]~2_combout\ & 
-- !\receiver:index[0]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000000000000100000000011110111111111111111011111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_ps2data~input_o\,
	datac => \ALT_INV_rxbuf[0]~2_combout\,
	datad => \ALT_INV_receiver:index[0]~q\,
	dataf => ALT_INV_rxbuf(3),
	combout => \rxbuf[3]~5_combout\);

-- Location: FF_X84_Y22_N23
\rxbuf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[3]~5_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(3));

-- Location: FF_X84_Y22_N7
\scan_code[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => rxbuf(3),
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[3]~reg0_q\);

-- Location: MLABCELL_X84_Y22_N18
\rxbuf[4]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[4]~6_combout\ = ( \receiver:index[4]~q\ & ( (\receiver:index[3]~q\ & (\receiver:index[0]~q\ & !\receiver:index[2]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000100000001000000000000000000000001000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[3]~q\,
	datab => \ALT_INV_receiver:index[0]~q\,
	datac => \ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_receiver:index[4]~q\,
	combout => \rxbuf[4]~6_combout\);

-- Location: LABCELL_X83_Y22_N0
\rxbuf[4]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[4]~7_combout\ = ( \rxbuf[4]~6_combout\ & ( (!\receiver:index[1]~q\ & (rxbuf(4))) # (\receiver:index[1]~q\ & ((\ps2data~input_o\))) ) ) # ( !\rxbuf[4]~6_combout\ & ( rxbuf(4) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110000001111110011000000111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_rxbuf(4),
	datac => \ALT_INV_receiver:index[1]~q\,
	datad => \ALT_INV_ps2data~input_o\,
	dataf => \ALT_INV_rxbuf[4]~6_combout\,
	combout => \rxbuf[4]~7_combout\);

-- Location: FF_X83_Y22_N14
\rxbuf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[4]~7_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(4));

-- Location: MLABCELL_X84_Y22_N24
\scan_code[4]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \scan_code[4]~reg0feeder_combout\ = ( rxbuf(4) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_rxbuf(4),
	combout => \scan_code[4]~reg0feeder_combout\);

-- Location: FF_X84_Y22_N25
\scan_code[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	d => \scan_code[4]~reg0feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[4]~reg0_q\);

-- Location: MLABCELL_X84_Y22_N51
\rxbuf[5]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[5]~8_combout\ = ( !\receiver:index[2]~q\ & ( (\receiver:index[4]~q\ & \receiver:index[3]~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[4]~q\,
	datab => \ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_receiver:index[2]~q\,
	combout => \rxbuf[5]~8_combout\);

-- Location: LABCELL_X85_Y22_N9
\rxbuf[5]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[5]~9_combout\ = ( \receiver:index[1]~q\ & ( \ps2data~input_o\ & ( ((\rxbuf[5]~8_combout\ & !\receiver:index[0]~q\)) # (rxbuf(5)) ) ) ) # ( !\receiver:index[1]~q\ & ( \ps2data~input_o\ & ( rxbuf(5) ) ) ) # ( \receiver:index[1]~q\ & ( 
-- !\ps2data~input_o\ & ( (rxbuf(5) & ((!\rxbuf[5]~8_combout\) # (\receiver:index[0]~q\))) ) ) ) # ( !\receiver:index[1]~q\ & ( !\ps2data~input_o\ & ( rxbuf(5) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001010111100000000111111110101000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_rxbuf[5]~8_combout\,
	datac => \ALT_INV_receiver:index[0]~q\,
	datad => ALT_INV_rxbuf(5),
	datae => \ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_ps2data~input_o\,
	combout => \rxbuf[5]~9_combout\);

-- Location: FF_X85_Y22_N56
\rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[5]~9_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(5));

-- Location: FF_X84_Y22_N10
\scan_code[5]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => rxbuf(5),
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[5]~reg0_q\);

-- Location: LABCELL_X85_Y22_N51
\rxbuf[6]~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[6]~10_combout\ = ( \receiver:index[1]~q\ & ( \ps2data~input_o\ & ( rxbuf(6) ) ) ) # ( !\receiver:index[1]~q\ & ( \ps2data~input_o\ & ( (\rxbuf[4]~6_combout\) # (rxbuf(6)) ) ) ) # ( \receiver:index[1]~q\ & ( !\ps2data~input_o\ & ( rxbuf(6) ) ) ) # ( 
-- !\receiver:index[1]~q\ & ( !\ps2data~input_o\ & ( (rxbuf(6) & !\rxbuf[4]~6_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000001100110011001100111111001111110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_rxbuf(6),
	datac => \ALT_INV_rxbuf[4]~6_combout\,
	datae => \ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_ps2data~input_o\,
	combout => \rxbuf[6]~10_combout\);

-- Location: LABCELL_X85_Y22_N30
\rxbuf[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[6]~feeder_combout\ = ( \rxbuf[6]~10_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_rxbuf[6]~10_combout\,
	combout => \rxbuf[6]~feeder_combout\);

-- Location: FF_X85_Y22_N32
\rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	d => \rxbuf[6]~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(6));

-- Location: LABCELL_X85_Y22_N39
\scan_code[6]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \scan_code[6]~reg0feeder_combout\ = ( rxbuf(6) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_rxbuf(6),
	combout => \scan_code[6]~reg0feeder_combout\);

-- Location: FF_X85_Y22_N40
\scan_code[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	d => \scan_code[6]~reg0feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[6]~reg0_q\);

-- Location: LABCELL_X85_Y22_N21
\rxbuf[7]~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[7]~11_combout\ = ( \receiver:index[0]~q\ & ( \ps2data~input_o\ & ( rxbuf(7) ) ) ) # ( !\receiver:index[0]~q\ & ( \ps2data~input_o\ & ( ((\rxbuf[5]~8_combout\ & !\receiver:index[1]~q\)) # (rxbuf(7)) ) ) ) # ( \receiver:index[0]~q\ & ( 
-- !\ps2data~input_o\ & ( rxbuf(7) ) ) ) # ( !\receiver:index[0]~q\ & ( !\ps2data~input_o\ & ( (rxbuf(7) & ((!\rxbuf[5]~8_combout\) # (\receiver:index[1]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001111000011110000111101011111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_rxbuf[5]~8_combout\,
	datac => ALT_INV_rxbuf(7),
	datad => \ALT_INV_receiver:index[1]~q\,
	datae => \ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_ps2data~input_o\,
	combout => \rxbuf[7]~11_combout\);

-- Location: FF_X85_Y22_N8
\rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[7]~11_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(7));

-- Location: FF_X84_Y22_N43
\scan_code[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => rxbuf(7),
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[7]~reg0_q\);

-- Location: MLABCELL_X84_Y22_N48
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( \receiver:index[1]~q\ & ( (\receiver:index[4]~q\ & (!\receiver:index[3]~q\ & \receiver:index[2]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000010001000000000001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[4]~q\,
	datab => \ALT_INV_receiver:index[3]~q\,
	datad => \ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_receiver:index[1]~q\,
	combout => \Equal1~0_combout\);

-- Location: LABCELL_X83_Y22_N15
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( !\receiver:index[3]~q\ & ( !\receiver:index[4]~q\ & ( (!\receiver:index[0]~q\ & (!\receiver:index[2]~q\ & !\receiver:index[1]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[0]~q\,
	datac => \ALT_INV_receiver:index[2]~q\,
	datad => \ALT_INV_receiver:index[1]~q\,
	datae => \ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_receiver:index[4]~q\,
	combout => \Equal0~0_combout\);

-- Location: LABCELL_X83_Y22_N36
\done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \done~0_combout\ = ( \ps2data~input_o\ & ( !\Equal0~0_combout\ & ( ((!\receiver:index[0]~q\ & \Equal1~0_combout\)) # (\done~q\) ) ) ) # ( !\ps2data~input_o\ & ( !\Equal0~0_combout\ & ( \done~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001110110011101100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[0]~q\,
	datab => \ALT_INV_done~q\,
	datac => \ALT_INV_Equal1~0_combout\,
	datae => \ALT_INV_ps2data~input_o\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \done~0_combout\);

-- Location: FF_X83_Y22_N41
done : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \done~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \done~q\);

-- Location: LABCELL_X83_Y22_N30
\ready~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ready~reg0feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	combout => \ready~reg0feeder_combout\);

-- Location: IOIBUF_X89_Y20_N44
\ack~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ack,
	o => \ack~input_o\);

-- Location: FF_X83_Y22_N31
\ready~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \done~q\,
	d => \ready~reg0feeder_combout\,
	clrn => \ALT_INV_ack~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ready~reg0_q\);

-- Location: MLABCELL_X28_Y62_N0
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


