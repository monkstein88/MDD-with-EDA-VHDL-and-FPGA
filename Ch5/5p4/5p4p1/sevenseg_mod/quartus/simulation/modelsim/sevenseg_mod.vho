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

-- DATE "07/27/2022 15:13:18"

-- 
-- Device: Altera 5CSXFC6D6F31C6 Package FBGA896
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA_LNSIM;
LIBRARY CYCLONEV;
LIBRARY IEEE;
USE ALTERA_LNSIM.ALTERA_LNSIM_COMPONENTS.ALL;
USE CYCLONEV.CYCLONEV_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	sevenseg_mod IS
    PORT (
	ain : IN std_logic_vector(3 DOWNTO 0);
	aout : BUFFER std_logic_vector(6 DOWNTO 0)
	);
END sevenseg_mod;

-- Design Ports Information
-- aout[0]	=>  Location: PIN_AE7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aout[1]	=>  Location: PIN_AG8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aout[2]	=>  Location: PIN_AF5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aout[3]	=>  Location: PIN_AD7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aout[4]	=>  Location: PIN_AF4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aout[5]	=>  Location: PIN_AG3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aout[6]	=>  Location: PIN_AH4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ain[1]	=>  Location: PIN_AC9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ain[0]	=>  Location: PIN_AF10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ain[2]	=>  Location: PIN_AD10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ain[3]	=>  Location: PIN_AE11,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF sevenseg_mod IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_ain : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_aout : std_logic_vector(6 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \ain[3]~input_o\ : std_logic;
SIGNAL \ain[1]~input_o\ : std_logic;
SIGNAL \ain[2]~input_o\ : std_logic;
SIGNAL \ain[0]~input_o\ : std_logic;
SIGNAL \aout~0_combout\ : std_logic;
SIGNAL \aout~1_combout\ : std_logic;
SIGNAL \aout~2_combout\ : std_logic;
SIGNAL \aout~3_combout\ : std_logic;
SIGNAL \aout~4_combout\ : std_logic;
SIGNAL \aout~5_combout\ : std_logic;
SIGNAL \aout~6_combout\ : std_logic;
SIGNAL \ALT_INV_ain[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_ain[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_ain[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_ain[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_aout~2_combout\ : std_logic;

BEGIN

ww_ain <= ain;
aout <= ww_aout;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_ain[3]~input_o\ <= NOT \ain[3]~input_o\;
\ALT_INV_ain[2]~input_o\ <= NOT \ain[2]~input_o\;
\ALT_INV_ain[0]~input_o\ <= NOT \ain[0]~input_o\;
\ALT_INV_ain[1]~input_o\ <= NOT \ain[1]~input_o\;
\ALT_INV_aout~2_combout\ <= NOT \aout~2_combout\;

-- Location: IOOBUF_X6_Y0_N19
\aout[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \aout~0_combout\,
	devoe => ww_devoe,
	o => ww_aout(0));

-- Location: IOOBUF_X8_Y0_N53
\aout[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \aout~1_combout\,
	devoe => ww_devoe,
	o => ww_aout(1));

-- Location: IOOBUF_X8_Y0_N19
\aout[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_aout~2_combout\,
	devoe => ww_devoe,
	o => ww_aout(2));

-- Location: IOOBUF_X6_Y0_N2
\aout[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \aout~3_combout\,
	devoe => ww_devoe,
	o => ww_aout(3));

-- Location: IOOBUF_X8_Y0_N2
\aout[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \aout~4_combout\,
	devoe => ww_devoe,
	o => ww_aout(4));

-- Location: IOOBUF_X6_Y0_N36
\aout[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \aout~5_combout\,
	devoe => ww_devoe,
	o => ww_aout(5));

-- Location: IOOBUF_X6_Y0_N53
\aout[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \aout~6_combout\,
	devoe => ww_devoe,
	o => ww_aout(6));

-- Location: IOIBUF_X4_Y0_N35
\ain[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ain(3),
	o => \ain[3]~input_o\);

-- Location: IOIBUF_X4_Y0_N1
\ain[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ain(1),
	o => \ain[1]~input_o\);

-- Location: IOIBUF_X4_Y0_N18
\ain[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ain(2),
	o => \ain[2]~input_o\);

-- Location: IOIBUF_X4_Y0_N52
\ain[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ain(0),
	o => \ain[0]~input_o\);

-- Location: MLABCELL_X6_Y1_N0
\aout~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \aout~0_combout\ = ( \ain[2]~input_o\ & ( \ain[0]~input_o\ & ( (\ain[3]~input_o\ & !\ain[1]~input_o\) ) ) ) # ( !\ain[2]~input_o\ & ( \ain[0]~input_o\ & ( !\ain[3]~input_o\ $ (\ain[1]~input_o\) ) ) ) # ( \ain[2]~input_o\ & ( !\ain[0]~input_o\ & ( 
-- (!\ain[3]~input_o\ & !\ain[1]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101000001010000010100101101001010101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ain[3]~input_o\,
	datac => \ALT_INV_ain[1]~input_o\,
	datae => \ALT_INV_ain[2]~input_o\,
	dataf => \ALT_INV_ain[0]~input_o\,
	combout => \aout~0_combout\);

-- Location: MLABCELL_X6_Y1_N9
\aout~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \aout~1_combout\ = ( \ain[2]~input_o\ & ( \ain[0]~input_o\ & ( !\ain[1]~input_o\ $ (\ain[3]~input_o\) ) ) ) # ( !\ain[2]~input_o\ & ( \ain[0]~input_o\ & ( (\ain[1]~input_o\ & \ain[3]~input_o\) ) ) ) # ( \ain[2]~input_o\ & ( !\ain[0]~input_o\ & ( 
-- (\ain[3]~input_o\) # (\ain[1]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101011111111100000000010101011010101001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ain[1]~input_o\,
	datad => \ALT_INV_ain[3]~input_o\,
	datae => \ALT_INV_ain[2]~input_o\,
	dataf => \ALT_INV_ain[0]~input_o\,
	combout => \aout~1_combout\);

-- Location: MLABCELL_X6_Y1_N42
\aout~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \aout~2_combout\ = ( \ain[2]~input_o\ & ( \ain[0]~input_o\ & ( (!\ain[3]~input_o\) # (!\ain[1]~input_o\) ) ) ) # ( !\ain[2]~input_o\ & ( \ain[0]~input_o\ ) ) # ( \ain[2]~input_o\ & ( !\ain[0]~input_o\ & ( !\ain[3]~input_o\ ) ) ) # ( !\ain[2]~input_o\ & ( 
-- !\ain[0]~input_o\ & ( (!\ain[1]~input_o\) # (\ain[3]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111010111110101101010101010101011111111111111111111101011111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ain[3]~input_o\,
	datac => \ALT_INV_ain[1]~input_o\,
	datae => \ALT_INV_ain[2]~input_o\,
	dataf => \ALT_INV_ain[0]~input_o\,
	combout => \aout~2_combout\);

-- Location: MLABCELL_X6_Y1_N51
\aout~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \aout~3_combout\ = ( \ain[2]~input_o\ & ( \ain[0]~input_o\ & ( \ain[1]~input_o\ ) ) ) # ( !\ain[2]~input_o\ & ( \ain[0]~input_o\ & ( !\ain[1]~input_o\ ) ) ) # ( \ain[2]~input_o\ & ( !\ain[0]~input_o\ & ( (!\ain[1]~input_o\ & !\ain[3]~input_o\) ) ) ) # ( 
-- !\ain[2]~input_o\ & ( !\ain[0]~input_o\ & ( (\ain[1]~input_o\ & \ain[3]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101101010100000000010101010101010100101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ain[1]~input_o\,
	datad => \ALT_INV_ain[3]~input_o\,
	datae => \ALT_INV_ain[2]~input_o\,
	dataf => \ALT_INV_ain[0]~input_o\,
	combout => \aout~3_combout\);

-- Location: MLABCELL_X6_Y1_N24
\aout~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \aout~4_combout\ = ( \ain[2]~input_o\ & ( \ain[0]~input_o\ & ( !\ain[3]~input_o\ ) ) ) # ( !\ain[2]~input_o\ & ( \ain[0]~input_o\ & ( (!\ain[3]~input_o\) # (!\ain[1]~input_o\) ) ) ) # ( \ain[2]~input_o\ & ( !\ain[0]~input_o\ & ( (!\ain[3]~input_o\ & 
-- !\ain[1]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101000001010000011111010111110101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ain[3]~input_o\,
	datac => \ALT_INV_ain[1]~input_o\,
	datae => \ALT_INV_ain[2]~input_o\,
	dataf => \ALT_INV_ain[0]~input_o\,
	combout => \aout~4_combout\);

-- Location: MLABCELL_X6_Y1_N33
\aout~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \aout~5_combout\ = ( \ain[2]~input_o\ & ( \ain[0]~input_o\ & ( !\ain[1]~input_o\ $ (!\ain[3]~input_o\) ) ) ) # ( !\ain[2]~input_o\ & ( \ain[0]~input_o\ & ( !\ain[3]~input_o\ ) ) ) # ( !\ain[2]~input_o\ & ( !\ain[0]~input_o\ & ( (\ain[1]~input_o\ & 
-- !\ain[3]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100000000000000000000000011111111000000000101010110101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ain[1]~input_o\,
	datad => \ALT_INV_ain[3]~input_o\,
	datae => \ALT_INV_ain[2]~input_o\,
	dataf => \ALT_INV_ain[0]~input_o\,
	combout => \aout~5_combout\);

-- Location: MLABCELL_X6_Y1_N36
\aout~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \aout~6_combout\ = ( \ain[2]~input_o\ & ( \ain[0]~input_o\ & ( (!\ain[3]~input_o\ & \ain[1]~input_o\) ) ) ) # ( !\ain[2]~input_o\ & ( \ain[0]~input_o\ & ( (!\ain[3]~input_o\ & !\ain[1]~input_o\) ) ) ) # ( \ain[2]~input_o\ & ( !\ain[0]~input_o\ & ( 
-- (\ain[3]~input_o\ & !\ain[1]~input_o\) ) ) ) # ( !\ain[2]~input_o\ & ( !\ain[0]~input_o\ & ( (!\ain[3]~input_o\ & !\ain[1]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000010100000101000010100000101000000000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ain[3]~input_o\,
	datac => \ALT_INV_ain[1]~input_o\,
	datae => \ALT_INV_ain[2]~input_o\,
	dataf => \ALT_INV_ain[0]~input_o\,
	combout => \aout~6_combout\);

-- Location: LABCELL_X57_Y15_N3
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


