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

-- DATE "06/26/2022 23:09:11"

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

ENTITY 	ex7 IS
    PORT (
	CLOCK_50M : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	LED : BUFFER std_logic_vector(9 DOWNTO 0)
	);
END ex7;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- LED[0]	=>  Location: PIN_AA24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[1]	=>  Location: PIN_AB23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[2]	=>  Location: PIN_AC23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[3]	=>  Location: PIN_AD24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[4]	=>  Location: PIN_AG25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[5]	=>  Location: PIN_AF25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[6]	=>  Location: PIN_AE24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[7]	=>  Location: PIN_AF24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[8]	=>  Location: PIN_AB22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[9]	=>  Location: PIN_AC22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50M	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF ex7 IS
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
SIGNAL ww_LED : std_logic_vector(9 DOWNTO 0);
SIGNAL \KEY[1]~input_o\ : std_logic;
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
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \counterON~1_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \LED_Control:counterOFF[0]~0_combout\ : std_logic;
SIGNAL \LED_Control:counterOFF[0]~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \KEY_state.s3~q\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
SIGNAL \KEY_state.s2~q\ : std_logic;
SIGNAL \LED_Control:counterON[0]~0_combout\ : std_logic;
SIGNAL \LED_Control:counterON[0]~q\ : std_logic;
SIGNAL \counterON~0_combout\ : std_logic;
SIGNAL \LED_Control:counterON[1]~q\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \KEY_state.s1~q\ : std_logic;
SIGNAL \KEY_state.s4~0_combout\ : std_logic;
SIGNAL \KEY_state.s4~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \LED[0]~reg0_q\ : std_logic;
SIGNAL \ALT_INV_KEY[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_LED_Control:counterON[0]~q\ : std_logic;
SIGNAL \ALT_INV_LED_Control:counterON[1]~q\ : std_logic;
SIGNAL \ALT_INV_LED_Control:counterOFF[0]~q\ : std_logic;
SIGNAL \ALT_INV_KEY_state.s1~q\ : std_logic;
SIGNAL \ALT_INV_KEY_state.s4~q\ : std_logic;
SIGNAL \ALT_INV_KEY_state.s2~q\ : std_logic;
SIGNAL \ALT_INV_KEY_state.s3~q\ : std_logic;
SIGNAL \ALT_INV_LED[0]~reg0_q\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_KEY <= KEY;
ww_SW <= SW;
LED <= ww_LED;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_KEY[2]~input_o\ <= NOT \KEY[2]~input_o\;
\ALT_INV_LED_Control:counterON[0]~q\ <= NOT \LED_Control:counterON[0]~q\;
\ALT_INV_LED_Control:counterON[1]~q\ <= NOT \LED_Control:counterON[1]~q\;
\ALT_INV_LED_Control:counterOFF[0]~q\ <= NOT \LED_Control:counterOFF[0]~q\;
\ALT_INV_KEY_state.s1~q\ <= NOT \KEY_state.s1~q\;
\ALT_INV_KEY_state.s4~q\ <= NOT \KEY_state.s4~q\;
\ALT_INV_KEY_state.s2~q\ <= NOT \KEY_state.s2~q\;
\ALT_INV_KEY_state.s3~q\ <= NOT \KEY_state.s3~q\;
\ALT_INV_LED[0]~reg0_q\ <= NOT \LED[0]~reg0_q\;

-- Location: IOOBUF_X89_Y11_N45
\LED[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \LED[0]~reg0_q\,
	devoe => ww_devoe,
	o => ww_LED(0));

-- Location: IOOBUF_X89_Y9_N22
\LED[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LED(1));

-- Location: IOOBUF_X86_Y0_N19
\LED[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LED(2));

-- Location: IOOBUF_X88_Y0_N37
\LED[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LED(3));

-- Location: IOOBUF_X78_Y0_N36
\LED[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LED(4));

-- Location: IOOBUF_X86_Y0_N36
\LED[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LED(5));

-- Location: IOOBUF_X88_Y0_N54
\LED[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LED(6));

-- Location: IOOBUF_X74_Y0_N59
\LED[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LED(7));

-- Location: IOOBUF_X89_Y9_N5
\LED[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LED(8));

-- Location: IOOBUF_X86_Y0_N2
\LED[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LED(9));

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

-- Location: LABCELL_X36_Y1_N12
\counterON~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \counterON~1_combout\ = ( !\LED_Control:counterON[0]~q\ & ( !\LED_Control:counterON[1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100000000000000000011001100110011000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_LED_Control:counterON[1]~q\,
	datae => \ALT_INV_LED_Control:counterON[0]~q\,
	combout => \counterON~1_combout\);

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

-- Location: LABCELL_X36_Y1_N39
\LED_Control:counterOFF[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LED_Control:counterOFF[0]~0_combout\ = ( \LED_Control:counterOFF[0]~q\ & ( (!\KEY_state.s4~q\) # (\KEY[2]~input_o\) ) ) # ( !\LED_Control:counterOFF[0]~q\ & ( (!\KEY[2]~input_o\ & \KEY_state.s4~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010111111110101010100000000101010101111111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[2]~input_o\,
	datad => \ALT_INV_KEY_state.s4~q\,
	datae => \ALT_INV_LED_Control:counterOFF[0]~q\,
	combout => \LED_Control:counterOFF[0]~0_combout\);

-- Location: FF_X36_Y1_N41
\LED_Control:counterOFF[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \LED_Control:counterOFF[0]~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \LED_Control:counterOFF[0]~q\);

-- Location: LABCELL_X36_Y1_N6
\Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = ( \KEY_state.s3~q\ & ( \LED_Control:counterOFF[0]~q\ & ( (!\KEY[2]~input_o\ & ((!\KEY_state.s2~q\ & (!\KEY_state.s4~q\)) # (\KEY_state.s2~q\ & ((\LED_Control:counterON[1]~q\))))) ) ) ) # ( !\KEY_state.s3~q\ & ( 
-- \LED_Control:counterOFF[0]~q\ & ( (\LED_Control:counterON[1]~q\ & (!\KEY[2]~input_o\ & \KEY_state.s2~q\)) ) ) ) # ( \KEY_state.s3~q\ & ( !\LED_Control:counterOFF[0]~q\ & ( (!\KEY[2]~input_o\ & ((!\KEY_state.s2~q\) # (\LED_Control:counterON[1]~q\))) ) ) ) 
-- # ( !\KEY_state.s3~q\ & ( !\LED_Control:counterOFF[0]~q\ & ( (!\KEY[2]~input_o\ & ((!\KEY_state.s2~q\ & (\KEY_state.s4~q\)) # (\KEY_state.s2~q\ & ((\LED_Control:counterON[1]~q\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000000110000111100000011000000000000001100001010000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY_state.s4~q\,
	datab => \ALT_INV_LED_Control:counterON[1]~q\,
	datac => \ALT_INV_KEY[2]~input_o\,
	datad => \ALT_INV_KEY_state.s2~q\,
	datae => \ALT_INV_KEY_state.s3~q\,
	dataf => \ALT_INV_LED_Control:counterOFF[0]~q\,
	combout => \Selector3~0_combout\);

-- Location: FF_X36_Y1_N8
\KEY_state.s3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector3~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY_state.s3~q\);

-- Location: LABCELL_X36_Y1_N42
\Selector2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = ( \KEY_state.s2~q\ & ( \KEY_state.s1~q\ & ( (\KEY[2]~input_o\ & !\KEY_state.s3~q\) ) ) ) # ( \KEY_state.s2~q\ & ( !\KEY_state.s1~q\ & ( (\KEY[2]~input_o\ & !\KEY_state.s3~q\) ) ) ) # ( !\KEY_state.s2~q\ & ( !\KEY_state.s1~q\ & ( 
-- (\KEY[2]~input_o\ & !\KEY_state.s3~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000000000000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_KEY[2]~input_o\,
	datad => \ALT_INV_KEY_state.s3~q\,
	datae => \ALT_INV_KEY_state.s2~q\,
	dataf => \ALT_INV_KEY_state.s1~q\,
	combout => \Selector2~0_combout\);

-- Location: FF_X36_Y1_N44
\KEY_state.s2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector2~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY_state.s2~q\);

-- Location: LABCELL_X36_Y1_N54
\LED_Control:counterON[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LED_Control:counterON[0]~0_combout\ = ( \KEY_state.s2~q\ & ( !\KEY[2]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_KEY[2]~input_o\,
	dataf => \ALT_INV_KEY_state.s2~q\,
	combout => \LED_Control:counterON[0]~0_combout\);

-- Location: FF_X36_Y1_N13
\LED_Control:counterON[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \counterON~1_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \LED_Control:counterON[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \LED_Control:counterON[0]~q\);

-- Location: LABCELL_X36_Y1_N57
\counterON~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \counterON~0_combout\ = ( \LED_Control:counterON[0]~q\ & ( !\LED_Control:counterON[1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_LED_Control:counterON[1]~q\,
	dataf => \ALT_INV_LED_Control:counterON[0]~q\,
	combout => \counterON~0_combout\);

-- Location: FF_X36_Y1_N59
\LED_Control:counterON[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \counterON~0_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \LED_Control:counterON[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \LED_Control:counterON[1]~q\);

-- Location: LABCELL_X36_Y1_N30
\Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = ( \KEY_state.s1~q\ & ( \LED_Control:counterOFF[0]~q\ & ( ((!\KEY_state.s2~q\ & (!\KEY_state.s4~q\)) # (\KEY_state.s2~q\ & ((\LED_Control:counterON[1]~q\)))) # (\KEY[2]~input_o\) ) ) ) # ( !\KEY_state.s1~q\ & ( 
-- \LED_Control:counterOFF[0]~q\ & ( ((\LED_Control:counterON[1]~q\ & \KEY_state.s2~q\)) # (\KEY[2]~input_o\) ) ) ) # ( \KEY_state.s1~q\ & ( !\LED_Control:counterOFF[0]~q\ & ( ((!\KEY_state.s2~q\) # (\KEY[2]~input_o\)) # (\LED_Control:counterON[1]~q\) ) ) ) 
-- # ( !\KEY_state.s1~q\ & ( !\LED_Control:counterOFF[0]~q\ & ( ((!\KEY_state.s2~q\ & (\KEY_state.s4~q\)) # (\KEY_state.s2~q\ & ((\LED_Control:counterON[1]~q\)))) # (\KEY[2]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111100111111111111110011111100001111001111111010111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY_state.s4~q\,
	datab => \ALT_INV_LED_Control:counterON[1]~q\,
	datac => \ALT_INV_KEY[2]~input_o\,
	datad => \ALT_INV_KEY_state.s2~q\,
	datae => \ALT_INV_KEY_state.s1~q\,
	dataf => \ALT_INV_LED_Control:counterOFF[0]~q\,
	combout => \Selector1~0_combout\);

-- Location: FF_X36_Y1_N32
\KEY_state.s1\ : dffeas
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
	q => \KEY_state.s1~q\);

-- Location: LABCELL_X36_Y1_N51
\KEY_state.s4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \KEY_state.s4~0_combout\ = ( \KEY_state.s4~q\ & ( (\KEY[2]~input_o\ & ((\KEY_state.s3~q\) # (\KEY_state.s1~q\))) ) ) # ( !\KEY_state.s4~q\ & ( (\KEY[2]~input_o\ & \KEY_state.s3~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000101010001010100000101000001010001010100010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_KEY[2]~input_o\,
	datab => \ALT_INV_KEY_state.s1~q\,
	datac => \ALT_INV_KEY_state.s3~q\,
	datae => \ALT_INV_KEY_state.s4~q\,
	combout => \KEY_state.s4~0_combout\);

-- Location: FF_X36_Y1_N53
\KEY_state.s4\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \KEY_state.s4~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY_state.s4~q\);

-- Location: LABCELL_X36_Y1_N0
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = ( \LED[0]~reg0_q\ & ( \KEY_state.s3~q\ ) ) # ( !\LED[0]~reg0_q\ & ( \KEY_state.s3~q\ ) ) # ( \LED[0]~reg0_q\ & ( !\KEY_state.s3~q\ & ( (\KEY_state.s2~q\) # (\KEY_state.s4~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_KEY_state.s4~q\,
	datad => \ALT_INV_KEY_state.s2~q\,
	datae => \ALT_INV_LED[0]~reg0_q\,
	dataf => \ALT_INV_KEY_state.s3~q\,
	combout => \Selector0~0_combout\);

-- Location: FF_X36_Y1_N1
\LED[0]~reg0\ : dffeas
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
	q => \LED[0]~reg0_q\);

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

-- Location: LABCELL_X51_Y36_N0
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


