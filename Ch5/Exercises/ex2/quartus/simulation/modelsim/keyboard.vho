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

-- DATE "08/04/2022 01:31:46"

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

ENTITY 	keyboard IS
    PORT (
	clock : IN std_logic;
	reset : IN std_logic;
	scan_code : OUT std_logic_vector(7 DOWNTO 0);
	ready : OUT std_logic;
	ack : IN std_logic;
	ps2clk : IN std_logic;
	ps2data : IN std_logic
	);
END keyboard;

-- Design Ports Information
-- scan_code[0]	=>  Location: PIN_AG30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[1]	=>  Location: PIN_V23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[2]	=>  Location: PIN_AG28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[3]	=>  Location: PIN_W24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[4]	=>  Location: PIN_AF29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[5]	=>  Location: PIN_AA24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[6]	=>  Location: PIN_AF28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[7]	=>  Location: PIN_AE28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ready	=>  Location: PIN_AF30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_Y24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2data	=>  Location: PIN_AE27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ack	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2clk	=>  Location: PIN_Y23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clock	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF keyboard IS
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
SIGNAL \clock~input_o\ : std_logic;
SIGNAL \clock~inputCLKENA0_outclk\ : std_logic;
SIGNAL \clk_debounce|init_state~feeder_combout\ : std_logic;
SIGNAL \clk_debounce|init_state~q\ : std_logic;
SIGNAL \ps2clk~input_o\ : std_logic;
SIGNAL \clk_debounce|shift[0]~feeder_combout\ : std_logic;
SIGNAL \clk_debounce|shift~0_combout\ : std_logic;
SIGNAL \clk_debounce|shift~1_combout\ : std_logic;
SIGNAL \clk_debounce|shift~2_combout\ : std_logic;
SIGNAL \clk_debounce|shift~3_combout\ : std_logic;
SIGNAL \clk_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \clk_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \clk_debounce|output_deb~q\ : std_logic;
SIGNAL \clk_debounce|output~combout\ : std_logic;
SIGNAL \ps2data~input_o\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \receiver:index[0]~0_combout\ : std_logic;
SIGNAL \receiver:index[0]~q\ : std_logic;
SIGNAL \receiver:index[3]~0_combout\ : std_logic;
SIGNAL \receiver:index[3]~q\ : std_logic;
SIGNAL \receiver:index[1]~0_combout\ : std_logic;
SIGNAL \receiver:index[1]~q\ : std_logic;
SIGNAL \receiver:index[2]~0_combout\ : std_logic;
SIGNAL \receiver:index[2]~q\ : std_logic;
SIGNAL \receiver:index[4]~0_combout\ : std_logic;
SIGNAL \receiver:index[4]~q\ : std_logic;
SIGNAL \rxbuf[7]~0_combout\ : std_logic;
SIGNAL \scan_code[0]~0_combout\ : std_logic;
SIGNAL \scan_code[0]~reg0_q\ : std_logic;
SIGNAL \scan_code[1]~reg0_q\ : std_logic;
SIGNAL \scan_code[2]~reg0feeder_combout\ : std_logic;
SIGNAL \scan_code[2]~reg0_q\ : std_logic;
SIGNAL \scan_code[3]~reg0_q\ : std_logic;
SIGNAL \scan_code[4]~reg0_q\ : std_logic;
SIGNAL \rxbuf[5]~feeder_combout\ : std_logic;
SIGNAL \scan_code[5]~reg0_q\ : std_logic;
SIGNAL \scan_code[6]~reg0feeder_combout\ : std_logic;
SIGNAL \scan_code[6]~reg0_q\ : std_logic;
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
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ALT_INV_done~q\ : std_logic;
SIGNAL ALT_INV_rxbuf : std_logic_vector(6 DOWNTO 2);
SIGNAL \ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[4]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[0]~q\ : std_logic;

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
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\clk_debounce|ALT_INV_init_state~q\ <= NOT \clk_debounce|init_state~q\;
\clk_debounce|ALT_INV_output_deb~q\ <= NOT \clk_debounce|output_deb~q\;
\ALT_INV_done~q\ <= NOT \done~q\;
ALT_INV_rxbuf(6) <= NOT rxbuf(6);
ALT_INV_rxbuf(4) <= NOT rxbuf(4);
ALT_INV_rxbuf(2) <= NOT rxbuf(2);
\ALT_INV_receiver:index[1]~q\ <= NOT \receiver:index[1]~q\;
\ALT_INV_receiver:index[2]~q\ <= NOT \receiver:index[2]~q\;
\ALT_INV_receiver:index[3]~q\ <= NOT \receiver:index[3]~q\;
\ALT_INV_receiver:index[4]~q\ <= NOT \receiver:index[4]~q\;
\ALT_INV_receiver:index[0]~q\ <= NOT \receiver:index[0]~q\;

