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

-- DATE "08/13/2022 19:26:44"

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

ENTITY 	Keyboard_Ticker_Display IS
    PORT (
	CLOCK_50M : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	HEX0 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX1 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX2 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX3 : BUFFER std_logic_vector(6 DOWNTO 0);
	ps2_clk : IN std_logic;
	ps2_dat : IN std_logic
	);
END Keyboard_Ticker_Display;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_W25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_V25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AD30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AC29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AA30,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- SW[1]	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AC30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2_dat	=>  Location: PIN_AA25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ps2_clk	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF Keyboard_Ticker_Display IS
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
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_ps2_clk : std_logic;
SIGNAL ww_ps2_dat : std_logic;
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLOCK_50M~input_o\ : std_logic;
SIGNAL \CLOCK_50M~inputCLKENA0_outclk\ : std_logic;
SIGNAL \align[15]~_wirecell_combout\ : std_logic;
SIGNAL \align[1]~feeder_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \KEY[0]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \ps2_clk~input_o\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|init_state~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~2_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|shift~3_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|is_LOW~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|output~combout\ : std_logic;
SIGNAL \ps2_dat~input_o\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[0]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[0]~1_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[0]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[1]~8_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[1]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[2]~7_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[4]~5_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[4]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|done~0_combout\ : std_logic;
SIGNAL \ps2keyboard|done~q\ : std_logic;
SIGNAL \ps2keyboard|ready~feeder_combout\ : std_logic;
SIGNAL \KEYIN.DONE~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \KEYIN.wait_for_ready~q\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
SIGNAL \ack~q\ : std_logic;
SIGNAL \ps2keyboard|ready~q\ : std_logic;
SIGNAL \KEYIN~10_combout\ : std_logic;
SIGNAL \KEYIN.exam_code1~q\ : std_logic;
SIGNAL \ps2keyboard|Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[3]~6_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~2_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[7]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[7]~feeder_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[5]~4_combout\ : std_logic;
SIGNAL \ps2keyboard|rxbuf[6]~3_combout\ : std_logic;
SIGNAL \ps2keyboard|scan_code[6]~feeder_combout\ : std_logic;
SIGNAL \direction~2_combout\ : std_logic;
SIGNAL \go~0_combout\ : std_logic;
SIGNAL \go~q\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[3]~q\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~41_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[4]~q\ : std_logic;
SIGNAL \Add1~42\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[5]~q\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[6]~q\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~57_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[7]~q\ : std_logic;
SIGNAL \Add1~58\ : std_logic;
SIGNAL \Add1~53_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[8]~q\ : std_logic;
SIGNAL \Add1~54\ : std_logic;
SIGNAL \Add1~49_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[9]~q\ : std_logic;
SIGNAL \Add1~50\ : std_logic;
SIGNAL \Add1~65_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[10]~q\ : std_logic;
SIGNAL \Add1~66\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[11]~q\ : std_logic;
SIGNAL \Add1~14\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[12]~q\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[13]~q\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[14]~q\ : std_logic;
SIGNAL \Add1~2\ : std_logic;
SIGNAL \Add1~61_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[15]~q\ : std_logic;
SIGNAL \Add1~62\ : std_logic;
SIGNAL \Add1~45_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[16]~q\ : std_logic;
SIGNAL \Add1~46\ : std_logic;
SIGNAL \Add1~81_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[17]~q\ : std_logic;
SIGNAL \Add1~82\ : std_logic;
SIGNAL \Add1~77_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[18]~q\ : std_logic;
SIGNAL \Add1~78\ : std_logic;
SIGNAL \Add1~73_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[19]~q\ : std_logic;
SIGNAL \Add1~74\ : std_logic;
SIGNAL \Add1~69_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[20]~q\ : std_logic;
SIGNAL \LessThan0~5_combout\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \display_clock:loopcount[0]~q\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[1]~q\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \display_clock:loopcount[2]~q\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \display_clock:loopcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \display_clock:loopcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \display_clock:loopcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \LessThan0~4_combout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \switchcount~1_combout\ : std_logic;
SIGNAL \display_clock:switchcount[0]~q\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \switchcount~3_combout\ : std_logic;
SIGNAL \display_clock:switchcount[2]~q\ : std_logic;
SIGNAL \LessThan1~1_combout\ : std_logic;
SIGNAL \switchcount~0_combout\ : std_logic;
SIGNAL \display_clock:switchcount[1]~q\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \switchcount~2_combout\ : std_logic;
SIGNAL \display_clock:switchcount[3]~q\ : std_logic;
SIGNAL \LessThan1~2_combout\ : std_logic;
SIGNAL \slow_clock~0_combout\ : std_logic;
SIGNAL \slow_clock~q\ : std_logic;
SIGNAL \TICKER.init2~q\ : std_logic;
SIGNAL \TICKER.shift2~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \TICKER.init1~q\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \TICKER.init2~DUPLICATE_q\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \TICKER.shift1~q\ : std_logic;
SIGNAL \align[1]~DUPLICATE_q\ : std_logic;
SIGNAL \align[2]~feeder_combout\ : std_logic;
SIGNAL \align[3]~feeder_combout\ : std_logic;
SIGNAL \align[4]~feeder_combout\ : std_logic;
SIGNAL \align[5]~feeder_combout\ : std_logic;
SIGNAL \align[6]~feeder_combout\ : std_logic;
SIGNAL \align[7]~feeder_combout\ : std_logic;
SIGNAL \align[8]~feeder_combout\ : std_logic;
SIGNAL \align[9]~feeder_combout\ : std_logic;
SIGNAL \align[10]~feeder_combout\ : std_logic;
SIGNAL \align[11]~feeder_combout\ : std_logic;
SIGNAL \align[12]~feeder_combout\ : std_logic;
SIGNAL \align[13]~feeder_combout\ : std_logic;
SIGNAL \align[14]~feeder_combout\ : std_logic;
SIGNAL \align[9]~DUPLICATE_q\ : std_logic;
SIGNAL \align[4]~DUPLICATE_q\ : std_logic;
SIGNAL \align~0_combout\ : std_logic;
SIGNAL \shift_dir~1_combout\ : std_logic;
SIGNAL \direction~1_combout\ : std_logic;
SIGNAL \direction~3_combout\ : std_logic;
SIGNAL \direction~0_combout\ : std_logic;
SIGNAL \direction~4_combout\ : std_logic;
SIGNAL \direction~q\ : std_logic;
SIGNAL \shift_dir~2_combout\ : std_logic;
SIGNAL \align[3]~DUPLICATE_q\ : std_logic;
SIGNAL \shift_dir~0_combout\ : std_logic;
SIGNAL \shift_dir~3_combout\ : std_logic;
SIGNAL \shift_dir~q\ : std_logic;
SIGNAL \disp_buf~3_combout\ : std_logic;
SIGNAL \disp_buf[52]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~8_combout\ : std_logic;
SIGNAL \disp_buf[60]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[4]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[4]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~13_combout\ : std_logic;
SIGNAL \disp_buf~18_combout\ : std_logic;
SIGNAL \disp_buf~21_combout\ : std_logic;
SIGNAL \disp_buf~23_combout\ : std_logic;
SIGNAL \disp_buf[16]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~26_combout\ : std_logic;
SIGNAL \disp_buf[24]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[32]~feeder_combout\ : std_logic;
SIGNAL \disp_buf~16_combout\ : std_logic;
SIGNAL \disp_buf[36]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[44]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[48]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[48]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf~2_combout\ : std_logic;
SIGNAL \disp_buf[55]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~6_combout\ : std_logic;
SIGNAL \disp_buf[63]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[7]~feeder_combout\ : std_logic;
SIGNAL \disp_buf~17_combout\ : std_logic;
SIGNAL \disp_buf[11]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[23]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[19]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[19]~feeder_combout\ : std_logic;
SIGNAL \disp_buf~28_combout\ : std_logic;
SIGNAL \disp_buf~25_combout\ : std_logic;
SIGNAL \disp_buf[27]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[35]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~19_combout\ : std_logic;
SIGNAL \disp_buf~15_combout\ : std_logic;
SIGNAL \disp_buf~10_combout\ : std_logic;
SIGNAL \disp_buf[43]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[51]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~0_combout\ : std_logic;
SIGNAL \disp_buf[49]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[57]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[57]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~4_combout\ : std_logic;
SIGNAL \disp_buf~7_combout\ : std_logic;
SIGNAL \disp_buf[61]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[61]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~12_combout\ : std_logic;
SIGNAL \disp_buf[5]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[13]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[17]~feeder_combout\ : std_logic;
SIGNAL \disp_buf~29_combout\ : std_logic;
SIGNAL \disp_buf[21]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[29]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[29]~feeder_combout\ : std_logic;
SIGNAL \disp_buf~20_combout\ : std_logic;
SIGNAL \disp_buf[33]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~11_combout\ : std_logic;
SIGNAL \disp_buf[41]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~1_combout\ : std_logic;
SIGNAL \disp_buf[54]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[58]~feeder_combout\ : std_logic;
SIGNAL \disp_buf~5_combout\ : std_logic;
SIGNAL \disp_buf[62]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[6]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[10]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[14]~feeder_combout\ : std_logic;
SIGNAL \disp_buf[18]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf~22_combout\ : std_logic;
SIGNAL \disp_buf~27_combout\ : std_logic;
SIGNAL \disp_buf~24_combout\ : std_logic;
SIGNAL \disp_buf[26]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[38]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[34]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[34]~feeder_combout\ : std_logic;
SIGNAL \disp_buf~14_combout\ : std_logic;
SIGNAL \disp_buf~9_combout\ : std_logic;
SIGNAL \disp_buf[42]~_wirecell_combout\ : std_logic;
SIGNAL \disp_buf[46]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[50]~feeder_combout\ : std_logic;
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
SIGNAL \disp_buf[60]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[63]~DUPLICATE_q\ : std_logic;
SIGNAL \disp_buf[62]~DUPLICATE_q\ : std_logic;
SIGNAL \display3|aout[0]~0_combout\ : std_logic;
SIGNAL \display3|aout[1]~1_combout\ : std_logic;
SIGNAL \display3|aout[2]~2_combout\ : std_logic;
SIGNAL \display3|aout[3]~3_combout\ : std_logic;
SIGNAL \display3|aout[4]~4_combout\ : std_logic;
SIGNAL \display3|aout[5]~5_combout\ : std_logic;
SIGNAL \display3|aout[6]~6_combout\ : std_logic;
SIGNAL disp_buf : std_logic_vector(63 DOWNTO 0);
SIGNAL align : std_logic_vector(15 DOWNTO 0);
SIGNAL \ps2keyboard|scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ps2keyboard|clk_debounce|shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_TICKER.shift2~q\ : std_logic;
SIGNAL \ALT_INV_direction~q\ : std_logic;
SIGNAL ALT_INV_disp_buf : std_logic_vector(63 DOWNTO 0);
SIGNAL \ALT_INV_shift_dir~q\ : std_logic;
SIGNAL \display3|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display3|ALT_INV_aout[2]~2_combout\ : std_logic;
SIGNAL \display2|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display2|ALT_INV_aout[2]~2_combout\ : std_logic;
SIGNAL \display1|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display1|ALT_INV_aout[2]~2_combout\ : std_logic;
SIGNAL \display0|ALT_INV_aout[3]~3_combout\ : std_logic;
SIGNAL \display0|ALT_INV_aout[2]~2_combout\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[17]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[18]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[19]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[20]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[10]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[15]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[7]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[8]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[9]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[16]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[4]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[6]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[5]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[11]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[12]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[13]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[14]~q\ : std_logic;
SIGNAL ALT_INV_align : std_logic_vector(15 DOWNTO 0);
SIGNAL \ALT_INV_disp_buf[4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_TICKER.init2~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[60]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[61]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[63]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[62]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[57]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[8]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_display_clock:loopcount[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_align[9]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_align[1]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_align[3]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_align[4]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[46]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_disp_buf[48]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_ps2_clk~input_o\ : std_logic;
SIGNAL \ALT_INV_ps2_dat~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_LessThan0~5_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~4_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~3_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_shift\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \ALT_INV_KEYIN.DONE~q\ : std_logic;
SIGNAL \ALT_INV_ack~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_done~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[7]~2_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[1]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[3]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[4]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_init_state~q\ : std_logic;
SIGNAL \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \ALT_INV_Add0~0_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_rxbuf\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_KEYIN.wait_for_ready~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_ready~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[1]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[2]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[3]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[4]~q\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_receiver:index[0]~q\ : std_logic;
SIGNAL \ALT_INV_TICKER.init1~q\ : std_logic;
SIGNAL \ALT_INV_LessThan0~1_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan0~0_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~2_combout\ : std_logic;
SIGNAL \ALT_INV_LessThan1~1_combout\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[2]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[3]~q\ : std_logic;
SIGNAL \ALT_INV_LessThan1~0_combout\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[0]~q\ : std_logic;
SIGNAL \ALT_INV_display_clock:switchcount[1]~q\ : std_logic;
SIGNAL \ALT_INV_direction~3_combout\ : std_logic;
SIGNAL \ALT_INV_direction~2_combout\ : std_logic;
SIGNAL \ALT_INV_direction~1_combout\ : std_logic;
SIGNAL \ps2keyboard|ALT_INV_scan_code\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_direction~0_combout\ : std_logic;
SIGNAL \ALT_INV_KEYIN.exam_code1~q\ : std_logic;
SIGNAL \ALT_INV_TICKER.init2~q\ : std_logic;
SIGNAL \ALT_INV_go~q\ : std_logic;
SIGNAL \ALT_INV_slow_clock~q\ : std_logic;
SIGNAL \ALT_INV_shift_dir~2_combout\ : std_logic;
SIGNAL \ALT_INV_shift_dir~1_combout\ : std_logic;
SIGNAL \ALT_INV_shift_dir~0_combout\ : std_logic;

BEGIN

ww_CLOCK_50M <= CLOCK_50M;
ww_KEY <= KEY;
ww_SW <= SW;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
ww_ps2_clk <= ps2_clk;
ww_ps2_dat <= ps2_dat;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_TICKER.shift2~q\ <= NOT \TICKER.shift2~q\;
\ALT_INV_direction~q\ <= NOT \direction~q\;
ALT_INV_disp_buf(42) <= NOT disp_buf(42);
\ALT_INV_shift_dir~q\ <= NOT \shift_dir~q\;
\display3|ALT_INV_aout[3]~3_combout\ <= NOT \display3|aout[3]~3_combout\;
\display3|ALT_INV_aout[2]~2_combout\ <= NOT \display3|aout[2]~2_combout\;
ALT_INV_disp_buf(60) <= NOT disp_buf(60);
ALT_INV_disp_buf(61) <= NOT disp_buf(61);
ALT_INV_disp_buf(63) <= NOT disp_buf(63);
ALT_INV_disp_buf(62) <= NOT disp_buf(62);
\display2|ALT_INV_aout[3]~3_combout\ <= NOT \display2|aout[3]~3_combout\;
\display2|ALT_INV_aout[2]~2_combout\ <= NOT \display2|aout[2]~2_combout\;
ALT_INV_disp_buf(57) <= NOT disp_buf(57);
\display1|ALT_INV_aout[3]~3_combout\ <= NOT \display1|aout[3]~3_combout\;
\display1|ALT_INV_aout[2]~2_combout\ <= NOT \display1|aout[2]~2_combout\;
ALT_INV_disp_buf(52) <= NOT disp_buf(52);
ALT_INV_disp_buf(55) <= NOT disp_buf(55);
\display0|ALT_INV_aout[3]~3_combout\ <= NOT \display0|aout[3]~3_combout\;
\display0|ALT_INV_aout[2]~2_combout\ <= NOT \display0|aout[2]~2_combout\;
ALT_INV_disp_buf(49) <= NOT disp_buf(49);
ALT_INV_disp_buf(51) <= NOT disp_buf(51);
ALT_INV_disp_buf(20) <= NOT disp_buf(20);
ALT_INV_disp_buf(25) <= NOT disp_buf(25);
ALT_INV_disp_buf(17) <= NOT disp_buf(17);
ALT_INV_disp_buf(19) <= NOT disp_buf(19);
ALT_INV_disp_buf(28) <= NOT disp_buf(28);
ALT_INV_disp_buf(29) <= NOT disp_buf(29);
ALT_INV_disp_buf(31) <= NOT disp_buf(31);
ALT_INV_disp_buf(30) <= NOT disp_buf(30);
ALT_INV_disp_buf(13) <= NOT disp_buf(13);
ALT_INV_disp_buf(15) <= NOT disp_buf(15);
ALT_INV_disp_buf(14) <= NOT disp_buf(14);
ALT_INV_disp_buf(32) <= NOT disp_buf(32);
ALT_INV_disp_buf(34) <= NOT disp_buf(34);
ALT_INV_disp_buf(9) <= NOT disp_buf(9);
ALT_INV_disp_buf(10) <= NOT disp_buf(10);
ALT_INV_disp_buf(37) <= NOT disp_buf(37);
\ALT_INV_display_clock:loopcount[17]~q\ <= NOT \display_clock:loopcount[17]~q\;
\ALT_INV_display_clock:loopcount[18]~q\ <= NOT \display_clock:loopcount[18]~q\;
\ALT_INV_display_clock:loopcount[19]~q\ <= NOT \display_clock:loopcount[19]~q\;
\ALT_INV_display_clock:loopcount[20]~q\ <= NOT \display_clock:loopcount[20]~q\;
\ALT_INV_display_clock:loopcount[10]~q\ <= NOT \display_clock:loopcount[10]~q\;
\ALT_INV_display_clock:loopcount[15]~q\ <= NOT \display_clock:loopcount[15]~q\;
\ALT_INV_display_clock:loopcount[7]~q\ <= NOT \display_clock:loopcount[7]~q\;
\ALT_INV_display_clock:loopcount[8]~q\ <= NOT \display_clock:loopcount[8]~q\;
\ALT_INV_display_clock:loopcount[9]~q\ <= NOT \display_clock:loopcount[9]~q\;
\ALT_INV_display_clock:loopcount[16]~q\ <= NOT \display_clock:loopcount[16]~q\;
\ALT_INV_display_clock:loopcount[4]~q\ <= NOT \display_clock:loopcount[4]~q\;
\ALT_INV_display_clock:loopcount[3]~q\ <= NOT \display_clock:loopcount[3]~q\;
\ALT_INV_display_clock:loopcount[2]~q\ <= NOT \display_clock:loopcount[2]~q\;
\ALT_INV_display_clock:loopcount[1]~q\ <= NOT \display_clock:loopcount[1]~q\;
\ALT_INV_display_clock:loopcount[0]~q\ <= NOT \display_clock:loopcount[0]~q\;
\ALT_INV_display_clock:loopcount[6]~q\ <= NOT \display_clock:loopcount[6]~q\;
\ALT_INV_display_clock:loopcount[5]~q\ <= NOT \display_clock:loopcount[5]~q\;
\ALT_INV_display_clock:loopcount[11]~q\ <= NOT \display_clock:loopcount[11]~q\;
\ALT_INV_display_clock:loopcount[12]~q\ <= NOT \display_clock:loopcount[12]~q\;
\ALT_INV_display_clock:loopcount[13]~q\ <= NOT \display_clock:loopcount[13]~q\;
\ALT_INV_display_clock:loopcount[14]~q\ <= NOT \display_clock:loopcount[14]~q\;
ALT_INV_disp_buf(7) <= NOT disp_buf(7);
ALT_INV_disp_buf(6) <= NOT disp_buf(6);
ALT_INV_disp_buf(40) <= NOT disp_buf(40);
ALT_INV_align(5) <= NOT align(5);
ALT_INV_align(6) <= NOT align(6);
ALT_INV_align(7) <= NOT align(7);
ALT_INV_align(8) <= NOT align(8);
ALT_INV_align(9) <= NOT align(9);
ALT_INV_align(10) <= NOT align(10);
ALT_INV_align(11) <= NOT align(11);
ALT_INV_align(12) <= NOT align(12);
ALT_INV_align(13) <= NOT align(13);
ALT_INV_align(14) <= NOT align(14);
ALT_INV_align(0) <= NOT align(0);
ALT_INV_align(1) <= NOT align(1);
ALT_INV_align(2) <= NOT align(2);
ALT_INV_align(3) <= NOT align(3);
ALT_INV_align(4) <= NOT align(4);
ALT_INV_disp_buf(0) <= NOT disp_buf(0);
ALT_INV_disp_buf(1) <= NOT disp_buf(1);
ALT_INV_disp_buf(3) <= NOT disp_buf(3);
ALT_INV_disp_buf(2) <= NOT disp_buf(2);
ALT_INV_disp_buf(44) <= NOT disp_buf(44);
ALT_INV_disp_buf(45) <= NOT disp_buf(45);
ALT_INV_disp_buf(47) <= NOT disp_buf(47);
ALT_INV_disp_buf(46) <= NOT disp_buf(46);
ALT_INV_disp_buf(56) <= NOT disp_buf(56);
ALT_INV_disp_buf(59) <= NOT disp_buf(59);
ALT_INV_disp_buf(58) <= NOT disp_buf(58);
ALT_INV_disp_buf(53) <= NOT disp_buf(53);
ALT_INV_disp_buf(54) <= NOT disp_buf(54);
ALT_INV_disp_buf(50) <= NOT disp_buf(50);
\ALT_INV_disp_buf[4]~DUPLICATE_q\ <= NOT \disp_buf[4]~DUPLICATE_q\;
\ALT_INV_TICKER.init2~DUPLICATE_q\ <= NOT \TICKER.init2~DUPLICATE_q\;
\ALT_INV_disp_buf[60]~DUPLICATE_q\ <= NOT \disp_buf[60]~DUPLICATE_q\;
\ALT_INV_disp_buf[61]~DUPLICATE_q\ <= NOT \disp_buf[61]~DUPLICATE_q\;
\ALT_INV_disp_buf[63]~DUPLICATE_q\ <= NOT \disp_buf[63]~DUPLICATE_q\;
\ALT_INV_disp_buf[62]~DUPLICATE_q\ <= NOT \disp_buf[62]~DUPLICATE_q\;
\ALT_INV_disp_buf[57]~DUPLICATE_q\ <= NOT \disp_buf[57]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\ <= NOT \display_clock:loopcount[7]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[8]~DUPLICATE_q\ <= NOT \display_clock:loopcount[8]~DUPLICATE_q\;
\ALT_INV_display_clock:loopcount[9]~DUPLICATE_q\ <= NOT \display_clock:loopcount[9]~DUPLICATE_q\;
\ALT_INV_align[9]~DUPLICATE_q\ <= NOT \align[9]~DUPLICATE_q\;
\ALT_INV_align[1]~DUPLICATE_q\ <= NOT \align[1]~DUPLICATE_q\;
\ALT_INV_align[3]~DUPLICATE_q\ <= NOT \align[3]~DUPLICATE_q\;
\ALT_INV_align[4]~DUPLICATE_q\ <= NOT \align[4]~DUPLICATE_q\;
\ALT_INV_disp_buf[46]~DUPLICATE_q\ <= NOT \disp_buf[46]~DUPLICATE_q\;
\ALT_INV_disp_buf[48]~DUPLICATE_q\ <= NOT \disp_buf[48]~DUPLICATE_q\;
\ALT_INV_ps2_clk~input_o\ <= NOT \ps2_clk~input_o\;
\ALT_INV_ps2_dat~input_o\ <= NOT \ps2_dat~input_o\;
\ALT_INV_SW[2]~input_o\ <= NOT \SW[2]~input_o\;
\ALT_INV_SW[3]~input_o\ <= NOT \SW[3]~input_o\;
\ALT_INV_SW[0]~input_o\ <= NOT \SW[0]~input_o\;
\ALT_INV_SW[1]~input_o\ <= NOT \SW[1]~input_o\;
\ALT_INV_LessThan0~5_combout\ <= NOT \LessThan0~5_combout\;
\ALT_INV_LessThan0~4_combout\ <= NOT \LessThan0~4_combout\;
\ALT_INV_LessThan0~3_combout\ <= NOT \LessThan0~3_combout\;
ALT_INV_disp_buf(21) <= NOT disp_buf(21);
ALT_INV_disp_buf(23) <= NOT disp_buf(23);
ALT_INV_disp_buf(22) <= NOT disp_buf(22);
ALT_INV_disp_buf(24) <= NOT disp_buf(24);
ALT_INV_disp_buf(27) <= NOT disp_buf(27);
\ps2keyboard|ALT_INV_Equal1~1_combout\ <= NOT \ps2keyboard|Equal1~1_combout\;
\ps2keyboard|ALT_INV_Equal0~1_combout\ <= NOT \ps2keyboard|Equal0~1_combout\;
\ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\ <= NOT \ps2keyboard|clk_debounce|is_LOW~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\ <= NOT \ps2keyboard|clk_debounce|output_deb~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_shift\(4) <= NOT \ps2keyboard|clk_debounce|shift\(4);
\ps2keyboard|clk_debounce|ALT_INV_shift\(3) <= NOT \ps2keyboard|clk_debounce|shift\(3);
\ps2keyboard|clk_debounce|ALT_INV_shift\(2) <= NOT \ps2keyboard|clk_debounce|shift\(2);
\ps2keyboard|clk_debounce|ALT_INV_shift\(1) <= NOT \ps2keyboard|clk_debounce|shift\(1);
\ps2keyboard|clk_debounce|ALT_INV_shift\(0) <= NOT \ps2keyboard|clk_debounce|shift\(0);
ALT_INV_disp_buf(26) <= NOT disp_buf(26);
ALT_INV_disp_buf(16) <= NOT disp_buf(16);
ALT_INV_disp_buf(18) <= NOT disp_buf(18);
\ALT_INV_KEYIN.DONE~q\ <= NOT \KEYIN.DONE~q\;
\ALT_INV_ack~q\ <= NOT \ack~q\;
\ps2keyboard|ALT_INV_done~q\ <= NOT \ps2keyboard|done~q\;
\ps2keyboard|ALT_INV_rxbuf[7]~2_combout\ <= NOT \ps2keyboard|rxbuf[7]~2_combout\;
\ps2keyboard|ALT_INV_Equal0~0_combout\ <= NOT \ps2keyboard|Equal0~0_combout\;
\ps2keyboard|ALT_INV_receiver:index[1]~0_combout\ <= NOT \ps2keyboard|receiver:index[1]~0_combout\;
\ps2keyboard|ALT_INV_receiver:index[3]~0_combout\ <= NOT \ps2keyboard|receiver:index[3]~0_combout\;
\ps2keyboard|ALT_INV_receiver:index[4]~0_combout\ <= NOT \ps2keyboard|receiver:index[4]~0_combout\;
\ps2keyboard|clk_debounce|ALT_INV_init_state~q\ <= NOT \ps2keyboard|clk_debounce|init_state~q\;
\ps2keyboard|clk_debounce|ALT_INV_output_deb~q\ <= NOT \ps2keyboard|clk_debounce|output_deb~q\;
\ps2keyboard|ALT_INV_rxbuf[7]~0_combout\ <= NOT \ps2keyboard|rxbuf[7]~0_combout\;
\ps2keyboard|ALT_INV_Equal1~0_combout\ <= NOT \ps2keyboard|Equal1~0_combout\;
ALT_INV_disp_buf(12) <= NOT disp_buf(12);
ALT_INV_disp_buf(33) <= NOT disp_buf(33);
ALT_INV_disp_buf(35) <= NOT disp_buf(35);
\ALT_INV_Add0~0_combout\ <= NOT \Add0~0_combout\;
\ps2keyboard|ALT_INV_rxbuf\(1) <= NOT \ps2keyboard|rxbuf\(1);
\ps2keyboard|ALT_INV_rxbuf\(2) <= NOT \ps2keyboard|rxbuf\(2);
\ps2keyboard|ALT_INV_rxbuf\(3) <= NOT \ps2keyboard|rxbuf\(3);
\ps2keyboard|ALT_INV_rxbuf\(4) <= NOT \ps2keyboard|rxbuf\(4);
\ALT_INV_KEYIN.wait_for_ready~q\ <= NOT \KEYIN.wait_for_ready~q\;
\ps2keyboard|ALT_INV_ready~q\ <= NOT \ps2keyboard|ready~q\;
\ps2keyboard|ALT_INV_rxbuf\(5) <= NOT \ps2keyboard|rxbuf\(5);
\ps2keyboard|ALT_INV_rxbuf\(6) <= NOT \ps2keyboard|rxbuf\(6);
\ps2keyboard|ALT_INV_rxbuf\(7) <= NOT \ps2keyboard|rxbuf\(7);
\ps2keyboard|ALT_INV_receiver:index[1]~q\ <= NOT \ps2keyboard|receiver:index[1]~q\;
\ps2keyboard|ALT_INV_receiver:index[2]~q\ <= NOT \ps2keyboard|receiver:index[2]~q\;
\ps2keyboard|ALT_INV_receiver:index[3]~q\ <= NOT \ps2keyboard|receiver:index[3]~q\;
\ps2keyboard|ALT_INV_receiver:index[4]~q\ <= NOT \ps2keyboard|receiver:index[4]~q\;
\ps2keyboard|ALT_INV_receiver:index[0]~q\ <= NOT \ps2keyboard|receiver:index[0]~q\;
\ps2keyboard|ALT_INV_rxbuf\(0) <= NOT \ps2keyboard|rxbuf\(0);
ALT_INV_disp_buf(8) <= NOT disp_buf(8);
ALT_INV_disp_buf(11) <= NOT disp_buf(11);
ALT_INV_disp_buf(36) <= NOT disp_buf(36);
ALT_INV_disp_buf(39) <= NOT disp_buf(39);
\ALT_INV_TICKER.init1~q\ <= NOT \TICKER.init1~q\;
\ALT_INV_LessThan0~1_combout\ <= NOT \LessThan0~1_combout\;
\ALT_INV_LessThan0~0_combout\ <= NOT \LessThan0~0_combout\;
\ALT_INV_LessThan1~2_combout\ <= NOT \LessThan1~2_combout\;
\ALT_INV_LessThan1~1_combout\ <= NOT \LessThan1~1_combout\;
\ALT_INV_display_clock:switchcount[2]~q\ <= NOT \display_clock:switchcount[2]~q\;
\ALT_INV_display_clock:switchcount[3]~q\ <= NOT \display_clock:switchcount[3]~q\;
\ALT_INV_LessThan1~0_combout\ <= NOT \LessThan1~0_combout\;
\ALT_INV_display_clock:switchcount[0]~q\ <= NOT \display_clock:switchcount[0]~q\;
\ALT_INV_display_clock:switchcount[1]~q\ <= NOT \display_clock:switchcount[1]~q\;
\ALT_INV_direction~3_combout\ <= NOT \direction~3_combout\;
\ALT_INV_direction~2_combout\ <= NOT \direction~2_combout\;
\ALT_INV_direction~1_combout\ <= NOT \direction~1_combout\;
\ps2keyboard|ALT_INV_scan_code\(1) <= NOT \ps2keyboard|scan_code\(1);
\ps2keyboard|ALT_INV_scan_code\(2) <= NOT \ps2keyboard|scan_code\(2);
\ps2keyboard|ALT_INV_scan_code\(3) <= NOT \ps2keyboard|scan_code\(3);
\ps2keyboard|ALT_INV_scan_code\(4) <= NOT \ps2keyboard|scan_code\(4);
\ALT_INV_direction~0_combout\ <= NOT \direction~0_combout\;
\ALT_INV_KEYIN.exam_code1~q\ <= NOT \KEYIN.exam_code1~q\;
\ps2keyboard|ALT_INV_scan_code\(5) <= NOT \ps2keyboard|scan_code\(5);
\ps2keyboard|ALT_INV_scan_code\(6) <= NOT \ps2keyboard|scan_code\(6);
\ps2keyboard|ALT_INV_scan_code\(7) <= NOT \ps2keyboard|scan_code\(7);
\ps2keyboard|ALT_INV_scan_code\(0) <= NOT \ps2keyboard|scan_code\(0);
ALT_INV_disp_buf(38) <= NOT disp_buf(38);
ALT_INV_disp_buf(4) <= NOT disp_buf(4);
ALT_INV_disp_buf(5) <= NOT disp_buf(5);
ALT_INV_disp_buf(41) <= NOT disp_buf(41);
ALT_INV_disp_buf(43) <= NOT disp_buf(43);
\ALT_INV_TICKER.init2~q\ <= NOT \TICKER.init2~q\;
\ALT_INV_go~q\ <= NOT \go~q\;
\ALT_INV_slow_clock~q\ <= NOT \slow_clock~q\;
\ALT_INV_shift_dir~2_combout\ <= NOT \shift_dir~2_combout\;
\ALT_INV_shift_dir~1_combout\ <= NOT \shift_dir~1_combout\;
ALT_INV_align(15) <= NOT align(15);
\ALT_INV_shift_dir~0_combout\ <= NOT \shift_dir~0_combout\;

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
	i => \display0|ALT_INV_aout[2]~2_combout\,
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
	i => \display0|ALT_INV_aout[3]~3_combout\,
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
	i => \display1|ALT_INV_aout[2]~2_combout\,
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
	i => \display1|ALT_INV_aout[3]~3_combout\,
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
	i => \display2|ALT_INV_aout[2]~2_combout\,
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
	i => \display2|ALT_INV_aout[3]~3_combout\,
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
	i => \display3|ALT_INV_aout[2]~2_combout\,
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
	i => \display3|ALT_INV_aout[3]~3_combout\,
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

-- Location: LABCELL_X68_Y4_N45
\align[15]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[15]~_wirecell_combout\ = ( !align(15) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_align(15),
	combout => \align[15]~_wirecell_combout\);

-- Location: LABCELL_X67_Y4_N0
\align[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[1]~feeder_combout\ = align(0)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(0),
	combout => \align[1]~feeder_combout\);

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

-- Location: CLKCTRL_G4
\KEY[0]~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \KEY[0]~input_o\,
	outclk => \KEY[0]~inputCLKENA0_outclk\);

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

-- Location: LABCELL_X88_Y6_N30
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

-- Location: FF_X88_Y6_N32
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

-- Location: FF_X87_Y6_N53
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

-- Location: LABCELL_X88_Y6_N48
\ps2keyboard|clk_debounce|shift~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~0_combout\ = ( \ps2keyboard|clk_debounce|shift\(0) & ( \ps2keyboard|clk_debounce|init_state~q\ ) ) # ( \ps2keyboard|clk_debounce|shift\(0) & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) ) # ( 
-- !\ps2keyboard|clk_debounce|shift\(0) & ( !\ps2keyboard|clk_debounce|init_state~q\ & ( \ps2_clk~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_ps2_clk~input_o\,
	datae => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	combout => \ps2keyboard|clk_debounce|shift~0_combout\);

-- Location: FF_X88_Y6_N50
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

-- Location: LABCELL_X88_Y6_N57
\ps2keyboard|clk_debounce|shift~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~1_combout\ = ( \ps2keyboard|clk_debounce|shift\(1) & ( (\ps2keyboard|clk_debounce|init_state~q\) # (\ps2_clk~input_o\) ) ) # ( !\ps2keyboard|clk_debounce|shift\(1) & ( (\ps2_clk~input_o\ & 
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
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|shift~1_combout\);

-- Location: FF_X88_Y6_N59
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

-- Location: LABCELL_X88_Y6_N9
\ps2keyboard|clk_debounce|shift~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~2_combout\ = ( \ps2_clk~input_o\ & ( (!\ps2keyboard|clk_debounce|init_state~q\) # (\ps2keyboard|clk_debounce|shift\(2)) ) ) # ( !\ps2_clk~input_o\ & ( (\ps2keyboard|clk_debounce|shift\(2) & 
-- \ps2keyboard|clk_debounce|init_state~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001111110011111100111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	datac => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	dataf => \ALT_INV_ps2_clk~input_o\,
	combout => \ps2keyboard|clk_debounce|shift~2_combout\);

-- Location: FF_X87_Y6_N23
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

-- Location: LABCELL_X88_Y6_N15
\ps2keyboard|clk_debounce|shift~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|shift~3_combout\ = ( \ps2_clk~input_o\ & ( (!\ps2keyboard|clk_debounce|init_state~q\) # (\ps2keyboard|clk_debounce|shift\(3)) ) ) # ( !\ps2_clk~input_o\ & ( (\ps2keyboard|clk_debounce|shift\(3) & 
-- \ps2keyboard|clk_debounce|init_state~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001111110011111100111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datac => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	dataf => \ALT_INV_ps2_clk~input_o\,
	combout => \ps2keyboard|clk_debounce|shift~3_combout\);

-- Location: FF_X87_Y6_N38
\ps2keyboard|clk_debounce|shift[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \ps2keyboard|clk_debounce|shift~3_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|shift\(4));

-- Location: LABCELL_X88_Y6_N33
\ps2keyboard|clk_debounce|is_LOW~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|is_LOW~0_combout\ = ( !\ps2keyboard|clk_debounce|shift\(1) & ( (!\ps2keyboard|clk_debounce|shift\(4) & (!\ps2keyboard|clk_debounce|shift\(3) & (!\ps2keyboard|clk_debounce|shift\(0) & !\ps2keyboard|clk_debounce|shift\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|is_LOW~0_combout\);

-- Location: LABCELL_X88_Y6_N12
\ps2keyboard|clk_debounce|output_deb~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~0_combout\ = ( \ps2keyboard|clk_debounce|shift\(1) & ( (\ps2keyboard|clk_debounce|shift\(0) & (\ps2keyboard|clk_debounce|shift\(3) & (\ps2keyboard|clk_debounce|shift\(4) & \ps2keyboard|clk_debounce|shift\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_shift\(0),
	datab => \ps2keyboard|clk_debounce|ALT_INV_shift\(3),
	datac => \ps2keyboard|clk_debounce|ALT_INV_shift\(4),
	datad => \ps2keyboard|clk_debounce|ALT_INV_shift\(2),
	dataf => \ps2keyboard|clk_debounce|ALT_INV_shift\(1),
	combout => \ps2keyboard|clk_debounce|output_deb~0_combout\);

-- Location: LABCELL_X88_Y6_N39
\ps2keyboard|clk_debounce|output_deb~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output_deb~1_combout\ = ( \ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|output_deb~0_combout\ & ( (!\ps2keyboard|clk_debounce|init_state~q\ & ((\ps2_clk~input_o\))) # 
-- (\ps2keyboard|clk_debounce|init_state~q\ & (!\ps2keyboard|clk_debounce|is_LOW~0_combout\)) ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( \ps2keyboard|clk_debounce|output_deb~0_combout\ & ( (!\ps2keyboard|clk_debounce|init_state~q\ & 
-- ((\ps2_clk~input_o\))) # (\ps2keyboard|clk_debounce|init_state~q\ & (!\ps2keyboard|clk_debounce|is_LOW~0_combout\)) ) ) ) # ( \ps2keyboard|clk_debounce|output_deb~q\ & ( !\ps2keyboard|clk_debounce|output_deb~0_combout\ & ( 
-- (!\ps2keyboard|clk_debounce|init_state~q\ & ((\ps2_clk~input_o\))) # (\ps2keyboard|clk_debounce|init_state~q\ & (!\ps2keyboard|clk_debounce|is_LOW~0_combout\)) ) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( 
-- !\ps2keyboard|clk_debounce|output_deb~0_combout\ & ( (!\ps2keyboard|clk_debounce|init_state~q\ & \ps2_clk~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000010101111101000001010111110100000101011111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|clk_debounce|ALT_INV_is_LOW~0_combout\,
	datac => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
	datad => \ALT_INV_ps2_clk~input_o\,
	datae => \ps2keyboard|clk_debounce|ALT_INV_output_deb~q\,
	dataf => \ps2keyboard|clk_debounce|ALT_INV_output_deb~0_combout\,
	combout => \ps2keyboard|clk_debounce|output_deb~1_combout\);

-- Location: FF_X88_Y6_N41
\ps2keyboard|clk_debounce|output_deb\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \ps2keyboard|clk_debounce|output_deb~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|clk_debounce|output_deb~q\);

-- Location: LABCELL_X88_Y6_N54
\ps2keyboard|clk_debounce|output\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|clk_debounce|output~combout\ = LCELL(( \ps2keyboard|clk_debounce|output_deb~q\ & ( (\ps2keyboard|clk_debounce|init_state~q\) # (\ps2_clk~input_o\) ) ) # ( !\ps2keyboard|clk_debounce|output_deb~q\ & ( (\ps2_clk~input_o\ & 
-- !\ps2keyboard|clk_debounce|init_state~q\) ) ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010001000100010001000100010001110111011101110111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_ps2_clk~input_o\,
	datab => \ps2keyboard|clk_debounce|ALT_INV_init_state~q\,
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

-- Location: MLABCELL_X87_Y7_N24
\ps2keyboard|receiver:index[4]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[4]~0_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2_dat~input_o\ & ( (((!\ps2keyboard|receiver:index[2]~q\) # (!\ps2keyboard|receiver:index[1]~q\)) # (\ps2keyboard|receiver:index[3]~q\)) # 
-- (\ps2keyboard|receiver:index[0]~q\) ) ) ) # ( \ps2keyboard|receiver:index[4]~q\ & ( !\ps2_dat~input_o\ ) ) # ( !\ps2keyboard|receiver:index[4]~q\ & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & 
-- (!\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[1]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000111111111111111100000000000000001111111111110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[4]~0_combout\);

-- Location: LABCELL_X88_Y7_N6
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

-- Location: FF_X88_Y7_N8
\ps2keyboard|receiver:index[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|receiver:index[4]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[4]~q\);

-- Location: LABCELL_X88_Y7_N33
\ps2keyboard|receiver:index[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[1]~0_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[1]~q\ ) ) ) # ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[1]~q\ ) ) ) # ( 
-- \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver:index[4]~q\ & (\ps2keyboard|receiver:index[3]~q\))) # (\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[4]~q\) # 
-- ((!\ps2keyboard|receiver:index[3]~q\ & !\ps2keyboard|receiver:index[2]~q\)))) ) ) ) # ( !\ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[4]~q\ & (((!\ps2keyboard|receiver:index[3]~q\ & 
-- !\ps2keyboard|receiver:index[2]~q\)) # (\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|receiver:index[4]~q\ & (!\ps2keyboard|receiver:index[1]~q\ $ ((!\ps2keyboard|receiver:index[3]~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101011001010110010101100100011001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|receiver:index[1]~0_combout\);

-- Location: LABCELL_X88_Y7_N24
\ps2keyboard|receiver:index[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[1]~feeder_combout\ = ( \ps2keyboard|receiver:index[1]~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_receiver:index[1]~0_combout\,
	combout => \ps2keyboard|receiver:index[1]~feeder_combout\);

-- Location: FF_X88_Y7_N26
\ps2keyboard|receiver:index[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|receiver:index[1]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[1]~q\);

-- Location: MLABCELL_X87_Y7_N18
\ps2keyboard|receiver:index[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[0]~0_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|receiver:index[3]~q\)) # (\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[3]~q\ 
-- & ((!\ps2keyboard|receiver:index[2]~q\) # (!\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( !\ps2keyboard|receiver:index[4]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ ) ) ) # ( \ps2keyboard|receiver:index[4]~q\ & ( !\ps2_dat~input_o\ & 
-- ( (!\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|receiver:index[3]~q\)) # (\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & ((!\ps2keyboard|receiver:index[2]~q\) # (!\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( 
-- !\ps2keyboard|receiver:index[4]~q\ & ( !\ps2_dat~input_o\ & ( ((!\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|receiver:index[0]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101011001100110001001010101010101010110011001100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[0]~0_combout\);

-- Location: FF_X88_Y7_N32
\ps2keyboard|receiver:index[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[0]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[0]~q\);

-- Location: MLABCELL_X87_Y7_N12
\ps2keyboard|receiver:index[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[2]~0_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2_dat~input_o\ & ( (!\ps2keyboard|receiver:index[0]~q\ & ((!\ps2keyboard|receiver:index[3]~q\ & (\ps2keyboard|receiver:index[2]~q\ & 
-- !\ps2keyboard|receiver:index[1]~q\)) # (\ps2keyboard|receiver:index[3]~q\ & (!\ps2keyboard|receiver:index[2]~q\ $ (\ps2keyboard|receiver:index[1]~q\))))) # (\ps2keyboard|receiver:index[0]~q\ & (((\ps2keyboard|receiver:index[2]~q\)))) ) ) ) # ( 
-- !\ps2keyboard|receiver:index[4]~q\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[2]~q\ ) ) ) # ( \ps2keyboard|receiver:index[4]~q\ & ( !\ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[2]~q\ $ ((((!\ps2keyboard|receiver:index[3]~q\) # 
-- (\ps2keyboard|receiver:index[1]~q\)) # (\ps2keyboard|receiver:index[0]~q\))) ) ) ) # ( !\ps2keyboard|receiver:index[4]~q\ & ( !\ps2_dat~input_o\ & ( ((!\ps2keyboard|receiver:index[0]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & 
-- !\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|receiver:index[2]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000111100001111001011010000111100001111000011110010110100000111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|receiver:index[2]~0_combout\);

-- Location: FF_X88_Y7_N20
\ps2keyboard|receiver:index[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|receiver:index[2]~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[2]~q\);

-- Location: LABCELL_X88_Y7_N42
\ps2keyboard|receiver:index[3]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|receiver:index[3]~0_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( !\ps2_dat~input_o\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|receiver:index[3]~q\ ) ) ) # ( 
-- \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( (\ps2keyboard|receiver:index[3]~q\ & (((!\ps2keyboard|receiver:index[4]~q\) # (\ps2keyboard|receiver:index[1]~q\)) # (\ps2keyboard|receiver:index[2]~q\))) ) ) ) # ( !\ps2_dat~input_o\ & ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[2]~q\ & ((!\ps2keyboard|receiver:index[1]~q\ & ((!\ps2keyboard|receiver:index[4]~q\))) # (\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|receiver:index[3]~q\)))) # 
-- (\ps2keyboard|receiver:index[2]~q\ & (\ps2keyboard|receiver:index[3]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011001100010011001100110001001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|receiver:index[3]~0_combout\);

-- Location: LABCELL_X88_Y7_N12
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

-- Location: FF_X88_Y7_N14
\ps2keyboard|receiver:index[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|receiver:index[3]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|receiver:index[3]~q\);

-- Location: MLABCELL_X87_Y7_N45
\ps2keyboard|rxbuf[7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~0_combout\ = (\ps2keyboard|receiver:index[3]~q\ & \ps2keyboard|receiver:index[4]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	combout => \ps2keyboard|rxbuf[7]~0_combout\);

-- Location: MLABCELL_X87_Y7_N6
\ps2keyboard|Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~0_combout\ = (\ps2keyboard|receiver:index[2]~q\ & \ps2keyboard|receiver:index[1]~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000100010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	combout => \ps2keyboard|Equal1~0_combout\);

-- Location: MLABCELL_X87_Y6_N39
\ps2keyboard|rxbuf[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[0]~1_combout\ = ( \ps2keyboard|rxbuf\(0) & ( \ps2_dat~input_o\ ) ) # ( !\ps2keyboard|rxbuf\(0) & ( \ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf[7]~0_combout\ & (\ps2keyboard|receiver:index[0]~q\ & \ps2keyboard|Equal1~0_combout\)) ) ) ) # ( 
-- \ps2keyboard|rxbuf\(0) & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|rxbuf[7]~0_combout\) # ((!\ps2keyboard|receiver:index[0]~q\) # (!\ps2keyboard|Equal1~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111101000000000000001011111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datac => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datad => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datae => \ps2keyboard|ALT_INV_rxbuf\(0),
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[0]~1_combout\);

-- Location: FF_X88_Y6_N17
\ps2keyboard|rxbuf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[0]~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(0));

-- Location: LABCELL_X88_Y6_N27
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

-- Location: LABCELL_X88_Y7_N0
\ps2keyboard|scan_code[7]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|scan_code[7]~0_combout\ = ( \ps2_dat~input_o\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( (\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & (\ps2keyboard|receiver:index[1]~q\ & \ps2keyboard|receiver:index[4]~q\))) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|scan_code[7]~0_combout\);

-- Location: FF_X88_Y6_N29
\ps2keyboard|scan_code[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[0]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(0));

-- Location: MLABCELL_X87_Y6_N18
\ps2keyboard|rxbuf[1]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[1]~8_combout\ = ( \ps2keyboard|rxbuf\(1) & ( \ps2_dat~input_o\ ) ) # ( !\ps2keyboard|rxbuf\(1) & ( \ps2_dat~input_o\ & ( (\ps2keyboard|Equal1~0_combout\ & (!\ps2keyboard|receiver:index[0]~q\ & \ps2keyboard|rxbuf[7]~0_combout\)) ) ) ) # 
-- ( \ps2keyboard|rxbuf\(1) & ( !\ps2_dat~input_o\ & ( (!\ps2keyboard|Equal1~0_combout\) # ((!\ps2keyboard|rxbuf[7]~0_combout\) # (\ps2keyboard|receiver:index[0]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110111111101100000100000001001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal1~0_combout\,
	datab => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datac => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datae => \ps2keyboard|ALT_INV_rxbuf\(1),
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[1]~8_combout\);

-- Location: FF_X88_Y6_N11
\ps2keyboard|rxbuf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[1]~8_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(1));

-- Location: LABCELL_X88_Y6_N18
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

-- Location: FF_X88_Y6_N20
\ps2keyboard|scan_code[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[1]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(1));

-- Location: MLABCELL_X87_Y7_N0
\ps2keyboard|rxbuf[2]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[2]~7_combout\ = ( \ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2_dat~input_o\ & ( ((\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|receiver:index[2]~q\ & !\ps2keyboard|receiver:index[1]~q\))) # (\ps2keyboard|rxbuf\(2)) ) ) ) # ( 
-- !\ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(2) ) ) ) # ( \ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2_dat~input_o\ & ( (\ps2keyboard|rxbuf\(2) & ((!\ps2keyboard|receiver:index[0]~q\) # 
-- ((!\ps2keyboard|receiver:index[2]~q\) # (\ps2keyboard|receiver:index[1]~q\)))) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100100011001100110011001100110011011100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_rxbuf\(2),
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ALT_INV_ps2_dat~input_o\,
	combout => \ps2keyboard|rxbuf[2]~7_combout\);

-- Location: FF_X87_Y7_N59
\ps2keyboard|rxbuf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[2]~7_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(2));

-- Location: FF_X88_Y6_N44
\ps2keyboard|scan_code[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(2),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(2));

-- Location: MLABCELL_X87_Y7_N54
\ps2keyboard|rxbuf[4]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[4]~5_combout\ = ( \ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) ) ) # ( !\ps2_dat~input_o\ & ( \ps2keyboard|rxbuf\(4) & ( (!\ps2keyboard|receiver:index[0]~q\) # ((!\ps2keyboard|rxbuf[7]~0_combout\) # ((!\ps2keyboard|receiver:index[1]~q\) 
-- # (\ps2keyboard|receiver:index[2]~q\))) ) ) ) # ( \ps2_dat~input_o\ & ( !\ps2keyboard|rxbuf\(4) & ( (\ps2keyboard|receiver:index[0]~q\ & (\ps2keyboard|rxbuf[7]~0_combout\ & (!\ps2keyboard|receiver:index[2]~q\ & \ps2keyboard|receiver:index[1]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000001000011111111111011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	datab => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datac => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datae => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(4),
	combout => \ps2keyboard|rxbuf[4]~5_combout\);

-- Location: FF_X87_Y7_N41
\ps2keyboard|rxbuf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[4]~5_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(4));

-- Location: LABCELL_X88_Y6_N21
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

-- Location: FF_X88_Y6_N23
\ps2keyboard|scan_code[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[4]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(4));

-- Location: MLABCELL_X87_Y7_N33
\ps2keyboard|Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal1~1_combout\ = ( \ps2keyboard|receiver:index[4]~q\ & ( \ps2keyboard|receiver:index[2]~q\ & ( (\ps2keyboard|receiver:index[1]~q\ & !\ps2keyboard|receiver:index[3]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datae => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|Equal1~1_combout\);

-- Location: MLABCELL_X87_Y7_N9
\ps2keyboard|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~1_combout\ = ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[2]~q\ & (!\ps2keyboard|receiver:index[1]~q\ & (!\ps2keyboard|receiver:index[3]~q\ & !\ps2keyboard|receiver:index[4]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_receiver:index[3]~q\,
	datad => \ps2keyboard|ALT_INV_receiver:index[4]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|Equal0~1_combout\);

-- Location: MLABCELL_X87_Y7_N42
\ps2keyboard|done~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|done~0_combout\ = ( \ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|Equal0~1_combout\ & \ps2keyboard|done~q\) ) ) # ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|Equal0~1_combout\ & (((\ps2keyboard|Equal1~1_combout\ & 
-- \ps2_dat~input_o\)) # (\ps2keyboard|done~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110001001100000011000100110000001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal1~1_combout\,
	datab => \ps2keyboard|ALT_INV_Equal0~1_combout\,
	datac => \ps2keyboard|ALT_INV_done~q\,
	datad => \ALT_INV_ps2_dat~input_o\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|done~0_combout\);

-- Location: FF_X87_Y7_N23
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

-- Location: LABCELL_X88_Y7_N36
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

-- Location: FF_X87_Y6_N16
\KEYIN.DONE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \KEYIN.exam_code1~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEYIN.DONE~q\);

-- Location: MLABCELL_X87_Y6_N30
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = ( \KEYIN.wait_for_ready~q\ & ( !\KEYIN.DONE~q\ ) ) # ( !\KEYIN.wait_for_ready~q\ & ( !\KEYIN.DONE~q\ & ( \ps2keyboard|ready~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_ready~q\,
	datae => \ALT_INV_KEYIN.wait_for_ready~q\,
	dataf => \ALT_INV_KEYIN.DONE~q\,
	combout => \Selector0~0_combout\);

-- Location: FF_X87_Y6_N31
\KEYIN.wait_for_ready\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector0~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEYIN.wait_for_ready~q\);

-- Location: MLABCELL_X87_Y6_N9
\Selector2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = ( \ack~q\ & ( (\KEYIN.wait_for_ready~q\) # (\ps2keyboard|ready~q\) ) ) # ( !\ack~q\ & ( (\KEYIN.wait_for_ready~q\ & !\KEYIN.exam_code1~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000001100000011000001110111011101110111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_ready~q\,
	datab => \ALT_INV_KEYIN.wait_for_ready~q\,
	datac => \ALT_INV_KEYIN.exam_code1~q\,
	dataf => \ALT_INV_ack~q\,
	combout => \Selector2~0_combout\);

-- Location: FF_X87_Y6_N35
ack : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \Selector2~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ack~q\);

-- Location: FF_X88_Y7_N37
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

-- Location: MLABCELL_X87_Y6_N6
\KEYIN~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \KEYIN~10_combout\ = ( !\KEYIN.wait_for_ready~q\ & ( \ps2keyboard|ready~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_ready~q\,
	dataf => \ALT_INV_KEYIN.wait_for_ready~q\,
	combout => \KEYIN~10_combout\);

-- Location: FF_X87_Y6_N8
\KEYIN.exam_code1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \KEYIN~10_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEYIN.exam_code1~q\);

-- Location: LABCELL_X88_Y7_N51
\ps2keyboard|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|Equal0~0_combout\ = ( !\ps2keyboard|receiver:index[0]~q\ & ( !\ps2keyboard|receiver:index[1]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|Equal0~0_combout\);

-- Location: LABCELL_X88_Y7_N21
\ps2keyboard|rxbuf[3]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[3]~6_combout\ = ( \ps2keyboard|receiver:index[2]~q\ & ( (!\ps2keyboard|Equal0~0_combout\ & (((\ps2keyboard|rxbuf\(3))))) # (\ps2keyboard|Equal0~0_combout\ & ((!\ps2keyboard|rxbuf[7]~0_combout\ & ((\ps2keyboard|rxbuf\(3)))) # 
-- (\ps2keyboard|rxbuf[7]~0_combout\ & (\ps2_dat~input_o\)))) ) ) # ( !\ps2keyboard|receiver:index[2]~q\ & ( \ps2keyboard|rxbuf\(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000001111110110000000111111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datad => \ps2keyboard|ALT_INV_rxbuf\(3),
	dataf => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	combout => \ps2keyboard|rxbuf[3]~6_combout\);

