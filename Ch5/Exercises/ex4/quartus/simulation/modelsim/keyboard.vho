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

-- DATE "08/08/2022 22:43:29"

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
	scan_code : BUFFER std_logic_vector(7 DOWNTO 0);
	ready : BUFFER std_logic;
	ack : IN std_logic;
	ps2clk : IN std_logic;
	ps2data : IN std_logic;
	LEDR : BUFFER std_logic_vector(9 DOWNTO 0)
	);
END keyboard;

-- Design Ports Information
-- scan_code[0]	=>  Location: PIN_AE26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[1]	=>  Location: PIN_AF28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[2]	=>  Location: PIN_Y23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[3]	=>  Location: PIN_W22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[4]	=>  Location: PIN_Y21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[5]	=>  Location: PIN_AG28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[6]	=>  Location: PIN_AD27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scan_code[7]	=>  Location: PIN_W21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ready	=>  Location: PIN_AB26,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- reset	=>  Location: PIN_AE27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2data	=>  Location: PIN_AE28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ack	=>  Location: PIN_AA25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2clk	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
SIGNAL ww_LEDR : std_logic_vector(9 DOWNTO 0);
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
SIGNAL \receiver:index[0]~feeder_combout\ : std_logic;
SIGNAL \receiver:index[0]~q\ : std_logic;
SIGNAL \receiver:index[2]~0_combout\ : std_logic;
SIGNAL \receiver:index[2]~q\ : std_logic;
SIGNAL \receiver:index[1]~0_combout\ : std_logic;
SIGNAL \receiver:index[1]~q\ : std_logic;
SIGNAL \receiver:index[3]~0_combout\ : std_logic;
SIGNAL \receiver:index[3]~q\ : std_logic;
SIGNAL \receiver:index[4]~1_combout\ : std_logic;
SIGNAL \receiver:index[4]~q\ : std_logic;
SIGNAL \rxbuf[7]~0_combout\ : std_logic;
SIGNAL \ack~input_o\ : std_logic;
SIGNAL \parity_bit_rcv~0_combout\ : std_logic;
SIGNAL \parity_bit_rcv~q\ : std_logic;
SIGNAL \rxbuf[1]~DUPLICATE_q\ : std_logic;
SIGNAL \rxbuf[4]~DUPLICATE_q\ : std_logic;
SIGNAL \rxbuf[5]~DUPLICATE_q\ : std_logic;
SIGNAL \rxbuf[6]~DUPLICATE_q\ : std_logic;
SIGNAL \parity_bit_chk~0_combout\ : std_logic;
SIGNAL \parity_bit_chk~1_combout\ : std_logic;
SIGNAL \parity_bit_chk~q\ : std_logic;
SIGNAL \receiver~0_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \done~0_combout\ : std_logic;
SIGNAL \done~feeder_combout\ : std_logic;
SIGNAL \done~q\ : std_logic;
SIGNAL \ready~reg0feeder_combout\ : std_logic;
SIGNAL \ready~reg0_q\ : std_logic;
SIGNAL \scan_code[0]~0_combout\ : std_logic;
SIGNAL \scan_code[0]~reg0_q\ : std_logic;
SIGNAL \scan_code[1]~reg0_q\ : std_logic;
SIGNAL \scan_code[2]~reg0_q\ : std_logic;
SIGNAL \scan_code[3]~reg0_q\ : std_logic;
SIGNAL \scan_code[4]~reg0_q\ : std_logic;
SIGNAL \scan_code[5]~reg0_q\ : std_logic;
SIGNAL \scan_code[6]~reg0_q\ : std_logic;
SIGNAL \scan_code[7]~reg0_q\ : std_logic;
SIGNAL \receiver:index[4]~0_combout\ : std_logic;
SIGNAL \LEDR[0]~0_combout\ : std_logic;
SIGNAL \LEDR[0]~reg0_q\ : std_logic;
SIGNAL rxbuf : std_logic_vector(7 DOWNTO 0);
SIGNAL \clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_ps2clk~input_o\ : std_logic;
SIGNAL \ALT_INV_ack~input_o\ : std_logic;
SIGNAL \ALT_INV_ps2data~input_o\ : std_logic;
SIGNAL \ALT_INV_reset~input_o\ : std_logic;
SIGNAL \clk_debounce|ALT_INV_output_deb~1_combout\ : std_logic;
SIGNAL \clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_done~0_combout\ : std_logic;
SIGNAL \ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ALT_INV_receiver:index[0]~0_combout\ : std_logic;
SIGNAL \ALT_INV_parity_bit_chk~0_combout\ : std_logic;
SIGNAL \clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ALT_INV_done~q\ : std_logic;
SIGNAL ALT_INV_rxbuf : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[4]~q\ : std_logic;
SIGNAL \ALT_INV_receiver:index[0]~q\ : std_logic;
SIGNAL \ALT_INV_receiver~0_combout\ : std_logic;
SIGNAL \ALT_INV_parity_bit_chk~q\ : std_logic;
SIGNAL \ALT_INV_parity_bit_rcv~q\ : std_logic;
SIGNAL \ALT_INV_LEDR[0]~reg0_q\ : std_logic;
SIGNAL \ALT_INV_ready~reg0_q\ : std_logic;

