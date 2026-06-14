-- Copyright (C) 2019  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 18.1.1 Build 646 04/11/2019 SJ Standard Edition"

-- DATE "03/18/2023 12:41:07"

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

ENTITY 	counter IS
    PORT (
	CLOCK : IN std_logic;
	ARESET_N : IN std_logic;
	COUNT : BUFFER std_logic_vector(3 DOWNTO 0)
	);
END counter;

-- Design Ports Information
-- COUNT[0]	=>  Location: PIN_AA25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- COUNT[1]	=>  Location: PIN_AB26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- COUNT[2]	=>  Location: PIN_AB23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- COUNT[3]	=>  Location: PIN_AB22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ARESET_N	=>  Location: PIN_W22,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF counter IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLOCK : std_logic;
SIGNAL ww_ARESET_N : std_logic;
SIGNAL ww_COUNT : std_logic_vector(3 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLOCK~input_o\ : std_logic;
SIGNAL \CLOCK~inputCLKENA0_outclk\ : std_logic;
SIGNAL \ARESET_N~input_o\ : std_logic;
SIGNAL \COUNT[0]~reg0_q\ : std_logic;
SIGNAL \COUNT[0]~3_combout\ : std_logic;
SIGNAL \COUNT[0]~reg0DUPLICATE_q\ : std_logic;
SIGNAL \COUNT[1]~reg0_q\ : std_logic;
SIGNAL \COUNT[1]~0_combout\ : std_logic;
SIGNAL \COUNT[1]~reg0DUPLICATE_q\ : std_logic;
SIGNAL \COUNT[2]~1_combout\ : std_logic;
SIGNAL \COUNT[2]~reg0_q\ : std_logic;
SIGNAL \COUNT[3]~2_combout\ : std_logic;
SIGNAL \COUNT[3]~reg0_q\ : std_logic;
SIGNAL \ALT_INV_COUNT[0]~reg0DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_COUNT[3]~reg0_q\ : std_logic;
SIGNAL \ALT_INV_COUNT[2]~reg0_q\ : std_logic;
SIGNAL \ALT_INV_COUNT[1]~reg0_q\ : std_logic;
SIGNAL \ALT_INV_COUNT[0]~reg0_q\ : std_logic;

BEGIN

ww_CLOCK <= CLOCK;
ww_ARESET_N <= ARESET_N;
COUNT <= ww_COUNT;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_COUNT[0]~reg0DUPLICATE_q\ <= NOT \COUNT[0]~reg0DUPLICATE_q\;
\ALT_INV_COUNT[3]~reg0_q\ <= NOT \COUNT[3]~reg0_q\;
\ALT_INV_COUNT[2]~reg0_q\ <= NOT \COUNT[2]~reg0_q\;
\ALT_INV_COUNT[1]~reg0_q\ <= NOT \COUNT[1]~reg0_q\;
\ALT_INV_COUNT[0]~reg0_q\ <= NOT \COUNT[0]~reg0_q\;

-- Location: IOOBUF_X89_Y9_N39
\COUNT[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \COUNT[0]~reg0DUPLICATE_q\,
	devoe => ww_devoe,
	o => ww_COUNT(0));

-- Location: IOOBUF_X89_Y9_N56
\COUNT[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \COUNT[1]~reg0DUPLICATE_q\,
	devoe => ww_devoe,
	o => ww_COUNT(1));

-- Location: IOOBUF_X89_Y9_N22
\COUNT[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \COUNT[2]~reg0_q\,
	devoe => ww_devoe,
	o => ww_COUNT(2));

-- Location: IOOBUF_X89_Y9_N5
\COUNT[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \COUNT[3]~reg0_q\,
	devoe => ww_devoe,
	o => ww_COUNT(3));

-- Location: IOIBUF_X89_Y25_N21
\CLOCK~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLOCK,
	o => \CLOCK~input_o\);

-- Location: CLKCTRL_G10
\CLOCK~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \CLOCK~input_o\,
	outclk => \CLOCK~inputCLKENA0_outclk\);

-- Location: IOIBUF_X89_Y8_N21
\ARESET_N~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ARESET_N,
	o => \ARESET_N~input_o\);