-- Location: FF_X88_Y7_N5
\ps2keyboard|rxbuf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[3]~6_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(3));

-- Location: FF_X88_Y6_N2
\ps2keyboard|scan_code[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(3),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(3));

-- Location: LABCELL_X88_Y7_N18
\ps2keyboard|rxbuf[7]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~2_combout\ = ( \ps2keyboard|rxbuf\(7) & ( (!\ps2keyboard|Equal0~0_combout\) # (((!\ps2keyboard|rxbuf[7]~0_combout\) # (\ps2keyboard|receiver:index[2]~q\)) # (\ps2_dat~input_o\)) ) ) # ( !\ps2keyboard|rxbuf\(7) & ( 
-- (\ps2keyboard|Equal0~0_combout\ & (\ps2_dat~input_o\ & (\ps2keyboard|rxbuf[7]~0_combout\ & !\ps2keyboard|receiver:index[2]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000000000000010000000011111011111111111111101111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_Equal0~0_combout\,
	datab => \ALT_INV_ps2_dat~input_o\,
	datac => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	datad => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	dataf => \ps2keyboard|ALT_INV_rxbuf\(7),
	combout => \ps2keyboard|rxbuf[7]~2_combout\);

-- Location: LABCELL_X88_Y7_N9
\ps2keyboard|rxbuf[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[7]~feeder_combout\ = ( \ps2keyboard|rxbuf[7]~2_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ps2keyboard|ALT_INV_rxbuf[7]~2_combout\,
	combout => \ps2keyboard|rxbuf[7]~feeder_combout\);

-- Location: FF_X88_Y7_N11
\ps2keyboard|rxbuf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|rxbuf[7]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(7));

-- Location: LABCELL_X88_Y6_N24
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

-- Location: FF_X88_Y6_N26
\ps2keyboard|scan_code[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[7]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(7));

-- Location: MLABCELL_X87_Y7_N36
\ps2keyboard|rxbuf[5]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[5]~4_combout\ = ( \ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) ) # ( 
-- \ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[2]~q\ & ((!\ps2keyboard|receiver:index[1]~q\ & (\ps2keyboard|rxbuf\(5))) # (\ps2keyboard|receiver:index[1]~q\ & ((\ps2_dat~input_o\))))) # 
-- (\ps2keyboard|receiver:index[2]~q\ & (((\ps2keyboard|rxbuf\(5))))) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(5) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011010010111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(5),
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|rxbuf[5]~4_combout\);

-- Location: FF_X87_Y7_N29
\ps2keyboard|rxbuf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[5]~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(5));

-- Location: FF_X87_Y6_N2
\ps2keyboard|scan_code[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf\(5),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(5));

-- Location: MLABCELL_X87_Y7_N48
\ps2keyboard|rxbuf[6]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \ps2keyboard|rxbuf[6]~3_combout\ = ( \ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2keyboard|receiver:index[0]~q\ & ( (!\ps2keyboard|receiver:index[2]~q\ & ((!\ps2keyboard|receiver:index[1]~q\ & ((\ps2_dat~input_o\))) # (\ps2keyboard|receiver:index[1]~q\ & 
-- (\ps2keyboard|rxbuf\(6))))) # (\ps2keyboard|receiver:index[2]~q\ & (((\ps2keyboard|rxbuf\(6))))) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( \ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(6) ) ) ) # ( \ps2keyboard|rxbuf[7]~0_combout\ & ( 
-- !\ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(6) ) ) ) # ( !\ps2keyboard|rxbuf[7]~0_combout\ & ( !\ps2keyboard|receiver:index[0]~q\ & ( \ps2keyboard|rxbuf\(6) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000011110001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_receiver:index[2]~q\,
	datab => \ps2keyboard|ALT_INV_receiver:index[1]~q\,
	datac => \ps2keyboard|ALT_INV_rxbuf\(6),
	datad => \ALT_INV_ps2_dat~input_o\,
	datae => \ps2keyboard|ALT_INV_rxbuf[7]~0_combout\,
	dataf => \ps2keyboard|ALT_INV_receiver:index[0]~q\,
	combout => \ps2keyboard|rxbuf[6]~3_combout\);