BEGIN

ww_clock <= clock;
ww_reset <= reset;
scan_code <= ww_scan_code;
ready <= ww_ready;
ww_ack <= ack;
ww_ps2clk <= ps2clk;
ww_ps2data <= ps2data;
LEDR <= ww_LEDR;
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
\ALT_INV_done~0_combout\ <= NOT \done~0_combout\;
\ALT_INV_Equal0~0_combout\ <= NOT \Equal0~0_combout\;
\ALT_INV_receiver:index[0]~0_combout\ <= NOT \receiver:index[0]~0_combout\;
\ALT_INV_parity_bit_chk~0_combout\ <= NOT \parity_bit_chk~0_combout\;
\clk_debounce|ALT_INV_init_state~q\ <= NOT \clk_debounce|init_state~q\;
\clk_debounce|ALT_INV_output_deb~q\ <= NOT \clk_debounce|output_deb~q\;
\ALT_INV_receiver:index[4]~0_combout\ <= NOT \receiver:index[4]~0_combout\;
\ALT_INV_done~q\ <= NOT \done~q\;
ALT_INV_rxbuf(7) <= NOT rxbuf(7);
ALT_INV_rxbuf(6) <= NOT rxbuf(6);
ALT_INV_rxbuf(5) <= NOT rxbuf(5);
ALT_INV_rxbuf(4) <= NOT rxbuf(4);
ALT_INV_rxbuf(3) <= NOT rxbuf(3);
ALT_INV_rxbuf(2) <= NOT rxbuf(2);
ALT_INV_rxbuf(1) <= NOT rxbuf(1);
\ALT_INV_Equal1~0_combout\ <= NOT \Equal1~0_combout\;
\ALT_INV_receiver:index[1]~q\ <= NOT \receiver:index[1]~q\;
\ALT_INV_receiver:index[2]~q\ <= NOT \receiver:index[2]~q\;
\ALT_INV_receiver:index[3]~q\ <= NOT \receiver:index[3]~q\;
\ALT_INV_receiver:index[4]~q\ <= NOT \receiver:index[4]~q\;
\ALT_INV_receiver:index[0]~q\ <= NOT \receiver:index[0]~q\;
\ALT_INV_receiver~0_combout\ <= NOT \receiver~0_combout\;
\ALT_INV_parity_bit_chk~q\ <= NOT \parity_bit_chk~q\;
\ALT_INV_parity_bit_rcv~q\ <= NOT \parity_bit_rcv~q\;
ALT_INV_rxbuf(0) <= NOT rxbuf(0);
\ALT_INV_LEDR[0]~reg0_q\ <= NOT \LEDR[0]~reg0_q\;
\ALT_INV_ready~reg0_q\ <= NOT \ready~reg0_q\;

-- Location: IOOBUF_X89_Y8_N39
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