-- Location: IOOBUF_X89_Y16_N56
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

-- Location: IOOBUF_X89_Y15_N5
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

-- Location: IOOBUF_X89_Y13_N39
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

-- Location: IOOBUF_X89_Y15_N22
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

-- Location: IOOBUF_X89_Y15_N39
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

-- Location: IOOBUF_X89_Y11_N45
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

-- Location: IOOBUF_X89_Y13_N56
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

-- Location: IOOBUF_X89_Y11_N96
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

-- Location: IOOBUF_X89_Y15_N56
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

-- Location: LABCELL_X88_Y11_N36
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

-- Location: FF_X88_Y11_N38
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

-- Location: IOIBUF_X89_Y13_N4
\ps2clk~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ps2clk,
	o => \ps2clk~input_o\);

-- Location: LABCELL_X88_Y11_N24
\clk_debounce|shift[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift[0]~feeder_combout\ = ( \ps2clk~input_o\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_ps2clk~input_o\,
	combout => \clk_debounce|shift[0]~feeder_combout\);

-- Location: FF_X88_Y11_N26
\clk_debounce|shift[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock~inputCLKENA0_outclk\,
	d => \clk_debounce|shift[0]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \clk_debounce|shift\(0));

-- Location: LABCELL_X88_Y11_N42
\clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~0_combout\ = ( \clk_debounce|init_state~q\ & ( \ps2clk~input_o\ & ( \clk_debounce|shift\(0) ) ) ) # ( !\clk_debounce|init_state~q\ & ( \ps2clk~input_o\ ) ) # ( \clk_debounce|init_state~q\ & ( !\ps2clk~input_o\ & ( 
-- \clk_debounce|shift\(0) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111111111111111110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \clk_debounce|ALT_INV_shift\(0),
	datae => \clk_debounce|ALT_INV_init_state~q\,
	dataf => \ALT_INV_ps2clk~input_o\,
	combout => \clk_debounce|shift~0_combout\);

-- Location: FF_X88_Y11_N44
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

-- Location: LABCELL_X88_Y11_N15
\clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~1_combout\ = ( \clk_debounce|init_state~q\ & ( \ps2clk~input_o\ & ( \clk_debounce|shift\(1) ) ) ) # ( !\clk_debounce|init_state~q\ & ( \ps2clk~input_o\ ) ) # ( \clk_debounce|init_state~q\ & ( !\ps2clk~input_o\ & ( 
-- \clk_debounce|shift\(1) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111111111111111110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \clk_debounce|ALT_INV_shift\(1),
	datae => \clk_debounce|ALT_INV_init_state~q\,
	dataf => \ALT_INV_ps2clk~input_o\,
	combout => \clk_debounce|shift~1_combout\);

-- Location: FF_X88_Y11_N17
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

-- Location: LABCELL_X88_Y11_N0
\clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~2_combout\ = ( \clk_debounce|init_state~q\ & ( \ps2clk~input_o\ & ( \clk_debounce|shift\(2) ) ) ) # ( !\clk_debounce|init_state~q\ & ( \ps2clk~input_o\ ) ) # ( \clk_debounce|init_state~q\ & ( !\ps2clk~input_o\ & ( 
-- \clk_debounce|shift\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111111111111111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \clk_debounce|ALT_INV_shift\(2),
	datae => \clk_debounce|ALT_INV_init_state~q\,
	dataf => \ALT_INV_ps2clk~input_o\,
	combout => \clk_debounce|shift~2_combout\);

-- Location: FF_X88_Y11_N2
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

-- Location: LABCELL_X88_Y11_N21
\clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~3_combout\ = ( \clk_debounce|init_state~q\ & ( \ps2clk~input_o\ & ( \clk_debounce|shift\(3) ) ) ) # ( !\clk_debounce|init_state~q\ & ( \ps2clk~input_o\ ) ) # ( \clk_debounce|init_state~q\ & ( !\ps2clk~input_o\ & ( 
-- \clk_debounce|shift\(3) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111111111111111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \clk_debounce|ALT_INV_shift\(3),
	datae => \clk_debounce|ALT_INV_init_state~q\,
	dataf => \ALT_INV_ps2clk~input_o\,
	combout => \clk_debounce|shift~3_combout\);