-- Location: FF_X88_Y6_N8
\ps2keyboard|rxbuf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	asdata => \ps2keyboard|rxbuf[6]~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|rxbuf\(6));

-- Location: LABCELL_X88_Y6_N45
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

-- Location: FF_X88_Y6_N47
\ps2keyboard|scan_code[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ps2keyboard|clk_debounce|output~combout\,
	d => \ps2keyboard|scan_code[6]~feeder_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \ps2keyboard|scan_code[7]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \ps2keyboard|scan_code\(6));

-- Location: MLABCELL_X87_Y6_N54
\direction~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~2_combout\ = ( \ps2keyboard|scan_code\(5) & ( \ps2keyboard|scan_code\(6) & ( (\ps2keyboard|scan_code\(4) & (\KEYIN.exam_code1~q\ & (!\ps2keyboard|scan_code\(3) & !\ps2keyboard|scan_code\(7)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000001000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(4),
	datab => \ALT_INV_KEYIN.exam_code1~q\,
	datac => \ps2keyboard|ALT_INV_scan_code\(3),
	datad => \ps2keyboard|ALT_INV_scan_code\(7),
	datae => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ps2keyboard|ALT_INV_scan_code\(6),
	combout => \direction~2_combout\);

-- Location: LABCELL_X85_Y6_N6
\go~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \go~0_combout\ = ( \go~q\ & ( \direction~2_combout\ & ( ((!\ps2keyboard|scan_code\(1)) # (\ps2keyboard|scan_code\(2))) # (\ps2keyboard|scan_code\(0)) ) ) ) # ( !\go~q\ & ( \direction~2_combout\ & ( (\ps2keyboard|scan_code\(0) & 
-- (!\ps2keyboard|scan_code\(1) & \ps2keyboard|scan_code\(2))) ) ) ) # ( \go~q\ & ( !\direction~2_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000001100001111001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	datac => \ps2keyboard|ALT_INV_scan_code\(1),
	datad => \ps2keyboard|ALT_INV_scan_code\(2),
	datae => \ALT_INV_go~q\,
	dataf => \ALT_INV_direction~2_combout\,
	combout => \go~0_combout\);

-- Location: FF_X85_Y6_N7
go : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \go~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \go~q\);

-- Location: MLABCELL_X87_Y9_N0
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( \display_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))
-- \Add1~26\ = CARRY(( \display_clock:loopcount[0]~q\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[0]~q\,
	cin => GND,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\);

-- Location: MLABCELL_X87_Y9_N6
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( \display_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add1~30\ ))
-- \Add1~34\ = CARRY(( \display_clock:loopcount[2]~q\ ) + ( GND ) + ( \Add1~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[2]~q\,
	cin => \Add1~30\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\);

-- Location: MLABCELL_X87_Y9_N9
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( \display_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add1~34\ ))
-- \Add1~38\ = CARRY(( \display_clock:loopcount[3]~q\ ) + ( GND ) + ( \Add1~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[3]~q\,
	cin => \Add1~34\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\);

-- Location: FF_X87_Y9_N11
\display_clock:loopcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~37_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[3]~q\);

-- Location: MLABCELL_X87_Y9_N12
\Add1~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~41_sumout\ = SUM(( \display_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add1~38\ ))
-- \Add1~42\ = CARRY(( \display_clock:loopcount[4]~q\ ) + ( GND ) + ( \Add1~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[4]~q\,
	cin => \Add1~38\,
	sumout => \Add1~41_sumout\,
	cout => \Add1~42\);

-- Location: FF_X87_Y9_N14
\display_clock:loopcount[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~41_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[4]~q\);

-- Location: MLABCELL_X87_Y9_N15
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( \display_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add1~42\ ))
-- \Add1~18\ = CARRY(( \display_clock:loopcount[5]~q\ ) + ( GND ) + ( \Add1~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[5]~q\,
	cin => \Add1~42\,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\);

-- Location: FF_X87_Y9_N16
\display_clock:loopcount[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~17_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[5]~q\);

-- Location: MLABCELL_X87_Y9_N18
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( \display_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add1~18\ ))
-- \Add1~22\ = CARRY(( \display_clock:loopcount[6]~q\ ) + ( GND ) + ( \Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[6]~q\,
	cin => \Add1~18\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\);

-- Location: FF_X87_Y9_N20
\display_clock:loopcount[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~21_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[6]~q\);

-- Location: MLABCELL_X87_Y9_N21
\Add1~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~57_sumout\ = SUM(( \display_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add1~22\ ))
-- \Add1~58\ = CARRY(( \display_clock:loopcount[7]~q\ ) + ( GND ) + ( \Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[7]~q\,
	cin => \Add1~22\,
	sumout => \Add1~57_sumout\,
	cout => \Add1~58\);

-- Location: FF_X87_Y9_N23
\display_clock:loopcount[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~57_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[7]~q\);

-- Location: MLABCELL_X87_Y9_N24
\Add1~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~53_sumout\ = SUM(( \display_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add1~58\ ))
-- \Add1~54\ = CARRY(( \display_clock:loopcount[8]~q\ ) + ( GND ) + ( \Add1~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[8]~q\,
	cin => \Add1~58\,
	sumout => \Add1~53_sumout\,
	cout => \Add1~54\);

-- Location: FF_X87_Y9_N26
\display_clock:loopcount[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~53_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[8]~q\);

-- Location: MLABCELL_X87_Y9_N27
\Add1~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~49_sumout\ = SUM(( \display_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add1~54\ ))
-- \Add1~50\ = CARRY(( \display_clock:loopcount[9]~q\ ) + ( GND ) + ( \Add1~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[9]~q\,
	cin => \Add1~54\,
	sumout => \Add1~49_sumout\,
	cout => \Add1~50\);

-- Location: FF_X87_Y9_N29
\display_clock:loopcount[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~49_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[9]~q\);

-- Location: MLABCELL_X87_Y8_N0
\Add1~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~65_sumout\ = SUM(( \display_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add1~50\ ))
-- \Add1~66\ = CARRY(( \display_clock:loopcount[10]~q\ ) + ( GND ) + ( \Add1~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[10]~q\,
	cin => \Add1~50\,
	sumout => \Add1~65_sumout\,
	cout => \Add1~66\);

-- Location: FF_X87_Y8_N2
\display_clock:loopcount[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~65_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[10]~q\);

-- Location: MLABCELL_X87_Y8_N3
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( \display_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add1~66\ ))
-- \Add1~14\ = CARRY(( \display_clock:loopcount[11]~q\ ) + ( GND ) + ( \Add1~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[11]~q\,
	cin => \Add1~66\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\);

-- Location: FF_X87_Y8_N5
\display_clock:loopcount[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~13_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[11]~q\);

-- Location: MLABCELL_X87_Y8_N6
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( \display_clock:loopcount[12]~q\ ) + ( GND ) + ( \Add1~14\ ))
-- \Add1~10\ = CARRY(( \display_clock:loopcount[12]~q\ ) + ( GND ) + ( \Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[12]~q\,
	cin => \Add1~14\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\);

-- Location: FF_X87_Y8_N8
\display_clock:loopcount[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~9_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[12]~q\);

-- Location: MLABCELL_X87_Y8_N9
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( \display_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add1~10\ ))
-- \Add1~6\ = CARRY(( \display_clock:loopcount[13]~q\ ) + ( GND ) + ( \Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[13]~q\,
	cin => \Add1~10\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\);

-- Location: FF_X87_Y8_N11
\display_clock:loopcount[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~5_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[13]~q\);

-- Location: MLABCELL_X87_Y8_N12
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( \display_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add1~6\ ))
-- \Add1~2\ = CARRY(( \display_clock:loopcount[14]~q\ ) + ( GND ) + ( \Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[14]~q\,
	cin => \Add1~6\,
	sumout => \Add1~1_sumout\,
	cout => \Add1~2\);

-- Location: FF_X87_Y8_N14
\display_clock:loopcount[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~1_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[14]~q\);

-- Location: MLABCELL_X87_Y8_N15
\Add1~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~61_sumout\ = SUM(( \display_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add1~2\ ))
-- \Add1~62\ = CARRY(( \display_clock:loopcount[15]~q\ ) + ( GND ) + ( \Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[15]~q\,
	cin => \Add1~2\,
	sumout => \Add1~61_sumout\,
	cout => \Add1~62\);

-- Location: FF_X87_Y8_N17
\display_clock:loopcount[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~61_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[15]~q\);

-- Location: MLABCELL_X87_Y8_N18
\Add1~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~45_sumout\ = SUM(( \display_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add1~62\ ))
-- \Add1~46\ = CARRY(( \display_clock:loopcount[16]~q\ ) + ( GND ) + ( \Add1~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[16]~q\,
	cin => \Add1~62\,
	sumout => \Add1~45_sumout\,
	cout => \Add1~46\);

-- Location: FF_X87_Y8_N20
\display_clock:loopcount[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~45_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[16]~q\);

-- Location: MLABCELL_X87_Y8_N21
\Add1~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~81_sumout\ = SUM(( \display_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add1~46\ ))
-- \Add1~82\ = CARRY(( \display_clock:loopcount[17]~q\ ) + ( GND ) + ( \Add1~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[17]~q\,
	cin => \Add1~46\,
	sumout => \Add1~81_sumout\,
	cout => \Add1~82\);

-- Location: FF_X87_Y8_N23
\display_clock:loopcount[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~81_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[17]~q\);

-- Location: MLABCELL_X87_Y8_N24
\Add1~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~77_sumout\ = SUM(( \display_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add1~82\ ))
-- \Add1~78\ = CARRY(( \display_clock:loopcount[18]~q\ ) + ( GND ) + ( \Add1~82\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:loopcount[18]~q\,
	cin => \Add1~82\,
	sumout => \Add1~77_sumout\,
	cout => \Add1~78\);

-- Location: FF_X87_Y8_N26
\display_clock:loopcount[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~77_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[18]~q\);

-- Location: MLABCELL_X87_Y8_N27
\Add1~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~73_sumout\ = SUM(( \display_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add1~78\ ))
-- \Add1~74\ = CARRY(( \display_clock:loopcount[19]~q\ ) + ( GND ) + ( \Add1~78\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[19]~q\,
	cin => \Add1~78\,
	sumout => \Add1~73_sumout\,
	cout => \Add1~74\);

-- Location: FF_X87_Y8_N29
\display_clock:loopcount[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~73_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[19]~q\);

-- Location: MLABCELL_X87_Y8_N30
\Add1~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~69_sumout\ = SUM(( \display_clock:loopcount[20]~q\ ) + ( GND ) + ( \Add1~74\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[20]~q\,
	cin => \Add1~74\,
	sumout => \Add1~69_sumout\);

-- Location: FF_X87_Y8_N32
\display_clock:loopcount[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~69_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[20]~q\);

-- Location: MLABCELL_X87_Y8_N54
\LessThan0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~5_combout\ = ( \display_clock:loopcount[11]~q\ & ( \display_clock:loopcount[15]~q\ ) ) # ( !\display_clock:loopcount[11]~q\ & ( \display_clock:loopcount[15]~q\ & ( (((\display_clock:loopcount[14]~q\) # (\display_clock:loopcount[10]~q\)) # 
-- (\display_clock:loopcount[13]~q\)) # (\display_clock:loopcount[12]~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[12]~q\,
	datab => \ALT_INV_display_clock:loopcount[13]~q\,
	datac => \ALT_INV_display_clock:loopcount[10]~q\,
	datad => \ALT_INV_display_clock:loopcount[14]~q\,
	datae => \ALT_INV_display_clock:loopcount[11]~q\,
	dataf => \ALT_INV_display_clock:loopcount[15]~q\,
	combout => \LessThan0~5_combout\);

-- Location: MLABCELL_X87_Y8_N42
\LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = ( \display_clock:loopcount[19]~q\ & ( \display_clock:loopcount[16]~q\ & ( (\display_clock:loopcount[17]~q\ & (\display_clock:loopcount[20]~q\ & \display_clock:loopcount[18]~q\)) ) ) ) # ( \display_clock:loopcount[19]~q\ & ( 
-- !\display_clock:loopcount[16]~q\ & ( (\display_clock:loopcount[17]~q\ & (\display_clock:loopcount[20]~q\ & (\display_clock:loopcount[18]~q\ & \LessThan0~5_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000100000000000000000000000100000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[17]~q\,
	datab => \ALT_INV_display_clock:loopcount[20]~q\,
	datac => \ALT_INV_display_clock:loopcount[18]~q\,
	datad => \ALT_INV_LessThan0~5_combout\,
	datae => \ALT_INV_display_clock:loopcount[19]~q\,
	dataf => \ALT_INV_display_clock:loopcount[16]~q\,
	combout => \LessThan0~1_combout\);

-- Location: MLABCELL_X87_Y6_N0
\LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = ( !\LessThan0~0_combout\ & ( \LessThan0~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_LessThan0~1_combout\,
	dataf => \ALT_INV_LessThan0~0_combout\,
	combout => \LessThan0~2_combout\);

-- Location: FF_X87_Y9_N2
\display_clock:loopcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~25_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[0]~q\);

-- Location: MLABCELL_X87_Y9_N3
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( \display_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add1~26\ ))
-- \Add1~30\ = CARRY(( \display_clock:loopcount[1]~q\ ) + ( GND ) + ( \Add1~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[1]~q\,
	cin => \Add1~26\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\);

-- Location: FF_X87_Y9_N5
\display_clock:loopcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~29_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[1]~q\);

-- Location: FF_X87_Y9_N7
\display_clock:loopcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~33_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[2]~q\);

-- Location: MLABCELL_X87_Y9_N54
\LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = ( \display_clock:loopcount[0]~q\ & ( \display_clock:loopcount[6]~q\ & ( (\display_clock:loopcount[2]~q\ & (\display_clock:loopcount[4]~q\ & (\display_clock:loopcount[1]~q\ & \display_clock:loopcount[3]~q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_display_clock:loopcount[2]~q\,
	datab => \ALT_INV_display_clock:loopcount[4]~q\,
	datac => \ALT_INV_display_clock:loopcount[1]~q\,
	datad => \ALT_INV_display_clock:loopcount[3]~q\,
	datae => \ALT_INV_display_clock:loopcount[0]~q\,
	dataf => \ALT_INV_display_clock:loopcount[6]~q\,
	combout => \LessThan0~3_combout\);

-- Location: FF_X87_Y9_N25
\display_clock:loopcount[8]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~53_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[8]~DUPLICATE_q\);

-- Location: FF_X87_Y9_N22
\display_clock:loopcount[7]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~57_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[7]~DUPLICATE_q\);

-- Location: FF_X87_Y9_N28
\display_clock:loopcount[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Add1~49_sumout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sclr => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:loopcount[9]~DUPLICATE_q\);

-- Location: MLABCELL_X87_Y8_N48
\LessThan0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~4_combout\ = ( !\display_clock:loopcount[11]~q\ & ( !\display_clock:loopcount[9]~DUPLICATE_q\ & ( (!\display_clock:loopcount[8]~DUPLICATE_q\ & (!\display_clock:loopcount[16]~q\ & !\display_clock:loopcount[7]~DUPLICATE_q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_display_clock:loopcount[8]~DUPLICATE_q\,
	datac => \ALT_INV_display_clock:loopcount[16]~q\,
	datad => \ALT_INV_display_clock:loopcount[7]~DUPLICATE_q\,
	datae => \ALT_INV_display_clock:loopcount[11]~q\,
	dataf => \ALT_INV_display_clock:loopcount[9]~DUPLICATE_q\,
	combout => \LessThan0~4_combout\);

-- Location: MLABCELL_X87_Y8_N36
\LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = ( \display_clock:loopcount[5]~q\ & ( !\display_clock:loopcount[12]~q\ & ( (!\LessThan0~3_combout\ & (!\display_clock:loopcount[13]~q\ & (\LessThan0~4_combout\ & !\display_clock:loopcount[14]~q\))) ) ) ) # ( 
-- !\display_clock:loopcount[5]~q\ & ( !\display_clock:loopcount[12]~q\ & ( (!\display_clock:loopcount[13]~q\ & (\LessThan0~4_combout\ & !\display_clock:loopcount[14]~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000000000000010000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~3_combout\,
	datab => \ALT_INV_display_clock:loopcount[13]~q\,
	datac => \ALT_INV_LessThan0~4_combout\,
	datad => \ALT_INV_display_clock:loopcount[14]~q\,
	datae => \ALT_INV_display_clock:loopcount[5]~q\,
	dataf => \ALT_INV_display_clock:loopcount[12]~q\,
	combout => \LessThan0~0_combout\);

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

-- Location: MLABCELL_X87_Y9_N39
\switchcount~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~1_combout\ = ( \LessThan1~2_combout\ & ( !\display_clock:switchcount[0]~q\ ) ) # ( !\LessThan1~2_combout\ & ( (\LessThan1~0_combout\ & (\LessThan1~1_combout\ & !\display_clock:switchcount[0]~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000000000000110000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_LessThan1~0_combout\,
	datac => \ALT_INV_LessThan1~1_combout\,
	datad => \ALT_INV_display_clock:switchcount[0]~q\,
	dataf => \ALT_INV_LessThan1~2_combout\,
	combout => \switchcount~1_combout\);

-- Location: FF_X87_Y9_N41
\display_clock:switchcount[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[0]~q\);

-- Location: LABCELL_X88_Y9_N30
\Add0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = ( \display_clock:switchcount[1]~q\ & ( \display_clock:switchcount[0]~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_display_clock:switchcount[0]~q\,
	datae => \ALT_INV_display_clock:switchcount[1]~q\,
	combout => \Add0~0_combout\);

-- Location: MLABCELL_X87_Y9_N30
\switchcount~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~3_combout\ = ( \Add0~0_combout\ & ( (!\display_clock:switchcount[2]~q\ & (((\LessThan1~1_combout\ & \LessThan1~0_combout\)) # (\LessThan1~2_combout\))) ) ) # ( !\Add0~0_combout\ & ( (\display_clock:switchcount[2]~q\ & (((\LessThan1~1_combout\ 
-- & \LessThan1~0_combout\)) # (\LessThan1~2_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010111000000000101011101010111000000000101011100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~2_combout\,
	datab => \ALT_INV_LessThan1~1_combout\,
	datac => \ALT_INV_LessThan1~0_combout\,
	datad => \ALT_INV_display_clock:switchcount[2]~q\,
	dataf => \ALT_INV_Add0~0_combout\,
	combout => \switchcount~3_combout\);

-- Location: FF_X87_Y9_N32
\display_clock:switchcount[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[2]~q\);

-- Location: MLABCELL_X87_Y9_N48
\LessThan1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~1_combout\ = ( \display_clock:switchcount[2]~q\ & ( (\SW[2]~input_o\ & (!\SW[3]~input_o\ $ (\display_clock:switchcount[3]~q\))) ) ) # ( !\display_clock:switchcount[2]~q\ & ( (!\SW[2]~input_o\ & (!\SW[3]~input_o\ $ 
-- (\display_clock:switchcount[3]~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001000010010000100100001001000000001001000010010000100100001001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[3]~input_o\,
	datab => \ALT_INV_display_clock:switchcount[3]~q\,
	datac => \ALT_INV_SW[2]~input_o\,
	dataf => \ALT_INV_display_clock:switchcount[2]~q\,
	combout => \LessThan1~1_combout\);

-- Location: MLABCELL_X87_Y9_N33
\switchcount~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~0_combout\ = ( \display_clock:switchcount[0]~q\ & ( (!\display_clock:switchcount[1]~q\ & (((\LessThan1~1_combout\ & \LessThan1~0_combout\)) # (\LessThan1~2_combout\))) ) ) # ( !\display_clock:switchcount[0]~q\ & ( 
-- (\display_clock:switchcount[1]~q\ & (((\LessThan1~1_combout\ & \LessThan1~0_combout\)) # (\LessThan1~2_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010111000000000101011101010111000000000101011100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan1~2_combout\,
	datab => \ALT_INV_LessThan1~1_combout\,
	datac => \ALT_INV_LessThan1~0_combout\,
	datad => \ALT_INV_display_clock:switchcount[1]~q\,
	dataf => \ALT_INV_display_clock:switchcount[0]~q\,
	combout => \switchcount~0_combout\);

-- Location: FF_X87_Y9_N35
\display_clock:switchcount[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[1]~q\);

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

-- Location: MLABCELL_X87_Y9_N36
\LessThan1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = ( \display_clock:switchcount[0]~q\ & ( (!\display_clock:switchcount[1]~q\ & \SW[1]~input_o\) ) ) # ( !\display_clock:switchcount[0]~q\ & ( (!\SW[0]~input_o\ & (!\display_clock:switchcount[1]~q\ & \SW[1]~input_o\)) # 
-- (\SW[0]~input_o\ & ((!\display_clock:switchcount[1]~q\) # (\SW[1]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000011110101010100001111010100000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[0]~input_o\,
	datac => \ALT_INV_display_clock:switchcount[1]~q\,
	datad => \ALT_INV_SW[1]~input_o\,
	dataf => \ALT_INV_display_clock:switchcount[0]~q\,
	combout => \LessThan1~0_combout\);

-- Location: MLABCELL_X87_Y9_N42
\switchcount~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \switchcount~2_combout\ = ( \display_clock:switchcount[3]~q\ & ( \display_clock:switchcount[2]~q\ & ( (\SW[3]~input_o\ & (\LessThan1~0_combout\ & (!\Add0~0_combout\ & \SW[2]~input_o\))) ) ) ) # ( !\display_clock:switchcount[3]~q\ & ( 
-- \display_clock:switchcount[2]~q\ & ( (\Add0~0_combout\ & (((\LessThan1~0_combout\ & \SW[2]~input_o\)) # (\SW[3]~input_o\))) ) ) ) # ( \display_clock:switchcount[3]~q\ & ( !\display_clock:switchcount[2]~q\ & ( (\SW[3]~input_o\ & ((\SW[2]~input_o\) # 
-- (\LessThan1~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000100010101010100000101000001110000000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[3]~input_o\,
	datab => \ALT_INV_LessThan1~0_combout\,
	datac => \ALT_INV_Add0~0_combout\,
	datad => \ALT_INV_SW[2]~input_o\,
	datae => \ALT_INV_display_clock:switchcount[3]~q\,
	dataf => \ALT_INV_display_clock:switchcount[2]~q\,
	combout => \switchcount~2_combout\);

-- Location: FF_X87_Y9_N44
\display_clock:switchcount[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \switchcount~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \LessThan0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \display_clock:switchcount[3]~q\);

-- Location: MLABCELL_X87_Y9_N51
\LessThan1~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \LessThan1~2_combout\ = ( \display_clock:switchcount[2]~q\ & ( (\SW[3]~input_o\ & !\display_clock:switchcount[3]~q\) ) ) # ( !\display_clock:switchcount[2]~q\ & ( (!\SW[3]~input_o\ & (!\display_clock:switchcount[3]~q\ & \SW[2]~input_o\)) # 
-- (\SW[3]~input_o\ & ((!\display_clock:switchcount[3]~q\) # (\SW[2]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000011110101010100001111010101010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[3]~input_o\,
	datac => \ALT_INV_display_clock:switchcount[3]~q\,
	datad => \ALT_INV_SW[2]~input_o\,
	dataf => \ALT_INV_display_clock:switchcount[2]~q\,
	combout => \LessThan1~2_combout\);

-- Location: LABCELL_X85_Y9_N3
\slow_clock~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \slow_clock~0_combout\ = ( \slow_clock~q\ & ( \LessThan1~0_combout\ & ( (((!\LessThan0~1_combout\) # (\LessThan1~1_combout\)) # (\LessThan1~2_combout\)) # (\LessThan0~0_combout\) ) ) ) # ( !\slow_clock~q\ & ( \LessThan1~0_combout\ & ( 
-- (!\LessThan0~0_combout\ & (!\LessThan1~2_combout\ & (\LessThan0~1_combout\ & !\LessThan1~1_combout\))) ) ) ) # ( \slow_clock~q\ & ( !\LessThan1~0_combout\ & ( ((!\LessThan0~1_combout\) # (\LessThan1~2_combout\)) # (\LessThan0~0_combout\) ) ) ) # ( 
-- !\slow_clock~q\ & ( !\LessThan1~0_combout\ & ( (!\LessThan0~0_combout\ & (!\LessThan1~2_combout\ & \LessThan0~1_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000111101111111011100001000000000001111011111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_LessThan0~0_combout\,
	datab => \ALT_INV_LessThan1~2_combout\,
	datac => \ALT_INV_LessThan0~1_combout\,
	datad => \ALT_INV_LessThan1~1_combout\,
	datae => \ALT_INV_slow_clock~q\,
	dataf => \ALT_INV_LessThan1~0_combout\,
	combout => \slow_clock~0_combout\);

-- Location: FF_X85_Y9_N5
slow_clock : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \slow_clock~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \slow_clock~q\);

-- Location: FF_X67_Y4_N35
\TICKER.init2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector4~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.init2~q\);

-- Location: FF_X67_Y4_N56
\TICKER.shift2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	asdata => \TICKER.shift1~q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.shift2~q\);

-- Location: LABCELL_X67_Y4_N30
\Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = ( !\TICKER.shift2~q\ & ( (!\slow_clock~q\) # ((\TICKER.init1~q\ & ((!\TICKER.init2~q\) # (\go~q\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101011111011101010101111101100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_slow_clock~q\,
	datab => \ALT_INV_go~q\,
	datac => \ALT_INV_TICKER.init2~q\,
	datad => \ALT_INV_TICKER.init1~q\,
	dataf => \ALT_INV_TICKER.shift2~q\,
	combout => \Selector3~0_combout\);

-- Location: FF_X67_Y4_N32
\TICKER.init1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector3~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.init1~q\);

-- Location: LABCELL_X67_Y4_N33
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = (!\slow_clock~q\ & ((!\TICKER.init1~q\) # (\TICKER.init2~q\)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010101010101000001010101010100000101010101010000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_slow_clock~q\,
	datac => \ALT_INV_TICKER.init1~q\,
	datad => \ALT_INV_TICKER.init2~q\,
	combout => \Selector4~0_combout\);

-- Location: FF_X67_Y4_N34
\TICKER.init2~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector4~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.init2~DUPLICATE_q\);

-- Location: LABCELL_X67_Y4_N57
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = ( \TICKER.init2~DUPLICATE_q\ & ( (\go~q\ & \slow_clock~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_go~q\,
	datad => \ALT_INV_slow_clock~q\,
	dataf => \ALT_INV_TICKER.init2~DUPLICATE_q\,
	combout => \Selector5~0_combout\);

-- Location: FF_X67_Y4_N59
\TICKER.shift1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \Selector5~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \TICKER.shift1~q\);

-- Location: FF_X67_Y4_N1
\align[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[1]~feeder_combout\,
	asdata => align(2),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \align[1]~DUPLICATE_q\);

-- Location: LABCELL_X68_Y4_N36
\align[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[2]~feeder_combout\ = \align[1]~DUPLICATE_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_align[1]~DUPLICATE_q\,
	combout => \align[2]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N39
\align[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[3]~feeder_combout\ = align(2)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(2),
	combout => \align[3]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N0
\align[4]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[4]~feeder_combout\ = align(3)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_align(3),
	combout => \align[4]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N12
\align[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[5]~feeder_combout\ = \align[4]~DUPLICATE_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_align[4]~DUPLICATE_q\,
	combout => \align[5]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N15
\align[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[6]~feeder_combout\ = align(5)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(5),
	combout => \align[6]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N6
\align[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[7]~feeder_combout\ = align(6)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(6),
	combout => \align[7]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N9
\align[8]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[8]~feeder_combout\ = align(7)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(7),
	combout => \align[8]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N30
\align[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[9]~feeder_combout\ = align(8)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(8),
	combout => \align[9]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N33
\align[10]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[10]~feeder_combout\ = \align[9]~DUPLICATE_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_align[9]~DUPLICATE_q\,
	combout => \align[10]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N54
\align[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[11]~feeder_combout\ = align(10)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(10),
	combout => \align[11]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N57
\align[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[12]~feeder_combout\ = align(11)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(11),
	combout => \align[12]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N18
\align[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[13]~feeder_combout\ = align(12)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(12),
	combout => \align[13]~feeder_combout\);

-- Location: LABCELL_X68_Y4_N21
\align[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \align[14]~feeder_combout\ = align(13)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_align(13),
	combout => \align[14]~feeder_combout\);

-- Location: FF_X68_Y4_N22
\align[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[14]~feeder_combout\,
	asdata => \align[15]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(14));

-- Location: FF_X68_Y4_N19
\align[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[13]~feeder_combout\,
	asdata => align(14),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(13));

-- Location: FF_X68_Y4_N59
\align[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[12]~feeder_combout\,
	asdata => align(13),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(12));

-- Location: FF_X68_Y4_N56
\align[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[11]~feeder_combout\,
	asdata => align(12),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(11));

-- Location: FF_X68_Y4_N35
\align[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[10]~feeder_combout\,
	asdata => align(11),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(10));

-- Location: FF_X68_Y4_N32
\align[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[9]~feeder_combout\,
	asdata => align(10),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \align[9]~DUPLICATE_q\);

-- Location: FF_X68_Y4_N11
\align[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[8]~feeder_combout\,
	asdata => \align[9]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(8));

-- Location: FF_X68_Y4_N8
\align[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[7]~feeder_combout\,
	asdata => align(8),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(7));

-- Location: FF_X68_Y4_N16
\align[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[6]~feeder_combout\,
	asdata => align(7),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(6));

-- Location: FF_X68_Y4_N14
\align[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[5]~feeder_combout\,
	asdata => align(6),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(5));

-- Location: FF_X68_Y4_N1
\align[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[4]~feeder_combout\,
	asdata => align(5),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \align[4]~DUPLICATE_q\);

-- Location: FF_X68_Y4_N40
\align[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[3]~feeder_combout\,
	asdata => \align[4]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(3));

-- Location: FF_X68_Y4_N38
\align[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[2]~feeder_combout\,
	asdata => align(3),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(2));

-- Location: FF_X67_Y4_N2
\align[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[1]~feeder_combout\,
	asdata => align(2),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(1));

-- Location: FF_X68_Y4_N47
\align[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[15]~_wirecell_combout\,
	asdata => align(1),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(0));

-- Location: LABCELL_X68_Y4_N42
\align~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \align~0_combout\ = ( align(14) & ( (!align(0) & \shift_dir~q\) ) ) # ( !align(14) & ( (!align(0)) # (!\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110011111100111111001111110000001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_align(0),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_align(14),
	combout => \align~0_combout\);

-- Location: FF_X68_Y4_N43
\align[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(15));

-- Location: LABCELL_X68_Y4_N24
\shift_dir~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~1_combout\ = ( !align(11) & ( !align(14) & ( (!align(15) & (!align(12) & (!align(10) & !align(13)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(15),
	datab => ALT_INV_align(12),
	datac => ALT_INV_align(10),
	datad => ALT_INV_align(13),
	datae => ALT_INV_align(11),
	dataf => ALT_INV_align(14),
	combout => \shift_dir~1_combout\);

-- Location: MLABCELL_X87_Y6_N48
\direction~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~1_combout\ = ( !\ps2keyboard|scan_code\(4) & ( !\ps2keyboard|scan_code\(2) & ( (\ps2keyboard|scan_code\(3) & (\ps2keyboard|scan_code\(0) & \ps2keyboard|scan_code\(1))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010001000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ps2keyboard|ALT_INV_scan_code\(3),
	datab => \ps2keyboard|ALT_INV_scan_code\(0),
	datad => \ps2keyboard|ALT_INV_scan_code\(1),
	datae => \ps2keyboard|ALT_INV_scan_code\(4),
	dataf => \ps2keyboard|ALT_INV_scan_code\(2),
	combout => \direction~1_combout\);

-- Location: LABCELL_X85_Y6_N15
\direction~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~3_combout\ = ( !\ps2keyboard|scan_code\(1) & ( \ps2keyboard|scan_code\(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000000000000000000001111000011110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ps2keyboard|ALT_INV_scan_code\(2),
	datae => \ps2keyboard|ALT_INV_scan_code\(1),
	combout => \direction~3_combout\);

-- Location: MLABCELL_X87_Y6_N42
\direction~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~0_combout\ = ( \ps2keyboard|scan_code\(5) & ( !\ps2keyboard|scan_code\(7) & ( (\KEYIN.exam_code1~q\ & \ps2keyboard|scan_code\(6)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000110000001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_KEYIN.exam_code1~q\,
	datac => \ps2keyboard|ALT_INV_scan_code\(6),
	datae => \ps2keyboard|ALT_INV_scan_code\(5),
	dataf => \ps2keyboard|ALT_INV_scan_code\(7),
	combout => \direction~0_combout\);

-- Location: LABCELL_X85_Y6_N30
\direction~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \direction~4_combout\ = ( \direction~q\ & ( \ps2keyboard|scan_code\(0) & ( (!\direction~1_combout\) # (!\direction~0_combout\) ) ) ) # ( \direction~q\ & ( !\ps2keyboard|scan_code\(0) & ( (!\direction~1_combout\) # ((!\direction~0_combout\) # 
-- ((\direction~3_combout\ & \direction~2_combout\))) ) ) ) # ( !\direction~q\ & ( !\ps2keyboard|scan_code\(0) & ( (\direction~3_combout\ & \direction~2_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011111111111010101100000000000000001111111110101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_direction~1_combout\,
	datab => \ALT_INV_direction~3_combout\,
	datac => \ALT_INV_direction~2_combout\,
	datad => \ALT_INV_direction~0_combout\,
	datae => \ALT_INV_direction~q\,
	dataf => \ps2keyboard|ALT_INV_scan_code\(0),
	combout => \direction~4_combout\);

-- Location: FF_X85_Y6_N31
direction : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \direction~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \direction~q\);

-- Location: FF_X68_Y4_N2
\align[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[4]~feeder_combout\,
	asdata => align(5),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(4));

-- Location: FF_X68_Y4_N31
\align[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[9]~feeder_combout\,
	asdata => align(10),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => align(9));

-- Location: LABCELL_X68_Y4_N3
\shift_dir~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~2_combout\ = ( !align(5) & ( (!align(9) & (!align(6) & (!align(8) & !align(7)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(9),
	datab => ALT_INV_align(6),
	datac => ALT_INV_align(8),
	datad => ALT_INV_align(7),
	dataf => ALT_INV_align(5),
	combout => \shift_dir~2_combout\);

-- Location: FF_X68_Y4_N41
\align[3]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \align[3]~feeder_combout\,
	asdata => \align[4]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \align[3]~DUPLICATE_q\);

-- Location: LABCELL_X67_Y4_N54
\shift_dir~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~0_combout\ = ( !\align[3]~DUPLICATE_q\ & ( (!align(1) & (!align(2) & (!align(0) & \TICKER.shift2~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010000000000000001000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_align(1),
	datab => ALT_INV_align(2),
	datac => ALT_INV_align(0),
	datad => \ALT_INV_TICKER.shift2~q\,
	dataf => \ALT_INV_align[3]~DUPLICATE_q\,
	combout => \shift_dir~0_combout\);

-- Location: LABCELL_X68_Y4_N48
\shift_dir~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \shift_dir~3_combout\ = ( \shift_dir~q\ & ( \shift_dir~0_combout\ & ( (!\shift_dir~1_combout\) # (((!\shift_dir~2_combout\) # (align(4))) # (\direction~q\)) ) ) ) # ( !\shift_dir~q\ & ( \shift_dir~0_combout\ & ( (\shift_dir~1_combout\ & (\direction~q\ & 
-- (!align(4) & \shift_dir~2_combout\))) ) ) ) # ( \shift_dir~q\ & ( !\shift_dir~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000100001111111110111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~1_combout\,
	datab => \ALT_INV_direction~q\,
	datac => ALT_INV_align(4),
	datad => \ALT_INV_shift_dir~2_combout\,
	datae => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_shift_dir~0_combout\,
	combout => \shift_dir~3_combout\);

-- Location: FF_X68_Y4_N50
shift_dir : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \shift_dir~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \shift_dir~q\);

-- Location: MLABCELL_X65_Y2_N33
\disp_buf~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~3_combout\ = ( \disp_buf[48]~DUPLICATE_q\ & ( (!disp_buf(56) & \shift_dir~q\) ) ) # ( !\disp_buf[48]~DUPLICATE_q\ & ( (!disp_buf(56)) # (!\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101011111010111110101111101000001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(56),
	datac => \ALT_INV_shift_dir~q\,
	dataf => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	combout => \disp_buf~3_combout\);

-- Location: FF_X65_Y2_N34
\disp_buf[52]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~3_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(52));

-- Location: MLABCELL_X65_Y2_N3
\disp_buf[52]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[52]~_wirecell_combout\ = ( !disp_buf(52) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(52),
	combout => \disp_buf[52]~_wirecell_combout\);

-- Location: FF_X65_Y2_N5
\disp_buf[56]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[52]~_wirecell_combout\,
	asdata => \disp_buf[60]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(56));

-- Location: MLABCELL_X65_Y2_N15
\disp_buf~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~8_combout\ = ( disp_buf(56) & ( (\shift_dir~q\ & !disp_buf(0)) ) ) # ( !disp_buf(56) & ( (!\shift_dir~q\) # (!disp_buf(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101011111010111110101111101001010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(0),
	dataf => ALT_INV_disp_buf(56),
	combout => \disp_buf~8_combout\);

-- Location: FF_X65_Y2_N17
\disp_buf[60]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~8_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(60));

-- Location: MLABCELL_X65_Y2_N45
\disp_buf[60]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[60]~_wirecell_combout\ = !disp_buf(60)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(60),
	combout => \disp_buf[60]~_wirecell_combout\);

-- Location: FF_X65_Y2_N43
\disp_buf[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~13_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[4]~DUPLICATE_q\);

-- Location: MLABCELL_X65_Y2_N12
\disp_buf[4]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[4]~_wirecell_combout\ = ( !\disp_buf[4]~DUPLICATE_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_disp_buf[4]~DUPLICATE_q\,
	combout => \disp_buf[4]~_wirecell_combout\);

-- Location: FF_X65_Y2_N47
\disp_buf[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[60]~_wirecell_combout\,
	asdata => \disp_buf[4]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(0));

-- Location: MLABCELL_X65_Y2_N42
\disp_buf~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~13_combout\ = ( disp_buf(0) & ( (\shift_dir~q\ & disp_buf(8)) ) ) # ( !disp_buf(0) & ( (!\shift_dir~q\) # (disp_buf(8)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011111111111100001111111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(8),
	dataf => ALT_INV_disp_buf(0),
	combout => \disp_buf~13_combout\);

-- Location: FF_X65_Y2_N44
\disp_buf[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~13_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(4));

-- Location: MLABCELL_X65_Y2_N21
\disp_buf~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~18_combout\ = ( disp_buf(12) & ( (disp_buf(4)) # (\shift_dir~q\) ) ) # ( !disp_buf(12) & ( (!\shift_dir~q\ & disp_buf(4)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010100000101001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(4),
	dataf => ALT_INV_disp_buf(12),
	combout => \disp_buf~18_combout\);

-- Location: FF_X65_Y2_N23
\disp_buf[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~18_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(8));

-- Location: MLABCELL_X65_Y2_N18
\disp_buf~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~21_combout\ = ( disp_buf(16) & ( (disp_buf(8)) # (\shift_dir~q\) ) ) # ( !disp_buf(16) & ( (!\shift_dir~q\ & disp_buf(8)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010100000101001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(8),
	dataf => ALT_INV_disp_buf(16),
	combout => \disp_buf~21_combout\);

-- Location: FF_X65_Y2_N19
\disp_buf[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~21_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(12));

-- Location: MLABCELL_X65_Y2_N27
\disp_buf~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~23_combout\ = ( disp_buf(12) & ( (!\shift_dir~q\) # (!disp_buf(20)) ) ) # ( !disp_buf(12) & ( (\shift_dir~q\ & !disp_buf(20)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000010100000101000011111010111110101111101011111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(20),
	dataf => ALT_INV_disp_buf(12),
	combout => \disp_buf~23_combout\);

-- Location: FF_X65_Y2_N29
\disp_buf[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~23_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(16));

-- Location: MLABCELL_X65_Y2_N57
\disp_buf[16]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[16]~_wirecell_combout\ = ( !disp_buf(16) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(16),
	combout => \disp_buf[16]~_wirecell_combout\);

-- Location: FF_X65_Y2_N59
\disp_buf[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[16]~_wirecell_combout\,
	asdata => \disp_buf[24]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(20));

-- Location: MLABCELL_X65_Y2_N24
\disp_buf~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~26_combout\ = ( disp_buf(28) & ( (!\shift_dir~q\ & !disp_buf(20)) ) ) # ( !disp_buf(28) & ( (!disp_buf(20)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101110111011101110111011101110110001000100010001000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => ALT_INV_disp_buf(20),
	dataf => ALT_INV_disp_buf(28),
	combout => \disp_buf~26_combout\);

-- Location: FF_X65_Y2_N25
\disp_buf[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~26_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(24));

-- Location: MLABCELL_X65_Y2_N51
\disp_buf[24]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[24]~_wirecell_combout\ = ( !disp_buf(24) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(24),
	combout => \disp_buf[24]~_wirecell_combout\);

-- Location: FF_X65_Y2_N53
\disp_buf[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[24]~_wirecell_combout\,
	asdata => disp_buf(32),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(28));

-- Location: MLABCELL_X65_Y2_N48
\disp_buf[32]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[32]~feeder_combout\ = disp_buf(28)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(28),
	combout => \disp_buf[32]~feeder_combout\);

-- Location: FF_X65_Y2_N50
\disp_buf[32]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[32]~feeder_combout\,
	asdata => \disp_buf[36]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(32));

-- Location: MLABCELL_X65_Y2_N54
\disp_buf~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~16_combout\ = ( disp_buf(40) & ( (!\shift_dir~q\ & !disp_buf(32)) ) ) # ( !disp_buf(40) & ( (!disp_buf(32)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111010111110101111101011111010110100000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(32),
	dataf => ALT_INV_disp_buf(40),
	combout => \disp_buf~16_combout\);

-- Location: FF_X65_Y2_N55
\disp_buf[36]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~16_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(36));

-- Location: MLABCELL_X65_Y2_N9
\disp_buf[36]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[36]~_wirecell_combout\ = ( !disp_buf(36) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(36),
	combout => \disp_buf[36]~_wirecell_combout\);

-- Location: FF_X65_Y2_N11
\disp_buf[40]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[36]~_wirecell_combout\,
	asdata => disp_buf(44),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(40));

-- Location: MLABCELL_X65_Y2_N6
\disp_buf[44]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[44]~feeder_combout\ = disp_buf(40)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(40),
	combout => \disp_buf[44]~feeder_combout\);

-- Location: FF_X65_Y2_N2
\disp_buf[48]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[48]~feeder_combout\,
	asdata => \disp_buf[52]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(48));

-- Location: FF_X65_Y2_N8
\disp_buf[44]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[44]~feeder_combout\,
	asdata => disp_buf(48),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(44));

-- Location: MLABCELL_X65_Y2_N0
\disp_buf[48]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[48]~feeder_combout\ = disp_buf(44)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(44),
	combout => \disp_buf[48]~feeder_combout\);

-- Location: FF_X65_Y2_N1
\disp_buf[48]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[48]~feeder_combout\,
	asdata => \disp_buf[52]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[48]~DUPLICATE_q\);

-- Location: LABCELL_X67_Y2_N30
\disp_buf~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~2_combout\ = ( disp_buf(51) & ( (!\shift_dir~q\) # (!disp_buf(59)) ) ) # ( !disp_buf(51) & ( (\shift_dir~q\ & !disp_buf(59)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000001100000011000011111100111111001111110011111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(59),
	dataf => ALT_INV_disp_buf(51),
	combout => \disp_buf~2_combout\);

-- Location: FF_X67_Y2_N31
\disp_buf[55]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~2_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(55));

-- Location: LABCELL_X66_Y2_N30
\disp_buf[55]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[55]~_wirecell_combout\ = !disp_buf(55)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	combout => \disp_buf[55]~_wirecell_combout\);

-- Location: FF_X66_Y2_N31
\disp_buf[59]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[55]~_wirecell_combout\,
	asdata => \disp_buf[63]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(59));

-- Location: LABCELL_X66_Y2_N51
\disp_buf~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~6_combout\ = ( disp_buf(59) & ( (\shift_dir~q\ & !disp_buf(3)) ) ) # ( !disp_buf(59) & ( (!\shift_dir~q\) # (!disp_buf(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101011111010111110101111101001010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(3),
	dataf => ALT_INV_disp_buf(59),
	combout => \disp_buf~6_combout\);

-- Location: FF_X66_Y2_N53
\disp_buf[63]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~6_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(63));

-- Location: LABCELL_X66_Y2_N39
\disp_buf[63]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[63]~_wirecell_combout\ = ( !disp_buf(63) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(63),
	combout => \disp_buf[63]~_wirecell_combout\);

-- Location: FF_X66_Y2_N41
\disp_buf[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[63]~_wirecell_combout\,
	asdata => disp_buf(7),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(3));

-- Location: LABCELL_X67_Y4_N39
\disp_buf[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[7]~feeder_combout\ = ( disp_buf(3) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(3),
	combout => \disp_buf[7]~feeder_combout\);

-- Location: FF_X67_Y4_N40
\disp_buf[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[7]~feeder_combout\,
	asdata => \disp_buf[11]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(7));

-- Location: LABCELL_X67_Y4_N48
\disp_buf~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~17_combout\ = ( \shift_dir~q\ & ( disp_buf(7) & ( !disp_buf(15) ) ) ) # ( \shift_dir~q\ & ( !disp_buf(7) & ( !disp_buf(15) ) ) ) # ( !\shift_dir~q\ & ( !disp_buf(7) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111110000000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => ALT_INV_disp_buf(15),
	datae => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(7),
	combout => \disp_buf~17_combout\);

-- Location: FF_X67_Y4_N49
\disp_buf[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~17_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(11));

-- Location: LABCELL_X67_Y4_N42
\disp_buf[11]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[11]~_wirecell_combout\ = ( !disp_buf(11) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(11),
	combout => \disp_buf[11]~_wirecell_combout\);

-- Location: LABCELL_X67_Y4_N36
\disp_buf[23]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[23]~_wirecell_combout\ = !disp_buf(23)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(23),
	combout => \disp_buf[23]~_wirecell_combout\);

-- Location: FF_X67_Y4_N46
\disp_buf[19]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[19]~feeder_combout\,
	asdata => \disp_buf[23]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[19]~DUPLICATE_q\);

-- Location: FF_X67_Y4_N44
\disp_buf[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[11]~_wirecell_combout\,
	asdata => \disp_buf[19]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(15));

-- Location: LABCELL_X67_Y4_N45
\disp_buf[19]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[19]~feeder_combout\ = disp_buf(15)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(15),
	combout => \disp_buf[19]~feeder_combout\);

-- Location: FF_X67_Y4_N47
\disp_buf[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[19]~feeder_combout\,
	asdata => \disp_buf[23]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(19));

-- Location: LABCELL_X67_Y4_N27
\disp_buf~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~28_combout\ = ( disp_buf(27) & ( (!disp_buf(19)) # (\shift_dir~q\) ) ) # ( !disp_buf(27) & ( (!disp_buf(19) & !\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000011110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(19),
	datad => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(27),
	combout => \disp_buf~28_combout\);

-- Location: FF_X67_Y4_N29
\disp_buf[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~28_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(23));

-- Location: LABCELL_X67_Y4_N24
\disp_buf~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~25_combout\ = ( disp_buf(31) & ( (disp_buf(23) & !\shift_dir~q\) ) ) # ( !disp_buf(31) & ( (\shift_dir~q\) # (disp_buf(23)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111100001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(23),
	datad => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(31),
	combout => \disp_buf~25_combout\);

-- Location: FF_X67_Y4_N25
\disp_buf[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~25_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(27));

-- Location: LABCELL_X67_Y4_N18
\disp_buf[27]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[27]~_wirecell_combout\ = ( !disp_buf(27) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(27),
	combout => \disp_buf[27]~_wirecell_combout\);

-- Location: LABCELL_X67_Y4_N21
\disp_buf[35]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[35]~_wirecell_combout\ = ( !disp_buf(35) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(35),
	combout => \disp_buf[35]~_wirecell_combout\);

-- Location: FF_X67_Y4_N19
\disp_buf[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[27]~_wirecell_combout\,
	asdata => \disp_buf[35]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(31));

-- Location: LABCELL_X67_Y4_N9
\disp_buf~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~19_combout\ = ( disp_buf(31) & ( (disp_buf(39) & \shift_dir~q\) ) ) # ( !disp_buf(31) & ( (!\shift_dir~q\) # (disp_buf(39)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100001111111111110000111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(39),
	datad => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(31),
	combout => \disp_buf~19_combout\);

-- Location: FF_X67_Y4_N11
\disp_buf[35]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~19_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(35));

-- Location: LABCELL_X67_Y4_N15
\disp_buf~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~15_combout\ = ( \shift_dir~q\ & ( disp_buf(43) ) ) # ( !\shift_dir~q\ & ( disp_buf(35) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011000011110000111100110011001100110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(35),
	datac => ALT_INV_disp_buf(43),
	datae => \ALT_INV_shift_dir~q\,
	combout => \disp_buf~15_combout\);

-- Location: FF_X67_Y4_N17
\disp_buf[39]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~15_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(39));

-- Location: LABCELL_X67_Y4_N6
\disp_buf~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~10_combout\ = ( disp_buf(47) & ( (disp_buf(39) & !\shift_dir~q\) ) ) # ( !disp_buf(47) & ( (\shift_dir~q\) # (disp_buf(39)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001111111111001100111111111100110011000000000011001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(39),
	datad => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(47),
	combout => \disp_buf~10_combout\);

-- Location: FF_X67_Y4_N8
\disp_buf[43]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~10_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(43));

-- Location: LABCELL_X67_Y4_N3
\disp_buf[43]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[43]~_wirecell_combout\ = !disp_buf(43)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(43),
	combout => \disp_buf[43]~_wirecell_combout\);

-- Location: LABCELL_X66_Y2_N54
\disp_buf[51]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[51]~_wirecell_combout\ = ( !disp_buf(51) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(51),
	combout => \disp_buf[51]~_wirecell_combout\);

-- Location: FF_X67_Y4_N5
\disp_buf[47]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[43]~_wirecell_combout\,
	asdata => \disp_buf[51]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(47));

-- Location: LABCELL_X67_Y2_N39
\disp_buf~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~0_combout\ = ( disp_buf(55) & ( (!disp_buf(47)) # (\shift_dir~q\) ) ) # ( !disp_buf(55) & ( (!\shift_dir~q\ & !disp_buf(47)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110000000000110011000000000011111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(47),
	dataf => ALT_INV_disp_buf(55),
	combout => \disp_buf~0_combout\);

-- Location: FF_X67_Y2_N40
\disp_buf[51]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~0_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(51));

-- Location: FF_X67_Y2_N26
\disp_buf[61]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~7_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(61));

-- Location: LABCELL_X67_Y2_N33
\disp_buf[49]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[49]~_wirecell_combout\ = !disp_buf(49)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(49),
	combout => \disp_buf[49]~_wirecell_combout\);

-- Location: FF_X67_Y2_N37
\disp_buf[57]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[57]~DUPLICATE_q\);

-- Location: LABCELL_X67_Y2_N27
\disp_buf[57]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[57]~_wirecell_combout\ = !\disp_buf[57]~DUPLICATE_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	combout => \disp_buf[57]~_wirecell_combout\);

-- Location: FF_X67_Y2_N35
\disp_buf[53]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[49]~_wirecell_combout\,
	asdata => \disp_buf[57]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(53));

-- Location: LABCELL_X67_Y2_N36
\disp_buf~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~4_combout\ = ( disp_buf(53) & ( (\shift_dir~q\ & disp_buf(61)) ) ) # ( !disp_buf(53) & ( (!\shift_dir~q\) # (disp_buf(61)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111111001111110011111100111100000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(61),
	dataf => ALT_INV_disp_buf(53),
	combout => \disp_buf~4_combout\);

-- Location: FF_X67_Y2_N38
\disp_buf[57]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~4_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(57));

-- Location: LABCELL_X67_Y2_N24
\disp_buf~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~7_combout\ = ( disp_buf(1) & ( (disp_buf(57) & !\shift_dir~q\) ) ) # ( !disp_buf(1) & ( (\shift_dir~q\) # (disp_buf(57)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111100001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(57),
	datad => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(1),
	combout => \disp_buf~7_combout\);

-- Location: FF_X67_Y2_N25
\disp_buf[61]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~7_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[61]~DUPLICATE_q\);

-- Location: LABCELL_X67_Y2_N42
\disp_buf[61]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[61]~_wirecell_combout\ = ( !\disp_buf[61]~DUPLICATE_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_disp_buf[61]~DUPLICATE_q\,
	combout => \disp_buf[61]~_wirecell_combout\);

-- Location: FF_X67_Y2_N44
\disp_buf[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[61]~_wirecell_combout\,
	asdata => \disp_buf[5]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(1));

-- Location: LABCELL_X67_Y2_N18
\disp_buf~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~12_combout\ = ( disp_buf(1) & ( (!disp_buf(9) & \shift_dir~q\) ) ) # ( !disp_buf(1) & ( (!disp_buf(9)) # (!\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111110000111111111111000000000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(9),
	datad => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(1),
	combout => \disp_buf~12_combout\);

-- Location: FF_X67_Y2_N19
\disp_buf[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~12_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(5));

-- Location: LABCELL_X67_Y2_N48
\disp_buf[5]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[5]~_wirecell_combout\ = ( !disp_buf(5) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(5),
	combout => \disp_buf[5]~_wirecell_combout\);

-- Location: FF_X67_Y2_N50
\disp_buf[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[5]~_wirecell_combout\,
	asdata => disp_buf(13),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(9));

-- Location: LABCELL_X67_Y2_N57
\disp_buf[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[13]~feeder_combout\ = disp_buf(9)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(9),
	combout => \disp_buf[13]~feeder_combout\);

-- Location: FF_X67_Y2_N58
\disp_buf[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[13]~feeder_combout\,
	asdata => disp_buf(17),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(13));

-- Location: LABCELL_X67_Y2_N54
\disp_buf[17]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[17]~feeder_combout\ = disp_buf(13)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(13),
	combout => \disp_buf[17]~feeder_combout\);

-- Location: FF_X67_Y2_N56
\disp_buf[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[17]~feeder_combout\,
	asdata => \disp_buf[21]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(17));

-- Location: LABCELL_X67_Y2_N51
\disp_buf~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~29_combout\ = ( disp_buf(25) & ( (!disp_buf(17) & !\shift_dir~q\) ) ) # ( !disp_buf(25) & ( (!disp_buf(17)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111110101111101011111010111110100000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(17),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(25),
	combout => \disp_buf~29_combout\);

-- Location: FF_X67_Y2_N52
\disp_buf[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~29_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(21));

-- Location: LABCELL_X67_Y2_N3
\disp_buf[21]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[21]~_wirecell_combout\ = ( !disp_buf(21) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(21),
	combout => \disp_buf[21]~_wirecell_combout\);

-- Location: FF_X67_Y2_N2
\disp_buf[29]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[29]~feeder_combout\,
	asdata => \disp_buf[33]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[29]~DUPLICATE_q\);

-- Location: FF_X67_Y2_N5
\disp_buf[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[21]~_wirecell_combout\,
	asdata => \disp_buf[29]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(25));

-- Location: LABCELL_X67_Y2_N0
\disp_buf[29]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[29]~feeder_combout\ = disp_buf(25)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(25),
	combout => \disp_buf[29]~feeder_combout\);

-- Location: FF_X67_Y2_N1
\disp_buf[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[29]~feeder_combout\,
	asdata => \disp_buf[33]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(29));

-- Location: LABCELL_X67_Y2_N45
\disp_buf~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~20_combout\ = ( disp_buf(29) & ( (\shift_dir~q\ & !disp_buf(37)) ) ) # ( !disp_buf(29) & ( (!\shift_dir~q\) # (!disp_buf(37)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110011111100111111001111110000110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(37),
	dataf => ALT_INV_disp_buf(29),
	combout => \disp_buf~20_combout\);

-- Location: FF_X67_Y2_N47
\disp_buf[33]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~20_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(33));

-- Location: LABCELL_X67_Y2_N9
\disp_buf[33]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[33]~_wirecell_combout\ = !disp_buf(33)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(33),
	combout => \disp_buf[33]~_wirecell_combout\);

-- Location: FF_X67_Y2_N11
\disp_buf[37]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[33]~_wirecell_combout\,
	asdata => \disp_buf[41]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(37));

-- Location: LABCELL_X67_Y2_N12
\disp_buf~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~11_combout\ = ( disp_buf(37) & ( (\shift_dir~q\ & !disp_buf(45)) ) ) # ( !disp_buf(37) & ( (!\shift_dir~q\) # (!disp_buf(45)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110111011101110111011101110111001000100010001000100010001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datab => ALT_INV_disp_buf(45),
	dataf => ALT_INV_disp_buf(37),
	combout => \disp_buf~11_combout\);

-- Location: FF_X67_Y2_N13
\disp_buf[41]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~11_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(41));

-- Location: LABCELL_X67_Y2_N6
\disp_buf[41]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[41]~_wirecell_combout\ = ( !disp_buf(41) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(41),
	combout => \disp_buf[41]~_wirecell_combout\);

-- Location: FF_X67_Y2_N8
\disp_buf[45]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[41]~_wirecell_combout\,
	asdata => \disp_buf[49]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(45));

-- Location: LABCELL_X67_Y2_N15
\disp_buf~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~1_combout\ = ( disp_buf(53) & ( (!disp_buf(45) & !\shift_dir~q\) ) ) # ( !disp_buf(53) & ( (!disp_buf(45)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100111111001111110011111100111111000000110000001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(45),
	datac => \ALT_INV_shift_dir~q\,
	dataf => ALT_INV_disp_buf(53),
	combout => \disp_buf~1_combout\);

-- Location: FF_X67_Y2_N17
\disp_buf[49]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~1_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(49));

-- Location: FF_X68_Y2_N20
\disp_buf[46]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[42]~_wirecell_combout\,
	asdata => disp_buf(50),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(46));

-- Location: LABCELL_X68_Y2_N6
\disp_buf[54]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[54]~feeder_combout\ = disp_buf(50)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(50),
	combout => \disp_buf[54]~feeder_combout\);

-- Location: FF_X68_Y2_N7
\disp_buf[54]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[54]~feeder_combout\,
	asdata => disp_buf(58),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(54));