-- Location: IOOBUF_X89_Y13_N56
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

-- Location: IOOBUF_X89_Y13_N5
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

-- Location: IOOBUF_X89_Y8_N22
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

-- Location: IOOBUF_X89_Y6_N22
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

-- Location: IOOBUF_X89_Y13_N39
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

-- Location: IOOBUF_X89_Y8_N56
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

-- Location: IOOBUF_X89_Y8_N5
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

-- Location: IOOBUF_X89_Y9_N56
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

-- Location: LABCELL_X88_Y10_N15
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

-- Location: FF_X88_Y10_N17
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

-- Location: IOIBUF_X89_Y11_N61
\ps2clk~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ps2clk,
	o => \ps2clk~input_o\);

-- Location: LABCELL_X88_Y11_N57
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

-- Location: FF_X88_Y11_N59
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

-- Location: LABCELL_X88_Y11_N36
\clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~0_combout\ = ( \clk_debounce|shift\(0) & ( \ps2clk~input_o\ ) ) # ( !\clk_debounce|shift\(0) & ( \ps2clk~input_o\ & ( !\clk_debounce|init_state~q\ ) ) ) # ( \clk_debounce|shift\(0) & ( !\ps2clk~input_o\ & ( \clk_debounce|init_state~q\ 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111110000111100001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \clk_debounce|ALT_INV_init_state~q\,
	datae => \clk_debounce|ALT_INV_shift\(0),
	dataf => \ALT_INV_ps2clk~input_o\,
	combout => \clk_debounce|shift~0_combout\);

-- Location: FF_X88_Y11_N38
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

-- Location: LABCELL_X88_Y11_N21
\clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~1_combout\ = ( \clk_debounce|shift\(1) & ( \ps2clk~input_o\ ) ) # ( !\clk_debounce|shift\(1) & ( \ps2clk~input_o\ & ( !\clk_debounce|init_state~q\ ) ) ) # ( \clk_debounce|shift\(1) & ( !\ps2clk~input_o\ & ( \clk_debounce|init_state~q\ 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111110000111100001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \clk_debounce|ALT_INV_init_state~q\,
	datae => \clk_debounce|ALT_INV_shift\(1),
	dataf => \ALT_INV_ps2clk~input_o\,
	combout => \clk_debounce|shift~1_combout\);

-- Location: FF_X88_Y11_N23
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
-- \clk_debounce|shift~2_combout\ = ( \clk_debounce|shift\(2) & ( \ps2clk~input_o\ ) ) # ( !\clk_debounce|shift\(2) & ( \ps2clk~input_o\ & ( !\clk_debounce|init_state~q\ ) ) ) # ( \clk_debounce|shift\(2) & ( !\ps2clk~input_o\ & ( \clk_debounce|init_state~q\ 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111110000111100001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \clk_debounce|ALT_INV_init_state~q\,
	datae => \clk_debounce|ALT_INV_shift\(2),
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

-- Location: LABCELL_X88_Y11_N45
\clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|shift~3_combout\ = ( \clk_debounce|shift\(3) & ( \ps2clk~input_o\ ) ) # ( !\clk_debounce|shift\(3) & ( \ps2clk~input_o\ & ( !\clk_debounce|init_state~q\ ) ) ) # ( \clk_debounce|shift\(3) & ( !\ps2clk~input_o\ & ( \clk_debounce|init_state~q\ 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111110000111100001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \clk_debounce|ALT_INV_init_state~q\,
	datae => \clk_debounce|ALT_INV_shift\(3),
	dataf => \ALT_INV_ps2clk~input_o\,
	combout => \clk_debounce|shift~3_combout\);

-- Location: FF_X88_Y11_N47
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