-- Location: FF_X88_Y11_N22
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

-- Location: LABCELL_X88_Y11_N9
\clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|output_deb~1_combout\ = ( \clk_debounce|shift\(3) & ( \clk_debounce|shift\(2) & ( ((\clk_debounce|shift\(4) & (\clk_debounce|shift\(1) & \clk_debounce|shift\(0)))) # (\clk_debounce|output_deb~q\) ) ) ) # ( !\clk_debounce|shift\(3) & ( 
-- \clk_debounce|shift\(2) & ( \clk_debounce|output_deb~q\ ) ) ) # ( \clk_debounce|shift\(3) & ( !\clk_debounce|shift\(2) & ( \clk_debounce|output_deb~q\ ) ) ) # ( !\clk_debounce|shift\(3) & ( !\clk_debounce|shift\(2) & ( (\clk_debounce|output_deb~q\ & 
-- (((\clk_debounce|shift\(0)) # (\clk_debounce|shift\(1))) # (\clk_debounce|shift\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001010101010101010101010101010101010101010101010101010101010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \clk_debounce|ALT_INV_output_deb~q\,
	datab => \clk_debounce|ALT_INV_shift\(4),
	datac => \clk_debounce|ALT_INV_shift\(1),
	datad => \clk_debounce|ALT_INV_shift\(0),
	datae => \clk_debounce|ALT_INV_shift\(3),
	dataf => \clk_debounce|ALT_INV_shift\(2),
	combout => \clk_debounce|output_deb~1_combout\);

-- Location: LABCELL_X88_Y11_N54
\clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|output_deb~0_combout\ = ( \clk_debounce|init_state~q\ & ( \clk_debounce|output_deb~1_combout\ ) ) # ( !\clk_debounce|init_state~q\ & ( \clk_debounce|output_deb~1_combout\ & ( \ps2clk~input_o\ ) ) ) # ( !\clk_debounce|init_state~q\ & ( 
-- !\clk_debounce|output_deb~1_combout\ & ( \ps2clk~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101000000000000000001010101010101011111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2clk~input_o\,
	datae => \clk_debounce|ALT_INV_init_state~q\,
	dataf => \clk_debounce|ALT_INV_output_deb~1_combout\,
	combout => \clk_debounce|output_deb~0_combout\);

-- Location: FF_X88_Y11_N56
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

-- Location: MLABCELL_X87_Y13_N39
\clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|output~combout\ = LCELL(( \ps2clk~input_o\ & ( (!\clk_debounce|init_state~q\) # (\clk_debounce|output_deb~q\) ) ) # ( !\ps2clk~input_o\ & ( (\clk_debounce|init_state~q\ & \clk_debounce|output_deb~q\) ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001111001111110011111100111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \clk_debounce|ALT_INV_init_state~q\,
	datac => \clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ALT_INV_ps2clk~input_o\,
	combout => \clk_debounce|output~combout\);

-- Location: IOIBUF_X89_Y11_N78
\ps2data~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ps2data,
	o => \ps2data~input_o\);

-- Location: IOIBUF_X89_Y13_N21
\reset~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: MLABCELL_X87_Y13_N30
\receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[0]~0_combout\ = ( \receiver:index[3]~q\ & ( \receiver:index[4]~q\ & ( !\receiver:index[0]~q\ ) ) ) # ( !\receiver:index[3]~q\ & ( \receiver:index[4]~q\ & ( (\receiver:index[0]~q\ & ((!\receiver:index[1]~q\) # (!\receiver:index[2]~q\))) ) ) 
-- ) # ( \receiver:index[3]~q\ & ( !\receiver:index[4]~q\ & ( \receiver:index[0]~q\ ) ) ) # ( !\receiver:index[3]~q\ & ( !\receiver:index[4]~q\ & ( ((!\receiver:index[1]~q\ & (!\ps2data~input_o\ & !\receiver:index[2]~q\))) # (\receiver:index[0]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000011111111000000001111111100000000111110101111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_ps2data~input_o\,
	datac => \ALT_INV_receiver:index[2]~q\,
	datad => \ALT_INV_receiver:index[0]~q\,
	datae => \ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_receiver:index[4]~q\,
	combout => \receiver:index[0]~0_combout\);

-- Location: FF_X87_Y13_N29
\receiver:index[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \receiver:index[0]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \receiver:index[0]~q\);

-- Location: MLABCELL_X87_Y13_N24
\receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[3]~0_combout\ = ( \receiver:index[2]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[3]~q\ ) ) ) # ( !\receiver:index[2]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[3]~q\ ) ) ) # ( \receiver:index[2]~q\ & ( !\receiver:index[0]~q\ & ( 
-- \receiver:index[3]~q\ ) ) ) # ( !\receiver:index[2]~q\ & ( !\receiver:index[0]~q\ & ( (!\receiver:index[1]~q\ & (!\receiver:index[4]~q\ & ((!\ps2data~input_o\) # (\receiver:index[3]~q\)))) # (\receiver:index[1]~q\ & (\receiver:index[3]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011000100110001001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_receiver:index[3]~q\,
	datac => \ALT_INV_receiver:index[4]~q\,
	datad => \ALT_INV_ps2data~input_o\,
	datae => \ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_receiver:index[0]~q\,
	combout => \receiver:index[3]~0_combout\);