-- Location: FF_X88_Y9_N5
\COUNT[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK~inputCLKENA0_outclk\,
	d => \COUNT[0]~3_combout\,
	clrn => \ARESET_N~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \COUNT[0]~reg0_q\);

-- Location: LABCELL_X88_Y9_N3
\COUNT[0]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \COUNT[0]~3_combout\ = ( !\COUNT[0]~reg0_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_COUNT[0]~reg0_q\,
	combout => \COUNT[0]~3_combout\);

-- Location: FF_X88_Y9_N4
\COUNT[0]~reg0DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK~inputCLKENA0_outclk\,
	d => \COUNT[0]~3_combout\,
	clrn => \ARESET_N~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \COUNT[0]~reg0DUPLICATE_q\);

-- Location: FF_X88_Y9_N38
\COUNT[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK~inputCLKENA0_outclk\,
	d => \COUNT[1]~0_combout\,
	clrn => \ARESET_N~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \COUNT[1]~reg0_q\);

-- Location: LABCELL_X88_Y9_N36
\COUNT[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \COUNT[1]~0_combout\ = ( !\COUNT[1]~reg0_q\ & ( \COUNT[0]~reg0DUPLICATE_q\ ) ) # ( \COUNT[1]~reg0_q\ & ( !\COUNT[0]~reg0DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111111111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_COUNT[1]~reg0_q\,
	dataf => \ALT_INV_COUNT[0]~reg0DUPLICATE_q\,
	combout => \COUNT[1]~0_combout\);

-- Location: FF_X88_Y9_N37
\COUNT[1]~reg0DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK~inputCLKENA0_outclk\,
	d => \COUNT[1]~0_combout\,
	clrn => \ARESET_N~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \COUNT[1]~reg0DUPLICATE_q\);

-- Location: LABCELL_X88_Y9_N15
\COUNT[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \COUNT[2]~1_combout\ = ( \COUNT[2]~reg0_q\ & ( \COUNT[0]~reg0DUPLICATE_q\ & ( !\COUNT[1]~reg0_q\ ) ) ) # ( !\COUNT[2]~reg0_q\ & ( \COUNT[0]~reg0DUPLICATE_q\ & ( \COUNT[1]~reg0_q\ ) ) ) # ( \COUNT[2]~reg0_q\ & ( !\COUNT[0]~reg0DUPLICATE_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000111111111111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_COUNT[1]~reg0_q\,
	datae => \ALT_INV_COUNT[2]~reg0_q\,
	dataf => \ALT_INV_COUNT[0]~reg0DUPLICATE_q\,
	combout => \COUNT[2]~1_combout\);

-- Location: FF_X88_Y9_N16
\COUNT[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK~inputCLKENA0_outclk\,
	d => \COUNT[2]~1_combout\,
	clrn => \ARESET_N~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \COUNT[2]~reg0_q\);

-- Location: LABCELL_X88_Y9_N18
\COUNT[3]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \COUNT[3]~2_combout\ = ( \COUNT[3]~reg0_q\ & ( \COUNT[2]~reg0_q\ & ( (!\COUNT[1]~reg0_q\) # (!\COUNT[0]~reg0_q\) ) ) ) # ( !\COUNT[3]~reg0_q\ & ( \COUNT[2]~reg0_q\ & ( (\COUNT[1]~reg0_q\ & \COUNT[0]~reg0_q\) ) ) ) # ( \COUNT[3]~reg0_q\ & ( 
-- !\COUNT[2]~reg0_q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000101000001011111101011111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_COUNT[1]~reg0_q\,
	datac => \ALT_INV_COUNT[0]~reg0_q\,
	datae => \ALT_INV_COUNT[3]~reg0_q\,
	dataf => \ALT_INV_COUNT[2]~reg0_q\,
	combout => \COUNT[3]~2_combout\);

-- Location: FF_X88_Y9_N19
\COUNT[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK~inputCLKENA0_outclk\,
	d => \COUNT[3]~2_combout\,
	clrn => \ARESET_N~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \COUNT[3]~reg0_q\);

-- Location: MLABCELL_X3_Y46_N3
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