-- Location: LABCELL_X88_Y11_N27
\clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|output_deb~1_combout\ = ( \clk_debounce|shift\(3) & ( \clk_debounce|output_deb~q\ ) ) # ( !\clk_debounce|shift\(3) & ( \clk_debounce|output_deb~q\ & ( (((\clk_debounce|shift\(2)) # (\clk_debounce|shift\(4))) # (\clk_debounce|shift\(0))) # 
-- (\clk_debounce|shift\(1)) ) ) ) # ( \clk_debounce|shift\(3) & ( !\clk_debounce|output_deb~q\ & ( (\clk_debounce|shift\(1) & (\clk_debounce|shift\(0) & (\clk_debounce|shift\(4) & \clk_debounce|shift\(2)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000101111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \clk_debounce|ALT_INV_shift\(1),
	datab => \clk_debounce|ALT_INV_shift\(0),
	datac => \clk_debounce|ALT_INV_shift\(4),
	datad => \clk_debounce|ALT_INV_shift\(2),
	datae => \clk_debounce|ALT_INV_shift\(3),
	dataf => \clk_debounce|ALT_INV_output_deb~q\,
	combout => \clk_debounce|output_deb~1_combout\);

-- Location: LABCELL_X88_Y11_N48
\clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|output_deb~0_combout\ = ( \clk_debounce|output_deb~1_combout\ & ( \ps2clk~input_o\ ) ) # ( !\clk_debounce|output_deb~1_combout\ & ( \ps2clk~input_o\ & ( !\clk_debounce|init_state~q\ ) ) ) # ( \clk_debounce|output_deb~1_combout\ & ( 
-- !\ps2clk~input_o\ & ( \clk_debounce|init_state~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111111110000111100001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \clk_debounce|ALT_INV_init_state~q\,
	datae => \clk_debounce|ALT_INV_output_deb~1_combout\,
	dataf => \ALT_INV_ps2clk~input_o\,
	combout => \clk_debounce|output_deb~0_combout\);

-- Location: FF_X88_Y11_N50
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

-- Location: LABCELL_X88_Y10_N30
\clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \clk_debounce|output~combout\ = LCELL(( \ps2clk~input_o\ & ( \clk_debounce|output_deb~q\ ) ) # ( !\ps2clk~input_o\ & ( \clk_debounce|output_deb~q\ & ( \clk_debounce|init_state~q\ ) ) ) # ( \ps2clk~input_o\ & ( !\clk_debounce|output_deb~q\ & ( 
-- !\clk_debounce|init_state~q\ ) ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \clk_debounce|ALT_INV_init_state~q\,
	datae => \ALT_INV_ps2clk~input_o\,
	dataf => \clk_debounce|ALT_INV_output_deb~q\,
	combout => \clk_debounce|output~combout\);

-- Location: IOIBUF_X89_Y11_N95
\ps2data~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ps2data,
	o => \ps2data~input_o\);

-- Location: IOIBUF_X89_Y11_N78
\reset~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: MLABCELL_X87_Y10_N3
\receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[0]~0_combout\ = ( \receiver:index[4]~q\ & ( \receiver:index[3]~q\ & ( !\receiver:index[0]~q\ ) ) ) # ( !\receiver:index[4]~q\ & ( \receiver:index[3]~q\ & ( \receiver:index[0]~q\ ) ) ) # ( \receiver:index[4]~q\ & ( !\receiver:index[3]~q\ & 
-- ( (\receiver:index[0]~q\ & ((!\receiver:index[2]~q\) # (!\receiver:index[1]~q\))) ) ) ) # ( !\receiver:index[4]~q\ & ( !\receiver:index[3]~q\ & ( ((!\receiver:index[2]~q\ & (!\ps2data~input_o\ & !\receiver:index[1]~q\))) # (\receiver:index[0]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100110011001100110010001000110011001100111100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[2]~q\,
	datab => \ALT_INV_receiver:index[0]~q\,
	datac => \ALT_INV_ps2data~input_o\,
	datad => \ALT_INV_receiver:index[1]~q\,
	datae => \ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_receiver:index[3]~q\,
	combout => \receiver:index[0]~0_combout\);

-- Location: LABCELL_X88_Y10_N57
\receiver:index[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[0]~feeder_combout\ = \receiver:index[0]~0_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_receiver:index[0]~0_combout\,
	combout => \receiver:index[0]~feeder_combout\);

-- Location: FF_X88_Y10_N59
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

-- Location: MLABCELL_X87_Y10_N51
\receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[2]~0_combout\ = ( \receiver:index[1]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[2]~q\ ) ) ) # ( !\receiver:index[1]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[2]~q\ ) ) ) # ( \receiver:index[1]~q\ & ( !\receiver:index[0]~q\ & ( 
-- (\receiver:index[2]~q\ & ((!\ps2data~input_o\) # ((!\receiver:index[4]~q\) # (\receiver:index[3]~q\)))) ) ) ) # ( !\receiver:index[1]~q\ & ( !\receiver:index[0]~q\ & ( (!\receiver:index[3]~q\ & (((!\ps2data~input_o\ & !\receiver:index[4]~q\)) # 
-- (\receiver:index[2]~q\))) # (\receiver:index[3]~q\ & (!\receiver:index[2]~q\ $ (((!\receiver:index[4]~q\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101011010010101010100010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[2]~q\,
	datab => \ALT_INV_ps2data~input_o\,
	datac => \ALT_INV_receiver:index[3]~q\,
	datad => \ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_receiver:index[0]~q\,
	combout => \receiver:index[2]~0_combout\);