-- Location: LABCELL_X68_Y2_N12
\disp_buf[58]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[58]~feeder_combout\ = disp_buf(54)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(54),
	combout => \disp_buf[58]~feeder_combout\);

-- Location: FF_X68_Y2_N13
\disp_buf[58]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[58]~feeder_combout\,
	asdata => \disp_buf[62]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(58));

-- Location: LABCELL_X68_Y2_N39
\disp_buf~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~5_combout\ = ( disp_buf(58) & ( (\shift_dir~q\ & !disp_buf(2)) ) ) # ( !disp_buf(58) & ( (!\shift_dir~q\) # (!disp_buf(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101011111010111110101111101001010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(2),
	dataf => ALT_INV_disp_buf(58),
	combout => \disp_buf~5_combout\);

-- Location: FF_X68_Y2_N41
\disp_buf[62]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~5_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(62));

-- Location: LABCELL_X68_Y2_N15
\disp_buf[62]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[62]~_wirecell_combout\ = !disp_buf(62)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(62),
	combout => \disp_buf[62]~_wirecell_combout\);

-- Location: FF_X68_Y2_N17
\disp_buf[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[62]~_wirecell_combout\,
	asdata => disp_buf(6),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(2));

-- Location: LABCELL_X68_Y2_N54
\disp_buf[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[6]~feeder_combout\ = disp_buf(2)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(2),
	combout => \disp_buf[6]~feeder_combout\);