-- Location: FF_X87_Y13_N59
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

-- Location: MLABCELL_X87_Y13_N57
\receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[1]~0_combout\ = ( \receiver:index[3]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[1]~q\ ) ) ) # ( !\receiver:index[3]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[1]~q\ ) ) ) # ( \receiver:index[3]~q\ & ( !\receiver:index[0]~q\ & ( 
-- !\receiver:index[1]~q\ $ (!\receiver:index[4]~q\) ) ) ) # ( !\receiver:index[3]~q\ & ( !\receiver:index[0]~q\ & ( (!\receiver:index[2]~q\ & (((!\ps2data~input_o\ & !\receiver:index[4]~q\)) # (\receiver:index[1]~q\))) # (\receiver:index[2]~q\ & 
-- (\receiver:index[1]~q\ & ((!\ps2data~input_o\) # (!\receiver:index[4]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100110010001100111100110000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[2]~q\,
	datab => \ALT_INV_receiver:index[1]~q\,
	datac => \ALT_INV_ps2data~input_o\,
	datad => \ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_receiver:index[0]~q\,
	combout => \receiver:index[1]~0_combout\);

-- Location: FF_X87_Y13_N56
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

-- Location: MLABCELL_X87_Y13_N21
\receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[2]~0_combout\ = ( \receiver:index[3]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[2]~q\ ) ) ) # ( !\receiver:index[3]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[2]~q\ ) ) ) # ( \receiver:index[3]~q\ & ( !\receiver:index[0]~q\ & ( 
-- !\receiver:index[2]~q\ $ (((!\receiver:index[4]~q\) # (\receiver:index[1]~q\))) ) ) ) # ( !\receiver:index[3]~q\ & ( !\receiver:index[0]~q\ & ( (!\receiver:index[1]~q\ & (((!\ps2data~input_o\ & !\receiver:index[4]~q\)) # (\receiver:index[2]~q\))) # 
-- (\receiver:index[1]~q\ & (\receiver:index[2]~q\ & ((!\ps2data~input_o\) # (!\receiver:index[4]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100110010001100111001100100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_receiver:index[2]~q\,
	datac => \ALT_INV_ps2data~input_o\,
	datad => \ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_receiver:index[0]~q\,
	combout => \receiver:index[2]~0_combout\);

-- Location: FF_X87_Y13_N26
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

-- Location: MLABCELL_X87_Y13_N48
\receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[4]~0_combout\ = ( \receiver:index[3]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[4]~q\ ) ) ) # ( !\receiver:index[3]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[4]~q\ ) ) ) # ( \receiver:index[3]~q\ & ( !\receiver:index[0]~q\ & ( 
-- \receiver:index[4]~q\ ) ) ) # ( !\receiver:index[3]~q\ & ( !\receiver:index[0]~q\ & ( (!\receiver:index[2]~q\ & (((!\ps2data~input_o\ & !\receiver:index[1]~q\)) # (\receiver:index[4]~q\))) # (\receiver:index[2]~q\ & (\receiver:index[4]~q\ & 
-- ((!\ps2data~input_o\) # (!\receiver:index[1]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000011111110000000001111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[2]~q\,
	datab => \ALT_INV_ps2data~input_o\,
	datac => \ALT_INV_receiver:index[1]~q\,
	datad => \ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_receiver:index[3]~q\,
	dataf => \ALT_INV_receiver:index[0]~q\,
	combout => \receiver:index[4]~0_combout\);

-- Location: FF_X87_Y13_N20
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