-- Location: FF_X87_Y10_N50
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

-- Location: MLABCELL_X87_Y10_N36
\receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[1]~0_combout\ = ( \receiver:index[4]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[1]~q\ ) ) ) # ( !\receiver:index[4]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[1]~q\ ) ) ) # ( \receiver:index[4]~q\ & ( !\receiver:index[0]~q\ & ( 
-- (!\receiver:index[1]~q\ & (((\receiver:index[3]~q\)))) # (\receiver:index[1]~q\ & (!\receiver:index[3]~q\ & ((!\ps2data~input_o\) # (!\receiver:index[2]~q\)))) ) ) ) # ( !\receiver:index[4]~q\ & ( !\receiver:index[0]~q\ & ( ((!\ps2data~input_o\ & 
-- (!\receiver:index[2]~q\ & !\receiver:index[3]~q\))) # (\receiver:index[1]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101001010101001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_ps2data~input_o\,
	datac => \ALT_INV_receiver:index[2]~q\,
	datad => \ALT_INV_receiver:index[3]~q\,
	datae => \ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_receiver:index[0]~q\,
	combout => \receiver:index[1]~0_combout\);

-- Location: FF_X87_Y10_N53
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

-- Location: LABCELL_X88_Y10_N21
\receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[3]~0_combout\ = ( \receiver:index[2]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[3]~q\ ) ) ) # ( !\receiver:index[2]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[3]~q\ ) ) ) # ( \receiver:index[2]~q\ & ( !\receiver:index[0]~q\ & ( 
-- \receiver:index[3]~q\ ) ) ) # ( !\receiver:index[2]~q\ & ( !\receiver:index[0]~q\ & ( (!\receiver:index[1]~q\ & (!\receiver:index[4]~q\ & ((!\ps2data~input_o\) # (\receiver:index[3]~q\)))) # (\receiver:index[1]~q\ & (((\receiver:index[3]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100000011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2data~input_o\,
	datab => \ALT_INV_receiver:index[3]~q\,
	datac => \ALT_INV_receiver:index[1]~q\,
	datad => \ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_receiver:index[0]~q\,
	combout => \receiver:index[3]~0_combout\);

-- Location: FF_X87_Y10_N41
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