-- Location: FF_X68_Y2_N56
\disp_buf[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[6]~feeder_combout\,
	asdata => disp_buf(10),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(6));

-- Location: LABCELL_X68_Y2_N57
\disp_buf[10]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[10]~feeder_combout\ = disp_buf(6)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(6),
	combout => \disp_buf[10]~feeder_combout\);

-- Location: FF_X68_Y2_N59
\disp_buf[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[10]~feeder_combout\,
	asdata => disp_buf(14),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(10));

-- Location: LABCELL_X68_Y2_N36
\disp_buf[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[14]~feeder_combout\ = disp_buf(10)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(10),
	combout => \disp_buf[14]~feeder_combout\);

-- Location: LABCELL_X68_Y2_N21
\disp_buf[18]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[18]~_wirecell_combout\ = !disp_buf(18)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_disp_buf(18),
	combout => \disp_buf[18]~_wirecell_combout\);

-- Location: FF_X68_Y2_N38
\disp_buf[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[14]~feeder_combout\,
	asdata => \disp_buf[18]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(14));

-- Location: LABCELL_X68_Y2_N51
\disp_buf~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~22_combout\ = ( disp_buf(14) & ( (\shift_dir~q\ & disp_buf(22)) ) ) # ( !disp_buf(14) & ( (!\shift_dir~q\) # (disp_buf(22)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101011111111101010101111111100000000010101010000000001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(22),
	dataf => ALT_INV_disp_buf(14),
	combout => \disp_buf~22_combout\);