-- Location: MLABCELL_X87_Y13_N36
\rxbuf[7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[7]~0_combout\ = ( \receiver:index[3]~q\ & ( \receiver:index[4]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_receiver:index[3]~q\,
	combout => \rxbuf[7]~0_combout\);

-- Location: FF_X87_Y13_N35
\rxbuf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \ps2data~input_o\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(0));

-- Location: MLABCELL_X87_Y13_N45
\scan_code[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \scan_code[0]~0_combout\ = ( !\receiver:index[0]~q\ & ( \receiver:index[4]~q\ & ( (\receiver:index[2]~q\ & (\ps2data~input_o\ & (!\receiver:index[3]~q\ & \receiver:index[1]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000100000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[2]~q\,
	datab => \ALT_INV_ps2data~input_o\,
	datac => \ALT_INV_receiver:index[3]~q\,
	datad => \ALT_INV_receiver:index[1]~q\,
	datae => \ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_receiver:index[4]~q\,
	combout => \scan_code[0]~0_combout\);

-- Location: FF_X88_Y13_N13
\scan_code[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => rxbuf(0),
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[0]~reg0_q\);

-- Location: FF_X87_Y13_N41
\rxbuf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => rxbuf(0),
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(1));

-- Location: FF_X87_Y13_N10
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

-- Location: FF_X87_Y13_N14
\rxbuf[2]\ : dffeas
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
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(2));

-- Location: LABCELL_X88_Y13_N45
\scan_code[2]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \scan_code[2]~reg0feeder_combout\ = rxbuf(2)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_rxbuf(2),
	combout => \scan_code[2]~reg0feeder_combout\);

-- Location: FF_X88_Y13_N46
\scan_code[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	d => \scan_code[2]~reg0feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[2]~reg0_q\);

-- Location: FF_X87_Y13_N4
\rxbuf[3]\ : dffeas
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
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(3));

-- Location: FF_X87_Y13_N46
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

-- Location: FF_X87_Y13_N38
\rxbuf[4]\ : dffeas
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
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(4));

-- Location: FF_X87_Y13_N7
\scan_code[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => rxbuf(4),
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[4]~reg0_q\);

-- Location: MLABCELL_X87_Y13_N15
\rxbuf[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[5]~feeder_combout\ = rxbuf(4)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_rxbuf(4),
	combout => \rxbuf[5]~feeder_combout\);

-- Location: FF_X87_Y13_N16
\rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	d => \rxbuf[5]~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(5));

-- Location: FF_X88_Y13_N49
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

-- Location: FF_X87_Y13_N32
\rxbuf[6]\ : dffeas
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
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(6));

-- Location: LABCELL_X88_Y13_N9
\scan_code[6]~reg0feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \scan_code[6]~reg0feeder_combout\ = rxbuf(6)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_rxbuf(6),
	combout => \scan_code[6]~reg0feeder_combout\);

-- Location: FF_X88_Y13_N10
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

-- Location: FF_X87_Y13_N17
\rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => rxbuf(6),
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(7));

-- Location: FF_X87_Y13_N43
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

-- Location: MLABCELL_X87_Y13_N0
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( \receiver:index[1]~q\ & ( \receiver:index[4]~q\ & ( (\receiver:index[2]~q\ & !\receiver:index[3]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_receiver:index[2]~q\,
	datad => \ALT_INV_receiver:index[3]~q\,
	datae => \ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_receiver:index[4]~q\,
	combout => \Equal1~0_combout\);

-- Location: MLABCELL_X87_Y13_N9
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( !\receiver:index[0]~q\ & ( !\receiver:index[4]~q\ & ( (!\receiver:index[1]~q\ & (!\receiver:index[3]~q\ & !\receiver:index[2]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datac => \ALT_INV_receiver:index[3]~q\,
	datad => \ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_receiver:index[4]~q\,
	combout => \Equal0~0_combout\);

-- Location: MLABCELL_X87_Y13_N12
\done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \done~0_combout\ = ( !\Equal0~0_combout\ & ( ((\ps2data~input_o\ & (!\receiver:index[0]~q\ & \Equal1~0_combout\))) # (\done~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101110101010101010111010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_done~q\,
	datab => \ALT_INV_ps2data~input_o\,
	datac => \ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_Equal1~0_combout\,
	dataf => \ALT_INV_Equal0~0_combout\,
	combout => \done~0_combout\);

-- Location: FF_X87_Y13_N53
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

-- Location: LABCELL_X85_Y13_N0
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

-- Location: IOIBUF_X89_Y11_N61
\ack~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ack,
	o => \ack~input_o\);

-- Location: FF_X85_Y13_N1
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

-- Location: MLABCELL_X28_Y37_N3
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