-- Location: LABCELL_X88_Y10_N0
\receiver:index[4]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[4]~1_combout\ = ( \receiver:index[2]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[4]~q\ ) ) ) # ( !\receiver:index[2]~q\ & ( \receiver:index[0]~q\ & ( \receiver:index[4]~q\ ) ) ) # ( \receiver:index[2]~q\ & ( !\receiver:index[0]~q\ & ( 
-- (\receiver:index[4]~q\ & ((!\ps2data~input_o\) # ((!\receiver:index[1]~q\) # (\receiver:index[3]~q\)))) ) ) ) # ( !\receiver:index[2]~q\ & ( !\receiver:index[0]~q\ & ( ((!\ps2data~input_o\ & (!\receiver:index[3]~q\ & !\receiver:index[1]~q\))) # 
-- (\receiver:index[4]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101010100010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[4]~q\,
	datab => \ALT_INV_ps2data~input_o\,
	datac => \ALT_INV_receiver:index[3]~q\,
	datad => \ALT_INV_receiver:index[1]~q\,
	datae => \ALT_INV_receiver:index[2]~q\,
	dataf => \ALT_INV_receiver:index[0]~q\,
	combout => \receiver:index[4]~1_combout\);

-- Location: FF_X87_Y10_N2
\receiver:index[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \receiver:index[4]~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \receiver:index[4]~q\);

-- Location: MLABCELL_X87_Y10_N27
\rxbuf[7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \rxbuf[7]~0_combout\ = ( \receiver:index[3]~q\ & ( \receiver:index[4]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_receiver:index[3]~q\,
	combout => \rxbuf[7]~0_combout\);

-- Location: FF_X88_Y10_N8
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

-- Location: IOIBUF_X89_Y9_N38
\ack~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ack,
	o => \ack~input_o\);

-- Location: MLABCELL_X87_Y10_N33
\parity_bit_rcv~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \parity_bit_rcv~0_combout\ = ( \receiver:index[0]~q\ & ( !\receiver:index[3]~q\ & ( (\receiver:index[1]~q\ & (!\reset~input_o\ & (\receiver:index[2]~q\ & \receiver:index[4]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[1]~q\,
	datab => \ALT_INV_reset~input_o\,
	datac => \ALT_INV_receiver:index[2]~q\,
	datad => \ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_receiver:index[0]~q\,
	dataf => \ALT_INV_receiver:index[3]~q\,
	combout => \parity_bit_rcv~0_combout\);

-- Location: FF_X87_Y10_N7
parity_bit_rcv : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \ps2data~input_o\,
	sload => VCC,
	ena => \parity_bit_rcv~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \parity_bit_rcv~q\);

-- Location: FF_X88_Y10_N19
\rxbuf[1]~DUPLICATE\ : dffeas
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
	q => \rxbuf[1]~DUPLICATE_q\);

-- Location: FF_X88_Y10_N46
\rxbuf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[1]~DUPLICATE_q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(2));

-- Location: FF_X88_Y10_N32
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

-- Location: FF_X88_Y10_N35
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

-- Location: FF_X88_Y10_N34
\rxbuf[4]~DUPLICATE\ : dffeas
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
	q => \rxbuf[4]~DUPLICATE_q\);

-- Location: FF_X88_Y10_N11
\rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[4]~DUPLICATE_q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(5));

-- Location: FF_X88_Y10_N10
\rxbuf[5]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[4]~DUPLICATE_q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rxbuf[5]~DUPLICATE_q\);

-- Location: FF_X88_Y10_N38
\rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[5]~DUPLICATE_q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(6));

-- Location: FF_X88_Y10_N37
\rxbuf[6]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[5]~DUPLICATE_q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rxbuf[6]~DUPLICATE_q\);

-- Location: FF_X88_Y10_N44
\rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[6]~DUPLICATE_q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \rxbuf[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => rxbuf(7));

-- Location: LABCELL_X88_Y10_N42
\parity_bit_chk~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \parity_bit_chk~0_combout\ = ( rxbuf(6) & ( rxbuf(7) & ( !rxbuf(4) $ (!rxbuf(5)) ) ) ) # ( !rxbuf(6) & ( rxbuf(7) & ( !rxbuf(4) $ (rxbuf(5)) ) ) ) # ( rxbuf(6) & ( !rxbuf(7) & ( !rxbuf(4) $ (rxbuf(5)) ) ) ) # ( !rxbuf(6) & ( !rxbuf(7) & ( !rxbuf(4) $ 
-- (!rxbuf(5)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111110000111100000000111111110000000011110000111111110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_rxbuf(4),
	datad => ALT_INV_rxbuf(5),
	datae => ALT_INV_rxbuf(6),
	dataf => ALT_INV_rxbuf(7),
	combout => \parity_bit_chk~0_combout\);