-- Location: FF_X68_Y2_N52
\disp_buf[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~22_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(18));

-- Location: LABCELL_X68_Y2_N27
\disp_buf~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~27_combout\ = ( disp_buf(26) & ( (disp_buf(18)) # (\shift_dir~q\) ) ) # ( !disp_buf(26) & ( (!\shift_dir~q\ & disp_buf(18)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010000000001010101001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datad => ALT_INV_disp_buf(18),
	dataf => ALT_INV_disp_buf(26),
	combout => \disp_buf~27_combout\);

-- Location: FF_X68_Y2_N29
\disp_buf[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~27_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(22));

-- Location: LABCELL_X68_Y2_N48
\disp_buf~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~24_combout\ = ( disp_buf(30) & ( (!\shift_dir~q\ & disp_buf(22)) ) ) # ( !disp_buf(30) & ( (disp_buf(22)) # (\shift_dir~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101011111010111110101111100001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(22),
	dataf => ALT_INV_disp_buf(30),
	combout => \disp_buf~24_combout\);

-- Location: FF_X68_Y2_N49
\disp_buf[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~24_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(26));

-- Location: LABCELL_X68_Y2_N3
\disp_buf[26]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[26]~_wirecell_combout\ = ( !disp_buf(26) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(26),
	combout => \disp_buf[26]~_wirecell_combout\);