-- Location: FF_X88_Y10_N20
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

-- Location: MLABCELL_X87_Y10_N6
\parity_bit_chk~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \parity_bit_chk~1_combout\ = ( rxbuf(1) & ( rxbuf(2) & ( !\parity_bit_chk~0_combout\ $ (!rxbuf(3) $ (!rxbuf(0))) ) ) ) # ( !rxbuf(1) & ( rxbuf(2) & ( !\parity_bit_chk~0_combout\ $ (!rxbuf(3) $ (rxbuf(0))) ) ) ) # ( rxbuf(1) & ( !rxbuf(2) & ( 
-- !\parity_bit_chk~0_combout\ $ (!rxbuf(3) $ (rxbuf(0))) ) ) ) # ( !rxbuf(1) & ( !rxbuf(2) & ( !\parity_bit_chk~0_combout\ $ (!rxbuf(3) $ (!rxbuf(0))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010010101011010010110101010010101011010101001011010010101011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_parity_bit_chk~0_combout\,
	datac => ALT_INV_rxbuf(3),
	datad => ALT_INV_rxbuf(0),
	datae => ALT_INV_rxbuf(1),
	dataf => ALT_INV_rxbuf(2),
	combout => \parity_bit_chk~1_combout\);

-- Location: FF_X87_Y10_N11
parity_bit_chk : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \parity_bit_chk~1_combout\,
	sload => VCC,
	ena => \parity_bit_rcv~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \parity_bit_chk~q\);

-- Location: MLABCELL_X87_Y10_N15
\receiver~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver~0_combout\ = ( !\parity_bit_rcv~q\ & ( \parity_bit_chk~q\ ) ) # ( \parity_bit_rcv~q\ & ( !\parity_bit_chk~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_parity_bit_rcv~q\,
	dataf => \ALT_INV_parity_bit_chk~q\,
	combout => \receiver~0_combout\);