-- Location: LABCELL_X68_Y2_N24
\disp_buf[38]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[38]~_wirecell_combout\ = ( !disp_buf(38) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(38),
	combout => \disp_buf[38]~_wirecell_combout\);

-- Location: FF_X68_Y2_N2
\disp_buf[34]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[34]~feeder_combout\,
	asdata => \disp_buf[38]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[34]~DUPLICATE_q\);

-- Location: FF_X68_Y2_N4
\disp_buf[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[26]~_wirecell_combout\,
	asdata => \disp_buf[34]~DUPLICATE_q\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(30));

-- Location: LABCELL_X68_Y2_N0
\disp_buf[34]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[34]~feeder_combout\ = ( disp_buf(30) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(30),
	combout => \disp_buf[34]~feeder_combout\);

-- Location: FF_X68_Y2_N1
\disp_buf[34]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[34]~feeder_combout\,
	asdata => \disp_buf[38]~_wirecell_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(34));

-- Location: LABCELL_X68_Y2_N45
\disp_buf~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~14_combout\ = ( disp_buf(34) & ( (\shift_dir~q\ & disp_buf(42)) ) ) # ( !disp_buf(34) & ( (!\shift_dir~q\) # (disp_buf(42)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111110101111101011111010111100000101000001010000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(42),
	dataf => ALT_INV_disp_buf(34),
	combout => \disp_buf~14_combout\);

-- Location: FF_X68_Y2_N46
\disp_buf[38]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~14_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(38));

-- Location: LABCELL_X68_Y2_N42
\disp_buf~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf~9_combout\ = ( disp_buf(38) & ( (!\shift_dir~q\) # (!disp_buf(46)) ) ) # ( !disp_buf(38) & ( (\shift_dir~q\ & !disp_buf(46)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000010100000101000011111010111110101111101011111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_shift_dir~q\,
	datac => ALT_INV_disp_buf(46),
	dataf => ALT_INV_disp_buf(38),
	combout => \disp_buf~9_combout\);

-- Location: FF_X68_Y2_N44
\disp_buf[42]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~9_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(42));

-- Location: LABCELL_X68_Y2_N18
\disp_buf[42]~_wirecell\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[42]~_wirecell_combout\ = ( !disp_buf(42) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_disp_buf(42),
	combout => \disp_buf[42]~_wirecell_combout\);

-- Location: FF_X68_Y2_N19
\disp_buf[46]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[42]~_wirecell_combout\,
	asdata => disp_buf(50),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[46]~DUPLICATE_q\);

-- Location: LABCELL_X68_Y2_N33
\disp_buf[50]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \disp_buf[50]~feeder_combout\ = ( \disp_buf[46]~DUPLICATE_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_disp_buf[46]~DUPLICATE_q\,
	combout => \disp_buf[50]~feeder_combout\);

-- Location: FF_X68_Y2_N34
\disp_buf[50]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf[50]~feeder_combout\,
	asdata => disp_buf(54),
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	sload => \shift_dir~q\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => disp_buf(50));

-- Location: LABCELL_X61_Y2_N30
\display0|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[0]~0_combout\ = ( disp_buf(49) & ( disp_buf(50) & ( !\disp_buf[48]~DUPLICATE_q\ $ (!disp_buf(51)) ) ) ) # ( disp_buf(49) & ( !disp_buf(50) & ( disp_buf(51) ) ) ) # ( !disp_buf(49) & ( !disp_buf(50) & ( \disp_buf[48]~DUPLICATE_q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011000011110000111100000000000000000011110000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	datac => ALT_INV_disp_buf(51),
	datae => ALT_INV_disp_buf(49),
	dataf => ALT_INV_disp_buf(50),
	combout => \display0|aout[0]~0_combout\);

-- Location: LABCELL_X61_Y2_N9
\display0|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[1]~1_combout\ = ( disp_buf(49) & ( disp_buf(50) & ( !disp_buf(51) $ (\disp_buf[48]~DUPLICATE_q\) ) ) ) # ( !disp_buf(49) & ( disp_buf(50) & ( (!disp_buf(51)) # (!\disp_buf[48]~DUPLICATE_q\) ) ) ) # ( disp_buf(49) & ( !disp_buf(50) & ( 
-- (disp_buf(51) & !\disp_buf[48]~DUPLICATE_q\) ) ) ) # ( !disp_buf(49) & ( !disp_buf(50) & ( \disp_buf[48]~DUPLICATE_q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111010100000101000011111010111110101010010110100101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datac => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(49),
	dataf => ALT_INV_disp_buf(50),
	combout => \display0|aout[1]~1_combout\);

-- Location: LABCELL_X61_Y2_N15
\display0|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[2]~2_combout\ = ( disp_buf(49) & ( disp_buf(50) & ( (\disp_buf[48]~DUPLICATE_q\) # (disp_buf(51)) ) ) ) # ( !disp_buf(49) & ( disp_buf(50) & ( disp_buf(51) ) ) ) # ( disp_buf(49) & ( !disp_buf(50) & ( (!disp_buf(51)) # 
-- (\disp_buf[48]~DUPLICATE_q\) ) ) ) # ( !disp_buf(49) & ( !disp_buf(50) & ( (!disp_buf(51)) # (\disp_buf[48]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111110101111101011111010111101010101010101010101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datac => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(49),
	dataf => ALT_INV_disp_buf(50),
	combout => \display0|aout[2]~2_combout\);

-- Location: LABCELL_X61_Y2_N48
\display0|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[3]~3_combout\ = ( disp_buf(49) & ( disp_buf(50) & ( (!disp_buf(51)) # (\disp_buf[48]~DUPLICATE_q\) ) ) ) # ( !disp_buf(49) & ( disp_buf(50) & ( !\disp_buf[48]~DUPLICATE_q\ ) ) ) # ( disp_buf(49) & ( !disp_buf(50) & ( !disp_buf(51) ) ) ) # ( 
-- !disp_buf(49) & ( !disp_buf(50) & ( (\disp_buf[48]~DUPLICATE_q\ & !disp_buf(51)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000111100001111000011001100110011001111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	datac => ALT_INV_disp_buf(51),
	datae => ALT_INV_disp_buf(49),
	dataf => ALT_INV_disp_buf(50),
	combout => \display0|aout[3]~3_combout\);

-- Location: LABCELL_X61_Y2_N27
\display0|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[4]~4_combout\ = ( disp_buf(49) & ( disp_buf(50) & ( disp_buf(51) ) ) ) # ( !disp_buf(49) & ( disp_buf(50) & ( (disp_buf(51) & \disp_buf[48]~DUPLICATE_q\) ) ) ) # ( disp_buf(49) & ( !disp_buf(50) & ( (\disp_buf[48]~DUPLICATE_q\) # 
-- (disp_buf(51)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010111110101111100000101000001010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datac => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(49),
	dataf => ALT_INV_disp_buf(50),
	combout => \display0|aout[4]~4_combout\);

-- Location: LABCELL_X61_Y2_N0
\display0|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[5]~5_combout\ = ( disp_buf(49) & ( disp_buf(50) & ( (\disp_buf[48]~DUPLICATE_q\ & !disp_buf(51)) ) ) ) # ( !disp_buf(49) & ( disp_buf(50) & ( (\disp_buf[48]~DUPLICATE_q\ & disp_buf(51)) ) ) ) # ( disp_buf(49) & ( !disp_buf(50) & ( 
-- disp_buf(51) ) ) ) # ( !disp_buf(49) & ( !disp_buf(50) & ( (\disp_buf[48]~DUPLICATE_q\ & disp_buf(51)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000011110000111100000011000000110011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	datac => ALT_INV_disp_buf(51),
	datae => ALT_INV_disp_buf(49),
	dataf => ALT_INV_disp_buf(50),
	combout => \display0|aout[5]~5_combout\);

-- Location: LABCELL_X61_Y2_N39
\display0|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display0|aout[6]~6_combout\ = ( disp_buf(49) & ( disp_buf(50) & ( (!disp_buf(51) & !\disp_buf[48]~DUPLICATE_q\) ) ) ) # ( !disp_buf(49) & ( disp_buf(50) & ( (disp_buf(51) & \disp_buf[48]~DUPLICATE_q\) ) ) ) # ( disp_buf(49) & ( !disp_buf(50) & ( 
-- disp_buf(51) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000101000001011010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(51),
	datac => \ALT_INV_disp_buf[48]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(49),
	dataf => ALT_INV_disp_buf(50),
	combout => \display0|aout[6]~6_combout\);