-- Location: MLABCELL_X87_Y10_N24
\Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = ( !\receiver:index[3]~q\ & ( (\receiver:index[4]~q\ & (\receiver:index[2]~q\ & \receiver:index[1]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000001000000010000000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_receiver:index[4]~q\,
	datab => \ALT_INV_receiver:index[2]~q\,
	datac => \ALT_INV_receiver:index[1]~q\,
	dataf => \ALT_INV_receiver:index[3]~q\,
	combout => \Equal1~0_combout\);

-- Location: LABCELL_X88_Y10_N51
\Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = ( !\receiver:index[4]~q\ & ( !\receiver:index[0]~q\ & ( (!\receiver:index[2]~q\ & (!\receiver:index[1]~q\ & !\receiver:index[3]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_receiver:index[2]~q\,
	datac => \ALT_INV_receiver:index[1]~q\,
	datad => \ALT_INV_receiver:index[3]~q\,
	datae => \ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_receiver:index[0]~q\,
	combout => \Equal0~0_combout\);

-- Location: LABCELL_X88_Y10_N39
\done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \done~0_combout\ = ( !\Equal0~0_combout\ & ( \done~q\ ) ) # ( !\Equal0~0_combout\ & ( !\done~q\ & ( (\ps2data~input_o\ & (!\receiver:index[0]~q\ & \Equal1~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000100000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2data~input_o\,
	datab => \ALT_INV_receiver:index[0]~q\,
	datac => \ALT_INV_Equal1~0_combout\,
	datae => \ALT_INV_Equal0~0_combout\,
	dataf => \ALT_INV_done~q\,
	combout => \done~0_combout\);

-- Location: LABCELL_X88_Y10_N27
\done~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \done~feeder_combout\ = ( \done~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_done~0_combout\,
	combout => \done~feeder_combout\);

-- Location: FF_X88_Y10_N29
done : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	d => \done~feeder_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \done~q\);

-- Location: LABCELL_X85_Y10_N48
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

-- Location: FF_X85_Y10_N50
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

-- Location: MLABCELL_X87_Y10_N54
\scan_code[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \scan_code[0]~0_combout\ = ( \ready~reg0_q\ & ( \Equal1~0_combout\ & ( (\ack~input_o\ & (!\receiver:index[0]~q\ & (\ps2data~input_o\ & !\receiver~0_combout\))) ) ) ) # ( !\ready~reg0_q\ & ( \Equal1~0_combout\ & ( (!\receiver:index[0]~q\ & 
-- (\ps2data~input_o\ & !\receiver~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001100000000000000010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ack~input_o\,
	datab => \ALT_INV_receiver:index[0]~q\,
	datac => \ALT_INV_ps2data~input_o\,
	datad => \ALT_INV_receiver~0_combout\,
	datae => \ALT_INV_ready~reg0_q\,
	dataf => \ALT_INV_Equal1~0_combout\,
	combout => \scan_code[0]~0_combout\);

-- Location: FF_X87_Y10_N26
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

-- Location: FF_X87_Y10_N55
\scan_code[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[1]~DUPLICATE_q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[1]~reg0_q\);

-- Location: FF_X87_Y10_N13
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

-- Location: FF_X87_Y10_N16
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

-- Location: FF_X87_Y10_N32
\scan_code[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[4]~DUPLICATE_q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[4]~reg0_q\);

-- Location: FF_X87_Y10_N35
\scan_code[5]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[5]~DUPLICATE_q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[5]~reg0_q\);

-- Location: FF_X87_Y10_N43
\scan_code[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \rxbuf[6]~DUPLICATE_q\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \scan_code[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \scan_code[6]~reg0_q\);

-- Location: FF_X87_Y10_N46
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

-- Location: MLABCELL_X87_Y10_N45
\receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \receiver:index[4]~0_combout\ = ( \receiver:index[4]~q\ & ( \receiver:index[2]~q\ & ( (\ps2data~input_o\ & (!\receiver:index[3]~q\ & (!\receiver:index[0]~q\ & \receiver:index[1]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2data~input_o\,
	datab => \ALT_INV_receiver:index[3]~q\,
	datac => \ALT_INV_receiver:index[0]~q\,
	datad => \ALT_INV_receiver:index[1]~q\,
	datae => \ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_receiver:index[2]~q\,
	combout => \receiver:index[4]~0_combout\);

-- Location: MLABCELL_X87_Y10_N18
\LEDR[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LEDR[0]~0_combout\ = ( \receiver:index[4]~0_combout\ & ( \ready~reg0_q\ & ( (!\reset~input_o\ & ((!\receiver~0_combout\ & ((!\ack~input_o\))) # (\receiver~0_combout\ & (\LEDR[0]~reg0_q\)))) # (\reset~input_o\ & (\LEDR[0]~reg0_q\)) ) ) ) # ( 
-- !\receiver:index[4]~0_combout\ & ( \ready~reg0_q\ & ( \LEDR[0]~reg0_q\ ) ) ) # ( \receiver:index[4]~0_combout\ & ( !\ready~reg0_q\ & ( (\LEDR[0]~reg0_q\ & ((\receiver~0_combout\) # (\reset~input_o\))) ) ) ) # ( !\receiver:index[4]~0_combout\ & ( 
-- !\ready~reg0_q\ & ( \LEDR[0]~reg0_q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101000100010101010101010101010101011101000101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LEDR[0]~reg0_q\,
	datab => \ALT_INV_reset~input_o\,
	datac => \ALT_INV_ack~input_o\,
	datad => \ALT_INV_receiver~0_combout\,
	datae => \ALT_INV_receiver:index[4]~0_combout\,
	dataf => \ALT_INV_ready~reg0_q\,
	combout => \LEDR[0]~0_combout\);

-- Location: FF_X87_Y10_N23
\LEDR[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_debounce|output~combout\,
	asdata => \LEDR[0]~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \LEDR[0]~reg0_q\);

-- Location: MLABCELL_X47_Y48_N3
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