-- Location: LABCELL_X66_Y2_N36
\display1|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[0]~0_combout\ = ( disp_buf(54) & ( (!disp_buf(53) & (!disp_buf(52) $ (disp_buf(55)))) ) ) # ( !disp_buf(54) & ( (!disp_buf(53) & ((disp_buf(55)))) # (disp_buf(53) & (!disp_buf(52))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111001100000011111100110011000011000000001100001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(52),
	datac => ALT_INV_disp_buf(55),
	datad => ALT_INV_disp_buf(53),
	dataf => ALT_INV_disp_buf(54),
	combout => \display1|aout[0]~0_combout\);

-- Location: LABCELL_X66_Y2_N15
\display1|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[1]~1_combout\ = ( disp_buf(52) & ( disp_buf(54) & ( (!disp_buf(55)) # (disp_buf(53)) ) ) ) # ( !disp_buf(52) & ( disp_buf(54) & ( !disp_buf(55) $ (!disp_buf(53)) ) ) ) # ( disp_buf(52) & ( !disp_buf(54) & ( (disp_buf(55) & !disp_buf(53)) ) 
-- ) ) # ( !disp_buf(52) & ( !disp_buf(54) & ( disp_buf(53) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111010100000101000001011010010110101010111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	datac => ALT_INV_disp_buf(53),
	datae => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(54),
	combout => \display1|aout[1]~1_combout\);

-- Location: LABCELL_X66_Y2_N18
\display1|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[2]~2_combout\ = ( disp_buf(52) & ( disp_buf(54) & ( disp_buf(55) ) ) ) # ( !disp_buf(52) & ( disp_buf(54) & ( (!disp_buf(53)) # (disp_buf(55)) ) ) ) # ( disp_buf(52) & ( !disp_buf(54) & ( !disp_buf(55) ) ) ) # ( !disp_buf(52) & ( 
-- !disp_buf(54) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111100001111000011001111110011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(53),
	datac => ALT_INV_disp_buf(55),
	datae => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(54),
	combout => \display1|aout[2]~2_combout\);

-- Location: LABCELL_X66_Y2_N57
\display1|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[3]~3_combout\ = ( disp_buf(54) & ( (!disp_buf(52) & ((!disp_buf(53)))) # (disp_buf(52) & ((!disp_buf(55)) # (disp_buf(53)))) ) ) # ( !disp_buf(54) & ( (!disp_buf(55) & ((!disp_buf(52)) # (!disp_buf(53)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010100000101010101010000011111010000011111111101000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	datac => ALT_INV_disp_buf(52),
	datad => ALT_INV_disp_buf(53),
	dataf => ALT_INV_disp_buf(54),
	combout => \display1|aout[3]~3_combout\);

-- Location: LABCELL_X66_Y2_N3
\display1|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[4]~4_combout\ = ( disp_buf(52) & ( disp_buf(54) & ( (disp_buf(55) & !disp_buf(53)) ) ) ) # ( !disp_buf(52) & ( disp_buf(54) & ( disp_buf(55) ) ) ) # ( disp_buf(52) & ( !disp_buf(54) & ( (disp_buf(55) & !disp_buf(53)) ) ) ) # ( !disp_buf(52) 
-- & ( !disp_buf(54) & ( !disp_buf(53) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000010100000101000001010101010101010101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	datac => ALT_INV_disp_buf(53),
	datae => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(54),
	combout => \display1|aout[4]~4_combout\);

-- Location: LABCELL_X66_Y2_N6
\display1|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[5]~5_combout\ = ( !disp_buf(52) & ( disp_buf(54) & ( !disp_buf(53) $ (disp_buf(55)) ) ) ) # ( disp_buf(52) & ( !disp_buf(54) & ( (!disp_buf(53) & disp_buf(55)) ) ) ) # ( !disp_buf(52) & ( !disp_buf(54) & ( disp_buf(55) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011000000110011000011110000110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(53),
	datac => ALT_INV_disp_buf(55),
	datae => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(54),
	combout => \display1|aout[5]~5_combout\);

-- Location: LABCELL_X66_Y2_N45
\display1|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display1|aout[6]~6_combout\ = ( disp_buf(52) & ( disp_buf(54) & ( (!disp_buf(55) & !disp_buf(53)) ) ) ) # ( !disp_buf(52) & ( disp_buf(54) & ( (disp_buf(55) & disp_buf(53)) ) ) ) # ( disp_buf(52) & ( !disp_buf(54) & ( (disp_buf(55) & !disp_buf(53)) ) ) ) 
-- # ( !disp_buf(52) & ( !disp_buf(54) & ( (disp_buf(55) & !disp_buf(53)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000010100000101000000000101000001011010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(55),
	datac => ALT_INV_disp_buf(53),
	datae => ALT_INV_disp_buf(52),
	dataf => ALT_INV_disp_buf(54),
	combout => \display1|aout[6]~6_combout\);

-- Location: MLABCELL_X72_Y2_N3
\display2|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[0]~0_combout\ = ( disp_buf(56) & ( disp_buf(58) & ( (disp_buf(59) & \disp_buf[57]~DUPLICATE_q\) ) ) ) # ( !disp_buf(56) & ( disp_buf(58) & ( (!disp_buf(59) & \disp_buf[57]~DUPLICATE_q\) ) ) ) # ( disp_buf(56) & ( !disp_buf(58) & ( 
-- (!disp_buf(59)) # (!\disp_buf[57]~DUPLICATE_q\) ) ) ) # ( !disp_buf(56) & ( !disp_buf(58) & ( (!disp_buf(59) & \disp_buf[57]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010111111111010101000000000101010100000000001010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(59),
	datad => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(56),
	dataf => ALT_INV_disp_buf(58),
	combout => \display2|aout[0]~0_combout\);

-- Location: LABCELL_X67_Y2_N21
\display2|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[1]~1_combout\ = ( \disp_buf[57]~DUPLICATE_q\ & ( (!disp_buf(59) & (!disp_buf(58) $ (disp_buf(56)))) # (disp_buf(59) & (disp_buf(58) & !disp_buf(56))) ) ) # ( !\disp_buf[57]~DUPLICATE_q\ & ( (!disp_buf(58) & ((disp_buf(56)))) # (disp_buf(58) 
-- & ((!disp_buf(56)) # (disp_buf(59)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110100111101001111010011110110010010100100101001001010010010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(59),
	datab => ALT_INV_disp_buf(58),
	datac => ALT_INV_disp_buf(56),
	dataf => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	combout => \display2|aout[1]~1_combout\);

-- Location: MLABCELL_X72_Y2_N9
\display2|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[2]~2_combout\ = ( disp_buf(56) & ( disp_buf(58) & ( (!disp_buf(59)) # (\disp_buf[57]~DUPLICATE_q\) ) ) ) # ( !disp_buf(56) & ( disp_buf(58) & ( !disp_buf(59) ) ) ) # ( disp_buf(56) & ( !disp_buf(58) ) ) # ( !disp_buf(56) & ( !disp_buf(58) & 
-- ( disp_buf(59) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101111111111111111110101010101010101010101011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(59),
	datad => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(56),
	dataf => ALT_INV_disp_buf(58),
	combout => \display2|aout[2]~2_combout\);

-- Location: MLABCELL_X72_Y2_N42
\display2|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[3]~3_combout\ = ( disp_buf(56) & ( disp_buf(58) & ( \disp_buf[57]~DUPLICATE_q\ ) ) ) # ( !disp_buf(56) & ( disp_buf(58) & ( (!\disp_buf[57]~DUPLICATE_q\) # (disp_buf(59)) ) ) ) # ( disp_buf(56) & ( !disp_buf(58) & ( disp_buf(59) ) ) ) # ( 
-- !disp_buf(56) & ( !disp_buf(58) & ( (\disp_buf[57]~DUPLICATE_q\ & disp_buf(59)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000011110000111110101111101011110101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	datac => ALT_INV_disp_buf(59),
	datae => ALT_INV_disp_buf(56),
	dataf => ALT_INV_disp_buf(58),
	combout => \display2|aout[3]~3_combout\);

-- Location: MLABCELL_X72_Y2_N51
\display2|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[4]~4_combout\ = ( disp_buf(56) & ( disp_buf(58) & ( !disp_buf(59) ) ) ) # ( !disp_buf(56) & ( disp_buf(58) & ( (!disp_buf(59) & \disp_buf[57]~DUPLICATE_q\) ) ) ) # ( disp_buf(56) & ( !disp_buf(58) & ( \disp_buf[57]~DUPLICATE_q\ ) ) ) # ( 
-- !disp_buf(56) & ( !disp_buf(58) & ( (!disp_buf(59) & \disp_buf[57]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010000000001111111100000000101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_disp_buf(59),
	datad => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	datae => ALT_INV_disp_buf(56),
	dataf => ALT_INV_disp_buf(58),
	combout => \display2|aout[4]~4_combout\);

-- Location: MLABCELL_X65_Y2_N39
\display2|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[5]~5_combout\ = ( disp_buf(59) & ( disp_buf(58) & ( (\disp_buf[57]~DUPLICATE_q\ & disp_buf(56)) ) ) ) # ( !disp_buf(59) & ( disp_buf(58) & ( (!\disp_buf[57]~DUPLICATE_q\ & disp_buf(56)) ) ) ) # ( !disp_buf(59) & ( !disp_buf(58) & ( 
-- (disp_buf(56)) # (\disp_buf[57]~DUPLICATE_q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101011111000000000000000000001010000010100000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	datac => ALT_INV_disp_buf(56),
	datae => ALT_INV_disp_buf(59),
	dataf => ALT_INV_disp_buf(58),
	combout => \display2|aout[5]~5_combout\);

-- Location: MLABCELL_X65_Y2_N30
\display2|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display2|aout[6]~6_combout\ = ( disp_buf(58) & ( (!disp_buf(56) & (\disp_buf[57]~DUPLICATE_q\ & disp_buf(59))) # (disp_buf(56) & (!\disp_buf[57]~DUPLICATE_q\ & !disp_buf(59))) ) ) # ( !disp_buf(58) & ( (\disp_buf[57]~DUPLICATE_q\ & !disp_buf(59)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000110000000011000011000000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_disp_buf(56),
	datac => \ALT_INV_disp_buf[57]~DUPLICATE_q\,
	datad => ALT_INV_disp_buf(59),
	dataf => ALT_INV_disp_buf(58),
	combout => \display2|aout[6]~6_combout\);

-- Location: FF_X65_Y2_N16
\disp_buf[60]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~8_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[60]~DUPLICATE_q\);

-- Location: FF_X66_Y2_N52
\disp_buf[63]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~6_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[63]~DUPLICATE_q\);

-- Location: FF_X68_Y2_N40
\disp_buf[62]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50M~inputCLKENA0_outclk\,
	d => \disp_buf~5_combout\,
	clrn => \KEY[0]~inputCLKENA0_outclk\,
	ena => \TICKER.shift1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \disp_buf[62]~DUPLICATE_q\);

-- Location: MLABCELL_X72_Y2_N24
\display3|aout[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[0]~0_combout\ = ( \disp_buf[62]~DUPLICATE_q\ & ( (!\disp_buf[61]~DUPLICATE_q\ & (!\disp_buf[60]~DUPLICATE_q\)) # (\disp_buf[61]~DUPLICATE_q\ & ((\disp_buf[63]~DUPLICATE_q\))) ) ) # ( !\disp_buf[62]~DUPLICATE_q\ & ( 
-- (\disp_buf[61]~DUPLICATE_q\ & (!\disp_buf[60]~DUPLICATE_q\ $ (\disp_buf[63]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011000011000000001100001111001100000011111100110000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	datac => \ALT_INV_disp_buf[63]~DUPLICATE_q\,
	datad => \ALT_INV_disp_buf[61]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[62]~DUPLICATE_q\,
	combout => \display3|aout[0]~0_combout\);

-- Location: MLABCELL_X72_Y2_N33
\display3|aout[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[1]~1_combout\ = ( \disp_buf[62]~DUPLICATE_q\ & ( (!\disp_buf[61]~DUPLICATE_q\ & ((!\disp_buf[60]~DUPLICATE_q\))) # (\disp_buf[61]~DUPLICATE_q\ & (\disp_buf[63]~DUPLICATE_q\ & \disp_buf[60]~DUPLICATE_q\)) ) ) # ( !\disp_buf[62]~DUPLICATE_q\ 
-- & ( (!\disp_buf[63]~DUPLICATE_q\ & ((!\disp_buf[61]~DUPLICATE_q\) # (\disp_buf[60]~DUPLICATE_q\))) # (\disp_buf[63]~DUPLICATE_q\ & (!\disp_buf[61]~DUPLICATE_q\ $ (!\disp_buf[60]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1001111010011110100111101001111011000001110000011100000111000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[63]~DUPLICATE_q\,
	datab => \ALT_INV_disp_buf[61]~DUPLICATE_q\,
	datac => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[62]~DUPLICATE_q\,
	combout => \display3|aout[1]~1_combout\);

-- Location: MLABCELL_X72_Y2_N36
\display3|aout[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[2]~2_combout\ = ( \disp_buf[60]~DUPLICATE_q\ & ( !\disp_buf[62]~DUPLICATE_q\ $ (!\disp_buf[63]~DUPLICATE_q\) ) ) # ( !\disp_buf[60]~DUPLICATE_q\ & ( ((\disp_buf[63]~DUPLICATE_q\) # (\disp_buf[62]~DUPLICATE_q\)) # 
-- (\disp_buf[61]~DUPLICATE_q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111111111111001111111111111100001111111100000000111111110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_disp_buf[61]~DUPLICATE_q\,
	datac => \ALT_INV_disp_buf[62]~DUPLICATE_q\,
	datad => \ALT_INV_disp_buf[63]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	combout => \display3|aout[2]~2_combout\);

-- Location: MLABCELL_X72_Y2_N39
\display3|aout[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[3]~3_combout\ = ( \disp_buf[60]~DUPLICATE_q\ & ( (!\disp_buf[61]~DUPLICATE_q\ & (!\disp_buf[62]~DUPLICATE_q\)) # (\disp_buf[61]~DUPLICATE_q\ & ((!\disp_buf[63]~DUPLICATE_q\))) ) ) # ( !\disp_buf[60]~DUPLICATE_q\ & ( 
-- (!\disp_buf[62]~DUPLICATE_q\ & (\disp_buf[61]~DUPLICATE_q\)) # (\disp_buf[62]~DUPLICATE_q\ & ((!\disp_buf[63]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111100001010010111110000101010101111101000001010111110100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[62]~DUPLICATE_q\,
	datac => \ALT_INV_disp_buf[61]~DUPLICATE_q\,
	datad => \ALT_INV_disp_buf[63]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	combout => \display3|aout[3]~3_combout\);

-- Location: MLABCELL_X72_Y2_N12
\display3|aout[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[4]~4_combout\ = ( \disp_buf[60]~DUPLICATE_q\ & ( (\disp_buf[63]~DUPLICATE_q\ & \disp_buf[61]~DUPLICATE_q\) ) ) # ( !\disp_buf[60]~DUPLICATE_q\ & ( (!\disp_buf[62]~DUPLICATE_q\ & (\disp_buf[63]~DUPLICATE_q\)) # (\disp_buf[62]~DUPLICATE_q\ & 
-- ((\disp_buf[61]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101001101010011010100110101001100010001000100010001000100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[63]~DUPLICATE_q\,
	datab => \ALT_INV_disp_buf[61]~DUPLICATE_q\,
	datac => \ALT_INV_disp_buf[62]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	combout => \display3|aout[4]~4_combout\);

-- Location: MLABCELL_X72_Y2_N15
\display3|aout[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[5]~5_combout\ = ( \disp_buf[62]~DUPLICATE_q\ & ( (\disp_buf[63]~DUPLICATE_q\ & ((!\disp_buf[60]~DUPLICATE_q\) # (\disp_buf[61]~DUPLICATE_q\))) ) ) # ( !\disp_buf[62]~DUPLICATE_q\ & ( (!\disp_buf[60]~DUPLICATE_q\ & 
-- (!\disp_buf[63]~DUPLICATE_q\ $ (!\disp_buf[61]~DUPLICATE_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110000001100000011000000110000001010001010100010101000101010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_disp_buf[63]~DUPLICATE_q\,
	datab => \ALT_INV_disp_buf[61]~DUPLICATE_q\,
	datac => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[62]~DUPLICATE_q\,
	combout => \display3|aout[5]~5_combout\);

-- Location: MLABCELL_X72_Y2_N18
\display3|aout[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \display3|aout[6]~6_combout\ = ( \disp_buf[62]~DUPLICATE_q\ & ( (\disp_buf[63]~DUPLICATE_q\ & \disp_buf[61]~DUPLICATE_q\) ) ) # ( !\disp_buf[62]~DUPLICATE_q\ & ( (!\disp_buf[60]~DUPLICATE_q\ & (\disp_buf[63]~DUPLICATE_q\ & !\disp_buf[61]~DUPLICATE_q\)) # 
-- (\disp_buf[60]~DUPLICATE_q\ & (!\disp_buf[63]~DUPLICATE_q\ & \disp_buf[61]~DUPLICATE_q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000110000000011000011000000000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_disp_buf[60]~DUPLICATE_q\,
	datac => \ALT_INV_disp_buf[63]~DUPLICATE_q\,
	datad => \ALT_INV_disp_buf[61]~DUPLICATE_q\,
	dataf => \ALT_INV_disp_buf[62]~DUPLICATE_q\,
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

-- Location: LABCELL_X22_Y76_N3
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


